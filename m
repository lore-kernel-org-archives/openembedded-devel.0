Received: from aer-iport-6.cisco.com (aer-iport-6.cisco.com [173.38.203.68])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9228.1796394560138209598
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 06:29:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=jxAeyMY1;
 spf=pass (domain: cisco.com, ip: 173.38.203.68, mailfrom: hthakar@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=65549; q=dns/txt;
  s=iport01; t=1796394560; x=1797604160;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=twi6VbfcHZXLwb8CEhvMyDKPX7dVMJS+D8J4uDkCYn8=;
  b=jxAeyMY1hN1OvcrUkOXtqaPBNXgDLJes/6gMe817ndT2Uv4Ww9muRqjq
   609cOeYeREQAOGf4kpLXCSxkTbiEOl5C/ZeV9tCGQG+Yfo+YlkVgW+Eu9
   22cWdDl2HVyjMtXcYJ+N+ylyJ6VwnNFFJ8IfN1M6xvoorTX/acnyMakEr
   gWrQQmA9fPXhrf6gFuGgU7H8aVWfqqeV7tRvOiU0DaKkr8pLUYx007o+r
   gjuE27jMwPqI7AXhj7Xpt6iOhDPmgb3+QCh6wh99Zz8RLRMsCoahtF6pR
   OMQvSXidCPGyrt7zcRVYAdMq8m+dEo4Lyr05GG4Mh2Tw2DBpDWXtLovbV
   w==;
X-CSE-ConnectionGUID: KSJywW9oS4yivaZs31lEqw==
X-CSE-MsgGUID: eqAkLVmWSqOHxW2kNH8rGA==
X-IPAS-Result: =?us-ascii?q?A0AbAAC7zRJr/81K/pBRCRwBAQEBAQEHAQESAQEEBAEBg?=
 =?us-ascii?q?XwHAQELAYJWdWFCSQOEVogbhziCIQOBE4pThWuMWRSBag8BAQEPRA0EAQGEP?=
 =?us-ascii?q?0YCjiQCJjQJDgECBAMCAwEBAQEBAQEBAQEBAQoBAQUBAQECAQcFgQ4Thk8Nk?=
 =?us-ascii?q?BIBAgEDGgEIBAsBGAEoFQkTAwECAwImAgIgCyMIEAmDAgGCOgM3AgERnSaaU?=
 =?us-ascii?q?hs3en8zgQGDKQGBVNhMDYJaAQsUAYEKLgGFQYMAIAGFBl0YAUSEOicbG4Fyg?=
 =?us-ascii?q?RWBF4FddoEFgRoYKgKBNBMDg3KCagSCDRWBDIFUHmQHAoIViXECgUiJVUiBA?=
 =?us-ascii?q?hwDWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXL1gbBgWBHIEegRKBA1uBKyZeI?=
 =?us-ascii?q?YEGgXYCglGCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaB?=
 =?us-ascii?q?WEIAg0McjkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFBzQYDUgRLDcVG?=
 =?us-ascii?q?QQ9AW4HlHp4gVogKwIBDR8QGwEHARoJCgEHDRcEAQ8DOQQCKRkILR8BEAYpB?=
 =?us-ascii?q?QoCCwIUCBSSYBETkAKCIYE1nmtxCiiDe4wljz+FfBozhASBV5JDklULlhqCY?=
 =?us-ascii?q?4JZizKEC4UJjCQpCwsNGTeEa4FoPIFZcBU7gmcJFjQZD44uCwuDYIRQQ1HGH?=
 =?us-ascii?q?yQ1AgkDLwEBBwIHDgMLgWiQAAEnBIFUAQE?=
IronPort-Data: A9a23:OB6oRKByu7H63xVW/33iw5YqxClBgxIJ4kV8jS/XYbTApDsq02ZTx
 2pNCGrXb6mMZGLyLY8jPYTj9UpX6pLVztBnOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9h2YtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE4M5MHV4JbIojpvd2H2h87
 qdBLB0UcUXW7w626OrTpuhEj8k5ac2uN4QFtzQ4kXfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWcHgBfoO3WjPn8XFJI3n+6yrnL+aDZf7lmSoMLb5kCNlVwujOe0arI5fPSHXOxWunidm
 Vnf2ETpPUsZEvzP0xWspyfEaujn2HmTtJgpPLqg+/hnhVeeymAeBFgaWEW2pdG9i1WiQJRYM
 0ES9y8koKQ++UDtScPyNyBUu1aNswRZX59bFPc3rVnRjKHV+A2eQGMDS1atdeAbiSP/fhRyv
 nfhoj8jLWUHXGG9IZ5FyoqpkA==
IronPort-HdrOrdr: A9a23:qsTouKrJHYFgxEqthTgMsfMaV5oJeYIsimQD101hICG9Ffbo8P
 xG/c5rsSMc5wx+ZJhNo7290ey7MBDhHP1OkOws1MmZPTUO0VHAROoJ0WKh+UyDJ8SUzIFgPM
 lbH5SWcOeRMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3ANV0mlhD0Jcjpy1SZNNXB7OaY=
X-Talos-CUID: =?us-ascii?q?9a23=3AaMghyGpAkoA9zhX/PcckF87mUeMeUGzC8ybXGBO?=
 =?us-ascii?q?pCHhgeqbOEFu94bwxxg=3D=3D?=
X-Talos-MUID: 9a23:G7/bMgqEzc7fz8PlDTkezzx7HcRM3aGRM1kqsYU54cqiFXxqFB7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="61874712"
Received: from aer-l-core-04.cisco.com ([144.254.74.205])
  by aer-iport-6.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 14:29:17 +0000
Received: from sjc-ads-2020.cisco.com (sjc-ads-2020.cisco.com [171.70.61.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-04.cisco.com (Postfix) with ESMTPS id B6FCD180001C2
	for <openembedded-devel@lists.openembedded.org>; Fri,  4 Dec 2026 14:29:16 +0000 (GMT)
Received: by sjc-ads-2020.cisco.com (Postfix, from userid 1887505)
	id 65C70CC124E; Fri,  4 Dec 2026 06:29:15 -0800 (PST)
From: "Hetvi Thakar -X (hthakar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <hthakar@cisco.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][scarthgap][PATCH 3/3]  python3-virtualenv: fix CVE-2026-102930
Date: Fri,  4 Dec 2026 06:29:15 -0800
Message-Id: <20261204142915.2633237-4-hthakar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <20261204142915.2633237-1-hthakar@cisco.com>
References: <20261204142915.2633237-1-hthakar@cisco.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-2020.cisco.com [171.70.61.208];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.61.208, sjc-ads-2020.cisco.com
X-Outbound-Node: aer-l-core-04.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 14:29:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134036
Content-Type: text/plain; charset="utf-8"

From: Hetvi Thakar <hthakar@cisco.com>

Backport the upstream seed-wheel digest fix [1] cited in [2] to
virtualenv 20.25.3. Apply the verified HTTPS prerequisite [3] first and
include the fail-closed digest retry follow-up [4].

Carry the upstream private wheel staging fix [5] for CVE-2026-113714
[6] and CVE-2026-113717 [7]. Include the pip install isolation [8] and
cache isolation [9] changes adapted for this recipe.

[1] https://github.com/pypa/virtualenv/commit/a01ed3e2f239d6ab1fce62c5c7664ccf268fff6d
[2] https://github.com/pypa/virtualenv/security/advisories/GHSA-94p9-xgh2-xp45
[3] https://github.com/pypa/virtualenv/commit/48f6fdcc14b8654236f9081adbff10a32f536940
[4] https://github.com/pypa/virtualenv/commit/91460add8f53f4654c4aae3898e739c03fb69946
[5] https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96
[6] https://github.com/pypa/virtualenv/security/advisories/GHSA-494p-63j8-28p3
[7] https://github.com/pypa/virtualenv/security/advisories/GHSA-cx28-75q4-x26q
[8] https://github.com/pypa/virtualenv/commit/b2b1867d801558dc73f71a4bdb17521895ca3537
[9] https://github.com/pypa/virtualenv/commit/bc78fcfb9ad3e10b34e713764c7ad1fac326d4a3

Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
---
 .../python3-virtualenv/CVE-2026-102930.patch  | 285 ++++++++++++++
 .../seed-isolate-pip-install.patch            | 104 +++++
 .../seed-isolate-wheel-cache.patch            | 287 ++++++++++++++
 .../seed-pypi-verified-https.patch            | 178 +++++++++
 .../seed-require-wheel-digests.patch          | 205 ++++++++++
 .../seed-verify-wheels-before-caching.patch   | 359 ++++++++++++++++++
 .../python/python3-virtualenv_20.25.3.bb      |   7 +
 7 files changed, 1425 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch
 create mode 100644 meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch
new file mode 100644
index 0000000000..f401ad075a
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/CVE-2026-102930.patch
@@ -0,0 +1,285 @@
+From dd5ffee55eec01dbab2d1d8e6ce5d8ac7ca30dce Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Fri, 18 Sep 2026 03:37:42 +0200
+Subject: [PATCH] 🐛 fix(seed): verify downloaded wheel digests (#3251)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Co-authored-by: pre-commit-ci[bot] <66853113+pre-commit-ci[bot]@users.noreply.github.com>
+
+CVE: CVE-2026-102930
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/a01ed3e2f239d6ab1fce62c5c7664ccf268fff6d]
+
+Backport Changes:
+- Adapt digest lookup and custom-index detection to the 20.25.3
+  Wheel and downloader interfaces and verified metadata request.
+- Raise UnverifiedWheelError when the digest is unavailable. The next
+  patch adds bounded retries and bundled-wheel fallback.
+- Adapt the mocked pip download and PyPI response tests to the existing
+  fixtures and cover the missing and mismatch paths across this series.
+  Omit the upstream release note.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/seed/wheels/acquire.py         | 13 +++-
+ src/virtualenv/seed/wheels/periodic_update.py | 29 ++++++++
+ tests/unit/seed/wheels/test_acquire.py        | 73 +++++++++++++------
+ .../unit/seed/wheels/test_periodic_update.py  | 34 +++++++++
+ 4 files changed, 126 insertions(+), 23 deletions(-)
+
+diff --git a/src/virtualenv/seed/wheels/acquire.py b/src/virtualenv/seed/wheels/acquire.py
+index 48fd46a368ef1953e8fbde547ee340dead404c44..a4cd0b9792e92acf1263e41c3cd34fa8de478034 100644
+--- a/src/virtualenv/seed/wheels/acquire.py
++++ b/src/virtualenv/seed/wheels/acquire.py
+@@ -9,10 +9,15 @@ from pathlib import Path
+ from subprocess import PIPE, CalledProcessError, Popen
+ 
+ from .bundle import from_bundle
+-from .periodic_update import add_wheel_to_update_log
++from .periodic_update import add_wheel_to_update_log, verify_wheel_digest
+ from .util import Version, Wheel, discover_wheels
+ 
+ 
++def custom_index_settings(env):
++    """Return the explicit pip index settings that exempt downloads from PyPI verification."""
++    return tuple(env.get(name, "") for name in ("PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"))
++
++
+ def get_wheel(  # noqa: PLR0913
+     distribution,
+     version,
+@@ -68,6 +73,7 @@ def download_wheel(distribution, version_spec, for_py_version, search_dirs, app_
+         to_download,
+     ]
+     # pip has no interface in python - must be a new sub-process
++    verify_against_pypi = not any(custom_index_settings(env))
+     env = pip_wheel_env_run(search_dirs, app_data, env)
+     process = Popen(cmd, env=env, stdout=PIPE, stderr=PIPE, universal_newlines=True, encoding="utf-8")  # noqa: S603
+     out, err = process.communicate()
+@@ -75,6 +81,11 @@ def download_wheel(distribution, version_spec, for_py_version, search_dirs, app_
+         kwargs = {"output": out, "stderr": err}
+         raise CalledProcessError(process.returncode, cmd, **kwargs)
+     result = _find_downloaded_wheel(distribution, version_spec, for_py_version, to_folder, out)
++    if result is None:
++        msg = f"could not find downloaded wheel for {to_download}"
++        raise RuntimeError(msg)
++    if verify_against_pypi:
++        verify_wheel_digest(result)
+     logging.debug("downloaded wheel %s", result.name)
+     return result
+ 
+diff --git a/src/virtualenv/seed/wheels/periodic_update.py b/src/virtualenv/seed/wheels/periodic_update.py
+index fa834c491efd175ebc1364d13d61747537522529..14241ac469f9824911c4722476ead07e68660291 100644
+--- a/src/virtualenv/seed/wheels/periodic_update.py
++++ b/src/virtualenv/seed/wheels/periodic_update.py
+@@ -2,6 +2,7 @@
+ 
+ from __future__ import annotations
+ 
++import hashlib
+ import json
+ import logging
+ import os
+@@ -327,6 +328,34 @@ def release_date_for_wheel_path(dest):
+     return None
+ 
+ 
++class UnverifiedWheelError(RuntimeError):
++    """PyPI did not supply the digest for a downloaded wheel."""
++
++
++def verify_wheel_digest(wheel):
++    """Require an authenticated PyPI SHA-256 for the exact wheel filename."""
++    expected = _pypi_sha256_for_wheel(wheel)
++    if expected is None:
++        msg = f"refusing downloaded wheel {wheel.name}: could not obtain its sha256 from PyPI to verify it"
++        raise UnverifiedWheelError(msg)
++    actual = hashlib.sha256(wheel.path.read_bytes()).hexdigest()
++    if actual != expected:
++        msg = f"downloaded wheel {wheel.name} has sha256 {actual}, but PyPI reports {expected} for this release"
++        raise RuntimeError(msg)
++
++
++def _pypi_sha256_for_wheel(wheel):
++    content = _pypi_get_distribution_info_cached(wheel.distribution)
++    releases = content.get("releases") if isinstance(content, dict) else None
++    entries = releases.get(wheel.version) if isinstance(releases, dict) else None
++    if not isinstance(entries, list):
++        return None
++    entry = next((entry for entry in entries if isinstance(entry, dict) and entry.get("filename") == wheel.name), {})
++    digests = entry.get("digests")
++    sha256 = digests.get("sha256") if isinstance(digests, dict) else None
++    return sha256 if isinstance(sha256, str) else None
++
++
+ _PYPI_CACHE = {}
+ 
+ 
+diff --git a/tests/unit/seed/wheels/test_acquire.py b/tests/unit/seed/wheels/test_acquire.py
+index ceff78bb49650c63b64770c21d37dcf0a72b2f41..56e33a1675c0cde9e57b6217a0a0f6257f76dc3a 100644
+--- a/tests/unit/seed/wheels/test_acquire.py
++++ b/tests/unit/seed/wheels/test_acquire.py
+@@ -4,6 +4,7 @@ import os
+ import sys
+ from datetime import datetime, timezone
+ from pathlib import Path
++from shutil import copyfile
+ from subprocess import CalledProcessError
+ from typing import TYPE_CHECKING, Callable
+ 
+@@ -11,9 +12,9 @@ import pytest
+ 
+ from virtualenv.app_data import AppDataDiskFolder
+ from virtualenv.seed.wheels.acquire import download_wheel, get_wheel, pip_wheel_env_run
+-from virtualenv.seed.wheels.embed import BUNDLE_FOLDER, get_embed_wheel
++from virtualenv.seed.wheels.embed import get_embed_wheel
+ from virtualenv.seed.wheels.periodic_update import dump_datetime
+-from virtualenv.seed.wheels.util import Wheel, discover_wheels
++from virtualenv.seed.wheels.util import Wheel
+ 
+ if TYPE_CHECKING:
+     from unittest.mock import MagicMock
+@@ -32,29 +33,57 @@ def test_pip_wheel_env_run_could_not_find(session_app_data, mocker):
+         pip_wheel_env_run([], session_app_data, os.environ)
+ 
+ 
+-def test_download_wheel_bad_output(mocker, for_py_version, session_app_data):
+-    """if the download contains no match for what wheel was downloaded, pick one that matches from target"""
+-    distribution = "setuptools"
+-    p_open = mocker.MagicMock()
+-    mocker.patch("virtualenv.seed.wheels.acquire.Popen", return_value=p_open)
+-    p_open.communicate.return_value = "", ""
+-    p_open.returncode = 0
++@pytest.fixture()
++def pip_download(mocker, for_py_version):
++    wheel = get_embed_wheel("pip", for_py_version)
++    process = mocker.Mock(returncode=0)
++    process.communicate.return_value = "", ""
+ 
+-    embed = get_embed_wheel(distribution, for_py_version)
+-    as_path = mocker.MagicMock()
+-    available = discover_wheels(BUNDLE_FOLDER, "setuptools", None, for_py_version)
+-    as_path.iterdir.return_value = [i.path for i in available]
++    def run(cmd, **kwargs):  # noqa: ARG001
++        destination = Path(cmd[cmd.index("-d") + 1])
++        copyfile(wheel.path, destination / wheel.name)
++        return process
+ 
+-    result = download_wheel(
+-        distribution,
+-        f"=={embed.version}",
+-        for_py_version,
+-        [],
+-        session_app_data,
+-        as_path,
+-        os.environ,
++    mocker.patch("virtualenv.seed.wheels.acquire.Popen", side_effect=run)
++    return wheel
++
++
++def test_download_wheel_bad_output(mocker, for_py_version, session_app_data, tmp_path, pip_download):
++    verify = mocker.patch("virtualenv.seed.wheels.acquire.verify_wheel_digest")
++
++    result = download_wheel("pip", f"=={pip_download.version}", for_py_version, [], session_app_data, tmp_path, {})
++
++    assert result.path == tmp_path / pip_download.name
++    assert result.path.read_bytes() == pip_download.path.read_bytes()
++    assert list(tmp_path.iterdir()) == [result.path]
++    verify.assert_called_once()
++    assert verify.call_args.args[0].path == result.path
++
++
++def test_download_wheel_rejects_failed_verification(mocker, for_py_version, session_app_data, tmp_path, pip_download):
++    verify = mocker.patch(
++        "virtualenv.seed.wheels.acquire.verify_wheel_digest", side_effect=RuntimeError("digest mismatch")
+     )
+-    assert result.path == embed.path
++
++    with pytest.raises(RuntimeError, match="digest mismatch"):
++        download_wheel("pip", f"=={pip_download.version}", for_py_version, [], session_app_data, tmp_path, {})
++
++    verify.assert_called_once()
++    assert verify.call_args.args[0].name == pip_download.name
++
++
++@pytest.mark.parametrize("env_var", ["PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"])
++def test_download_wheel_skips_digest_check_for_custom_index(
++    mocker, for_py_version, session_app_data, tmp_path, pip_download, env_var
++):
++    verify = mocker.patch("virtualenv.seed.wheels.acquire.verify_wheel_digest")
++    env = {env_var: "https://index.example.invalid/simple"}
++
++    result = download_wheel("pip", f"=={pip_download.version}", for_py_version, [], session_app_data, tmp_path, env)
++
++    assert result.path == tmp_path / pip_download.name
++    assert result.path.read_bytes() == pip_download.path.read_bytes()
++    verify.assert_not_called()
+ 
+ 
+ def test_download_fails(mocker, for_py_version, session_app_data):
+diff --git a/tests/unit/seed/wheels/test_periodic_update.py b/tests/unit/seed/wheels/test_periodic_update.py
+index c1c4ef26917aa081aa6c36205b671ac0a914bccb..318364e45aeb869969ee55d11ae61ba1cb559291 100644
+--- a/tests/unit/seed/wheels/test_periodic_update.py
++++ b/tests/unit/seed/wheels/test_periodic_update.py
+@@ -1,5 +1,6 @@
+ from __future__ import annotations
+ 
++import hashlib
+ import json
+ import os
+ import subprocess
+@@ -21,6 +22,7 @@ from virtualenv.seed.wheels import Wheel
+ from virtualenv.seed.wheels.embed import BUNDLE_SUPPORT, get_embed_wheel
+ from virtualenv.seed.wheels.periodic_update import (
+     NewVersion,
++    UnverifiedWheelError,
+     UpdateLog,
+     do_update,
+     dump_datetime,
+@@ -29,6 +31,7 @@ from virtualenv.seed.wheels.periodic_update import (
+     periodic_update,
+     release_date_for_wheel_path,
+     trigger_update,
++    verify_wheel_digest,
+ )
+ from virtualenv.util.subprocess import CREATE_NO_WINDOW
+ 
+@@ -538,6 +541,37 @@ def test_get_release_fails(mocker, caplog):
+     assert repr(exc) in caplog.text
+ 
+ 
++@pytest.fixture()
++def digest_wheel(tmp_path):
++    wheel = Wheel(tmp_path / "pip-20.1-py3-none-any.whl")
++    wheel.path.write_bytes(b"wheel content")
++    return wheel
++
++
++def _digest_response(filename, digests, version="20.1"):
++    return StringIO(json.dumps({"releases": {version: [{"filename": filename, "digests": digests}]}}))
++
++
++def test_verify_wheel_digest_matches(mocker, digest_wheel):
++    expected = hashlib.sha256(digest_wheel.path.read_bytes()).hexdigest()
++    response = _digest_response(digest_wheel.name, {"sha256": expected})
++    request = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", return_value=response)
++
++    verify_wheel_digest(digest_wheel)
++
++    request.assert_called_once_with("https://pypi.org/pypi/pip/json", timeout=10)
++
++
++def test_verify_wheel_digest_mismatch(mocker, digest_wheel):
++    response = _digest_response(digest_wheel.name, {"sha256": "0" * 64})
++    request = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", return_value=response)
++
++    with pytest.raises(RuntimeError, match=r"has sha256 .* but PyPI reports"):
++        verify_wheel_digest(digest_wheel)
++
++    request.assert_called_once()
++
++
+ def mock_download(mocker, pip_version_remote):
+     def download():
+         index = 0
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch b/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch
new file mode 100644
index 0000000000..407457abd1
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-pip-install.patch
@@ -0,0 +1,104 @@
+From 6981fae2d1135f15b15bed3cf368ad417cc7fdb3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Fri, 20 Nov 2026 13:54:11 -0800
+Subject: [PATCH] 🐛 fix(seed): isolate pip and finish cleanup (#3728)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-102930
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/b2b1867d801558dc73f71a4bdb17521895ca3537]
+
+Backport Changes:
+- Adapt the selected-wheel isolation to the 20.25.3 pip command and
+  environment handling. Pass the private wheel paths directly to pip,
+  suppress inherited pip configuration and disable user-site and
+  dependency installation.
+- Adapt the pip seeder test assertions to the direct wheel arguments
+  and isolated environment. Omit upstream reseed link traversal, child
+  cleanup, their tests, and the documentation and release notes.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/seed/embed/pip_invoke.py  | 10 +++++++---
+ tests/unit/seed/embed/test_pip_invoke.py | 10 +++++-----
+ 2 files changed, 12 insertions(+), 8 deletions(-)
+
+diff --git a/src/virtualenv/seed/embed/pip_invoke.py b/src/virtualenv/seed/embed/pip_invoke.py
+index 1891886f2544146a617aa311b499d6a943c78f9c..d1f5cea554acb91796187a6bc7580a4ef65d53e0 100644
+--- a/src/virtualenv/seed/embed/pip_invoke.py
++++ b/src/virtualenv/seed/embed/pip_invoke.py
+@@ -17,7 +17,7 @@ from tempfile import TemporaryDirectory
+ from virtualenv.discovery.cached_py_info import LogCmd
+ from virtualenv.seed.embed.base_embed import BaseEmbed
+ from virtualenv.seed.embed.via_app_data.pip_install.base import shell_shebang
+-from virtualenv.seed.wheels import Version, get_wheel, pip_wheel_env_run
++from virtualenv.seed.wheels import get_wheel, pip_wheel_env_run
+ from virtualenv.util.path import write_file
+ 
+ 
+@@ -31,6 +31,8 @@ class PipInvoke(BaseEmbed):
+         for_py_version = creator.interpreter.version_release_str
+         with self.get_pip_install_cmd(creator.exe, for_py_version) as cmd:
+             env = pip_wheel_env_run(self.extra_search_dir, self.app_data, self.env)
++            env = {key: value for key, value in env.items() if not key.upper().startswith("PIP_")}
++            env["PIP_CONFIG_FILE"] = os.devnull
+             self._execute(cmd, env)
+         if os.name == "posix":
+             self._rewrite_launchers(creator)
+@@ -88,7 +90,10 @@ class PipInvoke(BaseEmbed):
+             "pip",
+             "-q",
+             "install",
++            "--isolated",
++            "--no-user",
+             "--no-index",
++            "--no-deps",
+             "--only-binary",
+             ":all:",
+             "--disable-pip-version-check",
+@@ -96,7 +101,6 @@ class PipInvoke(BaseEmbed):
+         ]
+         # Only wheel files selected by get_wheel may participate in the offline install.
+         with TemporaryDirectory(prefix="virtualenv-seed-") as folder:
+-            cmd.extend(["--find-links", folder])
+             for dist, version in self.distribution_to_versions().items():
+                 wheel = get_wheel(
+                     distribution=dist,
+@@ -113,7 +117,7 @@ class PipInvoke(BaseEmbed):
+                     raise RuntimeError(msg)
+                 staged_wheel = Path(folder) / wheel.name
+                 copyfile(wheel.path, staged_wheel)
+-                cmd.append(Version.as_pip_req(dist, wheel.version))
++                cmd.append(str(staged_wheel))
+             yield cmd
+ 
+ 
+diff --git a/tests/unit/seed/embed/test_pip_invoke.py b/tests/unit/seed/embed/test_pip_invoke.py
+index 8c1a16e1277151a3d7ea98b4a47a6fa36501a7f0..acfddcbc06f2c0d4d33929ad881e23a53fef76ea 100644
+--- a/tests/unit/seed/embed/test_pip_invoke.py
++++ b/tests/unit/seed/embed/test_pip_invoke.py
+@@ -1,5 +1,6 @@
+ from __future__ import annotations
+ 
++import os
+ import sys
+ from pathlib import Path
+ from shutil import copy2
+@@ -38,12 +39,11 @@ def test_base_bootstrap_via_pip_invoke(tmp_path, coverage_env, mocker, current_f
+                 expected[old[distribution]] = BUNDLE_FOLDER
+             else:
+                 expected[new[distribution]] = extra_search_dir
++        wheels = [Path(value) for value in cmd if value.endswith(".whl")]
+         assert "--no-index" in cmd
+-        assert cmd.count("--find-links") == 1
+-        staging = Path(cmd[cmd.index("--find-links") + 1])
+-        wheels = list(staging.iterdir())
+-        pins = {f"{filename.split('-')[0]}=={filename.split('-')[1]}" for filename in expected}
+-        assert {value for value in cmd if "==" in value} == pins
++        assert "--no-deps" in cmd
++        assert "--find-links" not in cmd
++        assert env["PIP_CONFIG_FILE"] == os.devnull
+         assert {wheel.name for wheel in wheels} == set(expected)
+         for wheel in wheels:
+             assert wheel.read_bytes() == (expected[wheel.name] / wheel.name).read_bytes()
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch b/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch
new file mode 100644
index 0000000000..e9802af0cc
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/seed-isolate-wheel-cache.patch
@@ -0,0 +1,287 @@
+From 8889b5173148442e61551004c79f2767de4a32e3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Fri, 20 Nov 2026 18:13:05 -0800
+Subject: [PATCH] 🐛 fix(seed): isolate custom-index wheels in shared app-data (#3756)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-102930
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/bc78fcfb9ad3e10b34e713764c7ad1fac326d4a3]
+
+Backport Changes:
+- Adapt the index namespace to the older disk and read-only app-data
+  classes. Scope wheelhouse, update logs and images under verified-v1,
+  leaving legacy entries available to already linked environments.
+- Share custom-index detection between cache selection and verification.
+  Pass the environment through the older periodic-update entry points.
+- Cover index separation and periodic update propagation using the
+  older wheel and app-data fixtures. Omit the newer dedicated-directory
+  policy, content-addressed cache records, yanked-wheel handling, and
+  the associated tests, docs and release note.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/app_data/__init__.py           |  4 +--
+ src/virtualenv/app_data/read_only.py          |  4 +--
+ src/virtualenv/app_data/via_disk_folder.py    | 26 +++++++++++++++----
+ src/virtualenv/seed/wheels/acquire.py         |  7 ++---
+ src/virtualenv/seed/wheels/periodic_update.py | 13 ++++++----
+ tests/unit/seed/wheels/test_acquire.py        | 12 +++++----
+ .../unit/seed/wheels/test_periodic_update.py  |  6 +++--
+ 7 files changed, 46 insertions(+), 26 deletions(-)
+
+diff --git a/src/virtualenv/app_data/__init__.py b/src/virtualenv/app_data/__init__.py
+index 301a00f7fdc0f43601d25960979bf46427a3d679..bb9631bdd25421707ae20befcaec9e2fc9501674 100644
+--- a/src/virtualenv/app_data/__init__.py
++++ b/src/virtualenv/app_data/__init__.py
+@@ -32,7 +32,7 @@ def make_app_data(folder, **kwargs):
+     folder = os.path.abspath(folder)
+ 
+     if is_read_only:
+-        return ReadOnlyAppData(folder)
++        return ReadOnlyAppData(folder, env=env)
+ 
+     try:
+         os.makedirs(folder, exist_ok=True)
+@@ -41,7 +41,7 @@ def make_app_data(folder, **kwargs):
+         logging.info("could not create app data folder %s due to %r", folder, exception)
+ 
+     if os.access(folder, os.W_OK):
+-        return AppDataDiskFolder(folder)
++        return AppDataDiskFolder(folder, env=env)
+     logging.debug("app data folder %s has no write access", folder)
+     return TempAppData()
+ 
+diff --git a/src/virtualenv/app_data/read_only.py b/src/virtualenv/app_data/read_only.py
+index 952dbad5a259e9e89bd7bea7934bdd55c971686b..3fb7dd25e5b8f49b389fa530ee32a71e55ce5580 100644
+--- a/src/virtualenv/app_data/read_only.py
++++ b/src/virtualenv/app_data/read_only.py
+@@ -10,11 +10,11 @@ from .via_disk_folder import AppDataDiskFolder, PyInfoStoreDisk
+ class ReadOnlyAppData(AppDataDiskFolder):
+     can_update = False
+ 
+-    def __init__(self, folder: str) -> None:
++    def __init__(self, folder: str, env=None) -> None:
+         if not os.path.isdir(folder):
+             msg = f"read-only app data directory {folder} does not exist"
+             raise RuntimeError(msg)
+-        super().__init__(folder)
++        super().__init__(folder, env=env)
+         self.lock = NoOpFileLock(folder)
+ 
+     def reset(self) -> None:
+diff --git a/src/virtualenv/app_data/via_disk_folder.py b/src/virtualenv/app_data/via_disk_folder.py
+index 5228e49a8e663d9470e7ef82abf3a5e31b911f9d..5962bd9722c54cca84208f6232d70617210e8caa 100644
+--- a/src/virtualenv/app_data/via_disk_folder.py
++++ b/src/virtualenv/app_data/via_disk_folder.py
+@@ -4,7 +4,7 @@ A rough layout of the current storage goes as:
+ virtualenv-app-data
+ ├── py - <version> <cache information about python interpreters>
+ │  └── *.json/lock
+-├── wheel <cache wheels used for seeding>
++├── wheel/verified-v1/<index namespace> <cache wheels used for seeding>
+ │   ├── house
+ │   │   └── *.whl <wheels downloaded go here>
+ │   └── <python major.minor> -> 3.9
+@@ -26,6 +26,7 @@ from __future__ import annotations
+ 
+ import json
+ import logging
++import os
+ from abc import ABC
+ from contextlib import contextmanager, suppress
+ from hashlib import sha256
+@@ -38,14 +39,29 @@ from virtualenv.version import __version__
+ from .base import AppData, ContentStore
+ 
+ 
++def custom_index_settings(env):
++    """Return the explicit pip index settings that exempt downloads from PyPI verification."""
++    return tuple(env.get(name, "") for name in ("PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"))
++
++
+ class AppDataDiskFolder(AppData):
+     """Store the application data on the disk within a folder layout."""
+ 
+     transient = False
+     can_update = True
+ 
+-    def __init__(self, folder) -> None:
++    def __init__(self, folder, env=None) -> None:
+         self.lock = ReentrantFileLock(folder)
++        indexes = custom_index_settings(os.environ if env is None else env)
++        if any(indexes):
++            self._wheel_cache_key = "custom-" + sha256(json.dumps(indexes).encode("utf-8")).hexdigest()
++        else:
++            self._wheel_cache_key = "pypi"
++
++    @property
++    def _wheel_cache(self):
++        # Old caches may contain wheels saved before verification was introduced.
++        return self.lock / "wheel" / "verified-v1" / self._wheel_cache_key
+ 
+     def __repr__(self) -> str:
+         return f"{type(self).__name__}({self.lock.path})"
+@@ -93,16 +109,16 @@ class AppDataDiskFolder(AppData):
+                             filename.unlink()
+ 
+     def embed_update_log(self, distribution, for_py_version):
+-        return EmbedDistributionUpdateStoreDisk(self.lock / "wheel" / for_py_version / "embed" / "3", distribution)
++        return EmbedDistributionUpdateStoreDisk(self._wheel_cache / for_py_version / "embed" / "3", distribution)
+ 
+     @property
+     def house(self):
+-        path = self.lock.path / "wheel" / "house"
++        path = self._wheel_cache.path / "house"
+         path.mkdir(parents=True, exist_ok=True)
+         return path
+ 
+     def wheel_image(self, for_py_version, name):
+-        return self.lock.path / "wheel" / for_py_version / "image" / "1" / name
++        return self._wheel_cache.path / for_py_version / "image" / "1" / name
+ 
+ 
+ class JSONStoreDisk(ContentStore, ABC):
+diff --git a/src/virtualenv/seed/wheels/acquire.py b/src/virtualenv/seed/wheels/acquire.py
+index 15cba30c01dd9753f6f8089dbe0c2a978fbe672d..e0b4afe980ca43d9cce137837bd9561e880c63eb 100644
+--- a/src/virtualenv/seed/wheels/acquire.py
++++ b/src/virtualenv/seed/wheels/acquire.py
+@@ -12,16 +12,13 @@ from tempfile import TemporaryDirectory
+ from packaging.specifiers import Specifier
+ from packaging.utils import canonicalize_name
+ 
++from virtualenv.app_data.via_disk_folder import custom_index_settings
++
+ from .bundle import from_bundle, load_embed_wheel
+ from .periodic_update import UnverifiedWheelError, add_wheel_to_update_log, verify_wheel_digest
+ from .util import Version, Wheel, discover_wheels
+ 
+ 
+-def custom_index_settings(env):
+-    """Return the explicit pip index settings that exempt downloads from PyPI verification."""
+-    return tuple(env.get(name, "") for name in ("PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"))
+-
+-
+ def get_wheel(  # noqa: PLR0913
+     distribution,
+     version,
+diff --git a/src/virtualenv/seed/wheels/periodic_update.py b/src/virtualenv/seed/wheels/periodic_update.py
+index 36e1b2b155f2aec85b658d039d1ee29ae7046357..7a95150f00ecc02bd37bd031110be4d6682f766c 100644
+--- a/src/virtualenv/seed/wheels/periodic_update.py
++++ b/src/virtualenv/seed/wheels/periodic_update.py
+@@ -216,7 +216,7 @@ def trigger_update(distribution, for_py_version, wheel, search_dirs, app_data, e
+     ]
+     debug = env.get("_VIRTUALENV_PERIODIC_UPDATE_INLINE") == "1"
+     pipe = None if debug else DEVNULL
+-    kwargs = {"stdout": pipe, "stderr": pipe}
++    kwargs = {"stdout": pipe, "stderr": pipe, "env": env}
+     if not debug and sys.platform == "win32":
+         kwargs["creationflags"] = CREATE_NO_WINDOW
+     process = Popen(cmd, **kwargs)  # noqa: S603
+@@ -234,10 +234,10 @@ def trigger_update(distribution, for_py_version, wheel, search_dirs, app_data, e
+         process.returncode = 0
+ 
+ 
+-def do_update(distribution, for_py_version, embed_filename, app_data, search_dirs, periodic):  # noqa: PLR0913
++def do_update(distribution, for_py_version, embed_filename, app_data, search_dirs, periodic, env=None):  # noqa: PLR0913
+     versions = None
+     try:
+-        versions = _run_do_update(app_data, distribution, embed_filename, for_py_version, periodic, search_dirs)
++        versions = _run_do_update(app_data, distribution, embed_filename, for_py_version, periodic, search_dirs, env)
+     finally:
+         logging.debug("done %s %s with %s", distribution, for_py_version, versions)
+     return versions
+@@ -250,12 +250,14 @@ def _run_do_update(  # noqa: C901, PLR0913
+     for_py_version,
+     periodic,
+     search_dirs,
++    env=None,
+ ):
+     from virtualenv.seed.wheels import acquire  # noqa: PLC0415
+ 
+     wheel_filename = None if embed_filename is None else Path(embed_filename)
+     embed_version = None if wheel_filename is None else Wheel(wheel_filename).version_tuple
+-    app_data = AppDataDiskFolder(app_data) if isinstance(app_data, str) else app_data
++    env = os.environ if env is None else env
++    app_data = AppDataDiskFolder(app_data, env=env) if isinstance(app_data, str) else app_data
+     search_dirs = [Path(p) if isinstance(p, str) else p for p in search_dirs]
+     wheelhouse = app_data.house
+     embed_update_log = app_data.embed_update_log(distribution, for_py_version)
+@@ -291,7 +293,7 @@ def _run_do_update(  # noqa: C901, PLR0913
+             search_dirs=search_dirs,
+             app_data=app_data,
+             to_folder=wheelhouse,
+-            env=os.environ,
++            env=env,
+         )
+         if dest is None or (update_versions and update_versions[0].filename == dest.name):
+             break
+@@ -426,6 +428,7 @@ def _run_manual_upgrade(app_data, distribution, for_py_version, env):
+         app_data=app_data,
+         search_dirs=[],
+         periodic=False,
++        env=env,
+     )
+ 
+     args = [
+diff --git a/tests/unit/seed/wheels/test_acquire.py b/tests/unit/seed/wheels/test_acquire.py
+index 220135896efab43d408a7f6dadbc29ad0429bf2b..f767677993f9e94675ef411eb96e2cbae0c7d348 100644
+--- a/tests/unit/seed/wheels/test_acquire.py
++++ b/tests/unit/seed/wheels/test_acquire.py
+@@ -80,16 +80,18 @@ def test_download_wheel_rejects_failed_verification(
+ 
+ 
+ @pytest.mark.parametrize("env_var", ["PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"])
+-def test_download_wheel_skips_digest_check_for_custom_index(
+-    mocker, for_py_version, session_app_data, tmp_path, pip_download, env_var
+-):
++def test_download_wheel_skips_digest_check_for_custom_index(mocker, for_py_version, tmp_path, pip_download, env_var):
+     verify = mocker.patch("virtualenv.seed.wheels.acquire.verify_wheel_digest")
+     env = {env_var: "https://index.example.invalid/simple"}
++    custom_app_data = AppDataDiskFolder(tmp_path, env=env)
+ 
+-    result = download_wheel("pip", f"=={pip_download.version}", for_py_version, [], session_app_data, tmp_path, env)
++    result = download_wheel(
++        "pip", f"=={pip_download.version}", for_py_version, [], custom_app_data, custom_app_data.house, env
++    )
+ 
+-    assert result.path == tmp_path / pip_download.name
++    assert result.path == custom_app_data.house / pip_download.name
+     assert result.path.read_bytes() == pip_download.path.read_bytes()
++    assert not (AppDataDiskFolder(tmp_path, env={}).house / pip_download.name).exists()
+     verify.assert_not_called()
+ 
+ 
+diff --git a/tests/unit/seed/wheels/test_periodic_update.py b/tests/unit/seed/wheels/test_periodic_update.py
+index 5788dbe47697aecc6f4ed8e68d1427cc0499d4da..3cabe8fef5eefcd75b6c5c68df0ff7847f969e36 100644
+--- a/tests/unit/seed/wheels/test_periodic_update.py
++++ b/tests/unit/seed/wheels/test_periodic_update.py
+@@ -59,7 +59,9 @@ def test_manual_upgrade(session_app_data, caplog, mocker, for_py_version):
+         app_data,  # noqa: ARG001
+         search_dirs,  # noqa: ARG001
+         periodic,  # noqa: ARG001
++        env,
+     ):
++        assert env is os.environ
+         if distribution == "pip":
+             return [new_version]
+         return []
+@@ -319,7 +321,7 @@ def test_trigger_update_no_debug(for_py_version, session_app_data, tmp_path, moc
+     )
+ 
+     assert args == ([sys.executable, "-c", cmd],)
+-    expected = {"stdout": subprocess.DEVNULL, "stderr": subprocess.DEVNULL}
++    expected = {"stdout": subprocess.DEVNULL, "stderr": subprocess.DEVNULL, "env": os.environ}
+     if sys.platform == "win32":
+         expected["creationflags"] = CREATE_NO_WINDOW
+     assert kwargs == expected
+@@ -366,7 +368,7 @@ def test_trigger_update_debug(for_py_version, session_app_data, tmp_path, mocker
+         )
+     )
+     assert args == ([sys.executable, "-c", cmd],)
+-    expected = {"stdout": None, "stderr": None}
++    expected = {"stdout": None, "stderr": None, "env": os.environ}
+     assert kwargs == expected
+     assert process.communicate.call_count == 1
+ 
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch b/meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch
new file mode 100644
index 0000000000..a568dab501
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/seed-pypi-verified-https.patch
@@ -0,0 +1,178 @@
+From d51fc2c6000e5739840f894536e83e5da2962ac0 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Tue, 14 Apr 2026 13:20:04 -0700
+Subject: [PATCH] 🐛 fix(periodic-update): refuse unverified HTTPS to PyPI by default (#3122)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Security hardening. When the verified HTTPS request to
+`https://pypi.org/pypi/<dist>/json` failed, the periodic update retried
+the request with an unverified SSL context and used whatever came back.
+The original comment justified this with 'the information we request is
+not sensitive', but the metadata drives the decision about which wheel
+version virtualenv considers 'up to date'. 🔒 A network-level attacker
+that can break the handshake can then pin virtualenv to an older seed
+wheel and silently suppress security updates.
+
+The fallback is now skipped by default. A failed verified request logs
+the error and returns `None`, which the periodic update path already
+handles gracefully — no wheel bump happens and the run continues. Hosts
+with genuinely broken trust stores can opt back in by setting
+`VIRTUALENV_PERIODIC_UPDATE_INSECURE=1`, which is logged at WARNING so
+it shows up in CI output. The env var is documented in
+`docs/how-to/usage.rst` next to the existing override knobs.
+
+CVE: CVE-2026-102930
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/48f6fdcc14b8654236f9081adbff10a32f536940]
+
+Backport Changes:
+- Remove the unverified SSL context fallback in the 20.25.3 metadata
+  request code and set a ten-second timeout on the verified request.
+- Keep verification mandatory. Omit the upstream insecure opt-in and
+  its usage documentation and release note.
+- Adapt the 20.25.3 request mocks and assert that a certificate error
+  causes no unverified retry.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/seed/wheels/periodic_update.py | 23 +++----------
+ .../unit/seed/wheels/test_periodic_update.py  | 33 +++++++------------
+ 2 files changed, 17 insertions(+), 39 deletions(-)
+
+diff --git a/src/virtualenv/seed/wheels/periodic_update.py b/src/virtualenv/seed/wheels/periodic_update.py
+index a421079b0958d5438ea113b012b28d338aa736dc..fa834c491efd175ebc1364d13d61747537522529 100644
+--- a/src/virtualenv/seed/wheels/periodic_update.py
++++ b/src/virtualenv/seed/wheels/periodic_update.py
+@@ -5,7 +5,6 @@ from __future__ import annotations
+ import json
+ import logging
+ import os
+-import ssl
+ import sys
+ from datetime import datetime, timedelta, timezone
+ from itertools import groupby
+@@ -14,7 +13,6 @@ from shutil import copy2
+ from subprocess import DEVNULL, Popen
+ from textwrap import dedent
+ from threading import Thread
+-from urllib.error import URLError
+ from urllib.request import urlopen
+ 
+ from virtualenv.app_data import AppDataDiskFolder
+@@ -329,12 +327,6 @@ def release_date_for_wheel_path(dest):
+     return None
+ 
+ 
+-def _request_context():
+-    yield None
+-    # fallback to non verified HTTPS (the information we request is not sensitive, so fallback)
+-    yield ssl._create_unverified_context()  # noqa: S323, SLF001
+-
+-
+ _PYPI_CACHE = {}
+ 
+ 
+@@ -345,18 +337,13 @@ def _pypi_get_distribution_info_cached(distribution):
+ 
+ 
+ def _pypi_get_distribution_info(distribution):
+-    content, url = None, f"https://pypi.org/pypi/{distribution}/json"
++    url = f"https://pypi.org/pypi/{distribution}/json"
+     try:
+-        for context in _request_context():
+-            try:
+-                with urlopen(url, context=context) as file_handler:  # noqa: S310
+-                    content = json.load(file_handler)
+-                break
+-            except URLError as exception:
+-                logging.error("failed to access %s because %r", url, exception)  # noqa: TRY400
+-    except Exception as exception:  # noqa: BLE001
++        with urlopen(url, timeout=10) as file_handler:  # noqa: S310
++            return json.load(file_handler)
++    except (OSError, ValueError) as exception:
+         logging.error("failed to access %s because %r", url, exception)  # noqa: TRY400
+-    return content
++        return None
+ 
+ 
+ def manual_upgrade(app_data, env):
+diff --git a/tests/unit/seed/wheels/test_periodic_update.py b/tests/unit/seed/wheels/test_periodic_update.py
+index 3172bc8e616abdb542ba0a2356493fc5d984d107..c1c4ef26917aa081aa6c36205b671ac0a914bccb 100644
+--- a/tests/unit/seed/wheels/test_periodic_update.py
++++ b/tests/unit/seed/wheels/test_periodic_update.py
+@@ -410,9 +410,9 @@ def test_do_update_first(tmp_path, mocker, time_freeze):
+     pypi_release = json.dumps({"releases": releases})
+ 
+     @contextmanager
+-    def _release(of, context):
++    def _release(of, timeout):
+         assert of == "https://pypi.org/pypi/pip/json"
+-        assert context is None
++        assert timeout == 10
+         yield StringIO(pypi_release)
+ 
+     url_o = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", side_effect=_release)
+@@ -516,28 +516,19 @@ def test_new_version_ne():
+     )
+ 
+ 
+-def test_get_release_unsecure(mocker, caplog):
+-    @contextmanager
+-    def _release(of, context):
+-        assert of == "https://pypi.org/pypi/pip/json"
+-        if context is None:
+-            msg = "insecure"
+-            raise URLError(msg)
+-        assert context
+-        yield StringIO(json.dumps({"releases": {"20.1": [{"upload_time": "2020-12-22T12:12:12"}]}}))
+-
+-    url_o = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", side_effect=_release)
++def test_get_release_does_not_retry_with_unverified_tls(mocker, caplog):
++    exc = URLError("certificate verification failed")
++    url_o = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", side_effect=exc)
+ 
+     result = release_date_for_wheel_path(Path("pip-20.1.whl"))
+ 
+-    assert result == datetime(year=2020, month=12, day=22, hour=12, minute=12, second=12, tzinfo=timezone.utc)
+-    assert url_o.call_count == 2
+-    assert "insecure" in caplog.text
+-    assert " failed " in caplog.text
++    assert result is None
++    url_o.assert_called_once_with("https://pypi.org/pypi/pip/json", timeout=10)
++    assert repr(exc) in caplog.text
+ 
+ 
+ def test_get_release_fails(mocker, caplog):
+-    exc = RuntimeError("oh no")
++    exc = OSError("oh no")
+     url_o = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", side_effect=exc)
+ 
+     result = release_date_for_wheel_path(Path("pip-20.1.whl"))
+@@ -579,7 +570,7 @@ def test_download_stop_with_embed(tmp_path, mocker, time_freeze):
+     do_update("pip", "3.9", str(wheel.path), str(app_data_outer), [], True)
+ 
+     assert download_wheel.call_count == 3
+-    assert url_o.call_count == 2
++    url_o.assert_called_once_with("https://pypi.org/pypi/pip/json", timeout=10)
+ 
+     assert read_dict.call_count == 1
+     assert write.call_count == 1
+@@ -602,7 +593,7 @@ def test_download_manual_stop_after_one_download(tmp_path, mocker, time_freeze):
+     do_update("pip", "3.9", str(wheel.path), str(app_data_outer), [], False)
+ 
+     assert download_wheel.call_count == 1
+-    assert url_o.call_count == 2
++    url_o.assert_called_once_with("https://pypi.org/pypi/pip/json", timeout=10)
+     assert read_dict.call_count == 1
+     assert write.call_count == 1
+ 
+@@ -625,7 +616,7 @@ def test_download_manual_ignores_pre_release(tmp_path, mocker, time_freeze):
+     do_update("pip", "3.9", str(wheel.path), str(app_data_outer), [], False)
+ 
+     assert download_wheel.call_count == 1
+-    assert url_o.call_count == 2
++    url_o.assert_called_once_with("https://pypi.org/pypi/pip/json", timeout=10)
+     assert read_dict.call_count == 1
+     assert write.call_count == 1
+     wrote_json = write.call_args[0][0]
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch b/meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch
new file mode 100644
index 0000000000..574fef4e6c
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/seed-require-wheel-digests.patch
@@ -0,0 +1,205 @@
+From cc938e1d34a5b305a86d9cebd7351b48fc0447e2 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Tue, 22 Sep 2026 17:10:31 -0700
+Subject: [PATCH] 🐛 fix(seed): fail closed when PyPI digest is unknown (#3302)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-102930
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/91460add8f53f4654c4aae3898e739c03fb69946]
+
+Backport Changes:
+- Build on the fail-closed check in the preceding patch. Refresh the
+  per-distribution metadata cache between bounded digest retries.
+- Use the 20.25.3 load_embed_wheel interface for the bundled fallback.
+  Keep refusal for pinned versions and a digest mismatch.
+- Adapt verification failure, unavailable metadata and cache refresh
+  tests to the older fixtures. Omit the upstream release note.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ src/virtualenv/seed/wheels/acquire.py         | 28 +++++++----
+ src/virtualenv/seed/wheels/periodic_update.py | 11 ++++
+ tests/unit/seed/wheels/test_acquire.py        | 16 +++---
+ .../unit/seed/wheels/test_periodic_update.py  | 50 +++++++++++++++++++
+ 4 files changed, 88 insertions(+), 17 deletions(-)
+
+diff --git a/src/virtualenv/seed/wheels/acquire.py b/src/virtualenv/seed/wheels/acquire.py
+index a4cd0b9792e92acf1263e41c3cd34fa8de478034..f5235c44bd44a113da28e410af70036ebfb5522d 100644
+--- a/src/virtualenv/seed/wheels/acquire.py
++++ b/src/virtualenv/seed/wheels/acquire.py
+@@ -8,8 +8,8 @@ from operator import eq, lt
+ from pathlib import Path
+ from subprocess import PIPE, CalledProcessError, Popen
+ 
+-from .bundle import from_bundle
+-from .periodic_update import add_wheel_to_update_log, verify_wheel_digest
++from .bundle import from_bundle, load_embed_wheel
++from .periodic_update import UnverifiedWheelError, add_wheel_to_update_log, verify_wheel_digest
+ from .util import Version, Wheel, discover_wheels
+ 
+ 
+@@ -38,15 +38,21 @@ def get_wheel(  # noqa: PLR0913
+ 
+     if download and wheel is None and version != Version.embed:
+         # 2. download from the internet
+-        wheel = download_wheel(
+-            distribution=distribution,
+-            version_spec=Version.as_version_spec(version),
+-            for_py_version=for_py_version,
+-            search_dirs=search_dirs,
+-            app_data=app_data,
+-            to_folder=app_data.house,
+-            env=env,
+-        )
++        try:
++            wheel = download_wheel(
++                distribution=distribution,
++                version_spec=Version.as_version_spec(version),
++                for_py_version=for_py_version,
++                search_dirs=search_dirs,
++                app_data=app_data,
++                to_folder=app_data.house,
++                env=env,
++            )
++        except UnverifiedWheelError as exception:
++            if version != Version.bundle:
++                raise
++            logging.warning("%s, seeding the bundled %s instead", exception, distribution)
++            return load_embed_wheel(app_data, distribution, for_py_version, None)
+         if wheel is not None and app_data.can_update:
+             add_wheel_to_update_log(wheel, for_py_version, app_data)
+ 
+diff --git a/src/virtualenv/seed/wheels/periodic_update.py b/src/virtualenv/seed/wheels/periodic_update.py
+index 14241ac469f9824911c4722476ead07e68660291..36e1b2b155f2aec85b658d039d1ee29ae7046357 100644
+--- a/src/virtualenv/seed/wheels/periodic_update.py
++++ b/src/virtualenv/seed/wheels/periodic_update.py
+@@ -14,6 +14,7 @@ from shutil import copy2
+ from subprocess import DEVNULL, Popen
+ from textwrap import dedent
+ from threading import Thread
++from time import sleep
+ from urllib.request import urlopen
+ 
+ from virtualenv.app_data import AppDataDiskFolder
+@@ -328,6 +329,9 @@ def release_date_for_wheel_path(dest):
+     return None
+ 
+ 
++_DIGEST_RETRY_DELAYS = (1.0, 2.0, 4.0)
++
++
+ class UnverifiedWheelError(RuntimeError):
+     """PyPI did not supply the digest for a downloaded wheel."""
+ 
+@@ -335,6 +339,13 @@ class UnverifiedWheelError(RuntimeError):
+ def verify_wheel_digest(wheel):
+     """Require an authenticated PyPI SHA-256 for the exact wheel filename."""
+     expected = _pypi_sha256_for_wheel(wheel)
++    for delay in _DIGEST_RETRY_DELAYS:
++        if expected is not None:
++            break
++        logging.warning("could not obtain the sha256 of %s from PyPI, retrying in %s seconds", wheel.name, delay)
++        _PYPI_CACHE.pop(wheel.distribution, None)
++        sleep(delay)
++        expected = _pypi_sha256_for_wheel(wheel)
+     if expected is None:
+         msg = f"refusing downloaded wheel {wheel.name}: could not obtain its sha256 from PyPI to verify it"
+         raise UnverifiedWheelError(msg)
+diff --git a/tests/unit/seed/wheels/test_acquire.py b/tests/unit/seed/wheels/test_acquire.py
+index 56e33a1675c0cde9e57b6217a0a0f6257f76dc3a..abb84fb5a07c58120c3bbdd80170f197fb6c691c 100644
+--- a/tests/unit/seed/wheels/test_acquire.py
++++ b/tests/unit/seed/wheels/test_acquire.py
+@@ -13,7 +13,7 @@ import pytest
+ from virtualenv.app_data import AppDataDiskFolder
+ from virtualenv.seed.wheels.acquire import download_wheel, get_wheel, pip_wheel_env_run
+ from virtualenv.seed.wheels.embed import get_embed_wheel
+-from virtualenv.seed.wheels.periodic_update import dump_datetime
++from virtualenv.seed.wheels.periodic_update import UnverifiedWheelError, dump_datetime
+ from virtualenv.seed.wheels.util import Wheel
+ 
+ if TYPE_CHECKING:
+@@ -60,12 +60,16 @@ def test_download_wheel_bad_output(mocker, for_py_version, session_app_data, tmp
+     assert verify.call_args.args[0].path == result.path
+ 
+ 
+-def test_download_wheel_rejects_failed_verification(mocker, for_py_version, session_app_data, tmp_path, pip_download):
+-    verify = mocker.patch(
+-        "virtualenv.seed.wheels.acquire.verify_wheel_digest", side_effect=RuntimeError("digest mismatch")
+-    )
++@pytest.mark.parametrize(
++    ("error", "message"),
++    [(RuntimeError, "digest mismatch"), (UnverifiedWheelError, "digest unavailable")],
++)
++def test_download_wheel_rejects_failed_verification(
++    mocker, for_py_version, session_app_data, tmp_path, pip_download, error, message
++):
++    verify = mocker.patch("virtualenv.seed.wheels.acquire.verify_wheel_digest", side_effect=error(message))
+ 
+-    with pytest.raises(RuntimeError, match="digest mismatch"):
++    with pytest.raises(error, match=message):
+         download_wheel("pip", f"=={pip_download.version}", for_py_version, [], session_app_data, tmp_path, {})
+ 
+     verify.assert_called_once()
+diff --git a/tests/unit/seed/wheels/test_periodic_update.py b/tests/unit/seed/wheels/test_periodic_update.py
+index 318364e45aeb869969ee55d11ae61ba1cb559291..5788dbe47697aecc6f4ed8e68d1427cc0499d4da 100644
+--- a/tests/unit/seed/wheels/test_periodic_update.py
++++ b/tests/unit/seed/wheels/test_periodic_update.py
+@@ -572,6 +572,56 @@ def test_verify_wheel_digest_mismatch(mocker, digest_wheel):
+     request.assert_called_once()
+ 
+ 
++@pytest.mark.parametrize(
++    ("filename", "digests", "version"),
++    [
++        pytest.param("pip-20.1-py2-none-any.whl", {"sha256": "0" * 64}, "20.1", id="filename-unlisted"),
++        pytest.param("pip-20.1-py3-none-any.whl", {}, "20.1", id="sha256-unlisted"),
++        pytest.param("pip-20.1-py3-none-any.whl", {"sha256": "0" * 64}, "19.0", id="version-unlisted"),
++    ],
++)
++def test_verify_wheel_digest_rejects_missing_metadata(mocker, digest_wheel, filename, digests, version):
++    request = mocker.patch(
++        "virtualenv.seed.wheels.periodic_update.urlopen",
++        side_effect=[_digest_response(filename, digests, version) for _ in range(4)],
++    )
++    sleep = mocker.patch("virtualenv.seed.wheels.periodic_update.sleep")
++
++    with pytest.raises(UnverifiedWheelError, match="could not obtain its sha256"):
++        verify_wheel_digest(digest_wheel)
++
++    assert request.call_count == 4
++    assert sleep.call_count == 3
++
++
++def test_verify_wheel_digest_rejects_unavailable_pypi(mocker, digest_wheel):
++    request = mocker.patch("virtualenv.seed.wheels.periodic_update.urlopen", side_effect=URLError("offline"))
++    sleep = mocker.patch("virtualenv.seed.wheels.periodic_update.sleep")
++
++    with pytest.raises(UnverifiedWheelError, match="could not obtain its sha256"):
++        verify_wheel_digest(digest_wheel)
++
++    assert request.call_count == 4
++    assert sleep.call_count == 3
++
++
++def test_verify_wheel_digest_refreshes_cached_metadata(mocker, digest_wheel):
++    expected = hashlib.sha256(digest_wheel.path.read_bytes()).hexdigest()
++    request = mocker.patch(
++        "virtualenv.seed.wheels.periodic_update.urlopen",
++        side_effect=[
++            _digest_response(digest_wheel.name, {}),
++            _digest_response(digest_wheel.name, {"sha256": expected}),
++        ],
++    )
++    sleep = mocker.patch("virtualenv.seed.wheels.periodic_update.sleep")
++
++    verify_wheel_digest(digest_wheel)
++
++    assert request.call_count == 2
++    sleep.assert_called_once()
++
++
+ def mock_download(mocker, pip_version_remote):
+     def download():
+         index = 0
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch b/meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch
new file mode 100644
index 0000000000..3e3fd2ded0
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-virtualenv/seed-verify-wheels-before-caching.patch
@@ -0,0 +1,359 @@
+From 120b026f6d7d362b52449f73896c33dd0c73950e Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Sat, 17 Oct 2026 03:30:06 -0700
+Subject: [PATCH] 🐛 fix(seed): verify wheels before caching (#3430)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-113714 CVE-2026-113717
+Upstream-Status: Backport [https://github.com/pypa/virtualenv/commit/7babec66e043e1cc8bc66869a063653898719d96]
+
+Backport Changes:
+- Adapt private download staging, archive identity and compatibility
+  checks, and cache promotion to the 20.25.3 Wheel interfaces. Declare
+  packaging for the version, requirement and wheel filename checks.
+- Route pip seeding through wheel acquisition and install offline from
+  a private directory of the selected wheels. Preserve the existing
+  POSIX launcher repair and the older command and environment APIs.
+- Adapt download selection and pip seeder tests to the older fixtures.
+  Omit the upstream release note and standalone tests for unavailable
+  wheels, freeze output, wrong versions and unsupported Python versions.
+
+Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
+---
+ pyproject.toml                           |  1 +
+ src/virtualenv/seed/embed/pip_invoke.py  | 58 +++++++++------
+ src/virtualenv/seed/wheels/acquire.py    | 90 ++++++++++++++----------
+ tests/unit/seed/embed/test_pip_invoke.py | 27 +++----
+ tests/unit/seed/wheels/test_acquire.py   | 19 +++--
+ 5 files changed, 114 insertions(+), 81 deletions(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 0aaa3db7ecf66447c1e7588bf367b3bd2f6d8a32..f28345c7092720680b9b6c7f4ac95f6d45722ba4 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -45,6 +45,7 @@ dependencies = [
+   "distlib<1,>=0.3.7",
+   "filelock<4,>=3.12.2",
+   'importlib-metadata>=6.6; python_version < "3.8"',
++  "packaging>=23.1",
+   "platformdirs<5,>=3.9.1",
+ ]
+ optional-dependencies.docs = [
+diff --git a/src/virtualenv/seed/embed/pip_invoke.py b/src/virtualenv/seed/embed/pip_invoke.py
+index 95b2af56be1642d776517d538d992b0cbddfdd12..1891886f2544146a617aa311b499d6a943c78f9c 100644
+--- a/src/virtualenv/seed/embed/pip_invoke.py
++++ b/src/virtualenv/seed/embed/pip_invoke.py
+@@ -9,8 +9,10 @@ from base64 import urlsafe_b64encode
+ from contextlib import contextmanager
+ from importlib.metadata import distributions
+ from pathlib import Path
++from shutil import copyfile
+ from stat import S_IMODE
+ from subprocess import Popen
++from tempfile import TemporaryDirectory
+ 
+ from virtualenv.discovery.cached_py_info import LogCmd
+ from virtualenv.seed.embed.base_embed import BaseEmbed
+@@ -80,29 +82,39 @@ class PipInvoke(BaseEmbed):
+ 
+     @contextmanager
+     def get_pip_install_cmd(self, exe, for_py_version):
+-        cmd = [str(exe), "-m", "pip", "-q", "install", "--only-binary", ":all:", "--disable-pip-version-check"]
+-        if not self.download:
+-            cmd.append("--no-index")
+-        folders = set()
+-        for dist, version in self.distribution_to_versions().items():
+-            wheel = get_wheel(
+-                distribution=dist,
+-                version=version,
+-                for_py_version=for_py_version,
+-                search_dirs=self.extra_search_dir,
+-                download=False,
+-                app_data=self.app_data,
+-                do_periodic_update=self.periodic_update,
+-                env=self.env,
+-            )
+-            if wheel is None:
+-                msg = f"could not get wheel for distribution {dist}"
+-                raise RuntimeError(msg)
+-            folders.add(str(wheel.path.parent))
+-            cmd.append(Version.as_pip_req(dist, wheel.version))
+-        for folder in sorted(folders):
+-            cmd.extend(["--find-links", str(folder)])
+-        yield cmd
++        cmd = [
++            str(exe),
++            "-m",
++            "pip",
++            "-q",
++            "install",
++            "--no-index",
++            "--only-binary",
++            ":all:",
++            "--disable-pip-version-check",
++            "--ignore-installed",
++        ]
++        # Only wheel files selected by get_wheel may participate in the offline install.
++        with TemporaryDirectory(prefix="virtualenv-seed-") as folder:
++            cmd.extend(["--find-links", folder])
++            for dist, version in self.distribution_to_versions().items():
++                wheel = get_wheel(
++                    distribution=dist,
++                    version=version,
++                    for_py_version=for_py_version,
++                    search_dirs=self.extra_search_dir,
++                    download=self.download,
++                    app_data=self.app_data,
++                    do_periodic_update=self.periodic_update,
++                    env=self.env,
++                )
++                if wheel is None:
++                    msg = f"could not get wheel for distribution {dist}"
++                    raise RuntimeError(msg)
++                staged_wheel = Path(folder) / wheel.name
++                copyfile(wheel.path, staged_wheel)
++                cmd.append(Version.as_pip_req(dist, wheel.version))
++            yield cmd
+ 
+ 
+ __all__ = [
+diff --git a/src/virtualenv/seed/wheels/acquire.py b/src/virtualenv/seed/wheels/acquire.py
+index f5235c44bd44a113da28e410af70036ebfb5522d..15cba30c01dd9753f6f8089dbe0c2a978fbe672d 100644
+--- a/src/virtualenv/seed/wheels/acquire.py
++++ b/src/virtualenv/seed/wheels/acquire.py
+@@ -7,6 +7,10 @@ import sys
+ from operator import eq, lt
+ from pathlib import Path
+ from subprocess import PIPE, CalledProcessError, Popen
++from tempfile import TemporaryDirectory
++
++from packaging.specifiers import Specifier
++from packaging.utils import canonicalize_name
+ 
+ from .bundle import from_bundle, load_embed_wheel
+ from .periodic_update import UnverifiedWheelError, add_wheel_to_update_log, verify_wheel_digest
+@@ -60,50 +64,58 @@ def get_wheel(  # noqa: PLR0913
+ 
+ 
+ def download_wheel(distribution, version_spec, for_py_version, search_dirs, app_data, to_folder, env):  # noqa: PLR0913
++    """Verify a staged seed wheel before publishing it to the wheelhouse."""
+     to_download = f"{distribution}{version_spec or ''}"
+     logging.debug("download wheel %s %s to %s", to_download, for_py_version, to_folder)
+-    cmd = [
+-        sys.executable,
+-        "-m",
+-        "pip",
+-        "download",
+-        "--progress-bar",
+-        "off",
+-        "--disable-pip-version-check",
+-        "--only-binary=:all:",
+-        "--no-deps",
+-        "--python-version",
+-        for_py_version,
+-        "-d",
+-        str(to_folder),
+-        to_download,
+-    ]
+-    # pip has no interface in python - must be a new sub-process
+     verify_against_pypi = not any(custom_index_settings(env))
+     env = pip_wheel_env_run(search_dirs, app_data, env)
+-    process = Popen(cmd, env=env, stdout=PIPE, stderr=PIPE, universal_newlines=True, encoding="utf-8")  # noqa: S603
+-    out, err = process.communicate()
+-    if process.returncode != 0:
+-        kwargs = {"output": out, "stderr": err}
+-        raise CalledProcessError(process.returncode, cmd, **kwargs)
+-    result = _find_downloaded_wheel(distribution, version_spec, for_py_version, to_folder, out)
+-    if result is None:
+-        msg = f"could not find downloaded wheel for {to_download}"
++    to_folder.mkdir(parents=True, exist_ok=True)
++    with TemporaryDirectory(dir=str(to_folder), prefix="download-") as staging:
++        cmd = [
++            sys.executable,
++            "-m",
++            "pip",
++            "download",
++            "--progress-bar",
++            "off",
++            "--disable-pip-version-check",
++            "--only-binary=:all:",
++            "--no-deps",
++            "--python-version",
++            for_py_version,
++            "-d",
++            staging,
++            to_download,
++        ]
++        process = Popen(cmd, env=env, stdout=PIPE, stderr=PIPE, universal_newlines=True, encoding="utf-8")  # noqa: S603
++        out, err = process.communicate()
++        if process.returncode != 0:
++            raise CalledProcessError(process.returncode, cmd, output=out, stderr=err)
++        wheel = _downloaded_wheel(Path(staging), distribution, version_spec)
++        if verify_against_pypi:
++            verify_wheel_digest(wheel)
++        if not wheel.support_py(for_py_version):
++            msg = f"downloaded wheel {wheel.name} does not support Python {for_py_version}"
++            raise RuntimeError(msg)
++        destination = to_folder / wheel.name
++        wheel.path.replace(destination)
++        return Wheel(destination)
++
++
++def _downloaded_wheel(folder, distribution, version_spec):
++    files = list(folder.iterdir())
++    if len(files) != 1 or files[0].is_symlink() or not files[0].is_file():
++        msg = f"could not find downloaded wheel for {distribution}: expected one archive"
++        raise RuntimeError(msg)
++    wheel = Wheel.from_path(files[0])
++    if (
++        wheel is None
++        or canonicalize_name(wheel.distribution) != canonicalize_name(distribution)
++        or (version_spec and not Specifier(version_spec).contains(wheel.version))
++    ):
++        msg = f"unexpected downloaded wheel {files[0].name} for {distribution}{version_spec or ''}"
+         raise RuntimeError(msg)
+-    if verify_against_pypi:
+-        verify_wheel_digest(result)
+-    logging.debug("downloaded wheel %s", result.name)
+-    return result
+-
+-
+-def _find_downloaded_wheel(distribution, version_spec, for_py_version, to_folder, out):
+-    for line in out.splitlines():
+-        stripped_line = line.lstrip()
+-        for marker in ("Saved ", "File was already downloaded "):
+-            if stripped_line.startswith(marker):
+-                return Wheel(Path(stripped_line[len(marker) :]).absolute())
+-    # if for some reason the output does not match fallback to the latest version with that spec
+-    return find_compatible_in_house(distribution, version_spec, for_py_version, to_folder)
++    return wheel
+ 
+ 
+ def find_compatible_in_house(distribution, version_spec, for_py_version, in_folder):
+diff --git a/tests/unit/seed/embed/test_pip_invoke.py b/tests/unit/seed/embed/test_pip_invoke.py
+index 0c7e6b665727a6544a10f8d9693090203f5c244b..8c1a16e1277151a3d7ea98b4a47a6fa36501a7f0 100644
+--- a/tests/unit/seed/embed/test_pip_invoke.py
++++ b/tests/unit/seed/embed/test_pip_invoke.py
+@@ -1,7 +1,7 @@
+ from __future__ import annotations
+ 
+-import itertools
+ import sys
++from pathlib import Path
+ from shutil import copy2
+ 
+ import pytest
+@@ -30,21 +30,23 @@ def test_base_bootstrap_via_pip_invoke(tmp_path, coverage_env, mocker, current_f
+     mocker.patch("virtualenv.seed.wheels.bundle.load_embed_wheel", side_effect=_load_embed_wheel)
+ 
+     def _execute(cmd, env):
+-        expected = set()
++        expected = {}
+         for distribution, with_version in versions.items():
+             if distribution == no:
+                 continue
+             if with_version == "embed" or old[distribution] == new[distribution]:
+-                expected.add(BUNDLE_FOLDER)
++                expected[old[distribution]] = BUNDLE_FOLDER
+             else:
+-                expected.add(extra_search_dir)
+-        expected_list = list(
+-            itertools.chain.from_iterable(["--find-links", str(e)] for e in sorted(expected, key=str)),
+-        )
+-        found = cmd[-len(expected_list) :] if expected_list else []
+-        assert "--no-index" not in cmd
+-        cmd.append("--no-index")
+-        assert found == expected_list
++                expected[new[distribution]] = extra_search_dir
++        assert "--no-index" in cmd
++        assert cmd.count("--find-links") == 1
++        staging = Path(cmd[cmd.index("--find-links") + 1])
++        wheels = list(staging.iterdir())
++        pins = {f"{filename.split('-')[0]}=={filename.split('-')[1]}" for filename in expected}
++        assert {value for value in cmd if "==" in value} == pins
++        assert {wheel.name for wheel in wheels} == set(expected)
++        for wheel in wheels:
++            assert wheel.read_bytes() == (expected[wheel.name] / wheel.name).read_bytes()
+         return original(cmd, env)
+ 
+     original = PipInvoke._execute  # noqa: SLF001
+@@ -55,7 +57,8 @@ def test_base_bootstrap_via_pip_invoke(tmp_path, coverage_env, mocker, current_f
+         "--seeder",
+         "pip",
+         str(tmp_path / "env"),
+-        "--download",
++        "--no-download",
++        "--no-periodic-update",
+         "--creator",
+         current_fastest,
+         "--extra-search-dir",
+diff --git a/tests/unit/seed/wheels/test_acquire.py b/tests/unit/seed/wheels/test_acquire.py
+index abb84fb5a07c58120c3bbdd80170f197fb6c691c..220135896efab43d408a7f6dadbc29ad0429bf2b 100644
+--- a/tests/unit/seed/wheels/test_acquire.py
++++ b/tests/unit/seed/wheels/test_acquire.py
+@@ -40,8 +40,8 @@ def pip_download(mocker, for_py_version):
+     process.communicate.return_value = "", ""
+ 
+     def run(cmd, **kwargs):  # noqa: ARG001
+-        destination = Path(cmd[cmd.index("-d") + 1])
+-        copyfile(wheel.path, destination / wheel.name)
++        staging = Path(cmd[cmd.index("-d") + 1])
++        copyfile(wheel.path, staging / wheel.name)
+         return process
+ 
+     mocker.patch("virtualenv.seed.wheels.acquire.Popen", side_effect=run)
+@@ -57,7 +57,9 @@ def test_download_wheel_bad_output(mocker, for_py_version, session_app_data, tmp
+     assert result.path.read_bytes() == pip_download.path.read_bytes()
+     assert list(tmp_path.iterdir()) == [result.path]
+     verify.assert_called_once()
+-    assert verify.call_args.args[0].path == result.path
++    staged = verify.call_args.args[0].path
++    assert staged.name == pip_download.name
++    assert staged.parent.parent == tmp_path
+ 
+ 
+ @pytest.mark.parametrize(
+@@ -74,6 +76,7 @@ def test_download_wheel_rejects_failed_verification(
+ 
+     verify.assert_called_once()
+     assert verify.call_args.args[0].name == pip_download.name
++    assert list(tmp_path.iterdir()) == []
+ 
+ 
+ @pytest.mark.parametrize("env_var", ["PIP_INDEX_URL", "PIP_EXTRA_INDEX_URL", "PIP_INDEX"])
+@@ -90,19 +93,21 @@ def test_download_wheel_skips_digest_check_for_custom_index(
+     verify.assert_not_called()
+ 
+ 
+-def test_download_fails(mocker, for_py_version, session_app_data):
++def test_download_fails(mocker, for_py_version, session_app_data, tmp_path):
+     p_open = mocker.MagicMock()
+     mocker.patch("virtualenv.seed.wheels.acquire.Popen", return_value=p_open)
+     p_open.communicate.return_value = "out", "err"
+     p_open.returncode = 1
+ 
+-    as_path = mocker.MagicMock()
+     with pytest.raises(CalledProcessError) as context:
+-        download_wheel("pip", "==1", for_py_version, [], session_app_data, as_path, os.environ)
++        download_wheel("pip", "==1", for_py_version, [], session_app_data, tmp_path, {})
+     exc = context.value
+     assert exc.output == "out"
+     assert exc.stderr == "err"
+     assert exc.returncode == 1
++    staging = Path(exc.cmd[-2])
++    assert staging.parent == tmp_path
++    assert not staging.exists()
+     assert [
+         sys.executable,
+         "-m",
+@@ -116,7 +121,7 @@ def test_download_fails(mocker, for_py_version, session_app_data):
+         "--python-version",
+         for_py_version,
+         "-d",
+-        str(as_path),
++        str(staging),
+         "pip==1",
+     ] == exc.cmd
+ 
diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
index b39b923298..907ba782f3 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_20.25.3.bb
@@ -27,6 +27,12 @@ SRC_URI += "file://CVE-2026-22702.patch \
             file://seed-record-exclusive-write.patch \
             file://CVE-2026-102938.patch \
             file://CVE-2026-113713.patch \
+            file://seed-pypi-verified-https.patch \
+            file://CVE-2026-102930.patch \
+            file://seed-require-wheel-digests.patch \
+            file://seed-verify-wheels-before-caching.patch \
+            file://seed-isolate-pip-install.patch \
+            file://seed-isolate-wheel-cache.patch \
 "
 SRC_URI[sha256sum] = "7bb554bbdfeaacc3349fa614ea5bff6ac300fc7c335e9facf3a3bcfc703f45be"
 
@@ -40,5 +46,6 @@ DEPENDS += "\
 RDEPENDS:${PN} += " \
     python3-distlib \
     python3-filelock \
+    python3-packaging \
     python3-platformdirs \
 "
-- 
2.35.6

