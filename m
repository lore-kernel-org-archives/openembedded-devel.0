Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12785.1796634898306759719
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oI0ygyAN;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so4434776eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634898; x=1797239698; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxfTQKoKZ0GK72RJOm+8WgjHC5PpuiNZ1WeztjC67m8=;
        b=oI0ygyAN4cRkfWoVvT0ZNdu/3obw1iRXjXDa8LfKXlk2YIIpjXXFeqXcpgva9J8E4N
         sXnYH5b8p583/YcoWiPG3nAy3meXXZM+JQTp3EMaxlxwPcWSzLC619HnTbPhVasMlgIC
         SEdbT/H2MBKqZQF7VqZcfzDOF2CB9XoRl9UfkfFSL/QKOPKdEojAcyOiIW72O1SRcL6v
         e+9uyLuS1NYozUzN1B73ArwlC86r7LyfFSK96XrgqqwiRWNbuh/xw14CbrG9oy/rIR1L
         Lpn3wymrfchLfkMcrX9m06FiD1fHNqOQGooH/0FNbXbmvfM79Bgc6ChLvG1Szpk9L8j4
         Lheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634898; x=1797239698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxfTQKoKZ0GK72RJOm+8WgjHC5PpuiNZ1WeztjC67m8=;
        b=eUbsFdvHIHcC3e2G9mcNROOYUT5QDUarRf2WENKUoSMcJpl4HGu0JNJ4/Azw+diBAF
         r4Sm3IbY1e2jrpODYcmXnhu6W7Rec8xq3wci/ac2F1MePlDPLiBrUDSadZ8Sw5iNI/yI
         yryEwcViHKBTI+bxw6tS2vFcIPTz/UpbnnaO9gJT4E9xpdsGzthEC6en9lAdWPCMJzEf
         /caf0XG+pgWKPm4Kmp9W8auDFNKxBECOVLQmBC4wWSoKrlLFteb2vm7Q4gkG4TUSuwxn
         1T5MmIGfm/UsJ3vEQHufWTipt5/ju4mhJnCgcQAk52WYL2G+LRNVDb1T1oDB+cUFBGFO
         FR3g==
X-Gm-Message-State: AB4q+uENJaSvXj1fUc+iShCmuAIBfB/mtw/2yAMO39d2IGnDY49CDRm5
	B9R7R8rxgf7BxmaNfCmB5NO2IyKHzzr5WaqsICHa1H2MoH3bqztmhP1APmRmF8QuzSs=
X-Gm-Gg: AZFdTZcG4t9a/GYu/DsmDRuAW7FBB9I3ZGfSplstnvKi3c0+2HH2CGgv+JPubgO1srU
	Pox5EELYDCn8Ht4P4Tj8zwE9Um+KET9N2T770zsxsqb+F3R3EJR2yXSEcv8Vm9ddeJKPWrU62E/
	CGDjbMUMZngOf+aABn3EzZzijDCws9OPPZdIMkgZp79bUtrq8/60UwoKBWmsr4MrNHw8PT/PDeu
	6f/JLsWPXxp2GvgvsTzhIAA/6ky2rFViKDx1z3k7sFdqy9ebYY6pkA5StArFh43Hiz/KxcFBhZi
	I/RrQVB9nlQrAr5ABi/cV/Nkz7lWco5HA2AcdfsLFn/8cQW1B6iiQZIMJxsX1zjRoESLMqNdd1x
	pb/uKzLXeS+Da6lqNqb46ZMSxcnaQKITTFtbrikzJ0Y5ubCQsJd9xgWHK4Pnd+k5STxeHCqt5jx
	XUfwbzaIHtVWB4kSzVMALqddwVHVBfABP5w8FBHpNTUzzVk9ohLqEGy0g0Kz4pvWUJ3YWrqf5Ay
	8nUC4W+xwI87JkgjQNMRhVdroaxX7GYce0OLX9vuWqus89j/J3dQoTK+/65tPqsekiTKDXGip3t
	T/sglSQP5sPbZHvvqKv3s0ah7gNHG6FaxEVX9voQvr3BePW6/7kLv4229Ta3QeQWYeV3LLxtTns
	aF35h60rRTFZ6BI8Z7u2UGp5mfYcCV8xhZMi9o1DceaqhJ+WsUwSmLqe6722nO3x48Bcps3ke5n
	vulGJioEqcGa9WeEGH2lNn804lmWJvp5tN0SG5iBaJLUOdzdpwZdwOZSfF4LO/CGWyqH/QyzGc8
	wTTnqPjQgywddrPXV+KR3tT+0dwU15clzIDEILWubeY5ZW0M4RTTMAhgqVepyEIcQEszKvKn/6E
	z09V
X-Received: by 2002:a05:693c:2a10:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38752014c5cmr8844586eec.3.1796634897576;
        Mon, 07 Dec 2026 01:14:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 3/8] python3-inflection: Upgrade 0.6.0 -> 0.6.1
Date: Mon,  7 Dec 2026 01:14:48 -0800
Message-ID: <20261207091453.3768259-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134186
Content-Type: text/plain; charset="utf-8"

Bug-fix release with behavior changes:
- singularize("reserves") gives "reserve"; gas, bias, atlas, pasta
  and diabetes are handled correctly; new goose/geese, foot/feet
- titleize() keeps ordinal suffixes lower case ("1st Place")
- camelize("", False) returns "" instead of raising IndexError
- parameterize() inserts a custom separator literally

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-inflection_0.6.0.bb => python3-inflection_0.6.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-inflection_0.6.0.bb => python3-inflection_0.6.1.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb b/meta-python/recipes-devtools/python/python3-inflection_0.6.1.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb
rename to meta-python/recipes-devtools/python/python3-inflection_0.6.1.bb
index 3ff2648696..cf24d6e706 100644
--- a/meta-python/recipes-devtools/python/python3-inflection_0.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-inflection_0.6.1.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2fb6fa1a6f1792d78de19ad1bb653c31"
 
-SRC_URI[sha256sum] = "20ce4044e39b0d12a53ad63a1056a8e1faa9813b50c33a4109949e4510093559"
+SRC_URI[sha256sum] = "8ae5f93bb0fc7c52afad1988f3730b3d8c56cde9dbc16effcd9b874310e3fdd3"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
