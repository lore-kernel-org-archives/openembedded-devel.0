Received: from aer-iport-7.cisco.com (aer-iport-7.cisco.com [173.38.203.69])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3798.1796794400618754130
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:33:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=dp70Zuc+;
 spf=pass (domain: cisco.com, ip: 173.38.203.69, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=14435; q=dns/txt;
  s=iport01; t=1796794400; x=1798004000;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PK0X7qoVM2KRRqkCHQv9bwmMENVcIhR+ZiGUtl705cs=;
  b=dp70Zuc+LvjbZ4MYpMWcb2dtAAN4ynugU8uP0EoK6a2V5VN7qcE7OrX8
   S3YlYsn24gL4qkykrLHOYWVS2/4J/xbflAWARobCMjESS1y/09LCfnlff
   ewFBuo3UvPHveh1jZYlN1Ck51OXN708z7xyeVY6cVprFHFM+UBdcrWiV+
   U2/b6NI/r/+gCER/eW+SJI9GDw0XocJwpakXNXfvgaAMUp8zeDr47zpob
   rrhEgTtSlMncsX9Moc8VWxaszQGUJagszw552jmvxPICtXN6J/dMJmK4S
   2sm67eznhKuvBb6JRgudAQGkrM/IKi1k1vl0e/nTpAsEfIgyIt25HTmmp
   Q==;
X-CSE-ConnectionGUID: Lunb0LMlSOyYqJr8zXsG4A==
X-CSE-MsgGUID: 5qsvYRxDQdOM3wGECSUBFg==
X-IPAS-Result: =?us-ascii?q?A0BJAgDe5hhr/89K/pBQAQEIHgEBCxIMggULgld1YENJA?=
 =?us-ascii?q?5ZKi2mFaoxZgX4PAQEBD0QNBAEBhD9GjiYCJjQJDgECBAMCAwEBAQEBAQEBA?=
 =?us-ascii?q?QEBAQoBAQUBAQECAQcFgQ4Thk8NkBIBAgEqCwEYAS0sAwECTwsjGAkegmQBg?=
 =?us-ascii?q?joDNwMRBrtCgXkzgQGDKQExBYEe2EwNgloBCxQBgTiFQoMAhSddGAGEficbG?=
 =?us-ascii?q?4FygRWDaoEFgRpCAgKBMQEFhksiBIINFYEMgVSBAgeCF4MTA4ZYAoFIigNIg?=
 =?us-ascii?q?R4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBKyZdA?=
 =?us-ascii?q?SGBBoF2AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcLG?=
 =?us-ascii?q?gVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxMYDUgRL?=
 =?us-ascii?q?DcVGQQ+bgeVLIJTRgYBAQ5SGgkKASUBBRU7BCsSXBAvDwILAhySdAmFVopHg?=
 =?us-ascii?q?iGBNZ5rcQoog3uMJY8/hXwaM4VbpRgLmH2OC4QLkVsfAk2Ea4FoPIFZcBU7g?=
 =?us-ascii?q?mcJShkPVwGNVgsLg2CFZMh3JzICAQgDLwEBBwIHDgMLgWiQACyBVAEB?=
IronPort-Data: A9a23:RZB2pa+rxcfr0pL/sBQbDrUD13+TJUtcMsCJ2f8bNWPcYEJGY0x3x
 2ZMWzuEM6qJZGD8e4t3YY3l8kMEsJSBxtFrQAZk+y1EQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpFs/vrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2kSIIsSosJSBVpp5
 M0BCipdfCCYqL6flefTpulE3qzPLeHiMZlavjRryivUSK54B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YPHWjOX9PYH46tOuri332cixRgFmUvqEwpWPUyWSd1ZCzboOOKoLUFK25mG7Fv
 3nYzl7pLigWE/nE1hWo2UmRrMHAyHaTtIU6UefQGuRRqFqLy2oeDRcbWVe2rby1h1CzX/pbK
 lcI4WwptaU0+UmhQ9XxUhH+p2SL1iPwQPJZHvd/7ESGzbDZpl7HQGMFVTVGLtchsafaWAAX6
 7NApPuxbRQHjVFfYSv1Gmu8xd9qBRUoEA==
IronPort-HdrOrdr: A9a23:3qZlaaxI96BpKQT1JzuaKrPwGr1zdoMgy1knxilNoNJuHfBw8P
 re+cjzuiWUtN98YhwdcLO7Scu9qA3nlaKdiLN5VdzJYOCMggWVxe9ZgbcKuweQeBHWx6p6yb
 pqdbR4BZnbCFh3itu/3SyDeuxQpOVuNMuT9IHjJ7AHd3AMV51d
X-Talos-CUID: 9a23:W1NE328YEQFG+UvMT4mVv2oJHMp9VljZ91DBElaaEzZ7eKa6FXbFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3AIeUxaw8rzbXcPWG8TURBXKCQf5px+LqfMlAhqJk?=
 =?us-ascii?q?hnpKbGgFbAAq3ojviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="66138669"
Received: from aer-l-core-06.cisco.com ([144.254.74.207])
  by aer-iport-7.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 09 Dec 2026 05:33:17 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-06.cisco.com (Postfix) with ESMTPS id 8051D1800049E;
	Wed,  9 Dec 2026 05:33:16 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id 27645CC1611; Tue,  8 Dec 2026 21:33:15 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-devel@lists.openembedded.org
Cc: Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [oe][meta-python][scarthgap][PATCH] python3-filelock: fix CVE-2026-112909
Date: Tue,  8 Dec 2026 21:33:10 -0800
Message-Id: <20261209053310.2618891-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-06.cisco.com
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 05:33:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134245
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the Unix file-integrity fix from upstream filelock 4.2.1 [1]
for CVE-2026-112909 [2].

UnixFileLock must not truncate or chmod a regular file another user
renames or hard-links onto the lock path. Identify newly created files
with O_CREAT | O_EXCL and apply the requested mode only to those files.

Adapt the fix to 3.13.4's inline acquisition path without importing
newer lock backends or automatic fallback helpers. Include regressions
for content and mode preservation, creation permissions under
contention, and descriptor cleanup after setup failures. Verify that
failed contenders preserve the holder's contents and mode without
calling fchmod().
Clear this attempt's recorded descriptor before closing it if
the handoff fails, matching upstream 4.2.1 acquisition cleanup.

[1] https://github.com/tox-dev/filelock/commit/e1e825b1992f69fb6b346dc395d5ae4893536c0a
[2] https://github.com/tox-dev/filelock/security/advisories/GHSA-69hj-f68j-2879

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
 .../python3-filelock/CVE-2026-112909.patch    | 272 ++++++++++++++++++
 .../python/python3-filelock_3.13.4.bb         |   1 +
 2 files changed, 273 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-filelock/CVE-2026-112909.patch

diff --git a/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-112909.patch b/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-112909.patch
new file mode 100644
index 0000000000..84b9422b53
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-112909.patch
@@ -0,0 +1,272 @@
+From e1e825b1992f69fb6b346dc395d5ae4893536c0a Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Bern=C3=A1t=20G=C3=A1bor?= <gaborjbernat@gmail.com>
+Date: Sat, 17 Oct 2026 03:47:58 -0700
+Subject: [PATCH] =?UTF-8?q?=F0=9F=90=9B=20fix(open):=20keep=20lock=20files?=
+ =?UTF-8?q?=20intact,=20honor=20deadlines=20and=20mode=20(#835)?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+CVE: CVE-2026-112909
+Upstream-Status: Backport [https://github.com/tox-dev/filelock/commit/e1e825b1992f69fb6b346dc395d5ae4893536c0a]
+
+Backport Changes:
+- Apply the _open_lock_file() and _finalize_locked_fd() changes in
+  UnixFileLock._acquire() in 3.13.4; descriptor helpers are absent.
+  Remove O_TRUNC, detect creation with O_EXCL and chmod new files only.
+- Use 3.13.4's mode value for new files instead of the newer
+  _apply_explicit_mode() helper and -1 default-mode sentinel. Close
+  unretained descriptors with a local flag, including setup failures.
+- Clear this attempt's recorded descriptor before closing it on
+  failed handoff, following upstream _acquire_native() cleanup [1].
+  Check descriptor identity to preserve another thread's hold in
+  3.13.4's shared context.
+- Omit O_NONBLOCK and the BlockingIOError retry for Linux file leases,
+  along with the deadline tests and the mocked reopen test.
+  Retain 3.13.4's existing timeout behavior for this backport.
+- Port existing-file, failed-contender, creator-mode and fchmod-failure
+  regressions to tests/test_filelock.py without newer capability marks.
+  Add the held-lock fixture locally and use 0o644 for the default mode.
+  Also cover hard links, fchmod ENOSYS and descriptor cleanup when
+  another thread records a shared hold. Add a deterministic
+  handoff-failure check that verifies recorded state and closure.
+  Omit the fstat() failure case because the 3.13.4 Unix acquisition
+  path does not call fstat().
+- Omit _api.py, _descriptor.py, _read_write.py, _soft.py, _strict.py,
+  _util.py and _windows.py changes for other locks, deadlines, Windows
+  handling and newer automatic fallback paths absent from this backend.
+- Omit pyproject.toml and tasks/capabilities.py changes for those paths,
+  plus their tests/conftest.py, tests/process_helpers.py,
+  tests/test_read_write.py, tests/test_soft_stale.py,
+  tests/test_unix_fallback.py and tests/test_util.py integration. Retain
+  only the tests/test_filelock.py cases relevant to this Unix fix.
+- Omit docs/changelog/835.bugfix.rst, docs/concepts.rst and
+  docs/how-to.rst; the 3.13.4 source archive has no documentation tree.
+
+[1] https://github.com/tox-dev/filelock/blob/4.2.1/src/filelock/_unix.py#L89-L104
+
+Co-authored-by: pre-commit-ci[bot] <66853113+pre-commit-ci[bot]@users.noreply.github.com>
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ src/filelock/_unix.py  |  46 +++++++++++------
+ tests/test_filelock.py | 132 ++++++++++++++++++++++++++++++++++++++++++++++++-
+ 2 files changed, 161 insertions(+), 17 deletions(-)
+
+diff --git a/src/filelock/_unix.py b/src/filelock/_unix.py
+index 28d367358b7595bdc55894433574aa3b6ade5a3b..fb6fdd309035f27858c3f00be30936f631a86f6d 100644
+--- a/src/filelock/_unix.py
++++ b/src/filelock/_unix.py
+@@ -4,7 +4,6 @@ import os
+ import sys
+ from contextlib import suppress
+ from errno import ENOSYS
+-from pathlib import Path
+ from typing import cast
+ 
+ from ._api import BaseFileLock
+@@ -36,21 +35,38 @@ else:  # pragma: win32 no cover
+ 
+         def _acquire(self) -> None:
+             ensure_directory_exists(self.lock_file)
+-            open_flags = os.O_RDWR | os.O_TRUNC | os.O_NOFOLLOW
+-            if not Path(self.lock_file).exists():
+-                open_flags |= os.O_CREAT
+-            fd = os.open(self.lock_file, open_flags, self._context.mode)
+-            with suppress(PermissionError):  # This locked is not owned by this UID
+-                os.fchmod(fd, self._context.mode)
++            # A renamed or hard-linked file is indistinguishable from an existing lock file.
++            # Do not truncate it or change its mode: O_EXCL identifies files this acquire created.
++            open_flags = os.O_RDWR | os.O_NOFOLLOW
+             try:
+-                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
+-            except OSError as exception:
+-                os.close(fd)
+-                if exception.errno == ENOSYS:  # NotImplemented error
+-                    msg = "FileSystem does not appear to support flock; use SoftFileLock instead"
+-                    raise NotImplementedError(msg) from exception
+-            else:
+-                self._context.lock_file_fd = fd
++                fd = os.open(self.lock_file, open_flags | os.O_CREAT | os.O_EXCL, self._context.mode)
++                created = True
++            except FileExistsError:
++                try:
++                    fd = os.open(self.lock_file, open_flags, self._context.mode)
++                except FileNotFoundError:
++                    return  # unlinked since the create attempt; let the retry loop start over
++                created = False
++            keep_fd = False
++            try:
++                if created:
++                    # A peer may win the flock first, and only the creator may set the mode.
++                    with suppress(PermissionError):
++                        os.fchmod(fd, self._context.mode)
++                try:
++                    fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
++                except OSError as exception:
++                    if exception.errno == ENOSYS:  # NotImplemented error
++                        msg = "FileSystem does not appear to support flock; use SoftFileLock instead"
++                        raise NotImplementedError(msg) from exception
++                else:
++                    self._context.lock_file_fd = fd
++                    keep_fd = True
++            finally:
++                if not keep_fd:
++                    if self._context.lock_file_fd == fd:
++                        self._context.lock_file_fd = None
++                    os.close(fd)
+ 
+         def _release(self) -> None:
+             # Do not remove the lockfile:
+diff --git a/tests/test_filelock.py b/tests/test_filelock.py
+index 9d3bd2544f6cdd506ca622911375e536add1c2a4..238243f5be2aa156b58b796df50e4a42ed7215f2 100644
+--- a/tests/test_filelock.py
++++ b/tests/test_filelock.py
+@@ -7,12 +7,13 @@ import sys
+ import threading
+ from concurrent.futures import ThreadPoolExecutor
+ from contextlib import contextmanager
+-from errno import ENOSYS
++from errno import EIO, ENOSYS, EWOULDBLOCK
+ from inspect import getframeinfo, stack
+ from pathlib import Path, PurePath
+-from stat import S_IWGRP, S_IWOTH, S_IWUSR, filemode
++from stat import S_IMODE, S_IWGRP, S_IWOTH, S_IWUSR, filemode
+ from types import TracebackType
+ from typing import TYPE_CHECKING, Any, Callable, Iterator, Tuple, Type, Union
++from unittest import mock
+ from uuid import uuid4
+ from weakref import WeakValueDictionary
+ 
+@@ -713,3 +714,130 @@ def test_singleton_instance_tracking_is_unique_per_subclass(lock_type: type[Base
+     assert isinstance(Lock1._instances, WeakValueDictionary)  # noqa: SLF001
+     assert isinstance(Lock2._instances, WeakValueDictionary)  # noqa: SLF001
+     assert Lock1._instances is not Lock2._instances  # noqa: SLF001
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++@pytest.mark.parametrize("mode", [pytest.param(0o644, id="default-mode"), pytest.param(0o666, id="explicit-mode")])
++@pytest.mark.parametrize("entry", ["rename", "hard-link"])
++def test_winner_leaves_existing_file_as_found(tmp_path: Path, mode: int, entry: str) -> None:
++    (journal := tmp_path / "journal.log").write_text("data", encoding="utf-8")
++    journal.chmod(0o600)
++    # A regular file is indistinguishable from a lock file an earlier holder left.
++    lock_path = tmp_path / "resource.lock"
++    if entry == "rename":
++        journal.rename(lock_path)
++    else:
++        os.link(journal, lock_path)
++
++    with FileLock(lock_path, timeout=0, mode=mode):
++        assert (lock_path.read_text(encoding="utf-8"), S_IMODE(lock_path.stat().st_mode)) == ("data", 0o600)
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_creator_that_loses_the_flock_applies_mode(tmp_path: Path, mocker: MockerFixture) -> None:
++    lock_path = tmp_path / "resource.lock"
++    # A peer may win the flock first, and only the creator may set the mode.
++    mocker.patch("filelock._unix.fcntl.flock", side_effect=OSError(EWOULDBLOCK, "Resource temporarily unavailable"))
++
++    initial_umask = os.umask(0o077)
++    try:
++        with pytest.raises(Timeout):
++            FileLock(lock_path, timeout=0, mode=0o666).acquire()
++    finally:
++        os.umask(initial_umask)
++
++    assert S_IMODE(lock_path.stat().st_mode) == 0o666
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++@pytest.mark.parametrize("error_no", [EIO, ENOSYS])
++def test_post_open_fchmod_failure_closes_fd(tmp_path: Path, mocker: MockerFixture, error_no: int) -> None:
++    mocker.patch("os.fchmod", side_effect=OSError(error_no, "mode setup failed"))
++    open_spy = mocker.spy(os, "open")
++    close_spy = mocker.spy(os, "close")
++
++    with pytest.raises(OSError, match="mode setup failed"):
++        FileLock(tmp_path / "resource.lock", timeout=0, mode=0o644).acquire()
++
++    assert any(call.args and call.args[0] == open_spy.spy_return for call in close_spy.call_args_list)
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_recorded_fd_cleared_when_handoff_fails(tmp_path: Path) -> None:
++    lock = FileLock(tmp_path / "resource.lock", timeout=0)
++    context = lock._context  # noqa: SLF001
++    original_setattr = type(context).__setattr__
++    recorded_fd: list[int] = []
++
++    def interrupt_after_record(instance: object, name: str, value: object) -> None:
++        original_setattr(instance, name, value)
++        if instance is context and name == "lock_file_fd" and isinstance(value, int):
++            recorded_fd.append(value)
++            raise RuntimeError("descriptor handoff interrupted")
++
++    with mock.patch.object(type(context), "__setattr__", interrupt_after_record):
++        with pytest.raises(RuntimeError, match="descriptor handoff interrupted"):
++            lock._acquire()  # noqa: SLF001
++
++    assert len(recorded_fd) == 1
++    assert context.lock_file_fd is None
++    with pytest.raises(OSError):
++        os.fstat(recorded_fd[0])
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_contender_closes_own_fd_with_shared_context(tmp_path: Path, mocker: MockerFixture) -> None:
++    lock_path = tmp_path / "resource.lock"
++    lock = FileLock(lock_path, thread_local=False)
++    peer_fd = os.open(lock_path, os.O_RDWR | os.O_CREAT, 0o600)
++    open_spy = mocker.spy(os, "open")
++    close_spy = mocker.spy(os, "close")
++
++    def peer_wins_the_flock(fd: int, operation: int) -> None:
++        lock._context.lock_file_fd = peer_fd  # noqa: SLF001
++        raise OSError(EWOULDBLOCK, "Resource temporarily unavailable")
++
++    mocker.patch("filelock._unix.fcntl.flock", side_effect=peer_wins_the_flock)
++    try:
++        lock._acquire()  # noqa: SLF001
++        assert any(call.args and call.args[0] == open_spy.spy_return for call in close_spy.call_args_list)
++        assert lock._context.lock_file_fd == peer_fd  # noqa: SLF001
++    finally:
++        lock._context.lock_file_fd = None  # noqa: SLF001
++        os.close(peer_fd)
++
++
++@pytest.fixture
++def held_lock_path(tmp_path: Path) -> Iterator[Path]:
++    path = tmp_path / "resource.lock"
++    with FileLock(path, timeout=0):
++        yield path
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_contender_preserves_holder_contents(held_lock_path: Path) -> None:
++    held_lock_path.write_text("holder metadata", encoding="utf-8")
++    with pytest.raises(Timeout):
++        FileLock(held_lock_path, timeout=0).acquire()
++
++    assert held_lock_path.read_text(encoding="utf-8") == "holder metadata"
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_contender_preserves_holder_mode(held_lock_path: Path) -> None:
++    held_lock_path.chmod(0o600)
++
++    with pytest.raises(Timeout):
++        FileLock(held_lock_path, timeout=0, mode=0o644).acquire()
++
++    assert S_IMODE(held_lock_path.stat().st_mode) == 0o600
++
++
++@pytest.mark.skipif(sys.platform == "win32", reason="Unix flock semantics")
++def test_contender_does_not_fchmod(held_lock_path: Path, mocker: MockerFixture) -> None:
++    fchmod_spy = mocker.spy(os, "fchmod")
++
++    with pytest.raises(Timeout):
++        FileLock(held_lock_path, timeout=0, mode=0o644).acquire()
++
++    fchmod_spy.assert_not_called()
+-- 
+2.35.6
diff --git a/meta-python/recipes-devtools/python/python3-filelock_3.13.4.bb b/meta-python/recipes-devtools/python/python3-filelock_3.13.4.bb
index 1ea3d796aa..2653d89e51 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_3.13.4.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_3.13.4.bb
@@ -10,6 +10,7 @@ SRC_URI[sha256sum] = "d13f466618bfde72bd2c18255e269f72542c6e70e7bac83a0232d6b1cc
 
 SRC_URI += "file://CVE-2025-68146.patch \
             file://CVE-2026-22701.patch \
+            file://CVE-2026-112909.patch \
            "
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.35.6
