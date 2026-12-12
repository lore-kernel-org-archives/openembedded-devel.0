Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32500.1797073484708724955
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G+vfDnSX;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso2229640eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073484; x=1797678284; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfl2bYjgWx7oTKBMYqTJ/aILjJeb0x3jyWxE2VNZ+0I=;
        b=G+vfDnSXFfc55QH88+cZVAA+rz5OxbBBHpst80nYeDdFe0n9HC6dIRxJBPoQC/cM6c
         skJ0IttFU2va4PDAVtRv0l00HbgGyMN2MRu7hkkZYB3qHAOUATrLXfRGjuciBoCaQkqz
         X2Jvc0kyugkf7RtvIR34ipNTQ+Hup/Rq7MyvPfenJvgl7VMjx3fDvxnL/H/8BbnbJyqU
         IKeCgLumJcEROOtXoEk36PquQgi8fgjTouncWhbT24D8hT8ebBHWKWofgjfLV+7pp9mw
         /FUjJp3HUcT7oLxTaN7Al65I/fUwJbEEInBYLRo7DINZ+3cZ6VzyLMD1V2Ab555hetKm
         gRAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073484; x=1797678284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfl2bYjgWx7oTKBMYqTJ/aILjJeb0x3jyWxE2VNZ+0I=;
        b=oJ80NVhcsH/DzfCNjI9Bd01NihrjI+IsBw6HiKstIeSLKvqpSGeSfmCux3uAa7XrFs
         BgToOVQVqmdnJLmlrlJ3gHpmxVn3YDJ2gdEGUgeVPZaO4FInCbKdXNOtk3AW42NU66Y5
         srmdNdrZoE2SEAPoEM9U1qPFJ7LG3gQnKQ21XF1UlVpwEzHH0dwuGRTuJuY3Ggk96maC
         Hngz92+OwDB72Y+9ixAKZ4MxKinTFPzitks+ITD3FbEoDxZYgdgGxLE5iF/S9DIP1kd3
         keROo9eDge34guWD1Ycz522m0rViz1A7u7k6nSsnsPEvk04oVltKmUaB2wLUD2gQfoDY
         ogWw==
X-Gm-Message-State: AB4q+uEI7CVBwp/nnYkHsBSl/jdtHrXuPYtg8n7VeWNOOUAihIp8vpmU
	MqHz2K6RpJbxV9e0HBtcQdEN4XJ2HKmIeke3YAn6e/VNKWZ87JoGXQd2qfyWilNo/7A=
X-Gm-Gg: AZFdTZcC++MNxc/+cMTLxytSdPY3x9sIBFqtn4QeLPGx9VVVw104uYrWq6T1eV6+eB0
	vCCd4GOHFafct0G5KsN2Kwo8Os4mkLfVYU4fKsuvteMhlIIP1mnQRsj9h8EcfWlkVZ1TGAOQxDo
	QZTU7pJ6eOSTV9K+xmsxUstBaxUwNY5thElyzqxo/c5H7QXHEdAH3ZxR3j5cdz8yD9cxlZU4aO0
	WUt4VUkUQhMSBrOAp01F4jJ5YRA2XM9Vj5LK0BHlDtmTPa9zFNk0uuKfmszsHHIbZfFBuflPSfy
	iORN93wzzOmK6n8P1gKJihccoQtuUEQQs0bun0dIB1WKfeVtz39u5VUqvoAuvv45CjmKDt3XUnM
	f6uMpd9FKMO7bPbaDL4OOz80wx4QiUW9iZoKWebCEOv3b3v8ZB3hb/DQRzY4A7uH8RQIKU5nyFq
	lL/loA8lAjtLgNA2pzOq+WgI6ycYE0H1r/5iUFGOw4JvMpHCtrzfI0kRW9qmqWfg/Xwrxwo0h+h
	JUpT93MHsSWelTAaoWjq4CvGZ4nYdZGGyg/L7fNaQv+BV50LQoGi6TuJcMOoMn6iZtry/fYxHVg
	E/6aoBAf1OJft3kxYi6Vg+8HPXSksSsMJnwILngOXF/NXO2KVYa7+EwFtaQmb331stPjN+MufCF
	pyO6cb8H7L8YJ1K8IBs9tYiBul0/7MG7abCZoz5Tptok9wI/KC0ItJG6G6U7C5PWXtgetxy1nzO
	XTQ9JC6Ig3vQ5Vmf1wq4WPjkQMV2c9BqHW716PyaSl/dAtgEx310HOZugVri7iJaW/g5Yjv7vGK
	6VAdn7grhECrTA0Xb0P7sdBvM6NPbyHC8bAFrDbrB0VDvSiQb8Y8p/BeMNfcSrERO+Krsy9VSgx
	mXhW3YEichGiHNK6F+iI6OEYIw==
X-Received: by 2002:a05:7300:cc12:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-389f636ff61mr1574250eec.10.1797073484024;
        Sat, 12 Dec 2026 03:04:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm6881000eec.25.2026.12.12.03.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/16] python3-pytest-env: Upgrade 1.9.1 -> 1.10.0
Date: Sat, 12 Dec 2026 03:04:27 -0800
Message-ID: <20261212110431.3650968-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
References: <20261212110431.3650968-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134377
Content-Type: text/plain; charset="utf-8"

- add pytest_env_limit_to_rootdir to stop the native TOML configuration
  search at pytest's rootdir
- -o env_files and -o env_files_skip_if_set take effect with native
  [pytest_env] tables

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...python3-pytest-env_1.9.1.bb => python3-pytest-env_1.10.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.9.1.bb => python3-pytest-env_1.10.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb
index 872828b422..9b5cab1e7a 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.9.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "6ea9cd583a17a9faf4f2f58ae7197186fe696adf23ae8f772cde0de9f8bd2da3"
+SRC_URI[sha256sum] = "6c91d02b954d34b18c8868d0535443eaf3c4987ecaa9c6f5a3e1050895545bb3"
 
 inherit pypi python_hatchling ptest-python-pytest
 
