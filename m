Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47415.1797848327249333781
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Fw5V+LwY;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb73499772so626701a91.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848327; x=1798453127; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mORY1zDT84YWWxYavReEMbXwEm45qZa5bry7M2/fwpc=;
        b=Fw5V+LwYS3e+KJsU51k2/P77TmgaNQcAXzbX0bTTm4ITUvC1FdfL7Sw7sXmRQMwNHq
         IwIWkDt74O3wkFVmeUW5spi/e5L17AvwUzbKOheUVMIJYo/jeAdNnbw6PbNIzCJC2a/f
         G8PbEX69GGzhbClDBWwQwowioHAiL78wYPmj4Ye9voSH4VvEwcZ4oIJP+nMr+/FRdCUc
         DuBduWZh+5xB/wkreZ/x7fOUqx8/b9RAWbVBfhj+oLLf/xZWmfJyWNqRJ7pRGMlackMe
         bhNuRJXiCOlV9egr2u0XCbDMJJbUfyft6LflkLePTFfZ1w1Xz0IHf6Wj+pxJq8ShH9Ky
         PcNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848327; x=1798453127;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mORY1zDT84YWWxYavReEMbXwEm45qZa5bry7M2/fwpc=;
        b=y+jDI5Qi0YMV2cHfKcOIhfDmWtJIobWwYuCXCIYL4bYVx4b15DrHtyJcfQayjoN+IA
         nDjAb0c383CuykmVw+7tMidJzRcUyWinFx044bNS/ZMgE9yQlOw0DZrVeF0+662pCJXK
         cdhg6ir1b+TM18nYaYpS7qtkDv00msDBcSmXPO7mOKXloD2+U20JaNmd/YKtsrH1sqGy
         70/vqcFMLEj2CsbydtFC8nmohpzcaYME7mpTzgA8jnrmjmW0iHbhA6lo+DeVJvM/W/rP
         2tB2QNlXe7Jt7yksG+5AklYMZsUrWK1b+FE/o7NY6J1K0DRd9Alv3aN3KozzW2ojFTnY
         2TtA==
X-Gm-Message-State: AB4q+uERK3yd7QczJBafuhtH/zdBadWxuE/pYxZPvYZBliV4UUQQM9ca
	SauVQTBT/6xdNoJJ7hL7DKXdlr+Nv2uAID+qVvQkwKKPTCgwgBXqn65C/cSwlQ==
X-Gm-Gg: AZFdTZemyKXg4RXnnyyffWLPdVVRMFuQUSX4U4YEz4CABoCHOM4ibQVrURTuNWcr7np
	k0AsjsF+rPeqgIXg0Mm4MNTHykse2319TjZHMiTAS3PIl9SjW+Gyo86WoKIv8O9A6DnqjWCsaU1
	RUEIhOhjiMEy91WROSbwzNVv5j+Zrd+wl/wSGMstoyVC7+8YxGkrxve4ljPG7v2tXGlx9XrXvM7
	qA5VNm2mvu788UIH77/yQUTp3GPoInwKFKpYeuG0QN9u+xzbpzz+z3XThMmKenohEzJtH1R/T0r
	H1zDTPMmIG0IrOLtRlI6s/OWfPdPGG/Z0b1ubvLFnUPunL1Oe8NFC89fDO5PdIzlbWglwewyi+b
	cg2BkmlaFoumh1QyP0CewRE2Bk4SwUO3rRnBO0L46MUjWyNXNnSvRh3MvEntvwOWE9tchwvul0k
	fLjX/HrdyRZxwGNM/5nJ0vT0xkzsQGLtusZtVWajXN8uGKr9InE32nSoouTjf9WgaQu9BW2aWGM
	PUNuQsjOMmGm8frxJNqylSBjiAoO+M0DuaHLhizX023VVr7gL74LJqaRuhVJXZ47WEKOgpZf12n
	t4MZFkVkhq1iwXdEaD4/sTo0lN4WhZJVSlbcw4VSuotKPlLzv4VJ2EN2m1wfdwxOq+t/dFHhNeI
	QtpIxgPbBvOzB/OrYIWxK6VeQ0zdQ1fiMYPUePEBatwLN
X-Received: by 2002:a17:90b:3ecd:b0:3bb:8a5a:f7df with SMTP id 98e67ed59e1d1-3bb8a5af90bmr1597094a91.65.1797848326555;
        Mon, 21 Dec 2026 02:18:46 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:46 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 24/25] freediameter: patch CVE-2026-150359
Date: Mon, 21 Dec 2026 23:17:34 +1300
Message-ID: <20261221101736.2032361-24-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134755
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Details:
https://nvd.nist.gov/vuln/detail/cve-2026-150359

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../freediameter/files/CVE-2026-150359.patch  | 57 +++++++++++++++++++
 .../freediameter/freediameter_1.6.0.bb        |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 meta-networking/recipes-protocols/freediameter/files/CVE-2026-150359.patch

diff --git a/meta-networking/recipes-protocols/freediameter/files/CVE-2026-150359.patch b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-150359.patch
new file mode 100644
index 0000000000..b8c159abc1
--- /dev/null
+++ b/meta-networking/recipes-protocols/freediameter/files/CVE-2026-150359.patch
@@ -0,0 +1,57 @@
+From dae8560a4527bf4df5af8598f5362d67ddba3d18 Mon Sep 17 00:00:00 2001
+From: Sebastien Decugis <sebastien.decugis@st.com>
+Date: Fri, 11 Dec 2026 15:30:50 +0100
+Subject: [PATCH] app_radgw: bound Reply-Message text built by the auth plugin
+
+The Error-Reporting-Host Reply-Message was formatted with "%*s", which
+is a minimum width rather than a precision, and the value returned by
+snprintf() (the length that would have been written) was used as the
+length of the data copied into RADIUS attributes. A long host name, or
+a long locally registered AVP name in the Failed-AVP text, made the
+conversion read past the end of the stack buffer.
+
+Use a precision for the host name so the AVP length is honoured, and
+clamp the length reported by snprintf() to the bytes actually written
+in both places. Add a regression test running the plugin's answer
+conversion, designed for AddressSanitizer builds.
+
+Reported-by: @D7EAD
+Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
+
+CVE: CVE-2026-150359
+Upstream-Status: Backport [https://github.com/freeDiameter/freeDiameter/commit/08272fbbf4cdc0e5e5d1cdf3ead1f62e54acdffe]
+
+Dropped changes to test during backport.
+
+Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
+---
+ extensions/app_radgw/rgwx_auth.c | 9 ++++++++-
+ 1 file changed, 8 insertions(+), 1 deletion(-)
+
+diff --git a/extensions/app_radgw/rgwx_auth.c b/extensions/app_radgw/rgwx_auth.c
+index f78b97e..7e24436 100644
+--- a/extensions/app_radgw/rgwx_auth.c
++++ b/extensions/app_radgw/rgwx_auth.c
+@@ -1389,7 +1389,11 @@ static int auth_diam_ans( struct rgwp_config * cs, struct msg ** diam_ans, struc
+ 				case DIAM_ATTR_ERROR_REPORTING_HOST:
+ 					{
+ 						char buf[254];
+-						int bsz = snprintf(buf, sizeof(buf), "Error-Reporting-Host: %*s", (int)(ahdr->avp_value->os.len), ahdr->avp_value->os.data);
++						int bsz = snprintf(buf, sizeof(buf), "Error-Reporting-Host: %.*s", (int)(ahdr->avp_value->os.len), ahdr->avp_value->os.data);
++						CHECK_PARAMS( bsz > 0 );
++						/* snprintf returns the length it would have written, not what fits in buf */
++						if ((size_t)bsz >= sizeof(buf))
++							bsz = sizeof(buf) - 1;
+ 						CONV2RAD_STR(RADIUS_ATTR_REPLY_MESSAGE, (uint8_t *)buf, bsz, 2);
+ 					}
+ 					break;
+@@ -1413,6 +1417,9 @@ static int auth_diam_ans( struct rgwp_config * cs, struct msg ** diam_ans, struc
+ 								CHECK_FCT( fd_msg_avp_hdr ( favp, &favp_hdr ) );
+ 								bsz = snprintf(buf, sizeof(buf), "Failed-AVP: code %u, vendor %u", favp_hdr->avp_code, favp_hdr->avp_vendor);
+ 							}
++							CHECK_PARAMS( bsz > 0 );
++							if ((size_t)bsz >= sizeof(buf))
++								bsz = sizeof(buf) - 1;
+ 							CONV2RAD_STR(RADIUS_ATTR_REPLY_MESSAGE, (uint8_t *)buf, bsz, 2);
+ 						}
+ 					}
diff --git a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
index 9f71d48d12..eaf104eaff 100644
--- a/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
+++ b/meta-networking/recipes-protocols/freediameter/freediameter_1.6.0.bb
@@ -26,6 +26,7 @@ SRC_URI = "git://github.com/freeDiameter/freeDiameter;protocol=https;branch=mast
     file://0001-bison-flex-Add-flags-for-carrying-user-specified-par.patch \
     file://CVE-2026-139986.patch \
     file://CVE-2026-154164.patch \
+    file://CVE-2026-150359.patch \
     "
 
 LICENSE = "BSD-3-Clause"
