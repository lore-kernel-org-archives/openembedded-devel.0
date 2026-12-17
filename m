Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17763.1797503753504614618
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yzhFfjMg;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so846744eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503753; x=1798108553; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ut1ctT2Gt2xPbqf2QqNSxsDqJBSRJ9+iUES8nYX1YRk=;
        b=yzhFfjMgbHCHgueZ3xEfXrQoXDAQVJsnapqbgtCiXWTEVvBhaUweQP3LZ3CCsGKDlM
         GXG0HvxC/WTG3eTdF2aQyLU6LUsttl6zNp12t3eoxuJur691NiA/bTYAYyI7EC4S1tMN
         wq0wGLLfdcYAdYYbtXiKvXS7iTGrqug9u/zql4em9GR5UjJJL8pcgxc4V4L3wSexfgy3
         o7l4FR+1bVvfLYxLc2AAF1XvPfqbUJbXiiuozKYVWFqVrkKm/obM3pW6syeE+Ik/Y7JA
         ImG5jsmPNeQXXH+Agu0SkyzVp5dRqjVnMsnTpnji0mz5jod92lrg8uRXndiem9C6Wf7g
         7x/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503753; x=1798108553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ut1ctT2Gt2xPbqf2QqNSxsDqJBSRJ9+iUES8nYX1YRk=;
        b=iF1Qtxn9dqXBG8pJ6/a7WK9y2Z10I4dFXMVeMx9k53UpPrWpB5ldUflHmjbSFAR0D6
         Vf2PCBVjXW1NvR6brmQxcH6fwCdFshIUCrEI6FSbxKvvqwJEbrco7FGZ4YZYye6W6T8s
         zp0hl5qj+O2QMRgmNm1wpAGdYGniAMdP2BBwKsGpVdyP9rT5LdQntkEL2TvYgif/OkmL
         99Cbk9kspBLJjyZa40uHa3g7E/F2Kk9V4Ym1r9wWkFuecS8LcyCKD18tW9qgI3JPxxyp
         PyYPZOE5+z5adOiaZLH8h1YL82p7jzTatBS4WGHpvhtP92k3Moo76uKRSL14R9zzDeQK
         rsmg==
X-Gm-Message-State: AB4q+uGi7u4VItBDDpRcJegsDGVJLb9dTQ0/uIMOXBr1WxtISmgaerXN
	r6ypML5z2m/M25IDDSvUftht9p7KVxE3pt97qF61VlciaTaIceEtJ1HUPF+s1S7/ZjU=
X-Gm-Gg: AZFdTZfW6K/YJwDA2bv12UKnfB5PJmeNC3crXfhqrsetRVl0LGtS7Y4IH6jRTAILW9k
	l811BqFYiknUxOmx/H24k4qFgl1TVS9bgflw+fVLgawcY4yXN7EJOWLl6vLOfCQkoTUDn6II2Tg
	MXAuwRTZE7SGfT+DxeSHbBGJLt8yW8+G5+XS4ocuBdLpWfJ3pjNAmzT2kb4p+ORIdioT0WeSv2p
	3LOSBUZQDoG6CAOEea86YXS3B0ypHUOAnfVSO3gVBhO5wHeocAFluIJk0jHeWkL3RA0vGxkKVW5
	EOjnwMU6kMWq8c5F4/iq7mu2RMEoOJfAuyA3M9MkF4qGV9v4DUvfOexLXsrfsu1UO31kyKGPsNw
	XT5L0/gILDnsf/ARCfYTIEJrnZCwVP7ji9mwXzNpcMSOn7/hEpy9Mv5m7WtiIfninfZsy8O3JLM
	EsU34xdqH2dzsK+hwttQALFGw5h38+qBEg7yDRgOsDVWK6OlYaW7BGkaHNFbM4fQmOcWeW/TTMe
	bxBdsoPEuZiFaR93rYIzBicGhUVIgLqTJUYkAk/NzbxzyCnRHRtcpOZz+ipSqRISmipPgznS/Et
	n0bjTh/eNM8r9nsSib3g+xSs38m1B8KKhFeMytJ4oCS7n42AbVkqdoTsly3seD3hNCezk9pGnQ3
	I0pqFBMO9s15jXCQHbtQqJdgpRDBVuMRqRy1Cb9KaYc8eWKASto4AwQZ2Gu0WV5Qggu459CtBl/
	M+ORLO+M1jd5sBQuy3VGglrHrMZ/PnHXR7K21uS4lyUdcrCnz2+YCXgYB41jJ3R3GQchqOHDWAq
	DaS59dRV/9r/hcX+rbaxWCaDRsJUP5/Pfix9rq2WVBoC0u+x3OcEvelKAeQhJNwARuuM6xjb1vB
	Q2MaXHzf8rWepe8KwW1YTwMBhA==
X-Received: by 2002:a05:7300:430c:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38a72629b99mr1933600eec.11.1797503752863;
        Thu, 17 Dec 2026 02:35:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 09/21] libsmi: Fix build with flex 2.7
Date: Thu, 17 Dec 2026 02:35:27 -0800
Message-ID: <20261217103539.603366-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134552
Content-Type: text/plain; charset="utf-8"

flex 2.7 defines yybuffer as a type in the generated scanner, which
clashes with the static yybuffer array in libsmi's scanners:

  scanner-smi.l:81:24: error: redefinition of 'yybuffer' as different kind of symbol

Rename the array.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ybuffer-to-avoid-a-clash-with-flex-2.patch | 113 ++++++++++++++++++
 .../recipes-support/libsmi/libsmi_0.6.0.bb    |   1 +
 2 files changed, 114 insertions(+)
 create mode 100644 meta-oe/recipes-support/libsmi/libsmi/0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch

diff --git a/meta-oe/recipes-support/libsmi/libsmi/0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch b/meta-oe/recipes-support/libsmi/libsmi/0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch
new file mode 100644
index 0000000000..eec7a88e6e
--- /dev/null
+++ b/meta-oe/recipes-support/libsmi/libsmi/0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch
@@ -0,0 +1,113 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 15 Dec 2026 15:11:43 -0800
+Subject: [PATCH] scanner: Rename yybuffer to avoid a clash with flex 2.7
+
+flex 2.7 defines yybuffer as a type in the generated scanner, so the
+static yybuffer array in the scanner-*.l files no longer compiles:
+
+  scanner-smi.l:81:24: error: redefinition of 'yybuffer' as different kind of symbol
+
+Rename the array to lexBufferStack.
+
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ lib/scanner-smi.l   | 6 +++---
+ lib/scanner-sming.l | 6 +++---
+ lib/scanner-yang.l  | 6 +++---
+ 3 files changed, 9 insertions(+), 9 deletions(-)
+
+diff --git a/lib/scanner-smi.l b/lib/scanner-smi.l
+index c6c6e236..134d811f 100644
+--- a/lib/scanner-smi.l
++++ b/lib/scanner-smi.l
+@@ -78,7 +78,7 @@
+ #define yylval (*lvalp)
+ 
+ 
+-static YY_BUFFER_STATE yybuffer[MAX_LEX_DEPTH];
++static YY_BUFFER_STATE lexBufferStack[MAX_LEX_DEPTH];
+ 
+ static int lexDepth = 0; 
+ 
+@@ -89,7 +89,7 @@ smiEnterLexRecursion(FILE *file)
+     if (lexDepth >= MAX_LEX_DEPTH) {
+ 	return (-1);
+     }
+-    yybuffer[lexDepth++] = YY_CURRENT_BUFFER;
++    lexBufferStack[lexDepth++] = YY_CURRENT_BUFFER;
+     yy_switch_to_buffer(yy_create_buffer(file, YY_BUF_SIZE));
+     return (lexDepth);
+ }
+@@ -100,7 +100,7 @@ void
+ smiLeaveLexRecursion(void)
+ {    
+     yy_delete_buffer(YY_CURRENT_BUFFER);
+-    yy_switch_to_buffer(yybuffer[--lexDepth]);
++    yy_switch_to_buffer(lexBufferStack[--lexDepth]);
+ }
+ 
+ 
+diff --git a/lib/scanner-sming.l b/lib/scanner-sming.l
+index fc57408f..5b1c2014 100644
+--- a/lib/scanner-sming.l
++++ b/lib/scanner-sming.l
+@@ -64,7 +64,7 @@
+ #define yylval (*lvalp)
+ 
+ 
+-static YY_BUFFER_STATE yybuffer[MAX_LEX_DEPTH];
++static YY_BUFFER_STATE lexBufferStack[MAX_LEX_DEPTH];
+ 
+ static int lexDepth = 0; 
+ 
+@@ -75,7 +75,7 @@ smingEnterLexRecursion(FILE *file)
+     if (lexDepth >= MAX_LEX_DEPTH) {
+ 	return (-1);
+     }
+-    yybuffer[lexDepth++] = YY_CURRENT_BUFFER;
++    lexBufferStack[lexDepth++] = YY_CURRENT_BUFFER;
+     yy_switch_to_buffer(yy_create_buffer(file, YY_BUF_SIZE));
+     return (lexDepth);
+ }
+@@ -86,7 +86,7 @@ void
+ smingLeaveLexRecursion(void)
+ {    
+     yy_delete_buffer(YY_CURRENT_BUFFER);
+-    yy_switch_to_buffer(yybuffer[--lexDepth]);
++    yy_switch_to_buffer(lexBufferStack[--lexDepth]);
+ }
+ 
+ 
+diff --git a/lib/scanner-yang.l b/lib/scanner-yang.l
+index 250892b5..39f7dad7 100644
+--- a/lib/scanner-yang.l
++++ b/lib/scanner-yang.l
+@@ -73,7 +73,7 @@
+ #define yylval (*lvalp)
+ 
+ 
+-static YY_BUFFER_STATE yybuffer[MAX_LEX_DEPTH];
++static YY_BUFFER_STATE lexBufferStack[MAX_LEX_DEPTH];
+ 
+ static int lexDepth = 0; 
+ 
+@@ -84,7 +84,7 @@ yangEnterLexRecursion(FILE *file)
+     if (lexDepth >= MAX_LEX_DEPTH) {
+ 	return (-1);
+     }
+-    yybuffer[lexDepth++] = YY_CURRENT_BUFFER;
++    lexBufferStack[lexDepth++] = YY_CURRENT_BUFFER;
+     yy_switch_to_buffer(yy_create_buffer(file, YY_BUF_SIZE));
+     return (lexDepth);
+ }
+@@ -95,7 +95,7 @@ void
+ yangLeaveLexRecursion(void)
+ {    
+     yy_delete_buffer(YY_CURRENT_BUFFER);
+-    yy_switch_to_buffer(yybuffer[--lexDepth]);
++    yy_switch_to_buffer(lexBufferStack[--lexDepth]);
+ }
+     
+ %}
diff --git a/meta-oe/recipes-support/libsmi/libsmi_0.6.0.bb b/meta-oe/recipes-support/libsmi/libsmi_0.6.0.bb
index cb17a64f42..1c298df2b7 100644
--- a/meta-oe/recipes-support/libsmi/libsmi_0.6.0.bb
+++ b/meta-oe/recipes-support/libsmi/libsmi_0.6.0.bb
@@ -15,6 +15,7 @@ NO_GENERIC_LICENSE[shhopt] = "LICENSES/LicenseRef-shhopt.txt"
 
 SRC_URI = "git://gitlab.ibr.cs.tu-bs.de/nm/libsmi.git;protocol=https;branch=main;tag=v${PV} \
            file://smi.conf \
+           file://0001-scanner-Rename-yybuffer-to-avoid-a-clash-with-flex-2.patch \
           "
 SRCREV = "5e88c72eb68924263ccb180ba89e5ed66feb86a6"
 
