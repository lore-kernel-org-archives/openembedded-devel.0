Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2061.1796344058953224387
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=r1XIsjTx;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb2893531bso87873a12.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344058; x=1796948858; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2fqOIKhxSVYcVnZ6VpZ/atuc+ltVWC8Qx3IXjEqkA8=;
        b=r1XIsjTxFmAZRQeQC8Sz3jaanHu683tYU/qD7XUx+tfi4YHnugyUtuykIrAhxIpkDd
         xOE7tedkBtPb1eBO54wmIvx3qk122sifbHWdKjHi/Ksw/aVqy5fQRjpq/Oxed1t3wml3
         OYdhep2/s4VLaz2aO8NhsX1GnN2BrWzGL//5rx4bsqgZ8oqKP2jx5o2JXSXfwKbPDxTx
         WKlCCL8PH/VKb4OoHorhHUm1PNNI+JaPDoAu+KwKbJ9VD1uhCKwAbOJ6V9OQk2Yf035u
         GdxQJti8YUmJHgfyuhPS/bSsITUq3XYOXAkMPtwDicBFdezQac0ymEhdSDGwfbH43IpR
         8w1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344058; x=1796948858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t2fqOIKhxSVYcVnZ6VpZ/atuc+ltVWC8Qx3IXjEqkA8=;
        b=g7pgTLjqLOoN42fY19SUm7/X4I1pBWsBUd4hYIzQkZOsHM8fpeK3xVXgJFOAYDzWx0
         iCawbBZ8fm5SFRF9RCJzdqfbS+DlkeP2w695Xh2s51oX87aPdK7qNSwF3z1Ipz3JnTCS
         z0jnzAMLn7mmm5ZkZjYMZrNj1QAdalN2duDmU8eCz/PgUep7s4v+/Jiuz7M5JXmqDEUN
         yfCXeTXzI7+CxxiqxMPHxHBQ+G0K938y/Bcw1G/29ysOllklscjZa8xoP84PcfEfz27u
         xl46guv8WR9FDDGRFJL+4WB/ur29rCQUVdj+KQNhpS7p4J/x2xHVXEHBfjtvoOTY34OK
         Rngw==
X-Gm-Message-State: APuU4Z+Yc36bLUlmDeqdtNGYj6XxyhfLBxnxcc1qat7EsHDfaz2cLx1h
	jLysK5G9NlPCEadcss2XsPgP017IWzNOAZlBluYppwaSCLVVNH49rYMvJ8kZMQ==
X-Gm-Gg: AZFdTZdI5vuN2lV37HDrSLkMLFi4/RonRPZrGhZxZV5zu7XAoz24GxsKbMfgsxsoC+V
	/k75bVOTUPiv379Ta5XNyb8NVrOeNbZbcd2XB9iXrFhMVnEQxKgv4o2/N6p4dLGLMjOAkuVNsS0
	OLVAhG4ura1QECaGq9wtQW/9TXB5lY7Oxkxld0bGbv/46qX12yElmORpBMscqx6U2Kj9jezzlZW
	xan64n1PlrkNHssOvpZRMrGIJ0ly5yWwRm+dEqljks9qR6diTJGyu7gNefrU4M1WvbMfhFFydQC
	zom4QsLmCRnCg/R9oS8qKj7py7DxGC1cjQDjHN+smHRYDWeVcodwJ0HlJsy9Qs9O7SS1vNHkt8R
	dUnkNtQMxrYq1RSXFNeiwHYEgXDLLkoEQilQPoet4/MkTBDpoX0FBiUA+kTJKz9fmF5ebpevLxB
	rrV9LiQogvADqr+s0QgCrXYSJsxWLs9IPYbYDolLxlH3H6oWOw4R5vMhUadx5NVsZ6zQcZRGIMs
	HoxLv8LVdWLtmv8EeOQE+4SsOtSEtHfwEhZ/Z394r5zgqQkteeDqCdvNTOrQxD9PbAGMZEeNBQt
	fmrLOjS6XJ6OrfqJPPR27xGsWdzFdv2BIbNaKdw1PjiRr66lYIeNe/YYTA2Esa59C548oqCYrpn
	CEBYCP7Fk/g/4A4a2a84qfA==
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b5e0649eaamr196398a91.23.1796344058270;
        Thu, 03 Dec 2026 16:27:38 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:37 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 4/7] python3-wrapt: upgrade 2.4.0 -> 2.4.1
Date: Fri,  4 Dec 2026 13:27:20 +1300
Message-ID: <20261204002723.1372667-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
References: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133993
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://wrapt.readthedocs.io/en/latest/changes.html#version-2-4-1

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../python/{python3-wrapt_2.4.0.bb => python3-wrapt_2.4.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-wrapt_2.4.0.bb => python3-wrapt_2.4.1.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-wrapt_2.4.0.bb b/meta-python/recipes-devtools/python/python3-wrapt_2.4.1.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-wrapt_2.4.0.bb
rename to meta-python/recipes-devtools/python/python3-wrapt_2.4.1.bb
index 18d533f6e1..1baa3b6552 100644
--- a/meta-python/recipes-devtools/python/python3-wrapt_2.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-wrapt_2.4.1.bb
@@ -8,7 +8,7 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 DEPENDS += "python3-wheel-native"
 
-SRC_URI[sha256sum] = "7082fc1f94b020ac275870c4af71b09cff22876fe6e9c4c0ad01ea21d217b288"
+SRC_URI[sha256sum] = "fd6390aab9e8aa40c52eff3c180f098e8d9f5894b1fd4c4fd2c207067b33ed16"
 
 # python3-misc for 'this' module, python3-image for colorsys (test_deferred_patching)
 RDEPENDS:${PN}-ptest += " \
