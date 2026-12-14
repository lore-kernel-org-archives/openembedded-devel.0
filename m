Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77493.1797261570778994743
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=oukMTt+U;
 spf=pass (domain: konsulko.com, ip: 209.85.128.44, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so1029445e9.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797261569; x=1797866369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j91oOUIET2Eq9n+veZtsSKtOFsUf7vlQHjI7Ao013e0=;
        b=oukMTt+UCBrVAQx71PsmTaY+t1g9Do/jb9YTJ7m2CzVg2Xv9Kma4zODRfLsO6T6Cay
         hSBGMfcCUjVLy3Nr9nAaGhO9qvMc6fKcx8sINXNEfKi9HwLbd/guAb14Y7kefkt7lyxi
         V8c/q5jPsr9a20tLo5UL1LRWY/nkzk2z+PTlE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261569; x=1797866369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j91oOUIET2Eq9n+veZtsSKtOFsUf7vlQHjI7Ao013e0=;
        b=U/yC+r+9uKvvFLVrCrT2GOnZdUt6GpGflwteS8z4OPiZ+aqY4Q9+w7lzVg1XySGZa9
         4PebK0Z2V1C6FOyznRIuL3oi4bTmQOlS2ilys4vzZtABrjnd9+6mSUypX8VRDR6UtrMt
         sUnZXeVJ2lwJ1AxR/o0daySiHCZ8e45P6ROyYSF3RAxmJ/G8+2JvHewPzkTzTZn9xiDd
         lrUljT4OjH5o4drDxWAOqOXhi7RSrhry44FubQnRdATH8RogukSpptyyaK+dGz+dCwx9
         mqJi6dmoa77LCqDbRDHVyzDAb1N9y9ScnFY9lUt89JpsVDJn87IUyzPL+F7uYWlerdZf
         h9pQ==
X-Gm-Message-State: APuU4Z+p6hrhg9u2fV5TcdNCZmfc3yyMnV19PqIHD+Hp4xgIa7sU5sMI
	0A7BodY5Z9ZcIkqE7P1lAWRSd38HoCZVKDvXsDbFCs/hc6IiHfe+4X6NOWAmB2emwOiDk9tEstz
	dT2BM
X-Gm-Gg: AZFdTZcUrzKpYfVzrhA95rp7s9Nwn8mwNpo+X8X/LroOfet0nT4LkC0xWRjNgVzEmps
	L/YqC9+Vmay6OwnCFB7PeLSpv6rsFXPrLTiuihdbx/857K3uEJLBsFmosdYzKDWsUgOgnPmWWpe
	Gx/j6tPwPaT3AeAHSXZMLFeHJ1ITBIAVv6C/gRLfDyiqyfGl4k09exXGc1KDGIdrmh32GTSrNky
	3qa7VocKYn8LKtoc5TsrJAA1k99wae/cuTlpDAm+OVCPdYBadVKr9gr5w4rcT1xYFQQD1c374xK
	DeLWXgj5BVEy6B1vV129KHLTG+a5zowT1mYVzGcn7mWxi6FKhzI49qAGD8sXXFgWMGc6jiGrFoq
	klmYLfLSi97RHABVmeCIs1zPpSSKWxJa6+pki6qb153I3ElDzAXvhh+BsBadfBds4purp3briwX
	IeNFbDlLMXAGspDzAfxEw7gv98O2xRP8fQk0ja4YyHxNkB1MZofCbfeUdjRzfsAvm8QRHdiBL5u
	8As3LmP5PF+8D+El73o909JT/DSFWspPmxOGgXZ28g2M85KXb5zyAQ6WTUgbtvXZUn0oBz2z5Iz
	Zysw5wGHjhIj6zHBnIPtAx3ZeddH10k38jfbe+f0CQJFHSkTvCiZokza8UId16MjyBzoGDrxEhj
	hG0EFoCRg8M2A+bDtfxScolbPvHbLqkJ2/zvTCWD90cltY1GeNaxrfYkrDGOriQqotDhIsuQRnJ
	A=
X-Received: by 2002:a05:600c:354d:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bd896232bemr7583545e9.2.1797261569362;
        Mon, 14 Dec 2026 07:19:29 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm5788065e9.3.2026.12.14.07.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:28 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 3/5] msktutil: Upgrade 1.2.2 -> 2.0.0
Date: Mon, 14 Dec 2026 17:19:22 +0200
Message-ID: <20261214151924.3509364-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214151924.3509364-1-leon.anavi@konsulko.com>
References: <20261214151924.3509364-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134432
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2.0.0:

Breaking Changes:

- Default computer account name now uses only the first DNS label
  of the hostname, matching Samba's "net ads join"
- Drop all six MSKTUTIL_* environment variables
- Drop ldap_get_kvno()'s Windows 2000 fallback
- A command (create/update/.../reset) is now required; old-style
  mode flags removed
- --enctypes now takes comma-separated enctype strings instead of a
  raw bitmask
- Drop --usage; -v/--version no longer recognized after a mode
  argument
- An unqualified --service name is now rejected for a service
  account instead of silently using the host's name
- --use-service-account now requires -k/--keytab explicitly on
  Heimdal

Improvements:

- Support enterprise principals (eUPNs)
- "flush" now resets to the account's default principals instead of
  wiping them
- Add --remove-unknown to prune keytab entries AD no longer knows
  about
- Show enctype names alongside raw numbers in log/error messages
- update/auto-update with --use-service-account no longer requires
  --account-name if derivable from the keytab
- Add --os-name/--os-version
- Log account DN, SID, and host FQDN under --verbose
- Add --disable
- --password/--old-account-password accept - to avoid argv exposure
- Default OU is now only resolved when actually about to create an
  account
- userPrincipalName now read as part of the combined attribute
  fetch

Bug Fixes:

- Add a connect timeout when probing DC availability
- An explicitly supplied --hostname was silently re-resolved and
  lowercased
- "create" added the default host/ SPN even when --service was
  given
- Short-form SPN was derived by truncating the hostname instead of
  using the account's own name
- "flush" never cleaned up service accounts' keytab entries
- "delete" left keytab entries behind
- HOST/ wasn't normalized to host/ outside the regular update path
- An unusable enctype crashed msktutil mid-run instead of failing
  fast
- A password change could be sent to the wrong DC
- Makefile.in's GNU-only substitution broke non-GNU make builds
- pre-create/--set-samba-secret weren't rejected with
  --use-service-account
- Several misleading/inconsistent error and warning messages
- MS_KERB_ENCTYPE_AES256_CTS_HMAC_SHA1_96's availability check
  tested the wrong declaration
- set_password() mishandled a nonzero result_code under Heimdal
- DnsSrvHost::validate()'s service parameter was shadowed
- find_working_creds() tried a servicePrincipalName as a client
  principal
- find_working_creds() tried the machine default password for
  service accounts
- A hung DC connection could block msktutil indefinitely
- Heimdal build broken by krb5_enctype being a real enum there
- Heimdal was missing SHA2 AES enctype detection
- get_default_ou() compared --base case-sensitively
- --old-account-password + --user-creds-only were wrongly rejected
  as mutually exclusive
- A narrow race could pair account attributes with a kvno from a
  different moment
- "reset" silently reconciled unrelated account attributes
- ldap_get_pwdLastSet() could overflow on a 32-bit time_t

Maintenance:

- Remove dead code from ldap_check_account()
- Rename ad_computerDn to ad_dn
- Rename two misleadingly-named functions in find_working_creds()
- Rename AUTH_FROM_PASSWORD and clarify default-machine-password
  messages
- Replace the hand-rolled option parser with getopt_long, vendoring
  ya_getopt as a fallback
- Remove samba-password-command.sh, now obsolete
- Makefile.in: stop attaching prerequisites to suffix rules
- CI: bump pinned GitHub Actions to latest major versions
- Fix man page / --help consistency and style issues
- Rename ldap_check_account()/ldap_check_account_strings()

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../0001-configure.ac-Remove-native-include-path.patch   | 9 +++------
 .../msktutil/{msktutil_1.2.2.bb => msktutil_2.0.0.bb}    | 2 +-
 2 files changed, 4 insertions(+), 7 deletions(-)
 rename meta-oe/recipes-support/msktutil/{msktutil_1.2.2.bb => msktutil_2.0.0.bb} (89%)

diff --git a/meta-oe/recipes-support/msktutil/msktutil/0001-configure.ac-Remove-native-include-path.patch b/meta-oe/recipes-support/msktutil/msktutil/0001-configure.ac-Remove-native-include-path.patch
index 1643c08566..fb7b2f7713 100644
--- a/meta-oe/recipes-support/msktutil/msktutil/0001-configure.ac-Remove-native-include-path.patch
+++ b/meta-oe/recipes-support/msktutil/msktutil/0001-configure.ac-Remove-native-include-path.patch
@@ -1,4 +1,4 @@
-From bf9795ffbda7bb241b708ff261976016efb943b1 Mon Sep 17 00:00:00 2001
+From b5b0897383e341b37b317444207277e6d676bedf Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Wed, 25 Jan 2023 23:12:19 -0800
 Subject: [PATCH] configure.ac: Remove native include path
@@ -15,10 +15,10 @@ Signed-off-by: Khem Raj <raj.khem@gmail.com>
  1 file changed, 1 deletion(-)
 
 diff --git a/configure.ac b/configure.ac
-index eaac16f..d23d0b0 100644
+index dbbd107..1311a08 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -134,7 +134,6 @@ fi
+@@ -140,7 +140,6 @@ fi
  # Fedora, RHEL, Centos has com_err.h in /usr/include/et
  AC_CHECK_HEADERS([et/com_err.h])
  if test "$ac_cv_header_et_com_err_h" = "yes"; then
@@ -26,6 +26,3 @@ index eaac16f..d23d0b0 100644
     AC_DEFINE(HAVE_COM_ERR_H, 1)
  fi
  
--- 
-2.39.1
-
diff --git a/meta-oe/recipes-support/msktutil/msktutil_1.2.2.bb b/meta-oe/recipes-support/msktutil/msktutil_2.0.0.bb
similarity index 89%
rename from meta-oe/recipes-support/msktutil/msktutil_1.2.2.bb
rename to meta-oe/recipes-support/msktutil/msktutil_2.0.0.bb
index 14df6baa0c..546851f0d1 100644
--- a/meta-oe/recipes-support/msktutil/msktutil_1.2.2.bb
+++ b/meta-oe/recipes-support/msktutil/msktutil_2.0.0.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=eb723b61539feef013de476e68b5c50a"
 
 SRC_URI = "https://github.com/msktutil/msktutil/releases/download/${PV}/${BP}.tar.bz2 \
            file://0001-configure.ac-Remove-native-include-path.patch"
-SRC_URI[sha256sum] = "51314bb222c20e963da61724c752e418261a7bfc2408e7b7d619e82a425f6541"
+SRC_URI[sha256sum] = "1e1d036bc21598adb8bd22c2d1077ec63606dffeafc897f38dbbd482847ac494"
 
 UPSTREAM_CHECK_URI = "https://github.com/msktutil/msktutil/releases/"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
-- 
2.47.3

