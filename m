Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4840.1798097505997777967
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=msREhL9t;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso4673855c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097505; x=1798702305; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pPk1aq6Dk0RJrThhF2cvzQPa7I1bZB7bn5cWVjIzuGo=;
        b=msREhL9tNIK3w7Wk/pMXgMy6OIcZ6lJXThYy8tZwtH/UDGsJpU6ngeMwN35/njYlOw
         nyPx5kKRGqPUTJay/vy/lswUU2MNmat6QYPP1vcdkWZgH6AnKX9L1RjJCXWMudQt8rg6
         09tpE2sOI83eHGUctL8VRD13fR/5BcXzaOmsEHlRmnOKyo/g/dO5PjRWae1R7ySAFhPo
         om2sKdPxxdxBXIYbIlEf1oMo+D9IGf+e1nHbEQ6WF3xH36WueQbu2+MNJYlWRwDKYQYt
         tC9Rn3lJ2kK0QU8HZSWOHjTfi5Kfogq1ieNIe8qxj+Fs+vSAxPcf/Ng/VfjgLQGNKwu3
         QgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097505; x=1798702305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pPk1aq6Dk0RJrThhF2cvzQPa7I1bZB7bn5cWVjIzuGo=;
        b=PXQ7kHJTw7wJAfKeXTM1yzapa7hqLLb6CYPrbqMnyuHfV9H2eUENbx4PLHzYXKutgy
         O2iWUWoSr27cNV9zHvmQDhunNyTsBNmsSA2DzVuOKm67UhdQO1CmeDOQsj7nEKXTuRjo
         M4U6UDlybRZIBl12I0E7eW9I8GLoDgcLNClHnGBJAjySBFF2SzL+iqvZaNXMcqxb9O5J
         v27NXX8jeDBENqZ1Y4Oh0rVNBsTD0lvrodo6s2YhypGR12heEUFKDBm1cdv2VYiopLRN
         TuYvMTO+ddwSOlRzG2pRxtw0pRXC/nit+12bfQwbYxpy2c/bWJBsQ4Ltjx62m4WnnG2h
         0XmQ==
X-Gm-Message-State: AB4q+uEGS/pdjuxvwAK9MKygLgeergQKymcMsUTV8g6o4tawQGtWEcHl
	B7anH53qMSKo1dUTNQOYeElW2UwXrZhXBWdBiOBxnFOwePnxpBarKPdfg9+buQvNuFAuI5xE
X-Gm-Gg: AZFdTZef1vde1IkAZo+yy/m5LTn1Ce90N0B7nQMxFpfrCn8+HXJpJ8DS3N34L7LZ6LR
	1e9eS1t3z+F0rHJG3YR+xKO9oZMGK1zbP25kaNjqQ5/kwYs7L/v6hgPO7fpa/YfeTMwNU9NmmFu
	yfhoT34pWyY2eUaLNLh/eHnPqJFcC1GJN86akByz1Pk4FR6isK/yjeFVg2X+nkSpaCfJHCE3BkQ
	VrjYNe0udkJiM/HTjupj/UXJBZBcqFmnbak/GWwzUdXCV6bXSXtU8Gy62CGmst5j22vl+7yO8W9
	YgxGZodyrQTwjTCpl9sKMZY6fdzesks4Ox26/6zPiG5RcU8kwAduzabKANLsRHL0VV00OXhyJd5
	uoDZHI2Jh1cH9VD2abhMHnSvvE5ZgX0xAVTwN22Zgm1C/RvE8AHh/JZlC8dLzeAwy3V2t8nplMS
	/vF1+1/ORecOH7nv+xPAS8A9acDYPXwbzyFmrCBmRKtCzrMcNbF2LRY9YcPQFyLF3n8NkBLMgZk
	r+ujsvd0kU4kmnh6jOpPmcKKTcACF8kLepWe6bqSkdghGeNPRTFHKNAF1J6174iIGK+YTIM9t1A
	NmExwm7QekYVsX7i/JaS5zzulZ1yUiP8OJFxqW/2xcVKys0E2LNYQW8G2wOGJs9CyIaosM+cNVL
	AvHUfnOoIbXEdJ6eulChu/yNPCnaR3sllCVS5zz2cs8GifqX2ikjY046FjrBsEulyIBIKQQRRaL
	RDMAMRYbf2IAPcpEm/hCbZRqJRCqG81nAKbQGOwGKQHxSEPhmofMS/tehQgL/CP9zKACYktqZO3
	AhWtwrZO5XJDPpTOSBgHs2XHe6UtcSfr/TY0dDU+/Fe1/mPes20n9/DEm8eAMrkXHW0o/ABoAN6
	7cWh1EQVYYmC3iYlYcEiAjqO7A==
X-Received: by 2002:a05:701b:465f:20b0:1b6:1a65:1e81 with SMTP id a92af1059eb24-1c9b7db1136mr7593553c88.22.1798097505345;
        Wed, 23 Dec 2026 23:31:45 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.44
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 14/17] python3-psycopg: Upgrade 3.3.10 -> 3.3.11
Date: Wed, 23 Dec 2026 23:31:19 -0800
Message-ID: <20261224073122.706848-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135015
Content-Type: text/plain; charset="utf-8"

Bug fixes, among them:
- release the query result when a cursor is closed
- fix the first use of a dumper from several threads
- raise DataError for infinite or too large interval values
- fix the prepared statement cache and rollback() in pipeline mode

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-psycopg_3.3.10.bb => python3-psycopg_3.3.11.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/python/{python3-psycopg_3.3.10.bb => python3-psycopg_3.3.11.bb} (86%)

diff --git a/meta-oe/recipes-devtools/python/python3-psycopg_3.3.10.bb b/meta-oe/recipes-devtools/python/python3-psycopg_3.3.11.bb
similarity index 86%
rename from meta-oe/recipes-devtools/python/python3-psycopg_3.3.10.bb
rename to meta-oe/recipes-devtools/python/python3-psycopg_3.3.11.bb
index 89c8572053..d3514c908b 100644
--- a/meta-oe/recipes-devtools/python/python3-psycopg_3.3.10.bb
+++ b/meta-oe/recipes-devtools/python/python3-psycopg_3.3.11.bb
@@ -7,7 +7,7 @@ features offered by PostgreSQL."
 LICENSE = "LGPL-3.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3000208d539ec061b899bce1d9ce9404"
 
-SRC_URI[sha256sum] = "29583a16c32c3472839df753e4297ce1b02511b3b0204d7f8e90c53de6a1d972"
+SRC_URI[sha256sum] = "4def5804265c295cf4ceb25687864f9e1dcb10960d2aa3696f00976e8c4583c4"
 
 inherit pypi python_setuptools_build_meta
 
