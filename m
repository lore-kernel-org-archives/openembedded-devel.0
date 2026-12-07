Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12791.1796634902617039518
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tR/+4Pw5;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so4363554eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634902; x=1797239702; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbfH79oGDGI3zW0XtOWULit7zQPtI9quU0thBJfSPLU=;
        b=tR/+4Pw539IYlP96oONvPT7mkMmLVvSrVyAQuZVedJssCFcOhcbMPs8QKl+a6Hwl8F
         rNgYrULKYK+awf3DgNHBQAjySjLYbFaPOs21Fg9i1tHLyjKrP1T7niO4YU+MI037j6iP
         /8/YmTGF039KlMrZBQgjqQeqRqAwfja7En8x52smwAD9Q40uQibWH1nihPfVohnj/5M8
         2D+VQddWeyecbceT1qMd/jWIIYG9tBP89SHocAAClFSILYIw4WOtQPoCH1Dwah+/2Z8g
         YJdXBt1zZhgqIaiT+Q5HJBH98XCBhY8pT/v6bcFyx14otLlSSBta7QVf07X+w+sQm8oD
         vYHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634902; x=1797239702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbfH79oGDGI3zW0XtOWULit7zQPtI9quU0thBJfSPLU=;
        b=LlKYhFasd/mqhH1FAYiG8UEwkd8mMsS+eYoV3GnwBqbbtBDkI1qkXRmqxwtbGIdBTw
         tjeU61lwHvGb6klYLKRtql1lPG3a5QM8Z9970SlDxFwKwK6zTwfqYP8k4m8QcCq6rzgE
         duqvSyI4pvYmhsc3YzxjbSIJh0+jGjsnWeD9tcnnTf3we05tyVKwPRooaRkx3ctYEQ0n
         gPEyxMJ84w+au0YEFmyJo1QYS1nprSrkclHKvqiYPEQ94kqfOPgU1xf9iz9MRCk8j4Qo
         GBZz09219wwXIG2kUgjZ82Onrjr5ifAIqNVcQjj0DvEZLGlEcUwj2Z9c4Lq+eVGzsBt/
         Satw==
X-Gm-Message-State: AB4q+uG41XQ8KKvDC4nKG+dE481C9ho7tf0ktfit6MUB87OdqAEJnNl+
	tBkXeW4sRVSD4HYlhtqzwnf3AaGN68BuwO/pLgvmax2cF74BTKFo1OFtJTf8D0EmWFM=
X-Gm-Gg: AZFdTZfqY5iYscjNxvrLe8fMLfTxyX1k9IG+2/x8jkJpzNb7/zqtSjhJEYuUsCkIxKj
	FjGji85A9Hl2LZ33tHMpIQBBrGHENyo5FgO28O56XX2AUa3idpDSCo3mkhQocDwjBY5BybdOcVP
	uZrKPD3TwOtIgPvUa5cySbEKPbOIMcjEE8s8ISM4Ph0RY5XnpldB5Nro1OYqQDprbN8ihK70l1H
	l+xkqfBI/Phlhn6lSpaKkb5b+mKBtL7dxe5Es5eDuRpk+ZAC1KNbY2qwcTX3y2XRYrCANzU1CFI
	MJqo6y5ynhyHmAwh1kIF78ETupP3ulqy2SwwPojXmOoTmB7FIBQhPGb+IAyIhocunPnuBqleaNG
	RPYqQehHt5rH3E1u9NpccSUXrxCdel+Km5e5H3+/TpG5KeMuewspHJTFZZHbg3erOyc9zRQ8nB1
	u+XV0294EADf/nD5f98HeVaRSzLn+NJlTYgE6WYscb3+46ZYATeYVErT7lpsc/IYvBlOupft5Te
	w4BSYa6Dp3khqaPB2WRzfARtqA8eeQe2eFTCjLCBCEPQqG0x+gCf+bfsUEtGM/J2kzdcIvkLmG/
	N+BBOk0A8MEQ7kc+mdDa5UXZiDZKbmkuiWZuG+W0R9Wm8mg23kYbODFRiFc5AU1PvGITWQpYVrS
	cDRLlSoL1VDBaQ8ZMBzLh+cY1VIO5vGhmf7QxpfF8e2XYHZEZ+nIGtCvmi9ueERKDCNy7vi1GoE
	oILJx5jXXZOHNQFZ6DTtIDojMqzzjkoaZy4nBL9NUSVdvyLhp0wI+ao1wCVlw29dhvwr+WMIVcX
	uHktP72cY+DrSm32ICFMptDHfR9VhBplhkdzzxEP5EqaL99EMlnXY/D/mfsenSoOtNyvqsJQW2p
	MK2r
X-Received: by 2002:a05:7300:ed85:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-387520b0abbmr13423016eec.7.1796634901823;
        Mon, 07 Dec 2026 01:15:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:15:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 8/8] python3-types-psutil: Upgrade 7.2.2.20261122 -> 7.2.2.20261206
Date: Mon,  7 Dec 2026 01:14:53 -0800
Message-ID: <20261207091453.3768259-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134191
Content-Type: text/plain; charset="utf-8"

Typeshed stub refresh for psutil 7.2.2: FloatInt is replaced by plain
float/int types in arguments and usage percentages (typeshed #16985).

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...7.2.2.20261122.bb => python3-types-psutil_7.2.2.20261206.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261122.bb => python3-types-psutil_7.2.2.20261206.bb} (76%)

diff --git a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261122.bb b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb
similarity index 76%
rename from meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261122.bb
rename to meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb
index 0701754327..c28dea52c0 100644
--- a/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261122.bb
+++ b/meta-python/recipes-devtools/python/python3-types-psutil_7.2.2.20261206.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=ec038232ab86edd7354b091c54e190e2"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "30879c88d871c99f4a632cb17826ce8ec55de2c4884ed84e4f8f293b91c6439e"
+SRC_URI[sha256sum] = "a65f97235ac33751c85cee0c5679f6aa4e70fb874b2913f6ded27e44a8b0c6b7"
 
 BBCLASSEXTEND = "native"
 
