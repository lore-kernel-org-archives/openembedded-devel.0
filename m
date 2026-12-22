Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76254.1797952034907238787
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:07:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hl/HIZvZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso1472103eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 07:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952034; x=1798556834; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5qmWUvO9ldUkaCRhB+x32zEfKNklMgvcMqs87mGixrk=;
        b=hl/HIZvZ3bfoOSQd30+T2IPv7jRw3e/L7cVUrZaJUbPnFM60Xksmj/hLWa3x6tx1wE
         cwyvtI9JWYPtuU7VZMcEKMSsEa3H5DneAMoCVZ7vSdW+w5vv1b4LmMPOz6J9tAdLlZIn
         4DPn3e+eqrsZM93DLRrMUfDhMgsMCCFCfIAxM+3gy4LdGIaWJWBsKS1GuUP7eTSnwFaG
         BGEzfZIih2XlBWzeH8QSaNyQwW1cM2mdrkv64hte3ziT8veBlIeUc2id9u41mHdt1evF
         Bkc5G6W6RNpYm6OdH9xddMAw/o+H+ypG0wBObKLq5JCJpoxExgUEJyaI+QmAODaS4QoO
         BjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952034; x=1798556834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5qmWUvO9ldUkaCRhB+x32zEfKNklMgvcMqs87mGixrk=;
        b=owrfAP3Q47PDbrJKtVj0AXYNMdZhe+x43K6re4Xlis2WqfelXFqaEDU/wqEMeZZYL7
         oDdxs6rkc5/55tDdLvSQ3hQIcJpyOf1/lRiSj5U6UfrHOz9qFOSUmyEaj4IPR4vbFyMW
         5h6PBkR3d+GYCLC1i8CEzGFrx7IIFaQy78+bWCiK4LxsKI7SwxGwVP7Qdek4zLyYollg
         8QxK5JgfGqBLWAA1Ir6XhNM9JDGDzv58rUFYtCBVmvFHDAPoeKupmSFVMHO5F/vXl/6d
         LHB7xbpMeu9N7+5UGrUdlsKKyDmRIc7xqxY+AStJD1Wtme00Ih6SSOOHF2jTEoczcUL6
         GriA==
X-Gm-Message-State: AB4q+uE7LyzQGyZrxK9mrqzO1GGNeL7EC3vJpMz0Pt651UVqIiOu9Lz5
	FDOmZM2l0XNKDAy1QAQXvRD0UDrOkXcVpfDUtrpGXPWuY+KUu4sJbLLRphglGs7MO9txSn0m
X-Gm-Gg: AZFdTZegh+dDZmV+SeMT685dC/r4g/vs61hzoeU9WGkF0QTWR6r9SErxKl5q2nYAmUs
	ZkTHlY8yZD4ijZiJX3B11SbzvUek8EEU3GMDNSF9EFShNUgoQs0oQfQpTYfXA4JJ31IGp40G2+o
	o88Gz8Q9qtqRh4+9JG2Uhh9NNFe595NKM9w2MPW1VZENljPJcuG2lZRbrjbZK44HeT2BjsyTNIo
	+ldPwxUR0jeNB2HDJS8AmNoC7KRqkREWxZVnJiJwzbRwPquUvLbZtTkFfF+R7LB/r+fEPjfiy0V
	83n3LiObt1IjVEu9xmY5zptboei+ZHghJgtny9Bsle7RSf63VzbsximsXNuBzZJVTHxnwudDNsQ
	bwIo9Q8sPISQZbXlO78XjmhoAOHzVnzip30iqbVCGfCrWSaBpoJMmUGrWbYtSDPmJvsJ2NVvyL0
	X0qpTONWv58uFFWWR5srvNLM9ajUfpANv0Com+tBLiof1L0aF6DtZahrQ+Spo144gLjqijTQJOh
	b91vUt3HA/5LndqF54xzsfxbjJ+vL4nzuQVOQtPF8k8lyk6LFmhlSK8heNRcNX0jfR8iVUMwEF8
	MV3gLnwnSO66ucDGF5jgBOzGF9B7eCXBUxQCEMiOEXlDIbchPw6lkuTfl0TzLMIcpeN3IO6DeMz
	gZzkoFhtNO15xBRM47kyrAOGB1vh8usGmfWwiyU4o/OTZaDuT4iBg+0h2rnE6ZQLHqKxh2wKWDy
	YXiFVeJVQfY46kE6Ik+2fZOT/OogbFTlvUQdl2emnnaLl2V5Kdu1af6bHebNG6roc6KIXl1aU2P
	5OEsQGUVxc7mcgL+GOvhqKqT23cAKrYxv0wYU22+gCgcaLSagQQX5dgLNRZAR7fTkJk88wneQOz
	TmPySddUezds0QCsIeBWCZytGm+VibmhISE76a4NVYRAbyo=
X-Received: by 2002:a05:7300:6da0:b0:38a:5f34:8cf0 with SMTP id 5a478bee46e88-38b277dc33bmr2779885eec.18.1797952033236;
        Tue, 22 Dec 2026 07:07:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm42883400eec.24.2026.12.22.07.07.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:07:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/4] qpdf: Upgrade 12.4.3 -> 12.4.4
Date: Tue, 22 Dec 2026 07:07:07 -0800
Message-ID: <20261222150708.1731033-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
References: <20261222150708.1731033-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 15:07:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134860
Content-Type: text/plain; charset="utf-8"

Security fix release:
- Use-after-free when reading with recovery disabled
  (GHSA-m6gh-7c39-8qc3, regression in 12.3.0)
- Stack overflow from chained stream /Length references
  (GHSA-3v42-h8mj-8q3h)
- Crash on an empty RC4 key (GHSA-3pf6-p758-8f9x)
- Unbounded CPU/memory in linearization hint table checks
  (GHSA-xp7q-h22f-3xq8, GHSA-47qh-g4mq-h42h) and an infinite loop on
  /T at the end of the file (GHSA-rqp2-c7cw-rpm7)
- Superlinear work on long form field /Parent chains
  (GHSA-5fxp-mr4w-mq79) and exponential name/number tree traversal
  (GHSA-qm2v-vcc2-w352)
- Strings read while setting up decryption are no longer decrypted with
  the wrong key

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb} (95%)

diff --git a/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb b/meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
similarity index 95%
rename from meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
rename to meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
index b1d07d8d5d..770cd35c0e 100644
--- a/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
+++ b/meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 DEPENDS = "zlib jpeg ${@bb.utils.contains('PACKAGECONFIG', 'gnutls', 'gnutls', 'openssl', d)}"
 
 SRC_URI = "git://github.com/qpdf/qpdf.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "ef1d5e746fff340928cbc8ee4dffe82074abbbc7"
+SRCREV = "007cd91a12f33407b403da68f8610afaf9eefca5"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig gettext
