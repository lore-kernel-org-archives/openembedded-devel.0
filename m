Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20877.1796156224050513377
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:17:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zY3KdLt/;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7970305b3a.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156223; x=1796761023; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njRIMzmTH/c1l9aRbNxNKjrNm3ej8UN9As7bBIvVH8M=;
        b=zY3KdLt/fuWAfzrtOSHEA3sB9zzpWqkSqXvPB0JxdOODEBJBYyPRyydvMCG9nnbi8n
         big5xO+B+JDrUwMSiQKPirdAlNAd0crFc+uSocwGTSi/OPetiUXoeJP7vLP/5rr+3Fxu
         RattXNwDacVsOkJ+KiLIfM6ijdWbqcpo6zXXqKEQagICEVTi1WvXOMzenlfOXVWwVoio
         dMxle7QKSDxwB1+tqJAOz0SYej6+JUf/pPKycYeaMS3A5kbA5n7jhsybHuclJq3bc1eu
         VU8LAr3358qJLa4s8oniZ+uKVNfngVM8c6qKaoSGv1HMDQRfn5wE/0yWD/bJJv0QRF6z
         MxWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156223; x=1796761023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=njRIMzmTH/c1l9aRbNxNKjrNm3ej8UN9As7bBIvVH8M=;
        b=VXyBOZGea6h5uD5WGB2iZe6gwGWgFk6IUZ5dFH6lgZGDLi6pVJjlDm62FNd+mnPYlF
         6qc1UQgHsLSLJRTSNZZM3NzTfnxQ5inGZrVaU8sKDWVIJ4ixkqOPABuwfo9z/3+z4Jea
         mgM7eE5RWFJnGN5iBRRQszj2KaLlTbBHpcnMyWMEGHq64Vi726Jaruxy6BmLWJz3T0Dg
         By+Nk7Rp3DECzGgoXAADvNmSpSlj2NaBK3Fo88tZwMZedcJEHgIsAm0hP8z6Wq9/VZ7A
         oRyLPWTeP49cjzKZC86Zz7KY0b3DT745wZF5BF+Ch3tMn2Pimssz2jTTmdT8x/mVHRqr
         00Vg==
X-Gm-Message-State: APuU4Z+V4A5XiG1UjDTbto/OBJxcLxCEAe7zoFcizqesX9GWozqTYt1E
	DNyPHrJ6DOlSsl3bYeG1nmR8U9e3kaM7wuIddlRoMgBEglEHxgiZ+IQ6Wso0GdSTOYS87w==
X-Gm-Gg: AZFdTZfCF7iWgeAGZuZq/yI+qmgEeEXAcuQgZHshLwbaCZAok2ISQsj9j4D6MiO4T3D
	0Q3B4EOe7b3WMtbhboYygGh7uwrlBFJRqX5LHcMQL7Ge4c0us88ILg+oT8r2bxESC9HVcMR+mHW
	r5TShLSEOghR1MbHLqxbt7e8FyYPNpEFOPUb/h2qQT9wLTxznMpI2W3b3PelOdp27iHfXUje/F6
	a96rswrr7xo8s5rYJqoXZ01LdCtPFCahRig7MpHPdqA52L5tyoQdXbQ1ck6IPq9qlXcu8QWybQV
	2+LNPINrkyUo0XM+PgooMRP2Ml1TNrbvKIGERNY/ofbMMIm7+dOLPmtRE4J5ca6AlHzA+jf9y6K
	itj/83X5wLIRFTSo21ucZ/tciXKnF/Pi0/QaXQO8Tpc+WvnqJnrmfqVed/pQrYxyHqqaomtO1Sx
	pJl8aVg+xKXIR+4KSy6jAZD/AvGeFtivS2GUlN35yvu9HNfGABVpcfHSr4fDwf0mK/JdvqC+ZVA
	GaOPzTEprTskA/tGGAD8SqoXKgRdsBnffYXFNoMrcy4OMhpoL+7EhapvKkWvfMjpdRlK/vK1/YR
	Oi0HS9b82IhZVZxwIudghEiGF26NuzMVMXyaLerQwDGIhOhTqFizkzStECtwZX4=
X-Received: by 2002:a05:6a00:1d93:b0:899:915:792b with SMTP id d2e1a72fcca58-8c87d70b7bamr37717441b3a.54.1796156223386;
        Tue, 01 Dec 2026 12:17:03 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm20571597b3a.33.2026.12.01.12.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:17:02 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 3/3] pg-cron: add ptest support
Date: Tue,  1 Dec 2026 20:17:00 +0000
Message-ID: <20261201201700.7-4-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201201700.7-1-bbnpreetsingh@gmail.com>
References: <20261201201700.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:17:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133760
Content-Type: text/plain; charset="utf-8"

Test results on qemux86-64:

START: ptest-runner
BEGIN: /usr/lib/pg-cron/ptest
PASS: pg_cron-test
DURATION: 11
END: /usr/lib/pg-cron/ptest
STOP: ptest-runner
TOTAL: 1 FAIL: 0

AI-Generated: Uses Claude (claude-opus-5-5)
Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/conf/include/ptest-packagelists-meta-oe.inc | 1 +
 meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb        | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 0e2df75d3f..09f78517e3 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -56,6 +56,7 @@ PTESTS_FAST_META_OE = "\
     openjpeg \
     oprofile \
     pegtl \
+    pg-cron \
     pv \
     sdbus-c++ \
     tomlplusplus \
diff --git a/meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb b/meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb
index 9f9a59b398..20b16bda44 100644
--- a/meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb
+++ b/meta-oe/recipes-dbs/pg-cron/pg-cron_1.6.8.bb
@@ -10,4 +10,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70f68d78dbcc36c5654d795cee59b0d"
 SRC_URI = "git://github.com/citusdata/pg_cron.git;protocol=https;branch=main;tag=v${PV}"
 SRCREV = "2323864075a50f234235f98e567eb958f923b2b3"
 
-inherit pgxs
+inherit ptest-pgxs
+
+PTEST_PGXS_CONF = "cron.database_name = 'contrib_regression'"
-- 
2.43.0

