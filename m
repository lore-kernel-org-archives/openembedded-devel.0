Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17776.1797503775280892853
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VCizfuxt;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so665316eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503775; x=1798108575; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tXNnr3EYsAf1QkwkXYVsQIhCaSfVcegh8NSEBV44kPk=;
        b=VCizfuxt5T8damkNAKRM2uJ9hiGwPuWiJ13obWB2ixIw/Edg5wURhW2NccmVHtXeb4
         GFdywm1h2t1QlMxNXGRxYeRt5a8mtwioXE9sx+YsOvgBnLFyo3p2jbFppb6iaArPKU6s
         Y3EHVWc7ECmtcBwy51mlv1ZrONePFdjPbXmhs5HIUltQFDQn6CMieKE8d7qXUkNH+AMc
         QRusJUXuHD4HtznjDqDrBUnUo3FCBKM+9fE8lKsFNUnO+s3KXfdUrSzHb0zNOWaBy1l/
         Z1ScemhjUL1HE18gPcZURhq1OyJEwUY3nUcQ/HJSnE/sHjIJyU1LMCPCWvkZU1bwxdly
         nEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503775; x=1798108575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tXNnr3EYsAf1QkwkXYVsQIhCaSfVcegh8NSEBV44kPk=;
        b=yBCOK+r4ncHbOdLS8MObuMrbXGjgRstkAHlKY/+kUrMuoSwyT3ot5NgSQIShSWcSA+
         w74zA0GS9FFk7N6ZssYlG5FWQKtEJKENDOdFkNFuIGtAs7de3yMu0Dzr/FydbT4CkEet
         DEy2V46IdMGAHh785nqEw4geidUPBoX6kgPKG0mwjfCLV6U2QHuLriahkHTATV42Ujkt
         +xWzgmO5naaW1eMv9gIhDx7GRlxwTThlL49KGzN606Mgsc1uZC91R9U/ywD6+KBTpyiH
         1MlhTk7F3m0QQY22Uw6wLyzaIqe+pessHl7IU87ICPUOiaY3T/yO7coul40kh7JxHMO+
         OpXA==
X-Gm-Message-State: AB4q+uEGa2JqEPpjuAANjKObGRaaITY9uDI0dCqTL3ZvKrVl6T2q6RBz
	Ne0Lq/Ti9OPiFctVqs8uszOMXVeHzJYuMyTnAL1yuTrhNfUblIF/bE+OCPmf4L1CH8s=
X-Gm-Gg: AZFdTZd/Pl9qRalUKOW/lzYhoeeoWo3L/EjR0RntXhUW4tirinXi9EaEEvCrmkkl145
	RZLslRNzBsFCL5p4iYtfOjz0KltMnL5LMGAG6n/0sNT9xXYJ4t1/uYh5YFSCebvVzEOFWH12t5u
	eeE59HnoqB2a7E8i1nf/tthm5g/MPVRAe3peUQREh0NQ9C4OW6MVWWta7mUBcpA17cv/Vj/M285
	dqL8iykRAIrUnZjgw74kQG2kh4MtuMmKs9XHt2jkvGTk6tMgT6b/won+X7BnbKZQGeATUdYbAVJ
	pSZAjZc5s5asGwbLipKN5HlI5HdBwqmhSMUFA4fB1JfBweU2FX0vZVB1k7s2MxBM5mvBk6MnF/p
	lTruXf5ATOdfj58bcTAomiXQ0BBuQP9TaVAf60XiY1eyMJCcR5bVvu91uW/hBA59zb1Fo2+OWLO
	YtvXrCtoH11AUhxRFQkWpCxyanLnqOrwTfyG+emaiYBKnjBw9gfMHefibKS8Cdj1Sz1Ri2srgf/
	drzq6Wr+6hJcDZvALTNpZt1ZLTK/Y+lx+ji9DAVzQ4DdEsNJyKYEqJPDlc9GuGW7/uvvz8MtdTa
	OH6r5oUSsHDYpLH3YuZL6vVRWYIV8Na8GtBSkeVIAfJUxx9Dr3mfBXSeufPzqmLM71qwDZLgvF8
	J2InRN4te6JmJkCqdDF/okvPhruaghqWWBLzZJIXdsW1gwrIq6ggeIAZXtJnwww652+99qMOa9o
	D9/Gqc6tC+mE8Fj2h12tHosuxNVVTxSf1kCIAdBUV9zf2Qxz1ZRHsGMDoIQ9LUje3HRBhmRSzm2
	cDnz19QdBwV9RZhfSks5DOryc8EFxoSUIHVz7LmIHmtE7bc8lyF6da2MihcAHcG2snkBsQA1Rwa
	bV99TlgEfSY+1UdAO2gNJXp8sg==
X-Received: by 2002:a05:7300:5408:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38a725a4bfcmr1713381eec.10.1797503774479;
        Thu, 17 Dec 2026 02:36:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 02/30] python3-cchardet: Upgrade 2.4.1 -> 2.5.0
Date: Thu, 17 Dec 2026 02:35:42 -0800
Message-ID: <20261217103610.603544-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134568
Content-Type: text/plain; charset="utf-8"

Packaging and CI changes only (musllinux wheels, CPython 3.16 and
riscv64 testing); no library code changes since 2.4.1.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-cchardet_2.4.1.bb => python3-cchardet_2.5.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-cchardet_2.4.1.bb => python3-cchardet_2.5.0.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-cchardet_2.4.1.bb b/meta-python/recipes-devtools/python/python3-cchardet_2.5.0.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-cchardet_2.4.1.bb
rename to meta-python/recipes-devtools/python/python3-cchardet_2.5.0.bb
index 2350cccdad..f68037b9b4 100644
--- a/meta-python/recipes-devtools/python/python3-cchardet_2.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-cchardet_2.5.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/PyYoshi/cChardet"
 LICENSE = "MPL-1.1"
 LIC_FILES_CHKSUM = "file://COPYING;md5=6ecda54f6f525388d71d6b3cd92f7474"
 
-SRC_URI[sha256sum] = "3e3b0b9f11f24b66dc34997035e4d9c570594277e59c878ef004f666b3f45124"
+SRC_URI[sha256sum] = "6405909b3baea2dca12bac4e5d431b6d9779b29f828832f91fe3c644581b27e7"
 
 inherit pypi python_setuptools_build_meta cython
 
