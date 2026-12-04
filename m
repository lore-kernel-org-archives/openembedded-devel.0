Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3730.1796409141922535416
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A6Jg1Whu;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso1874662eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409141; x=1797013941; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mH555p9OPh4N57d0bN/Bz1HZ9t8pS7Si6hW+XhALSns=;
        b=A6Jg1WhuHegH9NDxXcrDxd4Eqv8uezqF/lAgzfTStfmlP+DaFT+ZO1VJ/mfnWEqRp8
         FEqI+dwxQ6kdVBsJY+yKCTsH0dlqYkB3HSXXrDjRG+duthMePvk64MvEnoGnWFG3NYMr
         Wa2H//9ul3ntaFk/hN+GsTbHHif6sf/tzJaGRbf5eTdT1nPyD/H/eOjNkeIqoVld2p1D
         Vp7+Qvrvb70Zhy1HncDgOjEGs+oyC2Q5sUZgAUejYndd0lrn5iwMv2xSmli0Ac4QmF5/
         DP40CjUibKIXNFXxR+8WVdPP2eismjB8TrQ5kG/0l1XXsE+ReghBYVB4LgwqpWbilKSR
         TUjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409141; x=1797013941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mH555p9OPh4N57d0bN/Bz1HZ9t8pS7Si6hW+XhALSns=;
        b=ByhY2ruymeMGQp/pOA3yt3ersCqcUuLHYFmlTMvEA4OAv6miuM0FVPBzSvF7aES2BK
         mRrt06SHRjbMsPRMBNaA17+1u2YqEtCzDZcaf3zYNE6V0lLHlvQ/t/9nTZW8VrHxuh+g
         yoBrdR7igvvs4+e5NQUk3++ektyT3GojJd5sISQMNfSOXwqnZNwDP1AOxMemBC+z770c
         hw4P9hpsRDy6LmJEO9PzFT8cYesRMAbTezCZ0FhebwVZEEV9MiZehJ1yzov664hZwLLr
         xKSl4jykJeo0/OyFmA9qbu1PsRnNO6UpPyigf2TptRCnf4HwY8BalhBId3jT0cAutH2D
         wl4w==
X-Gm-Message-State: AB4q+uHJ30LbMfLAakxjSyxjJq0LHCh2XI6jrD7g883kw1gC4d43nVrT
	yHQ+N906TXBwrkEAqDj/jHK3Li1W7BIO+8BAvRKOfnEzZNQz6mP5le9GnkRXPMip
X-Gm-Gg: AZFdTZfWJ1JoBUwovSjLhAhA3IN8hx5nvHzi2E4LeRfxK1bZguJk1p/1i109SF9wyTd
	N1RPwe6MW05D7eUsLVqj4pyUJoAYmGng/mNkzcO9Hc+g0JWwUUW/kyF5AWjfubJUcinLVRln9Ed
	qZYi6DSlI6ZN7+2cpOjLQylmXT7pxfpqUYlrrdepU9rwLCJiowrvJI3vX4CFwheI1vV1dRQ7LOV
	0oCVgJOVbIu00MRq6bjHsvbhFNOXL87jGn1FuqjNpFgqBR04TxJcWabDlH9tPF1EwRxNUmVPOdj
	AT+3+39YiDyQpVGbEqTFP4urhRtSIZ3JT02xMSJzeTWoXOXHSsffp0b3jBnCG8sFC6MMNC2R3it
	kfuq/t3a2eVEiA0o5RfDcXv8E5mOBkB/Q5fa6dMtCSz/yfoJqwlG97mnU+Z+sI/OF+9BkOhOeQG
	5ajQdk0l/DZYVt1Cj22l4sEWpV85fSC8ecjAT1lSWgyYnAL/rPfxGs2B1H5DSlO3OVja6UIjtr0
	iyCcEt3p6QDLiU0BNeee3y200UWxhHmST58HsJpon4BNgelvsx/k7v0ZcMWLpCkyrX2WBChLqsQ
	o/bSgQ4xVSL6GJSkbHlfqhwNJBjpXgF/MzcAmo4nGOePa6NheL7GNF4ZKF0FnuGpHKdwDN5zqkI
	9LrCaCe/LmSHqi5jkH+DZl0mBiMbOC77RW1jSvcKgwcn8Xc5gMeVZbEsBvaoCbyGmBhyrZX4Ulc
	W7r/2Yc2HLa7Q3xqjFyH83QPnzMSh+9OtVF72C8zgeKRNchKzXN72VMyCvujxkkNVN5KltLdR4+
	HjMUDycKs0Bhny8voMfBne9k31bes428aNGeSWtfB+ry4K2ceCJUsEEDe5JIp907one3JR5bNj/
	7c1j
X-Received: by 2002:a05:693c:69d9:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-387521619f6mr2277501eec.9.1796409140786;
        Fri, 04 Dec 2026 10:32:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 05/13] libcbor: Upgrade 0.15.0 -> 0.15.1
Date: Fri,  4 Dec 2026 10:32:03 -0800
Message-ID: <20261204183211.546018-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134043
Content-Type: text/plain; charset="utf-8"

Security fix GHSA-395p-m7q2-jqh7: use-after-free in
cbor_array_replace(), cbor_array_set() and cbor_tag_set_item() when
the new value aliases the replaced item. Also fixes a NULL dereference
in cbor_copy()/cbor_describe() for empty tags, cbor_encode_half()
rounding and code point counts for indefinite strings. ABI compatible.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libcbor/{libcbor_0.15.0.bb => libcbor_0.15.1.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/libcbor/{libcbor_0.15.0.bb => libcbor_0.15.1.bb} (88%)

diff --git a/meta-oe/recipes-extended/libcbor/libcbor_0.15.0.bb b/meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb
similarity index 88%
rename from meta-oe/recipes-extended/libcbor/libcbor_0.15.0.bb
rename to meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb
index 7789c9d871..7f07ae65ff 100755
--- a/meta-oe/recipes-extended/libcbor/libcbor_0.15.0.bb
+++ b/meta-oe/recipes-extended/libcbor/libcbor_0.15.1.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=53e9bdfc4dfb4dfe40cd444d3554000b"
 
 SRC_URI = "git://github.com/PJK/libcbor.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "cf5bd4bd293ce730b9455fa9cd822166c3dc4599"
+SRCREV = "c93dd003c7460b19cef70404e466b236927934c3"
 
 inherit cmake
 
