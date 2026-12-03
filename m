Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11648.1796296637466275096
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lpwgC4k6;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so6823461a91.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296637; x=1796901437; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ohdd6uK6OcnmgokPiu0IGoTOZKL9iFZWwdJfAUh92Hg=;
        b=lpwgC4k65gwOkA8ibavhzeoDqSFkC5IpE524fsuuMvPJAEDgBwKFsGRW8sMFe+JAPn
         3380eXqSBlU3byxaVu8k0dyFlPADkWJ/UkrQcVayh+NmpSU6s43ER5QwSX+Osl+3HL2W
         h28eLNuOeFCmHDFBV1vAa0Dr9y/CWD+aar80D73Q6mbEvSpp9bsfa9M70j3BZ8zSncNs
         CyaXRcAUteOLKus01oih195RZrJt/cZHEsDzrrIfPZmxpKZ7MsaLYgTA8WlwH+3ug9sK
         qsHMQj8nq250nzX3dO+oJx2ZH7sD3VqGgV5v22HDQgjUS0eLAWjDfAnc1K1tgPMIXptE
         6v9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296637; x=1796901437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ohdd6uK6OcnmgokPiu0IGoTOZKL9iFZWwdJfAUh92Hg=;
        b=Ay6KhnqlK9qp3yZdW4beP/cWI6VWfA3EMxYjB+yaolxF2iXWLgHqyJtWelsSL3LDvx
         PGBj9U0vBHwdIkLcyRu3DSw9bBslZg+3tLEa0IhB7v8ey7dkYCcXYx9/u09KM2nnCcQx
         jNKtc9JipVTR70B65MGpnHh55b6jsKa6urlebaoLwweMgrGVf+Uy4xBDA/6lymW795fz
         le2DFv1PJQhxwmrOvYe/ltq0kiVks5ae2qtZs4Gw7u7NuKIQOARQYW/1vFt4z6tzYjRZ
         vzNqCHrD7yK/k2LxzFX44ROJD9jJROmq7c8gNGi8tWua6WoM5jl4VYcD60cD91DslEFN
         hbSA==
X-Gm-Message-State: APuU4Z/S/MZte9zQVNCrvDNN9Mlm+UFiFsE4ZjdV+UH/kB10lH9tC+I5
	LC7RfcDe+U//yxDTK7dqnm6d9jM4vGjqfc7McTTPeDUGqfYkSggU0ksTh0vTs5o8
X-Gm-Gg: AZFdTZfshC/Rd0irD64Ct/1Ab5nVPBDb5eUKhrNdPY1xnvO+6RjPmkJPNDha8m2unDJ
	/A5aZeJecpQtJzc5I2Kx+6R5ig6RyW763AUV/+jR3rJxPX9UQpFY8f7q2TjcmT9mue951ul3a7x
	znJ6JzMjkIXl/y0bTlQB1/EqxJWl/0qI4lY9IY4Io8GklYZm6FMrNFl3VPFseE0+ug/mnKp+Skz
	l0jDQevwWbW2KXfYJ6qsjc0yeZZI/reTg4+XFfLRe8JyCVVaVeXJFSDKbtlAoYhdJJMv9iuUYuU
	7f6nogE929iVAUYtNY7ClDp3ybE92z4vleLnSzAvnWKSBr9tunv6dK7Kc7Ih008mB3ct20AIE4U
	D8iwMh5p+TMHVWf4MarIKzU38hrjg8pvtyLwLpw5iYuh+lbWJ96GacA4h4pj7KbSUSvJc3RvyU7
	Q4AZ7qOop6sBWBUUSf/26RbkpqYryCjJqGOASiRLu88CzS2koSeJ/NZpoXEkoHqQ/IxY3Bepzzo
	u0snbofnhABIRQCjhSkAjLqdPGnUQZcIFg4PrkiJUu8+eUZDTmOoG67hpicIpHD1Uv3ONnU2wjr
	Ovpx+kL0II9TAKAy9ksVCEbxQJG7BwhIAl2Jf7QABYKx365ijOg5GJib8yRG84apWxpyeIEMON0
	jRPDqmHgqOzQn0P2O7IlvYwkp
X-Received: by 2002:a17:90b:1c08:b0:3b0:9deb:d990 with SMTP id 98e67ed59e1d1-3b41cafd549mr41938575a91.39.1796296636790;
        Thu, 03 Dec 2026 03:17:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:16 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-python][blacksail][PATCH 56/95] python3-simpleeval: upgrade 1.0.7 -> 1.0.8
Date: Fri,  4 Dec 2026 00:13:27 +1300
Message-ID: <20261203111406.4182597-56-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133946
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/danthedeckie/simpleeval/releases/tag/1.0.8

PTEST pass:

root@qemux86-64:~# ptest-runner python3-simpleeval
START: ptest-runner
2026-10-16T03:38
BEGIN: /usr/lib/python3-simpleeval/ptest
...
Testsuite summary
# TOTAL: 164
# PASS: 164
# SKIP: 0
# XFAIL: 0
# FAIL: 0
# XPASS: 0
# ERROR: 0
DURATION: 12
END: /usr/lib/python3-simpleeval/ptest
2026-10-16T03:38
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 0fd1d3c996c3bd1d8283deb0801e49d411b6a234)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...thon3-simpleeval_1.0.7.bb => python3-simpleeval_1.0.8.bb} | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-simpleeval_1.0.7.bb => python3-simpleeval_1.0.8.bb} (69%)

diff --git a/meta-python/recipes-devtools/python/python3-simpleeval_1.0.7.bb b/meta-python/recipes-devtools/python/python3-simpleeval_1.0.8.bb
similarity index 69%
rename from meta-python/recipes-devtools/python/python3-simpleeval_1.0.7.bb
rename to meta-python/recipes-devtools/python/python3-simpleeval_1.0.8.bb
index a4fa42ba28..9af99be801 100644
--- a/meta-python/recipes-devtools/python/python3-simpleeval_1.0.7.bb
+++ b/meta-python/recipes-devtools/python/python3-simpleeval_1.0.8.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://pypi.org/project/simpleeval/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENCE;md5=aed013161b2a0bfa75e69eeb4e8a89e7"
 
-SRC_URI[sha256sum] = "1e10e5f9fec597814444e20c0892ed15162fa214c8a88f434b5b077cf2fef85b"
+SRC_URI[sha256sum] = "b417f869c11f2de034eb919820a825f35d12ce99f63a43971947ce73679eb9ba"
 
 CVE_PRODUCT = "danthedeckie:simpleeval"
 
@@ -16,5 +16,6 @@ RDEPENDS:${PN} += " \
 "
 
 do_install_ptest:append() {
-	cp -f ${S}/test_simpleeval.py ${D}${PTEST_PATH}/
+    install -d ${D}${PTEST_PATH}/tests
+    cp -rf ${S}/tests/* ${D}${PTEST_PATH}/tests/
 }
