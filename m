Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.651.1798569919685076348
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wOE9AI+3;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so7763330eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569919; x=1799174719; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=38PsfLUA00TaCrHk/vti7tZuYgX+dxIUOS+eDINd8JM=;
        b=wOE9AI+3nmxRMxoOeqxlr5vOW8wRpg1HZ/4GQP9AvG55GcNlSFKRTo9LMsG6W3H5dn
         jN1lm2l7wOKuSsGtsQUxezsI+V6iFvZnANW41gn2C9qpdnVK3t0CjtNMXtKBkeWM0Tle
         bEeyy6Ecdg95PDp/b2ioQjStf6KV5JDuBO38zN3VURmuIPnq8E+1lF1/0nDyCf5Cv8YJ
         OZLlvcVAT92thbpUhErp37ZcD1Xdwg/fgcwiPDvtdKHBkZMMUGWZXrC6WGeYPEy5JX5H
         iBNPjhpy/ZMmvZD+HDxvT4IQ5XUk3MTTxl/63lYRAjEPChew0iHUXzDxtzkV4xYI9UbI
         gXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569919; x=1799174719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=38PsfLUA00TaCrHk/vti7tZuYgX+dxIUOS+eDINd8JM=;
        b=cbM6lVEd4cTqLCaONdaXt5WOHsUUmbMttqgJ7Fa3UT0GnPMxf7AlZAGM4+8QaEnpe6
         CsKdF4Wt2GtDSsMuwd/8gXTUJXpystKJq63x3I0No/YEoIHXdqdDjiDFZMIB5yRA+KSd
         dKexL0JyWuqp/J6oLnUQS0Jr0rVh/04TuepoMiMn3DH6vMduLc0aeuoBgb70kTH3+AWe
         RoQcIGBXKsJbMY6DGUWULjm0a7HfF0Sn4cGTJ1b3cfcAR3kJ9g5FvfSb1NM42K+Asm+D
         5mEyzWb7/+v0uUqJdG/TGPRRpnWsU2L+ZOonds/KWTahHy7Onk7bKT1vWeTTlmz++oH6
         xqvA==
X-Gm-Message-State: AB4q+uHF26+qgLAK+ukw2Whzp8xmx2aXflJ9JAm17d9a3xOJQSzxvwYv
	jdV6f8iy7j5waaOkvf227OuG7TuCHWjmTzJgdoNPsFuM2UIyHOG8zZktsyS4ffIj9n8=
X-Gm-Gg: AZFdTZdF553S2xnkFM4y0CRYJ9xa0goO2d4bObLfeeghHrY1GlCEybS7dG7pE5RrUNK
	P65f+L6f3ouQA1ZbFeOm/ApoTEfhg2GTk7Cmxr2RPtN6P+DSOixM98Eggd66cyh9q01+AXwWsct
	tQKrbn69/Xgv3iYiLP+HX/cT0LC/xEya5TxM1aF4Ws3nbodmudQRI1IGrZrwTB2YvYsAw42YV5L
	Zjdn4LdlOjEZeC6dUSsxR6panVRCxL1/qPZRevGAfsJGZuj0SJccVraKVtA3kMAV2cmlpCiLqwk
	4cOQRyFPGKN+3ztsW64GPVjQtC4NU6F21Hv5rl3sTgsBSmz048WXopW8hgDpx35GKbH5wAAnqBZ
	pLgm77lpXh4UUSf2/S7Wnt02pPyomqyXlxnkrpXo3IdO+XyLs/bzLZGRJb0GBqWG7EtQOv3SWEa
	dpMEVCa0EPhJW+xO8UWTSumkYmhpmBDhgw+Aeb+ODdX9x54hK38K9OeTNhw5dBrpxyoHP4mNvuk
	34IB8ney+G220vA9GZn/dE4zlGjE58wi/H5mEm6beGmbztW6SDZZIozYZInCef+VWZ31whV1Pob
	vfKKk6Hihs4tPi4KXQ3YcYVDoyzYkYY4XSCYRyOjSimEKm8EP2gCA/RbtdZ/zIHsvAvtAMgU/pT
	oH+1JBFDYMvc5TsBYZpce2CpHb7fHSEklHovSjlVmGXyFm4pPd2FwopF1zNqhjhtMnpPWb0pV1b
	Vzc9J5cZKTG4OtawY6KMIYyWpPVd4myhkmt0WfG9Nsw/TMpW0mSyZyQzK70f/OxAMsGfNaPW3gy
	Dn1YZPTkDqPb35ClboXjy7PheYF5LEiIBT3sIVY+1npwQ5BAMV8lE8QhpyNPQ9Tij430hK6fexx
	CaMtEMZqOuaZsXHZ4w==
X-Received: by 2002:a05:7023:c9cc:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1c9b2109cc6mr23130856c88.4.1798569919065;
        Tue, 29 Dec 2026 10:45:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.18
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:18 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 7/9] python3-texttable: Upgrade 1.7.6 -> 1.7.7
Date: Tue, 29 Dec 2026 10:45:08 -0800
Message-ID: <20261229184510.3644310-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135149
Content-Type: text/plain; charset="utf-8"

Keeps Decimal values exact in integer columns.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-texttable_1.7.6.bb => python3-texttable_1.7.7.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.6.bb => python3-texttable_1.7.7.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb
index 3adf1ea0f1..6335bc6468 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.6.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.7.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "a14b81555cc1d2fd6d1f4179dd2853d574d15dc1cc96ac038250074e331dd11e"
+SRC_URI[sha256sum] = "051b04e9f15b8c778189b035e9e204aaad234de04d41e09df9cc0102abcc85aa"
 
 BBCLASSEXTEND = "native nativesdk"
