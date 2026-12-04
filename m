Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3875.1796409148319097627
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C/g8/nl5;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf7625cso1545039eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409148; x=1797013948; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YfKSd7ISfFWAeMNPyzmZjM7ZsqLWYaBsaChkj/+Yfw=;
        b=C/g8/nl5+QBLwyrh1miFWiZQBYpYPJBa8V6lKxPc7rf/GQhqJiHPdqPngEqLFiESHa
         OAwV1eecDw80YbHfkjOFpUbbtG8mGzosZPttk6OxJIyHA6A7HzXd/WtvkY3pcUKgp+gR
         LEFOEJcJvxYOLpizgm3Pw6Ix75tkznGnS/1lKLFeodylPr+VVsqKminHB/1Uf6o/rl/z
         8Cc2Gg9L4da7VvftMrpxhvGgPfZ2MqYk8HJjrvo7r4gcMnfCLM25jCwVIlTqcMSrNKCV
         y8xLPCjPSj7udg7d7lG04dFOOvrUEAUH5JMw4K7rQXImOfRnsir4Nv3PUSz3Jhj6I6fE
         Udkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409148; x=1797013948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YfKSd7ISfFWAeMNPyzmZjM7ZsqLWYaBsaChkj/+Yfw=;
        b=Qb/r/b1JFF1eAtw3NwmQemzQZ/jKlIU79U+/z1PQwWqlDdAxY8sowtnBlOx1TKJXrZ
         ZpZUTO/4N6uHvHdfrEXz1QPbTfzsoU5z5kUK4N1Gdyrjq1CHxDKlQYgCr+MFukMvS+/+
         GkQ8mTtf6EG5JETwropw+71v21r7EDUwzoBm27ge9btHgh96O/HUyY55VI0mdgR5/kPT
         2wPznhxklurfnNWurkhS002Z2bS0mCU8g5P0J6XYy/Htshs8XeUrTkod2+ajw/ZBP5n0
         GoTygNWlaeRV0hqgoCorJVARY3pnV9cRTkc7gwDjfnvEYaFgJr9a/lcrcbI7d2/HhXCa
         S4xw==
X-Gm-Message-State: AB4q+uHh0O5GD/TD5d+s1Z6N62m5/OXgd/hUXbPaHVviJJErisWDGMD8
	qNwl+t6kwYdOLjT94Ms50bXbal07NQS0mRJRtW2g/im45FRCw/TFU1aBCd14Pic6
X-Gm-Gg: AZFdTZfz7P5CgWJSwo15L9KgVYlrR4FrkenbwJLRp929l8FXbyJlnBMQRXQ8V6yZCsk
	5ww8KTcKyCB9mK9Oq5qZ1uNsFeyYryHhVh3bk6XmoIlpf8AKbPpeQwwH3sDf+o4UczgfBcC/td9
	WAuutPuThTnrtcGi48GwjyvRrodBcoHF9AiyeGLNqyMoyXi4dDbOIcrDR6WXpG8otn/+wzVy5P0
	ErxcJXUNoEvkbLDicfWQ+xX6O38kawn1mhV1xR9dfe36mj8jgOt51Td2XonUBomY4VqoEdPOJBz
	AQQbSQ2R5Gs6fQtc3kJ2eyeMuDcm3ug6mXE50KqqeA8xLwAcgmzCRQlwg7x6d6Q1sKJQKublsUh
	Lq9LQfhHmmtbangnazMFUndlWZV4MmnTJaM/ZhWttCEWDRhjy67KUo3goMp00LbATopzEWPCJ/c
	QvW8Tfxro9eySEj810AZ8SkqvfMf+smbSvWA6PCdwagqArPDJ8lcieO2BnwordBcxV+YRRwgkvV
	si2dxWamV/ZjbjdZnEH4HYm76/QK4lMZrlxOVWrdHFNcBLB7/jlJ+xJPXMI1XE/hrtdi4IBj2DV
	UQ7J08kMiwkIRhivotREGuuntBFXYTicKjauUFknjPDF7TaahHIdnrrZ/D+wiUOzF8AupDnsqVC
	f/C4Qr9Pnx8mEGj4Zd1xrzdXslXBkh6iEWmSyaCRhKDJg4rYV6PS67y/yJSVHrWqvPKmS41U9+a
	4rFPVmfWex5XsJgxheG+i8bFElrAqlbBja0t5t6dN9iaxTD9kb1m7Jj5WpyB3ZPf4WrdHAFka/x
	H3QGWavDpVPdCIlkDAUquxZSndyntcbONYJrSdo7Rqu3WT6ngjzzGb7OHapt+lsNIjfeL7kN91E
	vIPO
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr2806763eec.22.1796409147473;
        Fri, 04 Dec 2026 10:32:27 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm11189231eec.14.2026.12.04.10.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:27 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 12/13] cmocka: Upgrade 2.0.3 -> 2.0.4
Date: Fri,  4 Dec 2026 10:32:10 -0800
Message-ID: <20261204183211.546018-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134050
Content-Type: text/plain; charset="utf-8"

Fix fail_msg() and cm_print_error() not building with GCC in strict
ISO C modes when called without variadic arguments, a regression in
2.0.3.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-test/cmocka/{cmocka_2.0.3.bb => cmocka_2.0.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-test/cmocka/{cmocka_2.0.3.bb => cmocka_2.0.4.bb} (96%)

diff --git a/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb b/meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
similarity index 96%
rename from meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
rename to meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
index cbd8156c98..253174af1a 100644
--- a/meta-oe/recipes-test/cmocka/cmocka_2.0.3.bb
+++ b/meta-oe/recipes-test/cmocka/cmocka_2.0.4.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://cmocka.org/"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "5bfa0fe0fcd62fffc6c14b177ef624f1c95561b4"
+SRCREV = "46941311c323c9c4656ffe2b64d2985743d39103"
 SRC_URI = "git://gitlab.com/cmocka/cmocka.git;protocol=https;branch=stable-2.0;tag=cmocka-${PV} \
            file://run-ptest \
           "
