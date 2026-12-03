Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11893.1796296741140831295
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:19:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FSMFSzJr;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b413997581so9647616a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296740; x=1796901540; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdJ+JZY16iP8DW836yySVCPF7zFhXxhqg7b8xIiiX5M=;
        b=FSMFSzJr2BCqlUaBHu6GmGxiQ87aZEUxvsESX4b8ajWVbtZ/VJDv4jwaxsA1kMHYJK
         RNS0+MsdOtZyaRKXbkMZO4qfXAJWrGWagmQbRCFbee37yDDPtGRt1AprS0GVn+XPiFD+
         gcedf2k5xq51UlMOSQFeACpl6t2cljYVfhcILQTSOxxeeGayILAPpaPwz3b7i9NxnBLv
         YbVuiiqmTqB293rwD1ND5g59qf12QJRcG98cYRwi0DsqBOlLCUOd+9uDpXkdIdiLBiTC
         zeTC3ZA+VrzzBU6TFWmIabxdk+5Vmo8OUIY7faIKI2tGte+Vw00LGJ2cWhCyiQZIztel
         v+GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296740; x=1796901540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdJ+JZY16iP8DW836yySVCPF7zFhXxhqg7b8xIiiX5M=;
        b=BdwC8FolOWrL9fn5JhyVwrkFZveCzTrO5hdJt7KyKjYdOozkt1qsN6rYVU1g2nGbl0
         NIV8t2bwSfbl/sFOaOB4EhMLhSNrQG0yXNh09aWt4JHaJ0TuELopsRtJ3Zsbt+nG/53F
         03SL/UecCKp9SCWypuBRN6JMk+rBGNJyTsdlA60ihfyH2cQtAd80q9lJAkPbHUsmR3lB
         yIohvi+4YP40RKggKlDiWFMTxTmk+O3q0/BDzo0VxgR+lrrSgmVwaob76egVk/qXbs9q
         xN5XO5WNdfwyFstunzzHb94UctDUnJinvSZuKvYCKnuEwgV68ghVlmkAk+4HChhpP3xk
         +kDg==
X-Gm-Message-State: APuU4Z/uecqHqM2h0PylMzRhZLADEe2n3xt5bznLTyR9CUqS3tc+4tuN
	2NAOBDLjhfnPCa7TAoeMozNUEXblTv3s9lkh9K5gaJcR/0RwMizZ0F3nUZJH6FPp
X-Gm-Gg: AZFdTZeKLS7XkIPDXTAZh/sRipTbxcH/eVC5IghZHTGhCurzTRN3rU7WD+37+aFroZN
	OWc7ehkcJhFMxfbfu8pW8ihcBkuBon7Eho/1Q6lnWpYJrDvcXXJFjDHBaByHEBkETOYrGJc6OOU
	UO8mi8qgLyPnR2Y9Sxkbo3lM37jomawyjaUVZXPxtn/mRYP2DkHCsK1YHI55t81k9xd0wSuhT+z
	F0zextUSNMo0RBEqAq1xx8elFvTopDzBHvwtIUseyjnE3STzYjhaqkX5Rp6hiig2LtykCEwlzqX
	RCK813rBz6jjercn1nv61NBjZgcUTNxBywvZIUh6QGy/fQTVfpbGRp96Qp5WCEegpf4ezk9sJKP
	OyxVJDHycX/d0NHhihi2NyiRvL58x6UANuWr+3Hh6wNGKejOtli+k+ZCN1FLDl4oCwENo8QuST1
	FuDTo7AHO6qQwuYYNzk2BEpLJITemtLKBhf4JI4Az53rlXfzlAhP/Cdver5KHLRuclyyFxF4cix
	MdbaiAoHtILgBDwijUi3eqX9j+gYQN8IvMWFUq8udOwOhEsFBE7SvIHc/uvlp+qL6QyIslY8LBI
	zEW++pqBxvx5ElLcHaQrr9FL9X+wUatoCmcqrttpNcpoBpCKD4CTLnmPnqMjqezqBCpRbkXCGJQ
	SAZel2TMWbcW+WyzSWI4sxw==
X-Received: by 2002:a17:90b:3d92:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b41c8e1711mr35368241a91.15.1796296739519;
        Thu, 03 Dec 2026 03:18:59 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:59 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 88/95] libcbor: upgrade 0.14.0 -> 0.14.1
Date: Fri,  4 Dec 2026 00:13:59 +1300
Message-ID: <20261203111406.4182597-88-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:19:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133978
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/PJK/libcbor/blob/v0.14.1/CHANGELOG.md

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libcbor/{libcbor_0.14.0.bb => libcbor_0.14.1.bb}          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.14.0.bb => libcbor_0.14.1.bb} (84%)

diff --git a/meta-oe/recipes-extended/libcbor/libcbor_0.14.0.bb b/meta-oe/recipes-extended/libcbor/libcbor_0.14.1.bb
similarity index 84%
rename from meta-oe/recipes-extended/libcbor/libcbor_0.14.0.bb
rename to meta-oe/recipes-extended/libcbor/libcbor_0.14.1.bb
index 7d65688384..c2eb957f3a 100755
--- a/meta-oe/recipes-extended/libcbor/libcbor_0.14.0.bb
+++ b/meta-oe/recipes-extended/libcbor/libcbor_0.14.1.bb
@@ -4,9 +4,9 @@ DESCRIPTION = "C library for parsing and generating CBOR, the general-purpose sc
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=6f3b3881df62ca763a02d359a6e94071"
 
-SRC_URI = "git://github.com/PJK/libcbor.git;protocol=https;branch=master;tag=v${PV}"
+SRC_URI = "git://github.com/PJK/libcbor.git;protocol=https;branch=v0.14;tag=v${PV}"
 
-SRCREV = "6730c20ab487c0b4dc5fb3fea918937085355bac"
+SRCREV = "4218162778124ab87b108bac3456aecd6d9d1938"
 
 inherit cmake
 
