Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13710.1796875496812106588
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZWk4ftpV;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso630866eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875496; x=1797480296; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDVSFGZzNFqjStEoTcFJiCrhy71Kuzfzlg5c2k3dR5w=;
        b=ZWk4ftpVZ9kTANmIga1Wz5sv6WbljEsowqVdLz/+qj3M9q4YXah1dRXTEfcvV0BC1Y
         3hX/Aa6aui+hN556hVZ7ptviaTaicSgRtiVRUaFVkUWPQbEDb6C/Q7261tGD1OxnACE5
         STAtyoO+d0uMhm4s2DWeDJuujv0mR6fTzdOBZcfmBsdFfEYfLyWs8vv55eqZRmtaUJSe
         1PdxiTLoxW2HUGX+SbKmV5uhlAEYsXMkivMrGJBoipOXn1r7/sbChGPabYT1chsQcv6h
         k2AUGgRk7kGfT7nIa7aoRHyMkJMGHxCIuzwS7IZFtviud9h9X1meie5UsofDJ9ln9Dl1
         yTyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875496; x=1797480296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDVSFGZzNFqjStEoTcFJiCrhy71Kuzfzlg5c2k3dR5w=;
        b=cgrC5g71J6R6SqNcoNnABeel3aZfaAGysQdwLeoYFd3Zxy//GwDGt0r0XtV45rEFXX
         pADLlHecHO43thQ3HFGlJblC8i3XEqgv7MKQlbCKf3De1Fcm1WvvFM3HcrPk+1XdJcKy
         8CTiw8zxdNyJ0+8JXn2DHvFZxoIE1CBauXEpSRByEADUAZ7IdoP+24t7/fwD6RVHGhUZ
         vu650WW2hWh3rxIUYyJPsXNjcgICoUVY9+tWvTxeO/YZO9UxSKeNHGNxY3GvS6MjYO/b
         hwK68j7B3MhnRQeu6zs+L5JK3exnNWTNqGuIubLizaF/Q18eKzUCC1drd74cmdoHnS/1
         nkGA==
X-Gm-Message-State: AB4q+uGuPkLy0+UlmX7VmvmXsdZKOHftFurjCaWSJ7QpH/XFmQaXAjDX
	brGnbY71+2307xVNNLoIKP/ZUq4q5QOiti9okr95j23Cra/xmwg0U84oMQx1Eem49USH7w==
X-Gm-Gg: AZFdTZe0lJ2ixu/DNcuNihga9X9MBWjuehI+hrhi7He2cJjuFcmcdYKJyj0vkh4ZtdM
	Gy5Os4o/6bhHm/aftCUaqfycaAgGl8x5db875GPwU/gZTdDiBZg5CyOSL8c+MJx0DQgAji/oUdY
	WyIcitIKRYXPWT5H/srbnBWQre2r2GfswjtCJHmqbdidWFc+hNKBYumcQw7iI05TiVGe1cEnPg2
	KXU+EEdItyw5dxY7p4qucT/OjFTHDlufG7dnMS8sxV6xCQMrW25doM28h0H+gHSGm0tZ7Ub6ilU
	oVC+dWh0Bxxe7QxJmGHGJ2tYJYDFtuRV0prDIuZWlddqauF3rOE8JxBuTyN6Ves2cHvoIfnybvN
	aKRuoI/JoDj1r5/Y5KucNmTlkQRTroenZxwpEnCEViu3mvHg1oQOoXGMgwJ38AAvJn7GzoQyldc
	58ceG07GaS1g24CM75w52xR/JexqDzbflOzqU7L1yuHF1LdREm4BTKsxBzwljA3ZcrchSIekxVp
	0B4ORxD9gDzYJ2agyTT2idDrv6BuG6kK1Z7uJqiavn4Yw88NMzzbxB16bWxmemfV1us+h9eAMrk
	yPTHTlScGhRpaGrT5UD4GGtsul7qHnfwkwPFXwpQcpk7R3S36TjLu+Rox0MH7G5/RTII804jYNO
	ov/ZmTfduNEnKNBjXEo3L/gTAsVhvtec5XqJzNCNrJpGHsO7CW7oexDORYISupJMfSkXui7hx4P
	ZZS/mAsyBEm+3FWbII54KVi32Osd780cpR0vt/Omg7eOc+HV6hiqUFyxe53mzamWpATN9oRPL6+
	ybAaV+t5Rji4msJWdQJjw/qxvqXNuA5xGAsJ4eW/SWHK6HhaJB3/jTmU3hRCxUv3Rv4r79pCi8v
	pvCk
X-Received: by 2002:a05:7301:fa18:b0:386:1901:d994 with SMTP id 5a478bee46e88-389ccad13a1mr2308684eec.5.1796875496117;
        Wed, 09 Dec 2026 20:04:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 09/12] python3-pytest-env: Upgrade 1.9.0 -> 1.9.1
Date: Wed,  9 Dec 2026 20:04:43 -0800
Message-ID: <20261210040446.1701695-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134290
Content-Type: text/plain; charset="utf-8"

- with merge_nested = true, a template naming a variable inside its format
  specification now applies after that variable

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-pytest-env_1.9.0.bb => python3-pytest-env_1.9.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.9.0.bb => python3-pytest-env_1.9.1.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb
index 746c3ef0f5..872828b422 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.9.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "bac832a14b567ea025be79bd982c64785156b2475a5e416b7f6f561576a6d2e7"
+SRC_URI[sha256sum] = "6ea9cd583a17a9faf4f2f58ae7197186fe696adf23ae8f772cde0de9f8bd2da3"
 
 inherit pypi python_hatchling ptest-python-pytest
 
