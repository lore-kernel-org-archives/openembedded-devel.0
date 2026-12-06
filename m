Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.491.1796519032381699318
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CMZWYTl8;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso3552081eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519032; x=1797123832; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R094OAKmsGJiGZ3HKAv/ByBKMSrW3mCvf6t6iikg0Zw=;
        b=CMZWYTl87uAtzasRtEf9zjBj/WPN/KkgxRlXE9OnBAP6Toes52dmmFHO+RDqkTrRyr
         JTagBcxvXK5c6tX4ytvKLxUjVHQl5X/O8wylgDlRpo3L2YJR8F0Px92aPzEAWxmMkd5M
         9RewlhWKa1bGbif/2VHrI4semkb4Z8H+HQqwValf2J6cBos7JN5bMLASZRgqEY7vWp0S
         HdQYtdNtlIWG+yUCBLehwSYob3A+hgSSerWK2SF0DgWR1Q16jgqltBQjR4HCxxduta+i
         fG5smpx8x13ErRMviOLpha6Vxf+LBh95kdbv9N1OZCsJiSjkOqZyyJ5ZPRAfAB7x+tiN
         vwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519032; x=1797123832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R094OAKmsGJiGZ3HKAv/ByBKMSrW3mCvf6t6iikg0Zw=;
        b=RahWjPla6TysZUWV1WLQcsrKv7SbWIWPadd3VGjmtNsJlD3eGSUX0eaegurmw3feCw
         D/CMR25ktrffaRT1xhPa7h530e1tkEYMof8HIqCmP2lHQomW6NISStp1PU/qYRmPqG/c
         nZzTFyOchJpcN6NZDT/e8LDP6NbtwT7hwIJ0Gu+h2MBnqG8slzYuJ3aI/o/i+b7E+kvW
         kk8HxYLAfU9zLQKrKs3Qy+crSsjltM6oRfooBUS6GXK/q+QrV/lqkLw36G1drlRLst1t
         oTmr08nAncbbt796GZO/sXyiiKDk5+5Q4gD0u4kgthTo891cCKnCJ0iXOsY+0FlAnGcj
         s+2A==
X-Gm-Message-State: AB4q+uHLxv9oVShzH9xyY92Ev6Idv2qo+uxvqscxfsbWd6M8F3T+4c0Q
	E21bjYQkpUTfLFwHOcVlOQ6sLsebwpHz/UoZLbNaFkS179LEYp9A3J8FQuyQEOFYzpMPXg==
X-Gm-Gg: AZFdTZfelWfoEVuHBPsaezaRi4UvjvXcaeC4+Yr5weYNJ4knpRvkp1JUxYn4jQWIsDO
	sv/OyQcamMSRPhEtsL0fOa+plNGqXcLZ20/SWrz2vQAxg45kVoD4jVzCE0ksLHDtXOlACRfIqxY
	VEJlBvpkuF9F7EBHB3jhexSjC1ey+Wdk5GXv1neFcutjUUx0aaDpncFIHl7z2km44td8A9v1Fve
	abu+WbIQZUt7QuNX4fSVCMLGYfOCzt7LvH2+Yih+gI2caZ1sQUfYkIee2Bckyxz+HdA4ZbVihSY
	9E6iRRCskkcmZV2H3wsQP3hAt68K+bZAv9HMDBN0Mj0rPTFm3qUVPkwMihZN6B8/Tpf6t9VCM8F
	MIxOgUb3p8DSrnprlFCqKlXLjkKXILZSWDlw0FNHbsrwEWGyuqp/8nSawV6QjJh3saQVLb+F/MP
	htrSWqbG3YBajE6VwtqBHavns4N166yyT5soGg7ionFym9QURWlv4aX8lLVWpEqoLITBLZzVag9
	Sm5VkqjnkNtLLJTNIxNIpMuvtC1Y+6xGlSZjDbtnjj0agI62EHiJ7xE7ThQN+ZMbU5fXKOmBJVJ
	sjdQb0tfNqSBB3uyYZLqH3mjjINtBVLx+RmUbkWku9znK+zaB0WRlek/6F1PDiDwj0rr3u5KYwh
	/XMLzEnvZPoi35ZlQnYl51rT6SnTYA2J2/t2J+hgzAhfDBv1leXhwMmXG9PbMogGSL7vOONBXeo
	q0/a6mDswJlV4gbzCcbgeVzjlK9b9IrQ/09g/3ZzEDr3iLJ8ZVowPGTH6h0jKzZWIAuTX+NHb2I
	eqlVbm8Q1hFaON/49njA+bXPe1wcgpBCBDAb9inkeaAeEjP1gEnxuunKO/fGwiubhcnbVfkyBym
	K6GATg==
X-Received: by 2002:a05:693c:808c:b0:37e:9a3b:76a3 with SMTP id 5a478bee46e88-3875215e106mr6222377eec.11.1796519031565;
        Sat, 05 Dec 2026 17:03:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/9] python3-inflection: Upgrade 0.5.1 -> 0.6.0
Date: Sat,  5 Dec 2026 17:03:40 -0800
Message-ID: <20261206010345.1254213-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134121
Content-Type: text/plain; charset="utf-8"

- Security: fix quadratic-time regex backtracking in underscore(), which
  also affected titleize() and tableize() (GHSA-288c-gcx2-3h8m)
- Requires Python 3.11 or newer
- Type annotations for PLURALS, SINGULARS and UNCOUNTABLES
- Package metadata moved to pyproject.toml and setup.py was dropped, so
  build with python_setuptools_build_meta

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-inflection_0.5.1.bb => python3-inflection_0.6.0.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-inflection_0.5.1.bb => python3-inflection_0.6.0.bb} (71%)

diff --git a/meta-python/recipes-devtools/python/python3-inflection_0.5.1.bb b/meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb
similarity index 71%
rename from meta-python/recipes-devtools/python/python3-inflection_0.5.1.bb
rename to meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb
index 368b9e49b7..3ff2648696 100644
--- a/meta-python/recipes-devtools/python/python3-inflection_0.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb
@@ -4,9 +4,9 @@ LICENSE = "MIT"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2fb6fa1a6f1792d78de19ad1bb653c31"
 
-SRC_URI[sha256sum] = "1a29730d366e996aaacffb2f1f1cb9593dc38e2ddd30c91250c6dde09ea9b417"
+SRC_URI[sha256sum] = "20ce4044e39b0d12a53ad63a1056a8e1faa9813b50c33a4109949e4510093559"
 
-inherit pypi setuptools3 ptest-python-pytest
+inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 do_install_ptest:append () {
 	cp -f ${S}/test_inflection.py ${D}${PTEST_PATH}/
