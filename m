Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1828.1798798104230859773
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 02:08:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VOJk7H2X;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b7839816d1so13106623c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 02:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798103; x=1799402903; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f/QbF20DG7yx+me0bGfKVzFSNHZfkQiBfWZdPJ+wkbU=;
        b=VOJk7H2XpUZHenf1Er8BgQlu0O1WcKTBAtexYbGpWdGftNRV4rjKnfhVTiz5amlL4A
         tfOAG01nGlcvBUIZ2+EimNnOrMkwA4gij8pIBHPGULfqlVnkAPXlv/dY15vvbzWfr+jA
         mDTyL1UvDH2+FLwarLGYAG/C302+f0jGRa3zeYMTx2q7+3jyE4CtWVhv/Hp/nje0SVQ0
         FXxKduojmsEjaxLmZH3ssVqhzJa+nlIeu9HVPVC16OP/YyRm/VV5liWjs/NHVhIxP7AA
         zUZpDWlWegEqWRBdxVXVYd3Qel8oX2TGc3gT6JjGkYY5Qqge4VqN/NF75oYIWPnl1j7l
         Ia0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798103; x=1799402903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f/QbF20DG7yx+me0bGfKVzFSNHZfkQiBfWZdPJ+wkbU=;
        b=Bfr+rVyY1DBYYMMztXqlkI8QQpPf8leLrtdOel5wqvvb4o2jN5Ha4Q9ebwJneTqyZC
         WQqVwsM9EJdAlTnux5MDRAKgVR1mSpynsL9dKDIfU2+wtBiMY9G14dJqqaFE2iwosijC
         dF3OLNDWIkQCWyeDl/HrkGHoL8qVFvBVIJ+3oDOoHlRiWHoKYcvg5g0MrIIbhKR1J3a0
         Gg3x5N1OwV0EHhwWL6hfkbiRdX+9NzilzoSF7B+Tr1rHrZwwKZRIUjeyTSPel5/3IZdk
         ONMCFLjUOUKXS1uyGjZnI6AVjzD8t2rZZP/+kmZO9Iba8AKVaq0m/UiJCk89BeQY4dDi
         v2SA==
X-Gm-Message-State: AB4q+uEAn1HyqvY+eEqD9zLYFxCYfUqA3LpvBB9dQu8O+4rQe5SSsw1z
	OvNp+ji7Oc4BL9Fg+YfWVCzouiJxSE1QUvWsQeU/FeeXTmMnaMscx7Hxh1phJ5ts8KI=
X-Gm-Gg: AZFdTZd4Mg9f1b/oh8LKKSYizYp0lY9j76HWM1J1Ctzco7E7VaMvDPt/scDGuTwT+hO
	vaL0gT8APdsfyGPlY5S4t+21liiPdYaZ7k3CbS+dnVDw+n2aEhCKyM516qmT6IpymNFI6VusWeA
	31uEKVH+gWIY5VbkBxTZ2/fT+t5sY5v5992q/Zvyr3ub1cFAPgb+Lwx6s4Pwem218oDQffaR/l3
	jN10Uq7pfIBHSYNXyzL59KaSl25KTjkWoyOLjypAvo6tU+W9Ebv0z50KPfb/8H0VnGcqF7cUPnm
	AwVmjgGVN/4PBDgXgpGDUUxD5M9XFdep6CTeYqY2VgIoU9LK4AueYAP39xhAoMMTUaUVN7dQRq/
	4tURW/qJyyLHTFXwNRPLQTqwOJlH/YZPYL7HGFkHIjw65EMOEViYbaZ+ghjpwWMJ0nuReq/8Nb2
	8bOB2DH77PMd8wmj6tsrT2o2SxQQliKAC9NUok38PWvUcTpXhPzDGZRGeIA0oy8wYLr2hr2/Ded
	KdQLtQV9e6MxPgz2yY9DNstgaat0R6UMcY+8zYqTMShDxkljRldubVZL0PGbtilprnSNigBOfdJ
	E4rOxjUS9uV7hY+rKbHIUZry/VOyS3fBtAyyyDJU3sQVbxQemPkyrzv+w1lIYNqzeRtVv4e8A2r
	vpWakSDVONnVgZrs6LpHsTG2KJkvGjYmC1K6tEckaD1GFXslr1i5iMNM4N52/DcKrrWcw7QV35t
	tBYOg+/9KPUrBeR77Pl+mDd4TSJUIfNhvAhVd99AVZMzC6u9lK/RLZd614ZbeAnPH46eHUeiua2
	G3osWW4nCsJ52yns+8I89LZ2oVoaI6KpCj4OhEj37Z1jmSe7yZ0nd7miCVPXzdsNDdeLRLgsgnP
	Th461pR54B0/k0xfrQly84WSbXwO3/52GE9VmxaJjkPyJ6A=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr46876914eec.23.1798798103260;
        Fri, 01 Jan 2027 02:08:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm77892916eec.20.2027.01.01.02.08.22
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:08:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 1/4] kernel-selftest: Support building with Linux 7.4
Date: Fri,  1 Jan 2027 02:08:16 -0800
Message-ID: <20270101100819.699076-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
References: <20270101100819.699076-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 10:08:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135252
Content-Type: text/plain; charset="utf-8"

The sources come from the kernel being built, and Linux 7.4 already has
three of the fixes the recipe applies, so do_patch fails with it:

  selftests/core: fix unshare_test with large fs.nr_open
  kselftest/filelock: plan for the five ofdlocks tests
  selftests/filesystems: Fix idmapped_tmpfile layer dir ownership

Linux 7.2 still needs them, and the last one is tagged for stable, so
the kernel version doesn't tell whether a fix is there. Apply these
backports before the other patches, and skip those already in the
source. Use the upstream version of the idmapped_tmpfile fix so that it
can be recognized.

Rework the cpu.max patch to not declare a buffer, as the context of the
declarations changed in 7.4 and the patch applied with fuzz.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../kernel-selftest/kernel-selftest.bb        | 24 +++++++--
 ...-skip-the-cpu.max-tests-without-CONF.patch | 28 +++-------
 ...ck-fix-the-test-plan-count-in-ofdloc.patch |  2 +-
 ...stems-idmapped_tmpfile-chown-the-lay.patch | 52 +++++++++++--------
 4 files changed, 57 insertions(+), 49 deletions(-)

diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
index 46c2ad72e5..d1a1be370f 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest.bb
@@ -25,10 +25,7 @@ SRC_URI += "file://run-ptest \
             file://COPYING \
             file://0001-selftests-timers-Fix-clock_adjtime-for-newer-32-bit-.patch \
             file://0001-selftests-filelock-zero-initialize-struct-flock-in-o.patch \
-            file://0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch \
             file://0001-selftests-cgroup-memcontrol-keep-anon-page-touches-f.patch \
-            file://0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch \
-            file://0001-selftests-core-fix-unshare_test-with-large-fs.nr_ope.patch \
             file://0001-selftests-proc-proc-empty-vm-treat-pkey_alloc-ENOSPC.patch \
             file://0001-selftests-proc-read-tolerate-tasks-exiting-during-th.patch \
             file://0001-selftests-sched-install-cs_prctl_test-from-the-outpu.patch \
@@ -48,8 +45,17 @@ SRC_URI += "file://run-ptest \
             file://0001-selftests-net-icmp-skip-without-tcpdump.patch \
             file://0001-selftests-cgroup-wait-for-the-frozen-state-in-test_f.patch \
             ${@bb.utils.contains('PACKAGECONFIG', 'mm', '${MM_PATCH}', '', d)} \
+            ${@' '.join('file://%s;apply=no' % p for p in d.getVar('KERNEL_SELFTEST_BACKPORTS').split())} \
             "
 
+# Fixes merged in Linux 7.4 and tagged for stable. The sources come from the
+# kernel being built, so apply_backports skips those it already has.
+KERNEL_SELFTEST_BACKPORTS = "\
+    0001-selftests-core-fix-unshare_test-with-large-fs.nr_ope.patch \
+    0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch \
+    0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch \
+"
+
 # now we just test bpf and mm (formerly known as vm)
 # we will append other kernel selftest in the future
 # bpf was added in 4.10 with: https://github.com/torvalds/linux/commit/5aa5bd14c5f8660c64ceedf14a549781be47e53d
@@ -229,7 +235,7 @@ do_install() {
     chown root:root  -R ${D}/usr/kernel-selftest
 }
 
-do_patch[prefuncs] += "copy_kselftest_source_from_kernel remove_unrelated"
+do_patch[prefuncs] += "copy_kselftest_source_from_kernel apply_backports remove_unrelated"
 python copy_kselftest_source_from_kernel() {
     sources = (d.getVar("KERNEL_SELFTEST_SRC") or "").split()
     src_dir = d.getVar("STAGING_KERNEL_DIR")
@@ -244,6 +250,16 @@ python copy_kselftest_source_from_kernel() {
             bb.utils.copyfile(src, dest)
 }
 
+apply_backports() {
+    for p in ${KERNEL_SELFTEST_BACKPORTS}; do
+        if patch -d ${S} -p1 -R -F0 -f -s --dry-run -i ${UNPACKDIR}/$p >/dev/null 2>&1; then
+            bbnote "$p is already in the kernel"
+        else
+            patch -d ${S} -p1 -F0 -f -i ${UNPACKDIR}/$p || bbfatal "$p does not apply"
+        fi
+    done
+}
+
 remove_unrelated() {
     if ${@bb.utils.contains('PACKAGECONFIG','bpf','true','false',d)} ; then
         test -f ${S}/tools/testing/selftests/bpf/Makefile && \
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-skip-the-cpu.max-tests-without-CONF.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-skip-the-cpu.max-tests-without-CONF.patch
index d879b8b846..f97f91c37e 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-skip-the-cpu.max-tests-without-CONF.patch
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-cgroup-skip-the-cpu.max-tests-without-CONF.patch
@@ -16,27 +16,19 @@ Skip both tests when cpu.max does not exist.
 Upstream-Status: Pending
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
- tools/testing/selftests/cgroup/test_cpu.c | 14 ++++++++++++++
- 1 file changed, 14 insertions(+)
+ tools/testing/selftests/cgroup/test_cpu.c | 12 ++++++++++++
+ 1 file changed, 12 insertions(+)
 
 diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
 index 8f96bfd..5fbdd24 100644
 --- a/tools/testing/selftests/cgroup/test_cpu.c
 +++ b/tools/testing/selftests/cgroup/test_cpu.c
-@@ -654,6 +654,7 @@ static int test_cpucg_max(const char *root)
- 	long usage_usec, n_periods, remainder_usec, expected_usage_usec;
- 	char *cpucg;
- 	char quota_buf[32];
-+	char buf[64];
- 
- 	snprintf(quota_buf, sizeof(quota_buf), "%ld", quota_usec);
- 
-@@ -664,6 +665,12 @@ static int test_cpucg_max(const char *root)
+@@ -664,6 +664,12 @@ static int test_cpucg_max(const char *root)
  	if (cg_create(cpucg))
  		goto cleanup;
  
 +	/* cpu.max needs CONFIG_CFS_BANDWIDTH */
-+	if (cg_read(cpucg, "cpu.max", buf, sizeof(buf))) {
++	if (cg_read_strstr(cpucg, "cpu.max", "")) {
 +		ret = KSFT_SKIP;
 +		goto cleanup;
 +	}
@@ -44,20 +36,12 @@ index 8f96bfd..5fbdd24 100644
  	if (cg_write(cpucg, "cpu.max", quota_buf))
  		goto cleanup;
  
-@@ -718,6 +725,7 @@ static int test_cpucg_max_nested(const char *root)
- 	long usage_usec, n_periods, remainder_usec, expected_usage_usec;
- 	char *parent, *child;
- 	char quota_buf[32];
-+	char buf[64];
- 
- 	snprintf(quota_buf, sizeof(quota_buf), "%ld", quota_usec);
- 
-@@ -735,6 +743,12 @@ static int test_cpucg_max_nested(const char *root)
+@@ -735,6 +741,12 @@ static int test_cpucg_max_nested(const char *root)
  	if (cg_create(child))
  		goto cleanup;
  
 +	/* cpu.max needs CONFIG_CFS_BANDWIDTH */
-+	if (cg_read(parent, "cpu.max", buf, sizeof(buf))) {
++	if (cg_read_strstr(parent, "cpu.max", "")) {
 +		ret = KSFT_SKIP;
 +		goto cleanup;
 +	}
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch
index e0c5e795ca..574284a16a 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filelock-fix-the-test-plan-count-in-ofdloc.patch
@@ -14,7 +14,7 @@ flags the mismatch and the test fails anyway:
 Set the plan to five.
 
 Fixes: 33d5b13098fb ("kselftest/filelock: report each test in oftlocks separately")
-Upstream-Status: Pending
+Upstream-Status: Backport [https://git.kernel.org/torvalds/c/d05de2360a3e]
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  tools/testing/selftests/filelock/ofdlocks.c | 2 +-
diff --git a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch
index 9ed979a45d..534e2f00d6 100644
--- a/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch
+++ b/meta-oe/recipes-kernel/kernel-selftest/kernel-selftest/0001-selftests-filesystems-idmapped_tmpfile-chown-the-lay.patch
@@ -1,38 +1,46 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Sat, 12 Sep 2026 00:00:00 -0700
-Subject: [PATCH] selftests/filesystems: idmapped_tmpfile: chown the layer
- directory into the idmapped range
+From 9ba6627ef6b12debd1c54443939718db63234274 Mon Sep 17 00:00:00 2001
+From: Bjoern Doebel <doebel@amazon.de>
+Date: Thu, 1 Oct 2026 08:24:11 +0000
+Subject: [PATCH] selftests/filesystems: Fix idmapped_tmpfile layer dir ownership
 
-mapped_caller_creates_and_links fails with EACCES:
+The recent idmapped_tmpfile selftest creates a new directory in tmpfs
+owned by user ID 0. It then idmaps the mount as caller [0,10000) to disk
+[10000,20000). The original uid 0 owner does not exist in the mapped
+range. As a result, mapped_caller_creates_and_links fails at the
+O_TMPFILE open because inode_permission() rejects MAY_WRITE access:
 
-  idmapped_tmpfile.c:145:mapped_caller_creates_and_links:Expected fd (-1) >= 0 (0)
+  idmapped_tmpfile.c:145:mapped_caller_creates_and_links:
+  Expected fd (-1) >= 0 (0)
 
-The fixture creates /tmp/d as root, i.e. owned by on-disk id 0. The
-idmapped mount maps caller ids [0, 10000) onto on-disk ids
-[10000, 20000), so the directory owner has no mapping through the mount
-and inode_permission() refuses MAY_WRITE with -EACCES because of
-HAS_UNMAPPED_ID(), before the world-writable mode is even looked at.
+Chown the directory into the mapped range to satisfy the UID
+requirement.
 
-Chown the directory to MAP_HOST so it is representable through the
-idmapped mount. The unmapped caller test still reaches the
-fsuidgid_has_mapping() check in vfs_tmpfile() and gets -EOVERFLOW.
-
-Fixes: d943e68edc5c ("selftests/filesystems: test O_TMPFILE creation on idmapped mounts")
-Upstream-Status: Pending
+Fixes: d943e68edc5cb ("selftests/filesystems: test O_TMPFILE creation on idmapped mounts")
+Cc: stable@vger.kernel.org # 7.2+
+Upstream-Status: Backport [https://git.kernel.org/torvalds/c/9ba6627ef6b1]
+Signed-off-by: Bjoern Doebel <doebel@amazon.de>
+Link: https://patch.msgid.link/20261001082411.1493072-1-doebel@amazon.de
+Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+
 ---
- tools/testing/selftests/filesystems/idmapped_tmpfile.c | 2 ++
- 1 file changed, 2 insertions(+)
+ tools/testing/selftests/filesystems/idmapped_tmpfile.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
 
 diff --git a/tools/testing/selftests/filesystems/idmapped_tmpfile.c b/tools/testing/selftests/filesystems/idmapped_tmpfile.c
+index bc411ab8281ea..77b96d0943578 100644
 --- a/tools/testing/selftests/filesystems/idmapped_tmpfile.c
 +++ b/tools/testing/selftests/filesystems/idmapped_tmpfile.c
-@@ -91,6 +91,8 @@
+@@ -91,6 +91,13 @@ FIXTURE_SETUP(idmapped_tmpfile)
  	ASSERT_EQ(mkdir(self->dir, 0777), 0);
  	/* World-writable so an unmapped caller still passes permission(). */
  	ASSERT_EQ(chmod(self->dir, 0777), 0);
-+	/* Owned by an id the idmapped mount can represent, else MAY_WRITE is refused. */
++	/*
++	 * The directory itself must be inside the range the mount maps.
++	 * Left owned by 0 it has no mapping in the mount, and
++	 * inode_permission() then fails MAY_WRITE via HAS_UNMAPPED_ID()
++	 * before any of the tmpfile logic is reached, regardless of mode.
++	 */
 +	ASSERT_EQ(chown(self->dir, MAP_HOST, MAP_HOST), 0);
  }
  
