Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10349.1797657125938880590
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XRKrcO2X;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a4e434818so1208271eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657125; x=1798261925; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nmbZTjnfMbC/qOjpDBpLQ91q2kABlGWYs8yiW0qjkoo=;
        b=XRKrcO2XOeK6ygtfcbZy2r896q1NWYfDSrOhNojEnA4Q4qynJzOE8qshS0wvVj9XS4
         qNpasezD63vPHWwtKZWDFUAQbfUWKRBO/7wg6RCOp9PvAcQ/oz3GuroTm7fT153R112m
         CmBHiIAwK4r+Qw/JUaPxzXD29Ru9xI8+6D/CLgsV3jsusKgktoYm2sLWnLKAumSVofcb
         ejj2waOHDZGKAGnuE1QWaj6bUxrFPJUpHegz9AZvD+iLm6ks/qVS0c0enB6+Q2rnKU5L
         cahhCZizKEAIHo15ncGiC30mTx7hN4ix3uIDDvOBna83GzflPliLbuMdqRQaOjLTkoZa
         hPrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657125; x=1798261925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nmbZTjnfMbC/qOjpDBpLQ91q2kABlGWYs8yiW0qjkoo=;
        b=lcVCJxUgraApqKpHFkBV8gtG0TkXn0NQ0VL5N4sWuvpqUfSYI/kOKV7FfY1Ge6XGId
         cYS0uhMuSEQvvnMs//CQUP1b4se6TBrKgClQNn5/LiWIOB0Z8hikGAxz+5w2zs9KnDkH
         B6LgweQcV+1v5ncUd+cdQcyxzBc6j9U5PT4pI1PvuuZI60arNd+nhR34XA78bpT5Oblo
         ufNevABuXZCdboGifvS4bG+Qn0i8xZjUsV/3b4LZx8GtE/KDlm+UPTQiZhxO7SOhxW7i
         JC7gN2B3j41dvJBLdg+TjmLO5IKWA+3p6RpO1u3OmhCdObVGG1QjnSnGtW2NJ0VYayV0
         3qRg==
X-Gm-Message-State: AB4q+uH/YUNhRKAYOI384j5fZUZhX0Isat42KnExSowaCrvH4OEL9D9T
	tX36S+QjHeYRwsfXJJwb8rcxHyByhfUS6K9sdkXHlivvnKkbZd5zrLyXLjTYhGTNEFo=
X-Gm-Gg: AZFdTZcxP2U+W6DVm9oPqbi4gl3KDB3Pa7DMOxR2JL2oD5UQ8keFnQVYgA6X2kmfFO2
	xV0aSh1Ecnvh8emrkm5aCoo8dqjavzTFLPahUpSKxxaEJoWUX55fbtR2wzIFx2JH53TPij04k7P
	+31zEsV/KzFj2gsu9wNJV0P65GiWIsrx+YzmE2mdBJoDVg1BO5z3e4koksFVU/59tKmWZsn1qW8
	VbhNwyT2v9mcM7w1FF6wNTcJyCQ0kSM2sL8Zoc/g9WLc7A0l18eGduu6+rVGbJ1TNKJ1tHjLJhp
	YqejMq1/i03Gv/a7UgT0esX+cbRlRc1yZQqYzNXUcuUMTuVAxpKVxpE5XIuxsGu5TyONhFPixqU
	5lNEOr0N0hcMNiDbnwjsKNteaiZJGeaWiVQT41ATQ58HPcXVbd/+Mymk0lKQi9zKYksYekuZ6ha
	/kC7kfF2CLsYxV+FINHgM7ijpVHy06/3vwkUT08WsIEz8XjckOHQkmW+SAzerwU/6RZDNh/B3h5
	VMXNc3YVFB7e/0GKH+g0IbjfQVODk+giMFlR/ZZNv/Yd7b1sOECN+FH4fnMJnnKThnrXq2bXO9H
	toFY/UpabdOGZPLPYrAj9kwXrzTuAaRRFQuBVwXUuby9hwgj9ON1F9ZK2U3X19z6pOoRfrjhSoi
	q+Wxg7ZKx5/l6oF7QHyMtogVkvyELcO3awDrNXXmDdfOvN/g4Kh3qnJn6z4zxr3hXURqS0Cno93
	e2qbLn/4EFwLftXIqCmqD9aFcexZonQ7Ka5Z8YfXDDJ8wa6YiC4fcty4n8LB9KdY4mTx6ptR8im
	yJ5sLY/8Msf8iRl/TNyMw0VUojgZR6eTlCawrsvMPL3mR82adDh5HzowbnikQEIs+PJulCZYgVa
	ZH76DrTWpdSFdsaK3dHa/kO98g==
X-Received: by 2002:a05:7301:ea3:b0:381:761b:f335 with SMTP id 5a478bee46e88-38a9a0a6d05mr1261745eec.6.1797657125283;
        Fri, 18 Dec 2026 21:12:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 19/32] python3-bitarray: Upgrade 3.12.5 -> 3.13.0
Date: Fri, 18 Dec 2026 21:11:31 -0800
Message-ID: <20261219051144.75146-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134686
Content-Type: text/plain; charset="utf-8"

- New util.mmap_bitarray context manager (bitarray backed by a
  memory-mapped file), util.prefix_xor() and util.adjacent_xor().
- Faster sub-bitarray searches, .pack(), .unpack(), .to01() and repr().
- Fix a thread-safety issue in .buffer_info().

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-bitarray_3.12.5.bb => python3-bitarray_3.13.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-bitarray_3.12.5.bb => python3-bitarray_3.13.0.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb b/meta-python/recipes-devtools/python/python3-bitarray_3.13.0.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb
rename to meta-python/recipes-devtools/python/python3-bitarray_3.13.0.bb
index f2a1d98975..409edb3ba3 100644
--- a/meta-python/recipes-devtools/python/python3-bitarray_3.12.5.bb
+++ b/meta-python/recipes-devtools/python/python3-bitarray_3.13.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/ilanschnell/bitarray"
 LICENSE = "PSF-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=8;endline=8;md5=6abe80c028e4ee53045a33ae807c64fd"
 
-SRC_URI[sha256sum] = "b0383158d7cbbf5268b5a1eec299c86333e8b0bb0e71cc9be808a75702942f61"
+SRC_URI[sha256sum] = "b022a531f1010e01f9d7336760243429684f05e2499d5c4c2ce29edb08f30e53"
 
 inherit python_setuptools_build_meta pypi
 
