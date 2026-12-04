Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2056.1796344052177481106
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 16:27:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WaQs4ZAE;
 spf=pass (domain: gmail.com, ip: 209.85.216.41, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so252917a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 16:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344051; x=1796948851; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+9wwEqgWpXicngrGFwCTVZlgFfKs1SP2Apt8SsTuGnU=;
        b=WaQs4ZAEK03f8MgAZUrk5x21DP8O8PFN6vfuOeAVU6I/xSQXwT5rRLDcGj4hYrzinc
         HzB6zVnulgFH8dbwmpsj4XgiTp/mvBmpuj+/1nFxq83tUCdQuyTtX7bRyoGmeZWkEXeX
         AWln2kCWVrNEG3EaI37J5sUB172yAaNDLUPqNse7HMcubKevdGQVj4yrjgt9nYVnL8vc
         TphV30OIx51iYxMk5r+4NhaZh3YAqmh0BfUzy1bwc8Qb3RW9CpmTFLmcR/jL9kVfFTYd
         hH9Zk7fBF7iASzqsq90QKRf8noGMz0Zm6T+a3IcWo5UuIMcRAyBh7Q3af6F2gXfnZGhY
         72Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344051; x=1796948851;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9wwEqgWpXicngrGFwCTVZlgFfKs1SP2Apt8SsTuGnU=;
        b=qeHUFrq7tB2EvJXLqQHW7oZdFemoeukj+RqO4ziuLVlmzxf2hZ9yVMuMZZwzu0swJO
         6pjkGCitkoOZg/yj+dw8oD8cjRwYUsu5nJSmHL8OnxH00B8geXXPEa29zv10xr89QUc7
         1voTLRib+wv4iQHE1LvHRWLYQ13KGIn95MqQ5a2hi4mg85qCSA1OlZZXw+xGAPzw/F+V
         eGRpJ8dg8b96NtO5MOvPQcBiiFpFfVx75sydmgGNnIfCmPhTt1xKyP9kpfQ1dmlbBcjp
         cfwGEUzwTMwqIRH/yiyz4iaRvNQgJDNPfEGmCr2ESK/XwEebZMVQOD6BA/QSak2Lphqi
         BuOQ==
X-Gm-Message-State: APuU4Z92S9O4w6/R/A8W3kdgrVmPCIokc4E8xsmC/Im553if3GCA69oh
	e6BhiVqSgqVJWgvM9nUdolwH8DGDyVnebkewqmgKR+srjn5Ty0vfUu54iuq2W3Cv
X-Gm-Gg: AZFdTZc2euUopvSkqW5w2dTwkVQaclSzev9TxNZ1WGwkqFuNnLfTprxMNjdxNbu29KB
	xB+N7ahtgdKIyOifHoSMeS25WPD0CttPqmJMCDGnv41DLCHqgHdfpZ3/kizbHe65xEv0zuBFBLs
	qJWg4na1u0MnWCmTOaQeAe//1mD1CXKf/yCb4rPmQTPj5fRzLR862p5qzMZeA8EUpewSfioTbDI
	RsgoRZtJgy+k1SdlR109EIVsaEm+N5yVOmwQmopVM66mavPn+Wnkjwxc+O5CdRpTkFHoq4/7qA6
	rtx2APSZvY6F+uQh5LMjgLfXBXwpufMUXmGHBZ6YVTs3QGA3yGhTBOVF5vhY7PV9mzGY/srWTYc
	QolNPdkyAMBUp2bKLi+IY1LUj6myiAebePndoXY0jKM7RMfgxB4N5iLIX+7T/8HmDk/WyzTJ+Vz
	qRSxJlm+9eW3PwPjKFRCI2kHhspbAimZEKAbuyBffS51W+0HXt/dBRVuEtMVO2lsc35Fa+ZeMSg
	yT+4a8u8YjmS3rj5O/VpjQAcWq05JILezzIELWbjHUdqhmuObHC/+UsBIr8rEBsoxR5lA/VtSje
	HVFVcTWdLHf4gfzBD6RYarmbSvzgs1dOwgkK+YlWD79JTK5bkDP43m9ffyIBbXKvbFRMNxPtt92
	1gTcwe7dkDhAkqXW8IUoExg==
X-Received: by 2002:a17:90b:3bcb:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3b5e067ec10mr197896a91.35.1796344051510;
        Thu, 03 Dec 2026 16:27:31 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm6699486a91.0.2026.12.03.16.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:27:31 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 1/7] python3-msgpack: Upgrade 1.2.2 -> 1.2.3
Date: Fri,  4 Dec 2026 13:27:17 +1300
Message-ID: <20261204002723.1372667-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:27:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133990
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.2.3:

- Fix memory leaks in the C extension when map key validation or
  container hooks fail. See GHSA-j586-36cw-2gc2.
- wheels: also build for pyodide using emscripten.
- Support packing Python 3.15 frozentdict (PEP 814)
- Reject negative array and map header sizes

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit d3a72d8543e76a2e94696c71b378c1df3ea0e80b)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-msgpack_1.2.2.bb => python3-msgpack_1.2.3.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-msgpack_1.2.2.bb => python3-msgpack_1.2.3.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-msgpack_1.2.2.bb b/meta-python/recipes-devtools/python/python3-msgpack_1.2.3.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-msgpack_1.2.2.bb
rename to meta-python/recipes-devtools/python/python3-msgpack_1.2.3.bb
index d71a99fa74..09e1180635 100644
--- a/meta-python/recipes-devtools/python/python3-msgpack_1.2.2.bb
+++ b/meta-python/recipes-devtools/python/python3-msgpack_1.2.3.bb
@@ -6,7 +6,7 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 
 PTEST_PYTEST_DIR = "test"
 
-SRC_URI[sha256sum] = "9eb0b0e602064527a045ea28c4f174ed69383587e29cebe28947e3b84106eb2a"
+SRC_URI[sha256sum] = "32edb81a2b5eb7cd7c9d941b2bfbbb082fd2cd09e0e725930316af6b708db186"
 
 RDEPENDS:${PN}:append:class-target = " \
     python3-io \
