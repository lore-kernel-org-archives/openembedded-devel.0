Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11860.1796296670474659679
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qskEyXlG;
 spf=pass (domain: gmail.com, ip: 209.85.216.47, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5783036a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296670; x=1796901470; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3tRQHuMIqOaUl1iXA4qf0xr0wtTRyT7+CH9jIGdu/Y=;
        b=qskEyXlGodNdb1NBRZfF6bhDLobfg8YCOTLPtBd0fQ2lgVLmFMIWN9XfEEY0QrqncX
         Pn2tkq1O05x2xvb6MewquLKMsohBOFqHWjv/WuWXUZ4b4e8UQHUCreBfcOSz08Jueyhz
         1Q05OpoEhKj6w/uHLNwv3w8yUwvuZ73KfRb6/154QELrX+AbAT64eB8NFEjcwtkNbxKB
         /o/CzEjIhjHd2JJLlolMdATpQ4miqOGXQM/05uF/lIrx+0JjH6wlMa2IzUrH2JwUXxnl
         sPVTy53pURhgMXEyncxoquh8GidS2AVBxPSOoCgJH7KzRezkD6o2WmJLVWNoONMcFk22
         0uBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296670; x=1796901470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3tRQHuMIqOaUl1iXA4qf0xr0wtTRyT7+CH9jIGdu/Y=;
        b=CLMwx8AAuHPr5361KsKVU7Up1glLRynlznbHoN6pFlw4VwldR/8WecW81eCexNzdiA
         5fsqbamXCSxAj4jRDkNsmnDU6MOtFkySqNSKePg1zUkjJDlKh9qazTcK4pGKMj+x5Yz1
         hW09q3MxV/yTES6BrJuAn7D8Hv6FNZI1xNHzW3gq47uh1odaxGI6azWllHeEsiTNXFKN
         czjxYJdcRPlCWdEI96gp3nKWbm9MxS7EoLZ/xWQjM7jciCd878Yf76XCNpgOQtoer6x2
         jULHTEqhNdJ01x9R5hKPsU75c1e+FeaqHBtpVCS6R9mjMzothzzi2E8qNXrwjFPWTPy+
         OJMQ==
X-Gm-Message-State: APuU4Z8OMR9ZD3pEvFP6ns7C6wSP2iZB/hVExWoNGmNA6154EOiQ/GF0
	TT8N7XL+vCegUREIUR0xixziPIJgzPCq2jA+YWsdTydpo1zaQexcjkPmHBQg9qwb
X-Gm-Gg: AZFdTZdDm8pY5XZ1A7AnyKDMJkxiNEmdCI8gjjsAnFpybEyYhbWV54815RvRV8ALls0
	3D/BRCIQtgQKeEd7Q5Mg3JhMQCvw603OZRF5HjuO7sKFFJXxiQuLSn58OhDZajzUskZ+yj06vbK
	chYMzHC7sU/jhbSGT59OOwvPHTN8cGY+KeayebQZ8Lkz+IKIGgi43laZgoVAqWbZ2/Bg/6opmkT
	CMn0XrGRzgL0ZDLgVs3kz5ngTQlbnGzPbGFynSo3neBoKhvM7MO64cZH7JuyF4otWbWDmwvIaXg
	PoXAD6VAMiwQFEF210G7d3/hOEhiTE6Nootla0ZY+RA+t9QmoFmH1Es13r4QXrtatFehYW0zvW9
	003A9wfghIhXFXYMPzmbm3Hj/Kghbf65eJCMqVsIlpun2Jhj73OKnBPj2mbZvdfjLjYFgvXJNqh
	5gUHt+8XivjM8OjX9FfRq+18qSjSZRFLLb5ghWlcy/WIyLsfahyD3vqNcVaxm1Ixox5VoTBfZrT
	SYVgbAkA1Qt4ylGouhzlAmLtAlO9qIlLYzNWXHTGC/X1pKkr6ta0q2pMQnPS/5gnAg2gSiYi1Ig
	W+Kpzb/Ly/gmgI115HKCGwk0KqGhw08y4HHwX903CKC0EWSXqevylugISN/uykkqQH+hzoX4XDt
	LwYqWRf9ncBHf+Db8kCiF3zF0Wr1rg7x0qaHrcqdnrV4=
X-Received: by 2002:a17:90b:240f:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b4ab19af51mr22016639a91.52.1796296669798;
        Thu, 03 Dec 2026 03:17:49 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:49 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-webserver][blacksail][PATCH 66/95] nginx: upgrade 1.30.6 -> 1.30.7
Date: Fri,  4 Dec 2026 00:13:37 +1300
Message-ID: <20261203111406.4182597-66-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133956
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

2026-11-18 nginx-1.30.7 stable and nginx-1.31.9 mainline versions have
been released, with vulnerability fixes for use-after-free in resolver
(CVE-2026-123634), memory corruption in HTTP/2 flow control
(CVE-2026-123007), use-after-free in HTTP/3 (CVE-2026-121810),
use-after-free in HTTP/2 (CVE-2026-123633), infinite loop while reading
client request body over TLS 1.3 (CVE-2026-118899), use-after-free in
mail proxy module (CVE-2026-113425), NULL pointer dereference when using
PROXY protocol version 2 (CVE-2026-120993), buffer overflow when using
alias with try_files (CVE-2026-125283), SNI bypass in client certificate
validation in stream module (CVE-2026-120967), and insufficient
validation in stream ssl_preread module (CVE-2026-123640).

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit aad4ebeb1980e75fc9ccaf19dc1404e9dd12ef06)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-httpd/nginx/{nginx_1.30.6.bb => nginx_1.30.7.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/nginx/{nginx_1.30.6.bb => nginx_1.30.7.bb} (85%)

diff --git a/meta-webserver/recipes-httpd/nginx/nginx_1.30.6.bb b/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
similarity index 85%
rename from meta-webserver/recipes-httpd/nginx/nginx_1.30.6.bb
rename to meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
index 73204da558..9c2ec8cddb 100644
--- a/meta-webserver/recipes-httpd/nginx/nginx_1.30.6.bb
+++ b/meta-webserver/recipes-httpd/nginx/nginx_1.30.7.bb
@@ -2,7 +2,7 @@ require nginx.inc
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=79da1c70d587d3a199af9255ad393f99"
 
-SRC_URI[sha256sum] = "3cf46f5ed7504d460125866b7bea99fb357f31d887e2e63b35503310e9b8b6c8"
+SRC_URI[sha256sum] = "2565b5c837050e958f70fb0f73c48e2bca4542ad349fd356f46fb0c72610bc6e"
 
 inherit upstream-version-is-even
 
