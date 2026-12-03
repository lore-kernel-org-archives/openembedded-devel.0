Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9289.1796284345307832052
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Elzwprd/;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so2566075a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284345; x=1796889145; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/3jth34I35cOECZohnNyofxbSSzy8Gts61WsBojuFE=;
        b=Elzwprd/yVNutv6q6nv5wmliSsIyBG4BwYpBNh04b+ED3QslcBbFlURLnyKF9E3/9B
         ozShygsFjaR8PTVaM0PM++JQOAd9emsKBbdMjXgqnscFm7FFvrJq+bQgkeFzYnK0Ubvk
         jDubbM5g7+I1FetBfCswR4sQcMKU9g3L5yZiimv4ylM+jh5VUeZaf9VTeliYCu+Za2fj
         22R6O7IMCrZ7u5v4kQsMK1MuYDkJ3Nq2MwhCRKcnu3XNPNZMfu8Fjhv2AEP9tXNg5NNG
         nZLNvLdOcQ4728PFjfAjfzk4vrR/JOjxINHIJDOXK1wfT7hYN7IbNebduSzXtvBzoOZv
         RLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284345; x=1796889145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/3jth34I35cOECZohnNyofxbSSzy8Gts61WsBojuFE=;
        b=ZQHVzPV17CFJUFQCmEgeV4sthuc5uqWhosRON1/LDVxkyO+f2+HJx0a3HmWXf+sqoP
         +cnGDUFZDRlmIbEfeAxb1gmhQuShz+Hat5RtIK5cEuENbayoru4TIjtwZKn40nR5QkI5
         izU6sJLAcsojERV2Nnbqit2KSKMxYkrtUMQwzOecOZ4kGJhpwLtdd9OKJ+dt34MCJmHl
         LJC8OqGNKs38Si8LwYr4fLNjWLfTXsG5VJv/zyTVgx29jGVKFLTIScIzI39sloA3NExO
         pC3H3EqzCg01IZYoeCLKC8vOCstyc1cDNZHEcvzn89HP0vI35IXsunWtPS+2yNjPI56H
         vcHA==
X-Gm-Message-State: APuU4Z9DRcyfr1hk7Bf5sQ9zPYISF/U4BqhIoYCRAk5uGs45dOSWJp/E
	w8d/BqCG0Bg5AFY8bWOE0KWs6DZhmoxRxrH+Ic7d6eDtNntU27qGQlF1vK7/GyCP
X-Gm-Gg: AZFdTZdtZPmLU6S4B9vyP6CS56Xc5QTObcKyGDUQrN871QSlP3fyaj6d/TMlx0pbYOH
	lX33nzOs+GMVBkfcz97hyxRZePJwPTg6lC1V7PauDlPwAFYgde3p9/VG5ofArSlnZUvckGHyOUX
	PJT83fwoxWM7MAAfjQydoxMc6AAdY5Zhh0uBC0ydGZQx0mq0AQkuOzZhtkfKg/tBf8N/Sblixyt
	Qo6mV/KK/mfRXJ9Hzhcw9MsMC/TZxsfyBImaXCEPLp6wjuWpBQR6Cs1kqsEG8G6ru+vCf509TcB
	6KlNt4CjWdNRhgNUAcB83QlAHpO5GRYZglVUYNuM92W7pThTjC8tEqCYek43x7vQBCof6R5ENtj
	HipHzxUNBHdF+RbJGjYr2104Oh2gUDeuMSff0a4klAy1u2FAf6Y43VIWczvZUYiUOXr3GEIZDTk
	83xMcWRDfEn/+WheYGrTmz7mNJZnPLqed4cH8ntCch252wgb6+SOwzaWRbVSIaoVUsC76aS3RMZ
	3YZkgf2XHKYSxvpK5c2Zmgi+zlblR0gdD6Vx/whw1g/4anRMBoA01OjaY+NRvQYqNfuHz7gOoBe
	bduQCG5UnvIifPUeKbeWOqtI+4tb3RyoAuIMdtO91NPS1/P1pFGSkaNsCgMxQmTwNjIh4Z0kzTf
	Nle/QE27iIwJPOS2TJS/l3sUfG9RiJQ9K3GB4FLnZTENHEoIxEuiqFDtr1sQ6O+G4kdoBOZM2cB
	fb4yZWzMQagDVoJxJVZE1mPkU5axevtmZYar1FjNzXpDlQaKNC36mowvDcbzmqixELQ6R+87SDc
	fMNjEd2uG7vSp1hQnJiAIWlmr1hGUplXRWcRqdUUoOxRpKeNqfjnRMOSId73zCKtd2SCvsNMxiA
	z0YqZQ0mfym4f/WjlVyHsiEoDg==
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr42408563a91.2.1796284344678;
        Wed, 02 Dec 2026 23:52:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm18345815a91.2.2026.12.02.23.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 4/5] samba: Upgrade 4.25.1 -> 4.25.2
Date: Wed,  2 Dec 2026 23:52:17 -0800
Message-ID: <20261203075218.3404567-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
References: <20261203075218.3404567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133882
Content-Type: text/plain; charset="utf-8"

Bug fix and security release:
- CVE-2026-120377 (BUG 16169): pdb_ldap user deletion LDAP filter
  injection; only affects deprecated NT4 DC or standalone setups with
  the pdb_ldap backend.
- Several hardening fixes: NULL dereferences in SAMR SetSecurity and
  SPOOLSS SetPrinter with an empty security descriptor, pdb_smbpasswd
  strlen underflow, ntvfs_simple dot-dot traversal, DNS SOA serial
  truncation bypassing update ordering, ctdb leaking heap pointers and
  uninitialized memory on the wire.
- smbd: fix use-after-free and double-free issues around durable
  handle reconnects and the replay cache, a talloc panic on directory
  delete during concurrent opens, a possible SIGFPE in
  vfs_streams_xattr, case-only renames, and exhausting "max smbd
  processes" slots after failed forks; hosts allow/deny changes are
  enforced on existing sessions after reload.
- SMB over QUIC: send lease/oplock breaks instead of disconnecting.
- tevent 0.17.4: threaded wakeup could be written to a closed and
  reused fd.
- ctdb: vacuum child fork bomb and crash during recovery fixed.

Add UPSTREAM_CHECK_URI pointing at the stable release directory.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../samba/{samba_4.25.1.bb => samba_4.25.2.bb}                 | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.1.bb => samba_4.25.2.bb} (99%)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.2.bb
similarity index 99%
rename from meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
rename to meta-networking/recipes-connectivity/samba/samba_4.25.2.bb
index a5c299eef7..06917f1cfe 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.1.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.2.bb
@@ -35,8 +35,9 @@ SRC_URI:append:libc-musl = " \
            file://samba-4.3.9-remove-getpwent_r.patch \
            "
 
-SRC_URI[sha256sum] = "7f367545bca69aa96897628f82f0f04d4b66b3bcb36cb978b9bb952c4b4c428d"
+SRC_URI[sha256sum] = "d9b01dace5cadbc39f103eec4def471edce9af6c84f5ade95ecf47ddf0509f26"
 
+UPSTREAM_CHECK_URI = "https://download.samba.org/pub/samba/stable/"
 UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
 
 inherit systemd waf-samba cpan-base perlnative update-rc.d perl-version pkgconfig
