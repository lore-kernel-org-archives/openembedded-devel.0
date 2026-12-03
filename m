Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11833.1796296586689025554
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zVgv+J4p;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso5644059a12.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296586; x=1796901386; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EnfaxBlmLlxyVEKKoe5bDTCQJoqQhyC5ApZHtbNt72I=;
        b=zVgv+J4p+EO123Ew2OF7b2VI0Epw2ENo66/yy9pB8tBvhJ/OEnEhAdAL1izIYLl81p
         6/Dg7W/zkvypGecs7mb/RmpcKTSSQI2uA8D877OJnZEjbOgmfBliXyL0t8gRGRyfC2SI
         oxb8hwU+FUz9SM73Dupgg8MbU3u2/9yrWjzv31O4wLJHuETZa4MfL7vBaw2RewAqi7cM
         WQQ8tdJnOxGGBX8gVSP8A62WMqW2SnSOvVCy9dBnDAnUBWZeEPY7hz+PYzN/DlXH4VZF
         bj9UEVAkYa1ZXfZt++40MvLmgb55KAEtiDJD2xrHWLB6kg6Glz95K1rvKx8s5Y+Kd3Ef
         xsUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296586; x=1796901386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EnfaxBlmLlxyVEKKoe5bDTCQJoqQhyC5ApZHtbNt72I=;
        b=1TkMDtAWioTrUdOG5wzY7UUxp3dGnMY2sXOszAy/0/vs4xegPPRi5Wt6FWPWj3FAjr
         pzn8Qd0XN1fb+019B3DY0qw0tP9TFJ6YwreDyzP2WTfVtnACvVAZE1FDE2yJRIXM06LW
         6pYAVaKgbBSwXNkgcQ8YyMA5HgADgOuVXDcwneXfxy/tZuY4YkgwRoCTFC2B2SPm+HGI
         OiQQGUBowbV8Sg9riK9yMTyT9C8KZQkwQ3OSy0K9kZNqsJh2/gjc09WMddfphdAlthQt
         IEwK3aNt8LVyly7vW3mLFILgeq+FvouUXvy8arKPyORWzYSpY2d2bXXy7pqhdMRX08jU
         nMug==
X-Gm-Message-State: APuU4Z9+gtJFIoDxTwoqEGaC7p/srXHim1w9jZ0g+qKNlEN1ovMo6Mt8
	Oj/v8uiyOQnfEVa7SG3PMIpsWq3D14ZPeXvkoYZGGc4ZMDdVT4fENFdYJIyNEjPK
X-Gm-Gg: AZFdTZcdxB+rOUMz3fJ/kaml5NQsG6zG6VLSbBkVef6l81aivVfDI2zTZtKjdRm8RIz
	kpGeLI+tzOvylGqyUZHOH1l6XcR2NyM8oF0xPYtIq+LzhMDzXuvHA9HPJ3XBwtXeDVJ2Tnqcpst
	aYZMGjNviJCKDB/Zr3wbqPxTkNdInrF5++2Eb5QYk5xIHND34RBDXux251gpLTfihmf0m7IgM+F
	CFKRd3jVqYxKjmPQ1u92QE+4crmqP9svCRFt3iYjqOLkT8VZ/Mbi0MrkQFZZKBycGCPwQDVc220
	CBYSfQlDf1IASQ6PnxxmCYVt3jfbbjZs80C4IPteNY4uqX5pwzM7lZS/5d59qxd1BOyH0SexhvK
	w5gi61oBNK5uYnR8JdkjBip7OM+4A5TxF5K+oevV8+/1g08uIXKMsQye9DPZ/5rmJXyrty/AHsg
	DMkkYyHZkOfimJClyIjx5qlkvDKvhx10oyaljFWtaeL1v6VN+IWPwBUEZGZp96D1trqYSz43GBY
	zRuwMoKgvYG+99Gxg1DWB/PCF06PI7Kc5zRJra7alH9es5yUAP25fyICjKaW1tD+OSjizuVG2bv
	0g2ElJqOmps9DSD2rwpQH1Zj6ub70oEF2DKj8zV6+z196csPG1zNFgTb+LzrW1trQvTIBcAEiHT
	pJ/ReUXG2e82tgx0TXW9NHQ==
X-Received: by 2002:a17:90b:2790:b0:3b3:b417:607e with SMTP id 98e67ed59e1d1-3b41c95b3e3mr40752343a91.44.1796296586010;
        Thu, 03 Dec 2026 03:16:26 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:25 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 41/95] usb-modeswitch: Upgrade 2.6.2 -> 2.6.3
Date: Fri,  4 Dec 2026 00:13:12 +1300
Message-ID: <20261203111406.4182597-41-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133931
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 2.6.3:

- Fixed linking error for static builds with jimtcl (static
  dispatcher)

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit e0eb53e82f5c71d19d3c65b7b0035b3efcaf81c6)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/usb-modeswitch/{usb-modeswitch_2.6.2.bb => usb-modeswitch_2.6.3.bb} (91%)

diff --git a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
similarity index 91%
rename from meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb
rename to meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
index af2b5b6491..67fc5cd1bd 100644
--- a/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.2.bb
+++ b/meta-oe/recipes-support/usb-modeswitch/usb-modeswitch_2.6.3.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=091556bd6d0154cd4c2d17a1bfc7380a"
 DEPENDS = "libusb1"
 
 SRC_URI = "http://www.draisberghof.de/usb_modeswitch/${BP}.tar.bz2"
-SRC_URI[sha256sum] = "f7abd337784a9d1bd39cb8a587518aff6f2a43d916145eafd80b1b8b7146db66"
+SRC_URI[sha256sum] = "cddb987af80eca5bc9c364dc0ccd0e2b788de4d28626d017277a48c06b0453b6"
 
 inherit pkgconfig systemd
 
