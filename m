Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7044.1796974422221480315
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iBTxhCHm;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so344664eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974422; x=1797579222; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4LODsI3CGa9N38SSaoEstRFZhFLaJ7wusTmNyf4C+4=;
        b=iBTxhCHmxI6fvV0zieNZ5zzmhiH8kl4ELYCw0iVcNTdO9lhtOSe0CadKuYpZpqjeXj
         lOaKzmHNN4UdTxmo1oQm4VXZC6+IB5WeAWSlba6edoUawev3pINHbUO1ngRgA4A5pJ3d
         4Un0kfh4SOAnoX8KiGxmd4M9h5wImkHPck2uOiYZ0U9fq+ykuX9eC+MfoVCHAMJdtFv9
         qQMCgIOtGyUdEfs2mlq7LkfMe2ZqKeGLmailtxcqKR3OAl35Ae2tFzA0Puufz/E3eDfQ
         tVTe0Xjd7/+ViJDB1qEVL6BraVC7BWk1lPhJC3NMeh76nqOoZBj1BsD9/KzsxviwD3G7
         0+aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974422; x=1797579222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4LODsI3CGa9N38SSaoEstRFZhFLaJ7wusTmNyf4C+4=;
        b=QQ6y4vricZfQo5VXfit0vPdDDvfY3xpzNDnneW2bKz3Ip+zlML1Pu+MQ4ItujwWYez
         TiRrUHNBoXbiF9JxQdWYl88JI5txznNxXh4owAuiixKdrmdMEVGJmCjUkg4+iGVRF7fw
         hueyP5YJbUG05YotY+CiaczXCsdijYDwMQvXm+hz4c5hRwNn3WE6Os/P9F8IwtqxKSGf
         YKsncTI+q0mS6TH/lFwsSL8K6OU7pCz8dRHuE1wmg48Nif25fBjkR+LHPxnhMAJ6zmcg
         ECXqixfSS3puQWJYPdL3eYUIcBx6xZdo29eNcQigrT18gQajEswf8FqxoV8Q6R/NMm1J
         7Trw==
X-Gm-Message-State: AB4q+uH/+ClC+CbvRjz/u87Fb7W4koh6GbAatS669gR3Y/X7cx/M6H8N
	6z23hDdakC2Nyq9zb6rymKL8J2XVHZVi9jRC7h7wrh1tyiu6FbR/I2INPNBqk3MjTD5JVQ==
X-Gm-Gg: AZFdTZctIgFP0dB+dQ7EmWL6nOH/McYMuVPPvm5V7o44ruZAwXgsarbx0HDZ1tCCsfA
	6iCzfhuIgozilhSwQNHF5TG5zXzFnCTdTrC5UsOM6BgdsIgFPDB7kiUW2xLadcEamU1taKe61sq
	KombVDiuLLFzOKgfBQNS1y9eA40O0VZ9hf6eg6/DgVL9ZLWGHp/JR7W5h1GMqC45vpu3D7rwjdM
	orTv9ZrkRqBfKWdfhHttP/np5TXtcptQDK69dQ/3GVFc8iFMnpJaJx6G7+nBQJvH1C5N8++Hbrv
	4y3xPzX+n0RpcSA1v0y7EsRNbdKydhIA81UgrGaPviaHdOTs6dwSZBhcg2RZT31BYqqHWt43Fas
	82cKzu/bWMHp4bImacjUoT30ekAScCpCwOIrJkl2fwgUZVUiMD55mLSg/3t9x/eH+n6gxoU/+GZ
	xLzSsjFZsWE7jGbcs8g6CNcIGrQbUMs4lSjQbdo0d9f+7FlxoiS47pBX0OsEcRv7EH5fZNo6JwE
	tSlrCUEz+A3Ea8lxZPI13x3zPRpI1TgyDmXnxESghuDccxQrgze7JZkPEtyRAiDsducK2B6l8h5
	Nynp/QPSWbiOelfVgjZxNN4LbXtwZ6P/WZUdSDpxi5C0VymYUEeNqeYZqiZjBxVRKi3ykxjGdUm
	kV+6Er7HDNgqKMLenDC+KDtLufS6H0dMFow257pfNr2wXkvWSwnb/KiMGncq7YQ+ez04TGX7J/f
	TxLlQvCpIVvP+DRo9AGOIlX6MWIQ4wXHz3gFXwX5JxWUhjzbtlrzANmoDlMCqJW4fvUrwjcAN3a
	vfgTqQU3wkOJDVBe5CmS9doIUnGuUQoH4PSjT54s+6ZZK6SxLRsy8H74Lp47KFkn8UAbE3sP68m
	y1vxg06UXFuUugQ5m/5U5kKlDQ==
X-Received: by 2002:a05:7300:7c14:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389e7ba6786mr1223836eec.2.1796974421490;
        Thu, 10 Dec 2026 23:33:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm3324908eec.24.2026.12.10.23.33.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 6/6] python3-virtualenv: Upgrade 21.17.0 -> 21.17.2
Date: Thu, 10 Dec 2026 23:33:33 -0800
Message-ID: <20261211073333.2956062-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
References: <20261211073333.2956062-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134334
Content-Type: text/plain; charset="utf-8"

- plugins can pass an extraction directory as a Path to
  AppData.ensure_extracted or AppData.extract from the zipapp
- show the error of the venv creator and other helper processes when their
  output is not UTF-8

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-virtualenv_21.17.0.bb => python3-virtualenv_21.17.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-virtualenv_21.17.0.bb => python3-virtualenv_21.17.2.bb} (88%)

diff --git a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb
similarity index 88%
rename from meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb
rename to meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb
index f306e5935b..c8db9bb60f 100644
--- a/meta-python/recipes-devtools/python/python3-virtualenv_21.17.0.bb
+++ b/meta-python/recipes-devtools/python/python3-virtualenv_21.17.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/pypa/virtualenv"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36ef9437b761b314fa717c786c5ca460"
 
-SRC_URI[sha256sum] = "8d3bca9909065800ebca3eb222c9dbebef2ab01d9512c18c0a995957e827d144"
+SRC_URI[sha256sum] = "705728cafe7709f4bf40c59fe5d59d30e7c8defc546ae04a331b8a5222979c6b"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
