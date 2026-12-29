Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.658.1798569921397308877
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G8+g2r/U;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so7738478c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569921; x=1799174721; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VcQOEwKN/W9Ilyn4+yyXQREPqqkV7Bsol0kRQtDf7zA=;
        b=G8+g2r/UxD7cwLdEkRJKIRo0oan/Biuj/bn8XrR/XL1Cqd57eLpkOHEq+JTCcLUdLG
         T3xurcFgie3doY84PFqKcGOFNjHAXlzBbBxhynlCfJtHOHVCzh7oJJIIrq0R69R+oNu9
         2RR7xixDnDcPakvu1F/SfLvH7oIQ6T2S+YdL70/4baq0Gx1IfBjJsnkXGnx8LtwapAy0
         P5JIsQ3h6fuXXdfMuMify2buDR25khEOWMQs3s5y7Dh9mXf+6P2NFhZyhMz7EvccmdKO
         QIDs8emqq9MPfzHfHS50wjpitFs0+LY061uk6QT5KUo5JPYau5S8Dz9UAO56QgIzWdrU
         JZvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569921; x=1799174721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VcQOEwKN/W9Ilyn4+yyXQREPqqkV7Bsol0kRQtDf7zA=;
        b=qnn4i8w6FYVO9JG9G2H7K8leemBnLavzFIttKyO0vCdVEdA6s7DtpjVgAju5ZsP5E1
         Y7+Y2mYTRf+z3BymonDmjWDZy5EZzGWFJGjB57b3B0BlanfqM/FCcv5+k2pWgqduhFda
         k0iYmRgxGNhpImUVHBzJ1EfikDCh9l3k2O2U4P2sZfSowuLGy8jqg6tj0az1tc++xhr+
         b645kKExNnjOt7YGmc6E1NcirJOQ9gQU2MOT4xayI92V0zRpJoWb8cK7+BNBtEqLYce8
         fRnGV49lEygFRB9JAvGy1vjD6PekSGYcJAoO3poa0O9h/q1gBU+h7qe9jbOxTNA1B1Pf
         fBoQ==
X-Gm-Message-State: AB4q+uEsP2MGyoZG6zUSfqHQpy9WKePij05TNgBHgINEEG9SCOv293JJ
	hBCaxvGrbfRpXqTbk4ZYFW7x/GqCzMiF6Btss5yQ4EOaidCQzZrmolf78g3Y36l3Y0Q=
X-Gm-Gg: AZFdTZf8zG1ReUuNPOZOqX/hoclMSyiJx5CR5OmA3oZ9LA5yqz0CoBDtBlEPEIbH4C/
	JbJHQRqBnAicub/RtSUs6qgcQ/eWaeeMf/k3kk2CZ4fPJsG+hG1jc+9oTsS1C46pI8tRqF9xFmO
	gAUOrtH3VbWvUFNfTr6DbH5G/cHpHFovnAz0IKO6e3oRTe5DX5eJnqWOYQ6yw55W8068UHMynRr
	InAAV0uczMl2Nv/GHeZ1GB5k5qatRLwXJ9EA1CQMcPDzHCp8VKciaUndxunLNUdTuZ9iAzjrtL8
	leT2dK1GxCbIkMIuwDrfxetttap8SJq626zjbUOdu3UKS+G/gWDcmf+RXqpsNMRlvtO5KLC6En/
	Q9jhMJ4Ycy8WnqM/jAVlJWzD0R8Hoi/qMvyQuh/NBrswHw56yFPGsxYk8vAN+mz9e0WVYkYnIwE
	DqCyRqkr5RzHD7e4+OC1x85J8hCu4NlVz8/w0udu4j95uq65fv3ArQdj1E7HJq3KDu7Ow7FbW7s
	dJ2hNLL7b6WOmkBuzdILmqrrvmR7sMGoNYYK68HYrDAVWXyDv88vVtPrsJyFhQLJU1/khos+Qq5
	1MqRDK2wb3Bq2idpRE46/+ZJG9+OgLJCVS3WHSvUeEwEyeijSjXkl44TzVdKa1dCUjOlzIYUE8A
	zkWUeVfKAc+RG17f/KtI46UE8y1yo6dpxGDLKMEarak9faZ9t3HDjE8j2NcUX5cAJ3UjRofa2E+
	Mk0B/FyLW3EDLOuuKlCBSAzuUdW0FtZRSk6MfJJ3Zoo2fzTZSSiLO9ieVbG/7RKiUgTFBCQsRNF
	uMBiXHUbqQAY1s/YsyTtB+dP7OXVzXZiVP4NRm/BOU3nwKLgvk1sSddHtcaiX73yJqFYykQ+/+I
	RgNsJx8Kq9xYvWREUg==
X-Received: by 2002:a05:693c:2d8a:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38d7240d5fbmr2306651eec.10.1798569920683;
        Tue, 29 Dec 2026 10:45:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm82637946c88.4.2026.12.29.10.45.20
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 9/9] python3-zeep: Upgrade 5.0.0 -> 5.0.1
Date: Tue, 29 Dec 2026 10:45:10 -0800
Message-ID: <20261229184510.3644310-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
References: <20261229184510.3644310-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135151
Content-Type: text/plain; charset="utf-8"

Security fixes: remote WSDL and XSD documents can no longer read local
files, the expansion of multiref elements and schema groups is limited,
unsigned content no longer passes the WS-Security signature check, and
settings overrides, e.g. an Authorization header, no longer leak between
async tasks.

With forbid_external enabled, local documents can now only reference files
below their own directory. lxml 5.0 or newer is required.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-zeep_5.0.0.bb => python3-zeep_5.0.1.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-zeep_5.0.0.bb => python3-zeep_5.0.1.bb} (84%)

diff --git a/meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb b/meta-python/recipes-devtools/python/python3-zeep_5.0.1.bb
similarity index 84%
rename from meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb
rename to meta-python/recipes-devtools/python/python3-zeep_5.0.1.bb
index b5c7f8c24a..1a1ac78212 100644
--- a/meta-python/recipes-devtools/python/python3-zeep_5.0.0.bb
+++ b/meta-python/recipes-devtools/python/python3-zeep_5.0.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/mvantellingen/python-zeep"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=23356a26b06086844496d9e634f58ae5"
 
-SRC_URI[sha256sum] = "d8b0a97861dd59b1dc31c58b82a500b07a584e82f7668d5955d995f2527bc5b3"
+SRC_URI[sha256sum] = "34563309c7e7c4cc320bf1d6ce16d28a34abd32936780599fc994905f70c52e2"
 
 inherit pypi python_setuptools_build_meta
 
