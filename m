Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17961.1797503784250853989
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ExkHbxWa;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso553763eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503784; x=1798108584; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXJs1OjGCyw9gYqN4m05PzzVWgr7WK0rw3AWrmTsT2k=;
        b=ExkHbxWaMlgNMNAA9sLHQVWRIS6SQBPOadSFzvpHxB2/m3Az+Dk0LsayHsyLSEbHPK
         dAMr5FhEnXjS67qJ959vaVw4bZtScGqItxoye/kuyAv6Qz9u3l545+UUK3q+07GnosQW
         6PMZt2BsOKq3tyOHTb+iqid9KLxS7s51r+gC4wzEqH1TjsP3cSp5Uxsr8pfJVrNSRNkh
         gu47u/H1zrIbmG8dGmwObO570FLJi/vHGqnO2P18aMJJsYYQWuKizg8dF3BsWvMhhJXV
         MLJ94hV3DlbL9YCjsqEJdgpmEi8TkZtk0bAfdndtPTFm0gOVK4u6AA2mH8S5lnWBJmAL
         KgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503784; x=1798108584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXJs1OjGCyw9gYqN4m05PzzVWgr7WK0rw3AWrmTsT2k=;
        b=cRQ7CFdLkyU+Sv4TVRrFh8xV2CLlpZeB2CNXjT5X6+BTDiMH3ZrIPofojpwfCuGpIh
         3vGoGc43DGec/GSDuEuiwZtg69UjBHXWegOUcftC/jxiZ5FjCzCEbzCzPkxVe85wbLIk
         o4SBAs2OcllHwxYr8zxumeKbaP+9YZjmhBNhODITHa478VZF+yqSocIrdLFJGAmlvuli
         F4QGhlEnk1JUPIvLrHVXKqn6IixRZSLJk3PSzRm55/s7qZGQxg7pZA8GokKXWKNqTLK/
         uptmQCRbxr9RsUhCffYHgzUscUbfWBFL9ZiY6Si13RdjutpclPRf4jyYZxnJQO89bIca
         UxOA==
X-Gm-Message-State: AB4q+uFhdzppH3PzgdiXaZ8n7gszOF8DEFR5CrasOZPxbUaPdXcPvwuR
	/ydZqAdCfsP4amrgY/MFpqGRtiaTmPu1OCYWyqR70aiK0rTEsxBAto9hPUeYEsJEcDc=
X-Gm-Gg: AZFdTZcgHEEIMEbFWguhO0iIUDj5duczGkogF6GT6Va5ZQx9uJ7+TVYzSGQrJTmTW6M
	oqbLRfvhLgIbDs4ycllZzM2Yx9vzZJfirIaq/SWxFs+YBPHB6PyGSdGqJ8kZMXYpFsHwGiSIXRi
	RohXofM7zDT97qJ0czWUxbLQKAtZ9iYUTnOgA5PDC5gai4hoF3ZyLu0C4sWDCjOwzEi2Xww15e3
	ppxG4fu6mRnX9+xpoYC21TRgZ2wF3l2RHGdnkUwEobOxbj2o163X2UM+LJdgD7M4mjS2H+2lyd2
	S3Mwf6jz0fGuu91FQzR9QXO4XBoMqlqMDHgxDUpOVBPNoEVBBH+fBwm1bUcivjEN1e5zTfLXt2r
	bnRY026MnT7G+Aro50zeq4VThdQEGqgHDl4V/yKkPprvn/LMFDqAefSfLQKJjf2hlnYkw2k7Jhz
	VM7YjI/66DKZyRVAF074pCTVd9/ASz0Sc0gcUxpUjohPhHoIee5woJZWCOyo8g86wCuOIplePuY
	t2i7I2oQKY0QDodEavR3ajQn7UoKXiBYnWsrPZP/MIFcgQzMZcWUGIffS5s1wrs+cFpACOP7KKR
	4QY/oGC5Ok39FtFUYnioO1bY5RaDxBC2VK+hnxQiTgLKcXXC7hH3L3dw822wgGCsz8IseTT0HCA
	XsRkiNByD19WC6P/8/DPz2TooTmbaddoyq6RUrCuFVlGpoP1XuwrNoz2LYmSUrV0eI2xVW6T74M
	BKC4OAc5IrEcO10fgDmfQuYRxLnn2v3AY5Tw6+35OCTaz4STRjCoKttEqV6tWR1yOwMifOOD5Ic
	AM0v/9ZH53laFForOlKclibUK4vE36t62MRBfS/cNmsKukdx5rIpiQ4XM1sR8L+nxB+mxiqlIl/
	imjmKEifcJQ4OJGrDuNVSquW2BgLQ6vPp3BiyaY9krQ0mXs=
X-Received: by 2002:a05:7301:fc07:b0:38a:37d:d600 with SMTP id 5a478bee46e88-38a65931d5amr3039968eec.14.1797503783455;
        Thu, 17 Dec 2026 02:36:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:22 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 10/30] python3-flask-socketio: Upgrade 5.7.2 -> 5.7.3
Date: Thu, 17 Dec 2026 02:35:50 -0800
Message-ID: <20261217103610.603544-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134576
Content-Type: text/plain; charset="utf-8"

Documentation only: docstrings describe the new server options.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-flask-socketio_5.7.2.bb => python3-flask-socketio_5.7.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-flask-socketio_5.7.2.bb => python3-flask-socketio_5.7.3.bb} (79%)

diff --git a/meta-python/recipes-devtools/python/python3-flask-socketio_5.7.2.bb b/meta-python/recipes-devtools/python/python3-flask-socketio_5.7.3.bb
similarity index 79%
rename from meta-python/recipes-devtools/python/python3-flask-socketio_5.7.2.bb
rename to meta-python/recipes-devtools/python/python3-flask-socketio_5.7.3.bb
index 81479e40da..666cf182ad 100644
--- a/meta-python/recipes-devtools/python/python3-flask-socketio_5.7.2.bb
+++ b/meta-python/recipes-devtools/python/python3-flask-socketio_5.7.3.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=38cc21254909604298ce763a6e4440a0"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "6b2f967f24f693f2316d108b2d2125642db856b2681c12e60ded9bff1b8035e0"
+SRC_URI[sha256sum] = "0cc9da2eb48363acd9084a7a87343db7e7093e51a79d57c6b6d9ad99b55a22a7"
 
 RDEPENDS:${PN} += "\
     python3-flask \
