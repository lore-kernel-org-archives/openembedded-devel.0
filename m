Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11634.1796296599714306399
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ykP96SSq;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso8620686a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296599; x=1796901399; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLWAsk2mem2N105Wi+aMJ2SRrXW8uxdLZY2e5MDq8VU=;
        b=ykP96SSq/DwSAn5gwFN4B9PqcWMlXOwC4MsO88iDLeSjp1lfv36+5rZs7r7z5HSNjh
         Qog4LYJw3lCkz45taNRTe1Z/Vx1Dd4WpKXe+RnZy9POkoAhbr6W4zHBWsIyDf1UfdcaH
         x4vSqqfqypKLFVIBiY8f0YG+328KBUYg9r2iE90wEphJDTLGNtc/azXoGo5uyLxJcPTE
         GwJfCXr5s99HZoA9ykLQudak5G0rNTNFp6sbOXAJ2GDmLj0SMbTTp7vNoGu/RPA8VXCf
         /orO5DSO6hU1sHfBduoO9Z68s1SmbNQEYnIjFcSdqq9ZnU8Vb/mclYzL0q9QBxPSPpqr
         1V/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296599; x=1796901399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLWAsk2mem2N105Wi+aMJ2SRrXW8uxdLZY2e5MDq8VU=;
        b=wVSx6QYomBGjxfjT8huv9w7khmmmYJzOeXQ8JXVeumPRz6bBn9swOV2S3Rz4fLP98K
         XCIkf7KgqF4AI1ZwlRnBePFYjS9ILXUMiGYpVdbbbzxCpp53wsGgje/pOEXbzOo92Ikh
         6CAdMxleyDjn3rsC5iM/+Byc+XrBnWRKXGmaDJi2vNLdyKHX95Eyw9cCks2AasEGyvOz
         eVTEXdbi3cyKRBL3grqTQ/ak4D4fqZzz7/xwVjpVNIn15G9l1nog7tTBufN5CTJqrZax
         Sk7ogyyY3OT52cTA7mIVsdLO4U0+BS5/aftQQ2Cz4lrPpna5jY8ckcdIaS4LbG3Z5f8Q
         cQ3g==
X-Gm-Message-State: APuU4Z+h9oWK6kfkkYuIoiaihQxyHF7owEemjRfBdj8l+BzEXavOp2bc
	g9kam6MCvppfrFGOVuDdInZvI29V0vhp1NFVwtPpoGGNzSGcFIWZKm31rTinnKjj
X-Gm-Gg: AZFdTZfqK++bEsFwrDyKnC1IXonxYf76gy6OOE7GgKmeSFXmGn78+lp4NhaArysMkeu
	/UKRYtx9g/xQCriZxpjbFDM57HQAWXHMvwou/o/75UIEpD9De7sSGFb60zByGoHgsT0X9gs3ar9
	ZJlWuwKi66VMzd/9Oiqyo1QghSrIwYsNlB2xLmo/AQspJgZf5O4LKn3DKVJlE068tQ3WR8WFNuF
	0G9wddo9P6SJvJjd6qMca5PjcZrIjqAFBypHl3cJKa8InNBH5OUdHiPfoK/K/U4vkCrHq0Jkicj
	DNaSnEqE0WdbgyirsB67DiLksVNjy2WQ28yCYpT9Qg8nDqTaCFoWdVpyT6Vxyf4nqI2QWTY7onM
	YmqZZZqzZQidcYtNHw7Ab0VbnPLvfGwtNn1VrBiR4QByp8lxTSLX44fSHnvhYJ4VvIBFAZej5Vl
	pLEAHSTZQCRwqKvm5uqUUsLFJrBvPE7jaVNV553tMbsYm7gzanYT9Hwq3AJ1fhNISrNfR05ktBo
	O+6EpfNPqPfvZJxD9CUpAh/3opaEg4MZW5kWrblrIyGU3zJH5KjUjohH9UBynWDNjZNd0otLAT4
	CLVJmRy3JXMdxffJGC6N8V5S1pBgfqoCnNVyYMwXxfXDQtIaM0n1hKnLfQn049Dr+51A0t47nFZ
	SxtALs/KBJFc5FsiWOMsQvQ==
X-Received: by 2002:a17:90b:4d10:b0:3ae:533e:7e40 with SMTP id 98e67ed59e1d1-3b41c8d9bedmr42277160a91.23.1796296599016;
        Thu, 03 Dec 2026 03:16:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:38 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Jason Schonberg <schonm@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-perl][blacksail][PATCH 45/95] libmozilla-ca-perl: upgrade 20250602 -> 20260813
Date: Fri,  4 Dec 2026 00:13:16 +1300
Message-ID: <20261203111406.4182597-45-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133935
Content-Type: text/plain; charset="utf-8"

From: Jason Schonberg <schonm@gmail.com>

Changelog
---------
Changes for version 20260813

    Update from Mozilla repository to 2026-08-13
    Added certificates:
        OISTE Server Root ECC G1
        OISTE Server Root RSA G1
        SECOM TLS ECC Root CA 2024
        SECOM TLS RSA Root CA 2024
        SwissSign RSA TLS Root CA 2022 - 1
        Telia EC TLS Root CA v3
        Telia RSA TLS Root CA v3
        TrustAsia TLS ECC Root CA
        TrustAsia TLS RSA Root CA
        e-Szigno TLS Root CA 2023
    Removed certificates:
        AffirmTrust Commercial
        AffirmTrust Networking
        AffirmTrust Premium
        AffirmTrust Premium ECC
        Atos TrustedRoot 2011
        COMODO Certification Authority
        Certigna
        CommScope Public Trust ECC Root-01
        CommScope Public Trust ECC Root-02
        CommScope Public Trust RSA Root-01
        CommScope Public Trust RSA Root-02
        DigiCert Assured ID Root CA
        DigiCert Global Root CA
        DigiCert High Assurance EV Root CA
        Entrust Root Certification Authority
        Entrust Root Certification Authority - EC1
        Entrust Root Certification Authority - G2
        FIRMAPROFESIONAL CA ROOT-A WEB
        GLOBALTRUST 2020
        GTS Root R2
        QuoVadis Root CA 2
        QuoVadis Root CA 3
        Secure Global CA
        SecureSign Root CA12
        SecureTrust CA
        SwissSign Gold CA - G2
        TeliaSonera Root CA v1
        Trustwave Global Certification Authority
        Trustwave Global ECC P256 Certification Authority
        Trustwave Global ECC P384 Certification Authority
        certSIGN ROOT CA
        ePKI Root Certification Authority

Signed-off-by: Jason Schonberg <schonm@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d8cf946e49d370d2daf3c16fa12a6d57d90e027f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...zilla-ca-perl_20250602.bb => libmozilla-ca-perl_20260813.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libmozilla/{libmozilla-ca-perl_20250602.bb => libmozilla-ca-perl_20260813.bb} (88%)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
similarity index 88%
rename from meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb
rename to meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
index d5c7db4764..45eea1db89 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20250602.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20260813.bb
@@ -10,7 +10,7 @@ LICENSE = "MPL-2.0"
 LIC_FILES_CHKSUM = "file://README;beginline=32;endline=39;md5=51e666dce556490a1132e937ad3f8729"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/L/LW/LWP/Mozilla-CA-${PV}.tar.gz"
-SRC_URI[sha256sum] = "adeac0752440b2da094e8036bab6c857e22172457658868f5ac364f0c7b35481"
+SRC_URI[sha256sum] = "81f0bd9665eacbb6feef13b0fa16fbb30162c09292542b1206434e569196dd9b"
 
 S = "${UNPACKDIR}/Mozilla-CA-${PV}"
 
