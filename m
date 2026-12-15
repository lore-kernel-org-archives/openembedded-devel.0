Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97421.1797330864367379412
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 02:34:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=GGUQFUzU;
 spf=pass (domain: mvista.com, ip: 209.85.214.174, mailfrom: vanusuri@mvista.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f01f296937so4565185ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 02:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797330864; x=1797935664; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m2aGVRcpr/JdjoFXYewdm1jkhnIKVdiHZDoS77wJygo=;
        b=GGUQFUzUvLEbJ+CfPvNPEskXT/BLR2DTOZHzcnZqNNHVTIpQPNYa6Yv2VOxL+Wik0z
         fPpwUIVyl/ZXNX0MTy6AsFPqm/werGn6pxEoIVGCvuXIiTm+OevC5KYNUnLSbviHwCAT
         zaFgBdJDt2y46MtU6jVmcLwWin/DAMCgZtA2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330864; x=1797935664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m2aGVRcpr/JdjoFXYewdm1jkhnIKVdiHZDoS77wJygo=;
        b=XFFUGF+bNRKDXy3aFKjk8aFM9LBGVjL5ReK5t/jD+dhXzClgq/SSVxNNRVFMguDq4T
         6WIHdbvkhg5P6kyeTtHA4UOCjkveP2LOoTtaapjLOKvXK5K3pRpZ2ZV1FmQRepthJa3q
         nftF18mWrzgEylCbzJ1D5pJYnlXWfNAqwQwQxmO1JZ9efvVlXwNY3g1e74KHkIAD90vz
         VM8TR+jsYMQPkS/cbDj39r/kldrUW+jHlkZBzjkUKKCnJ28Y7V9mUbileQ3gaYAJWfrJ
         KIr/G25SmyDCYseudW0ARtEAaDv+msllT3zBYUzJKAwc4qONKhgZz3gkric0l7qniU54
         VJtg==
X-Gm-Message-State: AB4q+uHh6EF6Y0RD6+0qk8IpQoc5xQcj3Pio03uXobjgXGyPVn+pb4fL
	an103cOqCrXyNVDq+l7pHj/ee4rCjaaqBkf3+urPxsG2g9lf8xHhENUw9mzyNbqlpuRCoTp/Eaq
	PGIGe
X-Gm-Gg: AZFdTZcdi5sQouJxVB9jKNLUZtaRbGD6vp8u9mY4886zEnd443HK6rZ7V95d0U8sDeG
	sQpqT+mcf2ZrVl3g1ckHRul+oq515xnvdYrWuHuzRs3zWOG8IQcymJOSB7TZoAt+dOJd4KOuORS
	FokMfpbFuK7kcuxzfnNIlafg3ddwVZ/sNfteDvfK04y/yxoHE/1F+S23bbYC2rMjKvi3+KrUCKr
	mn+KKKwEQElATUnj3rdgX0pW/4lcdopu+18KNr57tXNl6af0Pu5HZRx5B3wW/682kSi6fXJf5zH
	uJfUkxkteDmO4R8CBbF+/D1GXc+wO3KsbLukCdBzHxI0eShFJ6xfBslddMjWAeXlqx6ZTkdrSKX
	SGnifYmqQHAP9BEfP9FBBnRu/tMNoBAvlWJhZfwSuMW3HTCpDpsny7p77tFL4xCEEi/WWCWB515
	gpdecAQHFDwNumY31Nyse03nBxOzjcbsWRMvKf3J9joi3GshKNVw9YdnoLq6vKMoh/ZQ6oC6yWE
	Ub4XOCTXLw3M7BNMbomFw3nnW9v4TzJTsPlB3WoVDRrfkhEzIsSgTPES7UpfuiDK5b+NQZ5Zkf4
	ByqeJpDo9SPN0SzrpphFdNZM/bZhMLVD
X-Received: by 2002:a17:902:ef49:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f504800ee3mr17240505ad.25.1797330863691;
        Tue, 15 Dec 2026 02:34:23 -0800 (PST)
Return-Path: <vanusuri@mvista.com>
Received: from atlas.mvista.com ([182.74.28.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm15420075ad.13.2026.12.15.02.34.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:34:22 -0800 (PST)
From: Vijay Anusuri <vanusuri@mvista.com>
To: openembedded-devel@lists.openembedded.org
Cc: Vijay Anusuri <vanusuri@mvista.com>
Subject: [oe][meta-webserver][scarthgap][patch] apache2: upgrade 2.4.70 -> 2.4.72
Date: Tue, 15 Dec 2026 10:34:15 +0000
Message-Id: <20261215103415.345112-1-vanusuri@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 10:34:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134457
Content-Type: text/plain; charset="utf-8"

This upgrade incorporates the fixes for CVE-2026-119618, CVE-2026-109163, CVE-2026-106023, CVE-2026-58577, CVE-2026-141404, CVE-2026-140065, CVE-2026-138785, CVE-2026-138782, CVE-2026-137884, CVE-2026-137827, CVE-2026-136280, CVE-2026-135118, CVE-2026-130902, CVE-2026-130807, CVE-2026-128881, CVE-2026-121991, CVE-2026-106165

Changelog:
https://archive.apache.org/dist/httpd/CHANGES_2.4.71
https://archive.apache.org/dist/httpd/CHANGES_2.4.72

Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
---
 .../apache2/{apache2_2.4.70.bb => apache2_2.4.72.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/apache2/{apache2_2.4.70.bb => apache2_2.4.72.bb} (99%)

diff --git a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
similarity index 99%
rename from meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
rename to meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
index 4f99ba4cfc..8625d81b02 100644
--- a/meta-webserver/recipes-httpd/apache2/apache2_2.4.70.bb
+++ b/meta-webserver/recipes-httpd/apache2/apache2_2.4.72.bb
@@ -27,7 +27,7 @@ SRC_URI:append:class-target = " \
            "
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=bddeddfac80b2c9a882241d008bb41c3"
-SRC_URI[sha256sum] = "1eefd7dc95836c5872894ce8e6a37f773d5a6764f0766869d39b8bcf0b1bafc3"
+SRC_URI[sha256sum] = "da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051"
 
 S = "${WORKDIR}/httpd-${PV}"
 
-- 
2.34.1

