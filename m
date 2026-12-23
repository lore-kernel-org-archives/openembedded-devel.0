Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3883.1797998929440849805
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q0sr0If0;
 spf=pass (domain: gmail.com, ip: 209.85.214.177, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f76f7542edso10061195ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998929; x=1798603729; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYwKiqh3x4MC3lpkeiHZYgSWIz3OWOVAwfatY3RX4LU=;
        b=Q0sr0If0yFLMpqx9ldKYMK+3EbjrtaTHT4t8Mlk1FYOe8lQLNelDsuiA0gczzu20su
         Pl34chIB9z805CxfpUUb3PSenWOVMbtYry5Zz6lSjZlszH3QAAUwy5V76AYBI3JJp/gZ
         2dwYstxgUZ5Zs2nMmja8tiPoYOZYoU4VoEJNmC+nD3ONbj9ZRUiOpH9qEyCFSbz7xTmZ
         FHWO1OiI2shyXhMmxjgusnuYS0ECk0xsi8i+XxG4WRzCpu3yUZ5OYfexxe+3pMwmUVxR
         FEtP/2DQdDLhEEhk4/8JK7wRd4DSH2DVXhZ52N493MTAwk+wL5Wkos7NyZ7Iv7XzKneD
         6f9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998929; x=1798603729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sYwKiqh3x4MC3lpkeiHZYgSWIz3OWOVAwfatY3RX4LU=;
        b=cmeyXxF/FYqPU7DH4y2kYIV5HyFv/Ywzr/KnceJdWHIVe2SPNsa6OY5rvgR1c2I41a
         B9/z4T6UAfRazLifcqeuYpI2UkWZg7117nU3WgyTOsrwV5QKu8HjtiDLbKtti1wvmiZj
         q6r99TRGBWI79qLdNI3FSTkT0PvA/gXCB9R6TnkhSgfBz7H0OfHQquAFyz1j9wf76UPO
         0HkyrfrzhJ4tFObpfFlJhA50pkvQlYhzMvp9l72Evj796JpPMq1NDIRG1zQ1ELnJY87r
         Jje17rNwq34IFfeBsfc9MUmTslOA/GeRe9355t9rhKNTIqrLhidGJs8PBe4YDvVmBdnS
         K+9A==
X-Gm-Message-State: AB4q+uFbNGHRNsW3HRzUkE+t3ztuQMmtJzd/NXb8ErEY3ZcMe+ahYLeK
	1z0OVrkjJ8r9SfVj0f3wjJzM0QKF0iixbtzI/s7YRLacyriQnPtP0RCYeX3xXg==
X-Gm-Gg: AZFdTZfZv9CjzcGq3aOuew46+39aHCqeIZ0pLkVu4mIPFnDAZu0cQD2bqS8+qRz3ydl
	zRIH+NNHTuRU9adHpgSccbIvkN51dUmhQtG5OCoM8Vz0yu6qMasohBAI636s0JO/nwQHNOHcK2F
	GOax0AMqjQZ5dbYWGLFfy7cnRqgb7CBjezJK9od1aPqkaFfNOrwoG5Rzqx2OYg7XCzAxKLebMWI
	J/URusFVccZa84KJCcSy6CGaDk0OBmaTwDbBqmG/kvhMJpnKUPQBy+qlI6Uw3KNaDIkabSQy8dF
	Qx74h6Q4C8EliJiAt0F9wM3i6Kq3PueX8by7xkgt32kf2PazgZt7AUwznQr5aU5J8n1OfFAieFI
	hjDSTXgg3bI+FlQIfbj7m/OxPfCeV+S5rDyzxp28AFBfojR4NhbkDuzdF/TgQGh+3YZVMgFWL2d
	dh8F6/tEl6ksfccMS56Yf9uJjhBFkoTwlWy4i2b9Fy4DRSL2Tkyih4AvgUu9sFf6iZJYcU4sFP0
	coK6QM/3czOwtLosEId11M0kzf1S0336HpCHduGAgNIh4lPTF8pzH3MS0rRpWT12emThhHqvzvr
	/xq43cR/w/LwNs+I8oIykZeBemQ7qxJH+679s167gE4GLf07LpBzId8MBu9QtGhJSHocwFZDb6o
	SP8FkXDnYhjnBfLpYHV1keYkZvQ+QjLRm6KHHYdfryNp55nNr
X-Received: by 2002:a17:902:f78b:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f7723205edmr37434195ad.24.1797998928770;
        Tue, 22 Dec 2026 20:08:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 23/39] python3-dunamai: Upgrade 1.26.3 -> 1.26.5
Date: Wed, 23 Dec 2026 17:07:17 +1300
Message-ID: <20261223040733.814184-23-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134916
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.26.5:

- Fixed: Using a relative --path would not find a
  .git_archival.json file in a parent directory.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 139bfcc3277ca94b25ec7dd2f10ab9d3906f56a4)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-dunamai_1.26.3.bb => python3-dunamai_1.26.5.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-dunamai_1.26.3.bb => python3-dunamai_1.26.5.bb} (69%)

diff --git a/meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb b/meta-python/recipes-devtools/python/python3-dunamai_1.26.5.bb
similarity index 69%
rename from meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb
rename to meta-python/recipes-devtools/python/python3-dunamai_1.26.5.bb
index 00d3198a9b..f63e82e991 100644
--- a/meta-python/recipes-devtools/python/python3-dunamai_1.26.3.bb
+++ b/meta-python/recipes-devtools/python/python3-dunamai_1.26.5.bb
@@ -2,7 +2,7 @@ SUMMARY = "Dynamic version generation"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=059eed55dbfd3fea022510ea62c95dc1"
 
-SRC_URI[sha256sum] = "fe2f732186710ee5048044fdbef6c76c6afbb9ee7de4f6d00cf34256e9ec2e7f"
+SRC_URI[sha256sum] = "b1435d8d2b0aceef240cde8e8f6ba910e85b1aa0e22fa9e21454d2d22fb0a89c"
 
 inherit pypi python_poetry_core
 
