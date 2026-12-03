Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11655.1796296654796970133
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=y5VIiQWo;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5931185a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296654; x=1796901454; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6nOu+I3Jzx59LAdwBToabX0Ei0wbaUvnuh+7wN6yyA=;
        b=y5VIiQWoDk0MK0Dbs9C4jvPZaBrTbaKZ6iNZXcBIZjEY1uZC9nl1zZipsWceUu5ZTE
         ZVmVTQKenVvpMs6c8bUkq+pQyiaS2//2pqO/l+u6KGAZLrfXCvElQ4c+CE+vZt15PSj/
         Ie474HLId3t+AhBSD4IDJQQFRnKZ1DhGtYADbUFk4V3o8yU5RQnxoj9XhxVZuNcLqaoJ
         59IT0TP2uqMmtd/J5G6017err1N07PMPjohFuxi2RZPbiyVF1t5DAFOwsWW4MxoEHNCx
         utbghziGJBLObvOcdXntRJBA8UiFhi7cwrUsPY1lsOwH+QMOk00Ih137FSbGI8HbgHnI
         Wblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296654; x=1796901454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6nOu+I3Jzx59LAdwBToabX0Ei0wbaUvnuh+7wN6yyA=;
        b=qv5z53DA2CDAoLal/1ebhgA1ykQ4Q01vZKrkZF8eVymCN1rmNK9wFl7tl0kQn+4BmO
         ZdbE9qqYybt8yeJ5675OgD935mfYV+9ImKQ1AywGjA8QL9dLI6IVfMu+cFOptzj/MzM/
         plsSaxJ1qpThjr1SRApbpBe+KFpPl9W56tTip7ByK979dYfNukQQcKrF2AwtsfJBnRMW
         ga8hMP9ItPfBwbgpUwWeBuBcfwuWgnglsQav+jFHcxuHiq3tGgqoAs2Z2j82sC4Yes5m
         NH/0cy46wyPvAN74C+GIPGFar62InB7Ju4muTijWqngjI38RkRpq67m3wKgxfLboPA5o
         uXyw==
X-Gm-Message-State: APuU4Z9NHjwqwAiVion0fT73MDCGePGnRbpED6oOeyuEh+vTThF/8qw5
	XXfbPM3xZcqCNzsBY1XfpTVM+99pMXNUvOpWJ4Cm2BXQbMIef7WjtVP9HBe6JwnN
X-Gm-Gg: AZFdTZdFO+HMat6WtqEHjCW6S+13rIsN8X9fu6TfNE2fWW3OhUFHAZxGCxV7AvAkg5H
	rEinXPNy1Gl2di0kKNau+cS8Ninz/3hBhvXj9WPii0tJRZ9+uuBmZ7TK7Cco3g2ErzCzWDna4f2
	Gv+Gw3CCPzZ2aIIycKB40uNq8j+EiAC+Zk33VWCrSCWJ1teoxGQ2OaMQe90GitGHzOupR05Sm+7
	XAHAKR7oE/XRySBegp1E4gOASayT7T0xcvGu2Of5+b4xZX05aDO0nALg1CylZJYwrCysgKUERrN
	NmZHKYOPTcuFCPTSyY+dJicn4aWaVefLuTZJ1vPN+W5l4SSw6BLT+WlgaIpHoIRiiKbc99oIk1/
	eT211wvN1Pye4IJDv22JaXTOqkJMCrPPKGOip9PGKJ1rbv8MpRjLO9mVPYN0JCRc5ktV/Ye8p46
	HvzMXqdT8e+DSX3YeJLZsxsq7buJPObH8UAMUZ3Han4jTYvYW2IqbaA00/NSOLUTyl+8rtJXGLY
	S2/nFa30UkL4LFJzOLl+aO/ELM8z/Rto3/BmRMPOt8xyywVSkyMKS+7tULoisiPiqNfOhsxvnZo
	yuvldy1nRwPOKz/Z9Zi0iRFtbWIU+8j93hzcn+YjQWiQT9HNdoxotyiUjjtfIWV2teqCU7mlCz7
	+as0rdN/EXZw0Fnd8VD0+qg==
X-Received: by 2002:a17:90b:17cd:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b41c97c45emr45377230a91.66.1796296654145;
        Thu, 03 Dec 2026 03:17:34 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:33 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 61/95] python3-texttable: Upgrade 1.7.0 -> 1.7.1
Date: Fri,  4 Dec 2026 00:13:32 +1300
Message-ID: <20261203111406.4182597-61-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133951
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.7.1:

- Consume Python 3 row iterators when reading table headers
- Invalidate horizontal lines when characters or widths change

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit a593dc46ec7a1018d9291e358aad158c9c3152a3)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-texttable_1.7.0.bb => python3-texttable_1.7.1.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.0.bb => python3-texttable_1.7.1.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.0.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.0.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb
index 56448f738e..65472dfb9e 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.0.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "2d2068fb55115807d3ac77a4ca68fa48803e84ebb0ee2340f858107a36522638"
+SRC_URI[sha256sum] = "ce71fc5928ede6cd7a60dbe3cb2845e6df8f5598fe435252ea1b31722415fda7"
 
 BBCLASSEXTEND = "native nativesdk"
