Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34436.1798721625587168961
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pYhiTdGP;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so15047254eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721625; x=1799326425; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=unbdW6IB4RrD4l73XskWv5OQpobxpArXXE/wLQ/3AZU=;
        b=pYhiTdGPk/I7ynB8JQ3zhaz7ZAjnDrNSfobkkSXdD4C9lwm5P754QhNp9bSYGqs1z3
         R/jYXsF0oqEON0r9JCk5JL7AbnECK2DFzbgQpIuTx3ZyZR0sGu+rh5QfK/MAWZP67T5z
         Ngr30h3wGcodM4JX2DDIF3kzkZ6n688ZlQJMCOBc2MmjQgmmxHcW2chs1EOPtZg2491l
         3f8KLbTilDO0IIehsZ1VD7rhpIxUl5m4lWzd5O78rBN7WXaRzXMB8U57m3oORud3LKrC
         xEANwf8E+wWoKI1T2goRZatDBc2OmXLASXsuIb+5jARwEDISd9PNjRcwiMs/Yl2Pedxm
         6b7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721625; x=1799326425;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=unbdW6IB4RrD4l73XskWv5OQpobxpArXXE/wLQ/3AZU=;
        b=FidKL7Luh+S6iJEl6M3JoMwAnguML4XvhFnTie0WXEduwk8HkN2JksMm29E8+pzvnM
         IWmt53AqP45CmT5XsqRk5GtQ7UotMS0/7IZlCHwRxYdW+wZKE8wEJttKZHzc2advnPm/
         bNk4LOlUjqhEBrkLwGImQbnJV3yzqGmM3EELONt9hCcYd4jiF9Cv5ZlRIOm2Hq5xD8e1
         Y++lcWibQyzBoISHHUulCFQuVXHPnbVXa/11JO1/mRjX+rq2PR7nT+B8qzGmcmCu3C5V
         MTdTI25ZUojvo+X1qVadSwNrJ2sC0hvbT29UWRql2wk0qa4ME2vynBezlHCDAuNdWmdH
         9Q6g==
X-Gm-Message-State: AB4q+uHtRiQCkDIIzQVWY/OW0K5PzVv5ToxzU5LxMvMWtGLf4Genm1dT
	EBC3bNc3kcLnYJsdXL6u0HW6e6R3ATfixZRvO6qDxoKGoTXTkAKR116wU4UR+OHjumg=
X-Gm-Gg: AZFdTZccL8Wk83/OmAw84FmI1Dmn/18PpsMQhZqvJYCvESsHo4N7DH+DvH/R3/ROLhK
	6Ad8Y2X2tVmXw6mJ+r9bwoswkRqV8JVvT6MUGcJz5E+1j63e65iksiKaN15T79aH6x1IDAz66nL
	QAx8IMW9wb0w0giMXRFEnCqnFXJbzSqNtFxlcj0W4r0O4x2zi3cGtxu83H+XQgUl7a9Z4XAcyOp
	s0VoMzYL3dQ+Trn5DLrAKIBcK4RKwNu7Ok6DN4ea6+Vq19GBDfbPxL/skQtjiRBSYzgevcsHimX
	D8lHHTBnq6BErhL5j586OB9HDyTpJ4Z+AE77mHdVOrL1zm/Yz5onWOZ7VbuxUXoyyaXiyIiuwYW
	R1PGH23IgZUmxi8k9/FmluXcXoZhy3O4rfpF7Lb76FPIVZ3svBOdIXhjc6AWLo/ucRSFqixUfqf
	3C68BPQ3T/xjB4FQayCc6QLJLkTcQxpho1yHLHgFvZIBZgNdnKieRju0QB2ixMdbnucExb5y/Vu
	OrzLyZ4wUVaa7Jzymsrmm+w9TKFWzjEasBJg5hp70kH1L/PirL1PKf/TTULbimbBnDT4Cx/5z5g
	fwngIHrjGmEvvW00cSSLdx/YRrzqqUWgwcmgVKskRNJVMDu60l7EFL4nTAWyzS9WRx5k03uw54r
	wkjCm52N5/a7iBo0qdLvDGtvS/4Ka4U3+jzEirPxwTMW1B0yBKdl729xS5CH2JBoq+2tsFLBJqI
	6EH0ZKC6HJNDUYhcByqyF2mo46DPWtiAXsYh54NcJAOfmuvKE05NFDIPv+ukDircQVW4ZYdAbpN
	nW9iIGJ9XRy2axxg9CsggPhHVLCFWIVb9TilUtMVNs+JHy3DesKljkvSrFjH7CPTDn4e5A6PwxA
	hVFrzzapLoOlbmpl2VTqiyXx9g==
X-Received: by 2002:a05:7300:2149:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38b278e4026mr47075934eec.21.1798721624939;
        Thu, 31 Dec 2026 04:53:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.44
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 08/13] python3-regex: Upgrade 2026.12.31 -> 2026.12.32
Date: Thu, 31 Dec 2026 04:53:31 -0800
Message-ID: <20261231125336.167904-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135229
Content-Type: text/plain; charset="utf-8"

The timeout is measured in wall-clock time, so that it covers the whole
operation.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-regex_2026.12.31.bb => python3-regex_2026.12.32.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.31.bb => python3-regex_2026.12.32.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.32.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.32.bb
index 0f550195b7..094a462705 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.12.31.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.32.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "b6ff5c559a38a51b30680c00c267e80c79ab358ab81efb012ed6f58d4ae6e8a4"
+SRC_URI[sha256sum] = "cfbc5e9c225da35b048d3db929e2ab554489b734e481310fe60df1b56b91ab86"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
