import pytest
import requests
import snapd
from subprocess import check_output
from syncloudlib.integration.hosts import add_host_alias
from syncloudlib.http import wait_for_rest

TMP_DIR = '/tmp/syncloud'


@pytest.fixture(scope="session")
def module_setup(request, device, artifact_dir):
    def module_teardown():
        device.run_ssh('mkdir -p {0}'.format(TMP_DIR), throw=False)
        device.run_ssh('journalctl > {0}/upgrade-prev.journalctl.log'.format(TMP_DIR), throw=False)
        device.scp_from_device('{0}/*'.format(TMP_DIR), artifact_dir, throw=False)
        check_output('chmod -R a+r {0}'.format(artifact_dir), shell=True)

    request.addfinalizer(module_teardown)


def test_start(module_setup, app, device_host, domain, device):
    add_host_alias(app, device_host, domain)
    snapd.settle(device)
    device.activated()
    device.run_ssh('mkdir -p {0}'.format(TMP_DIR), throw=False)


def test_install_prev(device, app_domain):
    device.run_ssh('snap remove bitwarden', throw=False)
    device.run_ssh('snap install bitwarden', retries=10)
    wait_for_rest(requests.session(), "https://{0}".format(app_domain), 200, 10)
    wait_for_rest(requests.session(), "https://{0}/api/config".format(app_domain), 200, 10)
