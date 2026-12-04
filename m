Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3895.1796409175238744263
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a8siYsmx;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so2900686c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409175; x=1797013975; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1D0anouoVi71zZfcjG10XH+Mz6zhv7oPobDbOrfqxqE=;
        b=a8siYsmxbh35RDkijf9VcmGnVoB/88X37DVxOmCeW4Zrw5oVhrY1QUhT1mpLLIavuC
         cIPljJpTqoKus2N+RNx50GA+u/Ce29GFOvN0guq0UoA0Bzc3VLRgARTll23aujmCem7x
         SAd7sWtDqxOdMJb6TXzkE2X6FqH2jTbqIl0a/Lm+VsF/pImRNoRAoQPv1BcnFUEMDGLl
         ep7QZhg6MPPZSodsLFlcBodGYhHRfKsfqXsVE/FLcE7pcFrOQ8+8wB6bDthYExL0DcaH
         Luzz3Kcnirhk/i7tGoi4GzNtZ7Uq0xjfwX4GcIAy9eAdXWTyDGmTCe70C3NLfLdsrCTh
         stLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409175; x=1797013975;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1D0anouoVi71zZfcjG10XH+Mz6zhv7oPobDbOrfqxqE=;
        b=PvrSKddJH5C6BpEQeeJkQcrfyStWHjF5FUSItXkRGWzVGHFvKu2CXQ/fHIBuKOZU1o
         dRD0ay0fEWGhcQln1pDA8C8Qj99W79szKpGVXGZJgFiyugg9hf4OUAXy+v98Zsn6bUBQ
         Wjtoc8ULMzcEv6a7HbArt9mTURk4a54ENi8HppL5Ox+rlohH4AEh4ATdIDwYw/wV/sRl
         YBDMhd6nm3lA5EFJljBy0NRerz0hcShnTtMokaXcE5925e3vj8pFyf/BCc660O3rNQUw
         SZ/S+682I1bA9awyTMgBF9Tis2IwJNhZQUbbc39qQz60AozmXaZKWoLr/BKJ9ZC87L4v
         XJug==
X-Gm-Message-State: APuU4Z/eXIkk/6enfh67Eqql/stEJjfepaK9owtXlmAmb7yXwQK1IU36
	1dP3j6OWYBv3RwOr3tf660AjrIljYOaO7WflT7GYsBQsJaoAZwZc1QJ+o7ljBl2r
X-Gm-Gg: AZFdTZcN1ua+PKyJryrOYX4rh73e3DxKVkjZEHIy671A+xbUiova/lj7EmQsFLEXwdJ
	gfRw7jqZdU12HubthTxSlvml5AyCv9gaEuJNVh/FNWFRXOeG+7CRUNmGgZXvkA+SKyfOM9xgXro
	NCcSmJ0ZKA1kZ1JsrBAWyPN6NUnifDPV2uJZg/QGBE12RcYQ2MrrhgDnf+tb7uyNhQ/QOlZylDK
	DWuBpHtr/LSDFzwzvdBEwlU2DVi8ijJyqtpze5qxWa2hskFcN1jQX/0dQJuRA3ahqHmylWniDbu
	LyEy0uaIUnIzH/x3e7YAhvtOrNQ+uppXtVR0vaUPyZdaYL2MfNMK7JggeTXm4Gg49hY1IZlNQaI
	h7nBCZ98fY/xOKZgOySj4xsvmhL7v5ZlwutJP7ASGNKp5ps3q6ALDeKILrC3QYplWJqpHfGakkW
	zXFRzQcflkU3ZG2GB5UVWo2DOkjA0nL+swcvCw/wnXbPVNcv7PuAaXF9FZzscDMx+VzJZtR4bSD
	N7x/6XSvX3hzcGEXh25EXxBz+XS/uXS3bD7WUnyfWTcclmNT7/bYljBruBnliZeT5Jy3GmYvvVP
	kj+gzxlQInaM3VGRqn8Cs1d08QzLww2rtrG9Jb+m8XKwv5mgEL99nET+7b6sYotSLpB+xapQiCE
	l7yOELjcVS6iaf7nP0Dlofpjk64EzDjKnUvq/zMh+q2g1MoS71n2ywcA/W0grPQGWxEpN4mCPQB
	cM1dmfQCmbIKR675cDxKL/CxV95BDlRW7DdryGYw4FmWSCiq5Is+ezwNkrwKS9tXbvmwkk1lLXW
	vyfeZorxyXBqhkUlbHO4YihHsKeUiiUofYlUdLpAn5iTD3lR5vpdDw4A3LxZelTa2jfSvWyYr37
	r/RH
X-Received: by 2002:a05:7022:b191:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5d705bd90mr2814407c88.3.1796409174620;
        Fri, 04 Dec 2026 10:32:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 08/18] python3-google-api-core: Upgrade 2.44.0 -> 2.45.0
Date: Fri,  4 Dec 2026 10:32:36 -0800
Message-ID: <20261204183246.546189-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134074
Content-Type: text/plain; charset="utf-8"

Add an error logging feature gate and transport attempt logging for
HTTP and gRPC, add shared universe_domain helpers, and restrict
DirectPath to the default universe.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...gle-api-core_2.44.0.bb => python3-google-api-core_2.45.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-api-core_2.44.0.bb => python3-google-api-core_2.45.0.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-google-api-core_2.44.0.bb b/meta-python/recipes-devtools/python/python3-google-api-core_2.45.0.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-google-api-core_2.44.0.bb
rename to meta-python/recipes-devtools/python/python3-google-api-core_2.45.0.bb
index e5be0613dc..baa1952fad 100644
--- a/meta-python/recipes-devtools/python/python3-google-api-core_2.44.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-api-core_2.45.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "5ab9a396965c1227d7dea4581e562b7018aa2bca96d2de0be5eb70dc9c8ab3a1"
+SRC_URI[sha256sum] = "d965b90fc29e1f8cd84a6e4af2154fd008dd6d74b5fd322e02c6b858cfcac355"
 
 RDEPENDS:${PN} += "\
     python3-asyncio \
