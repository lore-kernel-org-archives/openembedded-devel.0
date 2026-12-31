Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30122.1798694635354521503
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xb/nIqyq;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so4374558eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694635; x=1799299435; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kJGspMH+9E9szDY5Vy0mWgGBRQKoBtUVH3+xDHgOZVA=;
        b=xb/nIqyqv3i7nfuwMDWEiP0fYlR/3Gsd4gC5eli5a/vmdC7L4OFsrRTR3iqvmlM7mJ
         nAByDQX98qIIT7a6ZKKwW/bHRrgKww9CUdph9T7HZYaoey+Z4teU7CvT92AAdzkK/cxo
         nKaLnvgpKmRq/A/ajtTuMz6Jf3l85CH1oZLipZzFsCJYFgmCqYYgutNSQYPs+YKrYn31
         jNl1fTs6wXVtB9ESD5qf3cP/YK8VAF3bAhJpJrmu3HfvRttQCsdldEXVviwfwq84VWmn
         k83LsTfpwIci8KVOksIR0ahaPIV1ipBslRpH/JMh/C/37TFuqx5xbqoXWCaUFvePZEw8
         M58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694635; x=1799299435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kJGspMH+9E9szDY5Vy0mWgGBRQKoBtUVH3+xDHgOZVA=;
        b=n2xZgydOzyq5vsSRbg+pKt4e0KWu3OLWDQ5TcRASK1Sj/M5CWubzggc6F94A78qRjy
         42h/lkyjEsO83Qj7SBawfwidNF2R8BVJofEv1UXEdJY9NytujPCCPppVTDvvoKfQVMIw
         v4DSJKZhjqyn3ngO1ns6kmCa7vgdG4HRTMehKYXg3txW6+8XX5gSaokRz4XBPvYWfLqU
         GU5F4al3mLx2WsNxYA5NnJ/nP7FjPt8vfFhE3+n0QbShUd3ei+H+ZdWfBMS/bOBk2C8T
         lYPkfHO+q+xvItZDwXTXlm9QUZaHH0nr/mRg6KXuREmmZj0lF448YftjFoj8zoHqFD3k
         tG7g==
X-Gm-Message-State: AB4q+uH3eZlt7nnil22ScZARVbVAMUewBtPoJeQRxp3JdfJJFfOTnZVa
	mkTjjBhlUA7KZHfk04GkU3Ca6r8f5aFv8Z3kZKEEMaO1tl+kcfQc9fkczu11rECopZ4=
X-Gm-Gg: AZFdTZd1yzOvzDT95afr48fW2yde0kYDiMz5SRcyYPTQ2G7EaaYH5fcI9Yeuwdbz1MP
	YbfQktBO/XiaM9NcuReqNJqb2qfGW2u0O1lPDGTxC4uLM1yHsycaBHfK3X1b/qqfVfQnp8jjJG+
	jjKTC97OD1YApUwrgJ4240cWDpXGG/xgiSgbvwU3WGIWsLTV2MPraOVg9Vb1hR6RklaAr/qi7cr
	8DOzWJDfRYdXGRlirU0jHupNSEH5XnOypQ9FbHQ4nt9QLA1iMo5Bp3M53jOrynv/W0fHqAc1mq2
	gcFkpth9BP3EE1cUKSrdqf/9Wn3HuTZl3BEBCuGylHFHREqKNvNhtw0O+Yw0X1mDWeglxOWt7kD
	iWEb48EtyUnpJ6rS6AacmFj+rKnzrm25gI+zKmVogzVmK+7sNiU/qQmUovN6iobysW1Ed5Fo23R
	bFFU96O6eCIHbhh7gkMQGpZgV3OjiaKGwoOWBXjQSwi6osfCcLVKcvkSPwa3Z0sm2ViAvCWrBNL
	+ESpi17FuTcna9dMHiqZYVsqf8HHsHINKcNoZRtwsD7RFTz2qKONHwd56naFqUep6vUBhx4aunq
	Rm7z+Ipa2GayLzUzwLPxth3P44HDciXBapViPEkc+NT0O7qhIkEy/Tb4vO6D0ryT1Pao9YY46+2
	Me1/tLiOfw6+/AkRknai0MB8qR8F/Mi4UisyLLFOX+oE/FatAKVxYiKUvW2ErrLkAE99hFtG7Ga
	TGrbq7xWP92qQzTgg5aQKxwpIUDJxidgwbeczVf1LruopSDhrNbhtvdI/nzxuEZgdt8Ta61g8Nj
	oBtx+/Dc1UFQzTi8Ue4d2bdJq8YGLuRVk5uBUSgKkC9B6i4UkO183H4swg5FR++QWljzvq0i+Gs
	amxk++QZbdmwIFR12HRWk0UeGg==
X-Received: by 2002:a05:7300:4351:b0:389:e2ab:16e2 with SMTP id 5a478bee46e88-38b1820840emr46015287eec.11.1798694634580;
        Wed, 30 Dec 2026 21:23:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm72198650eec.23.2026.12.30.21.23.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH 2/2] adduser: Upgrade 3.161 -> 3.162
Date: Wed, 30 Dec 2026 21:23:50 -0800
Message-ID: <20261231052350.1581545-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231052350.1581545-1-khem.raj@oss.qualcomm.com>
References: <20261231052350.1581545-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135192
Content-Type: text/plain; charset="utf-8"

Notable changes:

- deluser locks the account and terminates all processes of the user
  before removing it, and stops if some cannot be killed.
- deluser removes the files after the account, and no longer changes
  unusual characters in file names, which could remove a file of
  another user.
- Errors on the state file in /var/lib/adduser are reported, and locking
  or unlocking an account stops on them.
- New --add-subids option for system users.
- Yes/no questions accept answers in more languages.
- The exit code for a name rejected by useradd is 33, it was 32 like the
  one for an invalid home directory.

Refresh the patches, and add the perl modules that are new in this
version to RDEPENDS.

License-Update: copyright holder and new files added to debian/copyright

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{adduser_3.161.bb => adduser_3.162.bb}    |  6 ++-
 ...-set-default-shell-with-sbin-nologin.patch | 42 +++++++++----------
 .../adduser-add-M-option-for-useradd.patch    |  6 +--
 3 files changed, 28 insertions(+), 26 deletions(-)
 rename meta-perl/recipes-perl/adduser/{adduser_3.161.bb => adduser_3.162.bb} (90%)

diff --git a/meta-perl/recipes-perl/adduser/adduser_3.161.bb b/meta-perl/recipes-perl/adduser/adduser_3.162.bb
similarity index 90%
rename from meta-perl/recipes-perl/adduser/adduser_3.161.bb
rename to meta-perl/recipes-perl/adduser/adduser_3.162.bb
index 3f400f8900..a61542c6aa 100644
--- a/meta-perl/recipes-perl/adduser/adduser_3.161.bb
+++ b/meta-perl/recipes-perl/adduser/adduser_3.162.bb
@@ -4,14 +4,14 @@ HOMEPAGE = "https://salsa.debian.org/debian/adduser"
 SECTION = "base/utils"
 
 LICENSE = "GPL-2.0-or-later"
-LIC_FILES_CHKSUM = "file://debian/copyright;md5=9e982a4577268e2f3982abceafde3067"
+LIC_FILES_CHKSUM = "file://debian/copyright;md5=75548afcb2bef5393ebb97efc64b7c2b"
 
 SRC_URI = "https://launchpad.net/debian/+archive/primary/+sourcefiles/adduser/${PV}/${BPN}_${PV}.tar.xz \
            file://adduser-add-M-option-for-useradd.patch \
            file://0001-adduser-set-default-shell-with-sbin-nologin.patch \
 "
 
-SRC_URI[sha256sum] = "f0047b45306495b9a23bf1f412ce30a77685739dfafcaa628747bf94cba0c48c"
+SRC_URI[sha256sum] = "46a80d78a5b345d213ff0e1c34ddbd808ee3abe59603f36d3a6f5d277d184156"
 
 UPSTREAM_CHECK_URI = "${DEBIAN_MIRROR}/main/a/adduser"
 UPSTREAM_CHECK_REGEX = "adduser_(?P<pver>\d+(\.\d+)+)"
@@ -45,10 +45,12 @@ RDEPENDS:${PN} += "\
     perl-module-constant \
     perl-module-encode \
     perl-module-fcntl \
+    perl-module-feature \
     perl-module-file-find \
     perl-module-file-temp \
     perl-module-getopt-long \
     perl-module-i18n-langinfo \
+    perl-module-io-handle \
     perl-module-parent \
     perl-module-perlio \
     perl-module-perlio-encoding \
diff --git a/meta-perl/recipes-perl/adduser/files/0001-adduser-set-default-shell-with-sbin-nologin.patch b/meta-perl/recipes-perl/adduser/files/0001-adduser-set-default-shell-with-sbin-nologin.patch
index 332613033a..542f0e3e09 100644
--- a/meta-perl/recipes-perl/adduser/files/0001-adduser-set-default-shell-with-sbin-nologin.patch
+++ b/meta-perl/recipes-perl/adduser/files/0001-adduser-set-default-shell-with-sbin-nologin.patch
@@ -18,10 +18,10 @@ Signed-off-by: Kai Kang <kai.kang@windriver.com>
  2 files changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/adduser b/adduser
-index e7cad37..62cbe72 100755
+index cf8d7e5..1be1727 100755
 --- a/adduser
 +++ b/adduser
-@@ -729,7 +729,7 @@ if ($action eq "addsysuser") {
+@@ -773,7 +773,7 @@ if ($action eq "addsysuser") {
      $home_dir = $special_home || $uid_pool{$new_name}{'home'} || '/nonexistent';
      $no_create_home = $home_dir =~ /^\/+nonexistent(\/|$)/ ? 1 : $no_create_home;
  
@@ -30,7 +30,7 @@ index e7cad37..62cbe72 100755
      $undouser = $new_name;
  
      my $useradd = which('useradd');
-@@ -1002,7 +1002,7 @@ if ($action eq "adduser") {
+@@ -1071,7 +1071,7 @@ if ($action eq "adduser") {
      if( !$disabled_login ) {
          $shell = $special_shell || $uid_pool{$new_name}{'shell'} || $config{"dshell"};
      } else {
@@ -39,25 +39,25 @@ index e7cad37..62cbe72 100755
      }
      log_debug( "creating new user %s with home_dir %s and shell %s", $new_name, $home_dir, $shell );
      $undouser = $new_name;
-@@ -1298,7 +1298,7 @@ sub unlock_user {
-     my $ret = existing_user_status(\%config, $user_name, undef);
-     if ($ret & EXISTING_FOUND) {
-         if ($ret & EXISTING_LOCKED) {
--            my $default_shell = $system ? "/usr/sbin/nologin" : "/bin/bash";
-+            my $default_shell = $system ? "/sbin/nologin" : "/bin/bash";
+@@ -1379,7 +1379,7 @@ sub unlock_user {
+         return;
+     }
  
-             # Get current shell state if available
-             my $shell = get_state_value($user_name, "shell") // $default_shell;
+-    my $default_shell = $system ? "/usr/sbin/nologin" : "/bin/bash";
++    my $default_shell = $system ? "/sbin/nologin" : "/bin/bash";
+     my $shell = get_state_value($user_name, "shell");
+     if (defined(state_errstr())) {
+         log_fatal( mtx("Cannot read the saved shell of user `%s': %s"), $user_name, state_errstr() );
 diff --git a/deluser b/deluser
-index 4b2d430..5a85580 100755
+index 6d4112f..8519a1e 100755
 --- a/deluser
 +++ b/deluser
-@@ -339,7 +339,7 @@ if($action eq "deluser") {
-         acquire_lock();
-         set_state_value($user, "shell", $egpwn_shell);
-         set_state_value($user, "locked", 1);
--        my $lock_ret = &systemcall('usermod', "-e", 1, "-f", 0, "-L", "-s", "/usr/sbin/nologin", $user);
-+        my $lock_ret = &systemcall('usermod', "-e", 1, "-f", 0, "-L", "-s", "/sbin/nologin", $user);
-         if( $lock_ret == 0 ) {
-             log_info( mtx("user `%s' successfully locked.\n", $user) );
-         } else {
+@@ -349,7 +349,7 @@ if($action eq "deluser") {
+             log_fatal( mtx("Cannot save the state of user `%s', account not locked: %s"), $user, state_errstr() );
+             exit( RET_FILE_ERROR );
+         }
+-        if (system('usermod', "-e", 1, "-f", 0, "-L", "-s", "/usr/sbin/nologin", $user) != 0) {
++        if (system('usermod', "-e", 1, "-f", 0, "-L", "-s", "/sbin/nologin", $user) != 0) {
+             log_fatal( mtx("usermod failed, user `%s' was not locked."), $user );
+             # do not leave a lock mark on an account that is not locked
+             set_state_value($user, "locked", $was_locked)
diff --git a/meta-perl/recipes-perl/adduser/files/adduser-add-M-option-for-useradd.patch b/meta-perl/recipes-perl/adduser/files/adduser-add-M-option-for-useradd.patch
index 9d0bcb0fa4..61d11d1c91 100644
--- a/meta-perl/recipes-perl/adduser/files/adduser-add-M-option-for-useradd.patch
+++ b/meta-perl/recipes-perl/adduser/files/adduser-add-M-option-for-useradd.patch
@@ -19,10 +19,10 @@ Signed-off-by: Jackie Huang <jackie.huang@windriver.com>
  1 file changed, 2 insertions(+)
 
 diff --git a/adduser b/adduser
-index 9f195bc..e7cad37 100755
+index 65524a3..cf8d7e5 100755
 --- a/adduser
 +++ b/adduser
-@@ -742,6 +742,7 @@ if ($action eq "addsysuser") {
+@@ -787,6 +787,7 @@ if ($action eq "addsysuser") {
          '-g', $ingroup_name,
          '-s', $shell,
          '-u', $new_uid,
@@ -30,7 +30,7 @@ index 9f195bc..e7cad37 100755
          $new_name);
      if( $ua_ret == RET_INVALID_NAME_FROM_USERADD ) {
          $returnvalue = RET_INVALID_NAME_FROM_USERADD;
-@@ -1012,6 +1013,7 @@ if ($action eq "adduser") {
+@@ -1081,6 +1082,7 @@ if ($action eq "adduser") {
          '-g', $primary_gid,
          '-s', $shell,
          '-u', $new_uid,
