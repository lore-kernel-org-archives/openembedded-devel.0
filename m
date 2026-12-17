Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14526.1797486419706972106
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:47:00 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wDX8PirdiNr7NsAAA--.5785S3;
	Thu, 17 Dec 2026 13:44:11 +0800 (CST)
Received: from chenqi-Redmi.. (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowACHu9ZLdyNr_qkAAA--.933S2;
	Thu, 17 Dec 2026 13:46:51 +0800 (CST)
From: chenqi_hycx@cetc.com.cn
To: openembedded-devel@lists.openembedded.org
Cc: khem.raj@oss.qualcomm.com,
	chen_q07@163.com,
	chenqi_hycx@cetc.com.cn
Subject: [oe][meta-oe][PATCH] audit: fix auditd startup with SELinux and volatile /var/log
Date: Thu, 17 Dec 2026 13:46:43 +0800
Message-ID: <20261217054643.23812-1-chenqi_hycx@cetc.com.cn>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: C6CowACHu9ZLdyNr_qkAAA--.933S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAgYECmsij40SywAAsY
X-CM-DELIVERINFO: =?B?A54Z16c9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoONOOlSXnzWkWJT1vdC8mV3NhTSRVvFIXtXFSmkMH+1brDEKClolqvN3KOkYyPC2nwq2R
	o2jf+j07wD+FnaNKhQ7eAonAM2itE3oJ2qWjJKXUpaEwdlWxaVEjjjtZqKYuBA==
X-Coremail-Antispam: 1Uk129KBj93XoW3GFyDAw17GFW8Gw15JrW5Arc_yoWfZFy3pr
	s5WFW5tr1UtF43Xrna9F1UXFWYg348Gw45WryakayUZrs8GryDWa1IyF15XFy8trn0q3WI
	qws0q347J3WDCagCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYf7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_
	JF1lYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwI
	xGrwAKzVCY07xG64k0F24lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j
	6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr
	0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUv
	cSsGvfC2KfnxnUUI43ZEXa7IU8Tmh7UUUUU==
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 05:47:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134533
Content-Type: text/plain; charset="utf-8"

From: Chen Qi <chenqi_hycx@cetc.com.cn>

audit 4.2.2 hardened audit log path validation and auditd now fails
to start with:

  Unsafe audit log directory for /var/log/audit/audit.log

The change came from 3a0f32a8 ("Harden audit log permission repair"):
https://github.com/linux-audit/audit-userspace/commit/3a0f32a827d9bbec0561851fea935b60e8de3ab1

It opens every path component with O_RDONLY, so auditd_t needs read
access on the var_t directory, which refpolicy denies.  The check
also rejects symlinked directories, while OE gives /var/log as a
symlink to /var/volatile/log by default.

Backport upstream commit 798b4a16 ("Avoid directory read checks while
traversing audit log paths") to only require search access on the
ancestor directories:
https://github.com/linux-audit/audit-userspace/commit/798b4a16bcd592c8822aa88122b0e5aaef504292

For the volatile /var/log symlink, point log_file at the resolved
path when files/fs-perms-volatile-log.txt is enabled.

AI-Generated: Uses Deepseek Flash
Signed-off-by: Chen Qi <chenqi_hycx@cetc.com.cn>
---
 ...read-checks-while-traversing-audit-l.patch | 150 ++++++++++++++++++
 meta-oe/recipes-security/audit/audit_4.2.2.bb |   8 +
 2 files changed, 158 insertions(+)
 create mode 100644 meta-oe/recipes-security/audit/audit/0002-Avoid-directory-read-checks-while-traversing-audit-l.patch

diff --git a/meta-oe/recipes-security/audit/audit/0002-Avoid-directory-read-checks-while-traversing-audit-l.patch b/meta-oe/recipes-security/audit/audit/0002-Avoid-directory-read-checks-while-traversing-audit-l.patch
new file mode 100644
index 0000000000..cc9d9bf761
--- /dev/null
+++ b/meta-oe/recipes-security/audit/audit/0002-Avoid-directory-read-checks-while-traversing-audit-l.patch
@@ -0,0 +1,150 @@
+From 798b4a16bcd592c8822aa88122b0e5aaef504292 Mon Sep 17 00:00:00 2001
+From: Steve Grubb <ausearch.1@gmail.com>
+Date: Thu, 3 Dec 2026 15:51:55 -0500
+Subject: [PATCH] Avoid directory read checks while traversing audit log paths
+
+The 4.2.2 log-path hardening opened every directory with O_RDONLY. Fedora SELinux permits auditd_t to search and inspect /var but denies directory read access to var_t, so startup failed with an AVC and an unsafe-log-directory error on an otherwise valid installation.
+
+Pin and validate directory components with O_PATH, including the system root. Reopen only the pinned final log directory with O_RDONLY so permission repair can still use fchmod and fchown. Keep the no-symlink, ownership, and writable-ancestor checks.
+
+Add a searchable-but-unreadable ancestor regression that drops effective root privileges when necessary. It fails before the fix and passes afterward.
+Upstream-Status: Backport [https://github.com/linux-audit/audit-userspace/commit/798b4a16bcd592c8822aa88122b0e5aaef504292]
+
+---
+ src/auditd-log.c           | 19 ++++++++++------
+ src/test/auditd_log_test.c | 46 ++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 58 insertions(+), 7 deletions(-)
+
+diff --git a/src/auditd-log.c b/src/auditd-log.c
+index 55539961..762d992b 100644
+--- a/src/auditd-log.c
++++ b/src/auditd-log.c
+@@ -53,15 +53,16 @@ static int validate_directory(int dir_fd,
+  * @name: component name to open
+  * @policy: ownership policy for the audit log hierarchy
+  *
+- * Returns an owned directory descriptor on success and -1 on failure.
++ * Returns an owned O_PATH directory descriptor on success and -1 on failure.
+  */
+ static int open_directory(int dir_fd, const char *name,
+ 		const struct auditd_log_policy *policy)
+ {
+ 	int fd;
+ 
++	/* Ancestors need search/getattr access, not SELinux directory read. */
+ 	fd = openat(dir_fd, name,
+-		O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
++		O_PATH|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
+ 	if (fd < 0)
+ 		return -1;
+ 	if (validate_directory(fd, policy, NULL) < 0) {
+@@ -86,7 +87,7 @@ static int open_trusted_directory(int root_fd, const char *directory,
+ 		const struct auditd_log_policy *policy)
+ {
+ 	char *component, *copy, *saveptr;
+-	int dir_fd;
++	int dir_fd, fd;
+ 
+ 	dir_fd = fcntl(root_fd, F_DUPFD_CLOEXEC, 0);
+ 	if (dir_fd < 0)
+@@ -99,8 +100,6 @@ static int open_trusted_directory(int root_fd, const char *directory,
+ 		goto bad_dir;
+ 	component = strtok_r(copy, "/", &saveptr);
+ 	while (component) {
+-		int fd;
+-
+ 		/* Dot components make the configured path needlessly ambiguous. */
+ 		if (strcmp(component, ".") == 0 ||
+ 				strcmp(component, "..") == 0) {
+@@ -114,8 +113,14 @@ static int open_trusted_directory(int root_fd, const char *directory,
+ 		dir_fd = fd;
+ 		component = strtok_r(NULL, "/", &saveptr);
+ 	}
++	/* Permission repair needs a normal descriptor for fchmod/fchown. */
++	fd = openat(dir_fd, ".",
++		O_RDONLY|O_DIRECTORY|O_NOFOLLOW|O_CLOEXEC);
++	if (fd < 0)
++		goto bad_copy;
++	close(dir_fd);
+ 	free(copy);
+-	return dir_fd;
++	return fd;
+ 
+ bad_copy:
+ 	{
+@@ -202,7 +207,7 @@ int auditd_log_path_open(struct auditd_log_path *path, const char *file,
+ {
+ 	int root_fd, rc, saved_errno;
+ 
+-	root_fd = open("/", O_RDONLY|O_DIRECTORY|O_CLOEXEC);
++	root_fd = open("/", O_PATH|O_DIRECTORY|O_CLOEXEC);
+ 	if (root_fd < 0)
+ 		return -1;
+ 	rc = auditd_log_path_openat(path, root_fd, file, policy);
+diff --git a/src/test/auditd_log_test.c b/src/test/auditd_log_test.c
+index 3871deb6..7046ecc5 100644
+--- a/src/test/auditd_log_test.c
++++ b/src/test/auditd_log_test.c
+@@ -237,6 +237,51 @@ static int test_root_group_preserves_directory(const char *root, int root_fd,
+ 	return rc == 0 && mode == 0755 && object_group(directory) == group;
+ }
+ 
++/*
++ * test_search_only_ancestor - traverse a parent without directory read access
++ * @root: disposable test-root pathname
++ * @root_fd: descriptor treated as the test resolution root
++ * @policy: ownership policy for the test
++ *
++ * Returns: None. The test aborts on failure.
++ */
++static void test_search_only_ancestor(const char *root, int root_fd,
++		const struct auditd_log_policy *policy)
++{
++	struct auditd_log_policy root_policy = *policy;
++	struct auditd_log_path log_path;
++	char ancestor[PATH_MAX], directory[PATH_MAX];
++	uid_t uid = geteuid();
++
++	root_policy.group = 0;
++	root_policy.num_logs = 1;
++	make_path(ancestor, sizeof(ancestor), root, "search-only");
++	make_directory(ancestor, 0700);
++	make_path(directory, sizeof(directory), root, "search-only/log-dir");
++	make_directory(directory, 0755);
++	assert(chmod(ancestor, 0111) == 0);
++	if (uid == 0) {
++		/* Root-run CI must not bypass the missing read permission. */
++		assert(chmod(root, 0711) == 0);
++		assert(seteuid(65534) == 0);
++	}
++	errno = 0;
++	assert(openat(root_fd, "search-only",
++		O_RDONLY|O_DIRECTORY|O_CLOEXEC) == -1);
++	assert(errno == EACCES);
++	assert(auditd_log_path_openat(&log_path, root_fd,
++		"/search-only/log-dir/audit.log", &root_policy) == 0);
++	assert(auditd_log_repair_permissions(&log_path, &root_policy) == 0);
++	auditd_log_path_close(&log_path);
++	if (uid == 0) {
++		assert(seteuid(0) == 0);
++		assert(chmod(root, 0700) == 0);
++	}
++	assert(chmod(ancestor, 0700) == 0);
++	assert(rmdir(directory) == 0);
++	assert(rmdir(ancestor) == 0);
++}
++
+ /*
+  * cleanup_tree - remove every disposable test fixture
+  * @root: disposable test-root pathname
+@@ -296,6 +341,7 @@ int main(void)
+ 	root_fd = open(root, O_RDONLY|O_DIRECTORY|O_CLOEXEC);
+ 	assert(root_fd >= 0);
+ 	setup_tree(root);
++	test_search_only_ancestor(root, root_fd, &policy);
+ 	test_untrusted_components_are_rejected(root, root_fd, &policy);
+ 	root_group_preserved = test_root_group_preserves_directory(root,
+ 		root_fd, &policy);
+-- 
+2.43.0
+
diff --git a/meta-oe/recipes-security/audit/audit_4.2.2.bb b/meta-oe/recipes-security/audit/audit_4.2.2.bb
index c7bf65ddd5..86931a5feb 100644
--- a/meta-oe/recipes-security/audit/audit_4.2.2.bb
+++ b/meta-oe/recipes-security/audit/audit_4.2.2.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=94d55d512a9ba36caa9b7df079bae19f"
 
 SRC_URI = "git://github.com/linux-audit/${BPN}-userspace.git;branch=master;protocol=https;tag=v${PV} \
            file://0001-Fixed-swig-host-contamination-issue.patch \
+           file://0002-Avoid-directory-read-checks-while-traversing-audit-l.patch \
            file://auditd \
           "
 
@@ -102,6 +103,13 @@ do_install:append() {
 
     # Create /var/spool/audit directory for audisp-remote
     install -d -m 0700 ${D}${localstatedir}/spool/audit
+
+    if ${@bb.utils.contains('FILESYSTEM_PERMS_TABLES', 'files/fs-perms-volatile-log.txt', 'true', 'false', d)}; then
+        # /var/log is a symlink to /var/volatile/log, and auditd 4.2.2
+        # refuses symlinks in the log path.  Use the resolved path.
+        sed -i -e 's|^log_file = /var/log/audit/audit.log$|log_file = /var/volatile/log/audit/audit.log|' \
+            ${D}${sysconfdir}/audit/auditd.conf
+    fi
 }
 
 CVE_PRODUCT = "linux:audit"
-- 
2.43.0

