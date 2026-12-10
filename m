Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13711.1796875498627004896
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hu1SXUF7;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so395375c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875498; x=1797480298; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V+StDdl4eOn2VGk8rVnAsyaor4ub8KRrFeXbwd1DUeo=;
        b=hu1SXUF7y91iIvKZ/w/cdOtLmeSAo/qVrJz09x+pTbpMH4PceyaHSL5FTEmywixR5Z
         OK61JXWG/o0NI/TQ4dU2FuNlrCuglO13Xm/ygE5RXrYIQ7tWfRjG4wfmUTwxpttDCAuf
         6LlB2Cd0Yz+3qqdCqCXFH+uTsnAt6W6Hj1BK0bljP3AHM56uKSSmyPgf2MwsIKyxwtfS
         3rxe8AjUNESMNCkSwMzcwXEUuunJND70MmF+ck/2ypfUuZSacKbVEo+2EhzDoH7jEddE
         ezPDa+H0ORyxNIQWSbAzye8QnkqCn9i/e80HH+t382fojUROy3CVekAsf99YeDHCxg7B
         +t4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875498; x=1797480298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V+StDdl4eOn2VGk8rVnAsyaor4ub8KRrFeXbwd1DUeo=;
        b=QYTX7l1atcTaju5yfIDQ1LdU1yqyYHqVL4UfuX/N3cbmBaLzeJ6F38EgH9BxOxoqBA
         kZdBX07eZgrPVUA4DWPZZaRFhm8lIB7u+Jk/I3YbeyjVJE/zntflYzdrEAJZhYkKdmmd
         5MqIaaJIqjdmjVNByYWVlOlMgpFQp4u7NMF1BUtHYJdekJlLpxCiZNoC6dmbT7fG7Zha
         I3y2gdW5uhO7z8A85f4nxiFXYaJcJmzAwodxFWKUlZoI07hseRN2YxQRIF+NV3FVIX1U
         poeYLO/gOvGGetpLKuBN3DpaLglGxHvQL8VTFRIfm62NxprJ6XdtUwaxZYEd5v8bh6b3
         iTrQ==
X-Gm-Message-State: AB4q+uE15srUMCobhEZaVbYjtHFFOoDzyTPFyvURaE+gIxmMnxRCI+3X
	Rli2ioQwS+tdE0W7LkU3cTUettafRG/6wNJsb/fjvGAt1dtU3Ssm3g3B+fzxlvbiSMCWEQ==
X-Gm-Gg: AZFdTZdIgjkg611o3YwfVJPRv4OExudeuZc3FcnoYDL4c0hGT6A5YnSi2K/fm6RH+yd
	1NpehbshYwHgiYvKgr84n4kxDgKPxf3dcQEVcyNXR4Y8V+A1Z5cD3rvNkw/GHCbLTDV6MG1B1JK
	iDOM7ok71Zwi+hKIH6Ys/ZZnE3XinOiPesvnzNe+THrpzMNOv1M5d5N8QoW9nWUDMx1J44mbtq7
	WkwpkiTxYAmrQUV9v65Zzm2KGbcLsHtdt/gxC5wkct1uaOojqZjxTB1aH5zmBVo0ei+sLvlGtjy
	KQKwZXCWjcOt4PDcwL5aByDb7uk7rv2zebqx4X+y5fNnVdhH5gfTTN/DQAZ5Nvbx9fuW8bhNKhE
	nwQZVb6fgMprbZfvLSDJSyF+MU8yEY7Gc5URV1LHVOqyo1y3zz1rZZZr31UYJb3VsMCI4pS+huw
	QsRU/R/dnhVmbcbSkocWo1xHlEYwRYzxTMzgqQ5MoeKs47uCbyU1wNJMFEHcNFuM68JjR21+aMo
	7jLS2CfOGH0kfeXhAvpk+gS+ylwJJafkKrnQg6m5D5MuHAwe0oUzdhpJDfm/oaCI+tp4eNRsvCj
	AbI/U+NqEwGXgLd97qOWE97DokxVtuC1l1gpzi+3/IWHRhyUHtTyuy/+W/W7HA7YyxOYarIdxt0
	uYWe4+el0TQwEVNnyELhKC+JLb3lHtEBE22VmEnJbDizmce4uHG/yMqNRB+ZqH8ukDPqQJf/JQC
	gyt65aymsWkZvzBN4bDyL+204FMq/QFtQAhxrXmPwKTExxcrjSO2K8j82AVOn0Ib7m+oQxmf+au
	e5FqlYMoauV/N0zmkWAbv817lZEN89eORZiPq3EHvxtfgXivzQHoFqwFP/u0gFkAsd2DHvWBq+M
	BN8A
X-Received: by 2002:a05:7300:fb10:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389bc57feb2mr5028538eec.21.1796875497881;
        Wed, 09 Dec 2026 20:04:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm15441673eec.17.2026.12.09.20.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 11/12] python3-virtualenv: Upgrade 21.16.0 -> 21.17.0
Date: Wed,  9 Dec 2026 20:04:45 -0800
Message-ID: <20261210040446.1701695-12-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
References: <20261210040446.1701695-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:05:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134292
Content-Type: text/plain; charset="utf-8"

- accept any Mapping[str, str] as env in cli_run and the other entry points
- fix deadlocks in the app data lock when threads share a lock file
- creator plugins are asked again for interpreters older than Python 3.10
- support CA certificate directories, ~ expansion and client certificates
  when reading pip's indexes for yanked releases
- virtualenv --version prints on one line again

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.16.0.bb => python3-virtualenv_21.17.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.16.0.bb => python3-virtualenv_21.17.0.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb
index f3835d9f2e..f306e5935b 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.16.0.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "7a8d8b57159e6db1079a22a0e18fde320ff542a007dabe14737eb9e3d3d232fc"
+SRC_URI[sha256sum] = "8d3bca9909065800ebca3eb222c9dbebef2ab01d9512c18c0a995957e827d144"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
