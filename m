Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17143.1797695873517065917
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:57:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X5ZBTSAA;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so3726926eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 07:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695873; x=1798300673; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skMue5le5vDeV2RpHLL0stO0bkQsqcolBMPFWlnEj8Q=;
        b=X5ZBTSAA2arbANp8eYTPuxoAO0tnFSPFD8QIVK8ldoiKZBFBE2teTKcaDh8eQwResc
         ihTM2DT+wI2KDBOzaeddbmNfyglUgTWitOUgmSEI9mMe9xmoMnLySDLIuJ9bRUH0ofkF
         psgnIxsENFRCglbFO1DFlR0iZmvAmYSSI8+bZLP8xkbQ6chOV0f+tUZWJTa/TWwfou1+
         /a2SN5fklq8cVZ3UaEEwB4kQ3p/UgfGAgoANMNHe9VoLJeKbN6BZGVivc+N7Ad8Y52Uj
         fSJYaCLEYd2NdAnU8NNiBqr2qHmI8tJuTz9somO8t8QG+oLfRe8t6XTTIFz9gk7c447x
         3lmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695873; x=1798300673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=skMue5le5vDeV2RpHLL0stO0bkQsqcolBMPFWlnEj8Q=;
        b=gBmACXdEfO7CJc3ZRppvrNBLyvKPoio4l9vc3THIOjjM5GgosU9n9Xk+xRljTZ7ro3
         OTNZqW1nGg+aFvzrCPGBehXWjOE9yZ4OtbaOCYna4c+lqwQ+poBjTSr4Tx6zvQl4B/Yb
         Xm2HudVFaEJmzUyFpirzef/w1+aFNl1/+vfborfUOuRdUmFfCH9HerkHsoXn6mpZ1hUA
         60BM7z86dCwfMGrzpLUhhb6LGOQyEoFN3J98XaiYzDqMv8mLXKGmT+KcVlhQ6hHXa4gp
         NhjQvrXN9vYhvjqYbe5Tp56mdEjgKHvAVq8e80DtPA4CUClNidEFUnUQFIwVCFqpIvO+
         e4bQ==
X-Gm-Message-State: AB4q+uEnavvRBKsgAaYwCP3xhZc6YU2V5xiDyx3Y+scpQxDmDSo1wQDB
	C9RPGeVpJQoP+r5KabgQztx5LbiU5xifW7vZqBe8tcvdIWNO+boyGaT79cPrng6NRM8=
X-Gm-Gg: AZFdTZeT6kgwOl7ba0lViJAqqmjCs4J+C+BlHn0f9wXbC/JxfPewObvEbG0JjsPtRmL
	mK8NLRo1etmlqXgsXjbiYmqo27OFWdHmbuEweprXaX94/7PJsFfBIOsPcB8TIhJdyV48P9w0TVH
	uY2iSCwKpT4a5clQRJAYtH8v41mYDqqzPSCLwNOVi/ZWEeXDuNBJRixzZSvcK+JOVkcIepjt51s
	zSSL3ncpenPFVq8qURE/tldyHs+zaN1ccFqOioOByzGqddaNmess+YDRJG/goOCDyHD2Z+ZBgIZ
	lMIKIu0/NbR4xqQG7db9U/BJFJpTry1fFmgmg9bxuVWokT3ATuIjNQ5aYrcedbie/2xsDzfSkuQ
	8s8UF8GymzRcG0Wm7IYNgo8UQHKBGzyOiB3ebVjmJ1bk5HOlahL4vLblcfeZF7m1dJRvBV//d3S
	AfEvWZcTYGwA1IoT+uYPpAlhH+ZrM7bGRQkyyWnFDiiLjGhjOBwkilT+D+GL4dGIkqlIIG9RFho
	x5rQfJd9p7qxEfGCOn7r2h/eeoisMtEBAUMecC+RCaDfx+68Zs0xS5S7dzAevhAK5NuThoAUsbz
	fW9WYw9xcX94S97Bq+moMArlbTyjb8MxH8t/dCgLf84WXIjfPYhg6BWNTLG7/gIBR5lb1+L5+bU
	r2jiYIMjhF3d3o2+h6IVlBBjpmWtejBZ5zVS3lAZzrAEzwueDW56//mdevdXLHTSMbRyIkYBKpo
	RenYBSI3/I1Mn/mOgxfBDaoOe1ol+SzLqtdBKdApJGr48WhIKlmLsteta/ay2s9kk+7Zb7yvOuo
	JkECFc4QMUkguYj1t5D9ZtfScclwXdfA6NrjW4C+L1ONTxy+dV7CRKyic8KkK1GmYQ3Y/UnW3t2
	f2lMmS8o3a/0iCpGwGDpIq7tpA==
X-Received: by 2002:a05:7300:8193:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-38a9a3c3716mr2739997eec.31.1797695872832;
        Sat, 19 Dec 2026 07:57:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm7495500eec.13.2026.12.19.07.57.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/7] krb5: Upgrade 1.22.4 -> 1.22.5
Date: Sat, 19 Dec 2026 07:57:43 -0800
Message-ID: <20261219155746.422953-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
References: <20261219155746.422953-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 15:58:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134708
Content-Type: text/plain; charset="utf-8"

Bug fix release following 1.22.4 because of a kadmind regression:
- Fix an invalid free in the kpasswd server triggered by a password
  change request (CVE-2026-155441).
- ksu follows the normal principal-to-account authorization rules
  (krb5_kuserok()) when there is no .k5login or .k5users file.
- Build fix for OpenSSL without MD4, keytab short-read detection, KDC
  and n_key_data cleanup fixes.

Add UPSTREAM_CHECK_URI/REGEX pointing at the MIT dist page.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb}                   | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/krb5/{krb5_1.22.4.bb => krb5_1.22.5.bb} (97%)

diff --git a/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb b/meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
similarity index 97%
rename from meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
rename to meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
index f23a7a1194..8840b6b113 100644
--- a/meta-oe/recipes-connectivity/krb5/krb5_1.22.4.bb
+++ b/meta-oe/recipes-connectivity/krb5/krb5_1.22.5.bb
@@ -31,7 +31,9 @@ SRC_URI = "https://web.mit.edu/kerberos/dist/${BPN}/${SHRT_VER}/${BP}.tar.gz \
            file://krb5-admin-server.service \
 "
 
-SRC_URI[sha256sum] = "f5e132ab96875c4baeadaa14073ee90c10af30da69c1be931a19410fd47cd06d"
+SRC_URI[sha256sum] = "b46a99a5e56ea8f027e9315dd0a149f37b72257d56c61d415d6293d43674f43d"
+UPSTREAM_CHECK_URI = "https://web.mit.edu/kerberos/dist/"
+UPSTREAM_CHECK_REGEX = "krb5-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 CVE_PRODUCT = "kerberos"
 CVE_VERSION = "5-${PV}"
