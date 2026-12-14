Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70380.1797233325583594738
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KP5Ewucq;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so7642805eec.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233325; x=1797838125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDKlqg7Udj3WujhbwbFizt4S05gM+Nv+QBLsHVQ2M8o=;
        b=KP5EwucquCWXqYqfhupX8KsNVBwvs1BNFV5YEXN96Iy+ormxVrNFb6vS+N/wYmVZO/
         JgpKW5aWQEeSwkNxDDbh5HYfNGyAXgt1+aa6go8ggORhf0+5NcFGMGgCqQ6nsfwDOkWj
         Mq7vNTXylJR2pdeNN3Jclc6wB8t4hJb1kDQzDm3Zej41bZa5h4PqPcv4xPEd0kv2RHPi
         th0+9/Gq4mBAv2VrN27rp5l0x1D7w3bQCEt/jVXHulBrMz1k0NPVlpyvx3eUMs5Mz8Nj
         47qNssr1pt+SJlnESfGWgJFGbFrclkM7yjq5g8ddsZBKxDbxmNss6bwB8CaOlt9ghSrp
         2H8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233325; x=1797838125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDKlqg7Udj3WujhbwbFizt4S05gM+Nv+QBLsHVQ2M8o=;
        b=2OH+4Rkt8UX56ZkGQzkKwwrbf3T2tfK+BOW9V5O0CP8N8t3PF8xs7YItoEj0tkuCL5
         RZxzeKKnLRIBRxOcLM4sY6pObMa0nN78J5wLgoA6PV6Cqbp23NNDnAs7zTOfrG07BNN9
         oxyk74yZTZ0m23RmBW06Y2ZJBN5lU6+cKXmajpSkMcmNzuo2eOj4JYQdTteXb561BuX1
         L9i6BeXhFmPLZW9qS+d6i6AiWT+w1MB79R/iN1u8EyyuNBaarJ2f6CXijjhajN3Pcqvz
         VxMqXyGmJN1WFN6bXLXNEhGG6ldXTAfRzLqeXg80Bt+ULYoxAL+nVEsalNz+b+gwdWCK
         Jdag==
X-Gm-Message-State: AB4q+uGX67UN0T44gna+sWL+eutxLPFnyCqQXXJcFTynGU5+3UFlr0gI
	/MU3tkN10d8U/lS/g6HddYC9FExIaGQztTYIhmg9UY7xAXtHlM5yCgcdkm4/eJlok39AqGjh
X-Gm-Gg: AZFdTZcI8KILjL3AKxS4ellQe5RAHoStFoVFQQoxXqzL+yY1ondoQ23A0XVtaiGvaNM
	YI278NfflhJmI29pdpw59VmmGZ67qcRgaVDSuPgg1FAuvdmx5o0ijeO8pTNnL9EVF31up6seWhP
	ssqk3A6+dsqjZ6UGIqMca03vPyjtz0L80k5neTyLHEFc/xHYHnH3qzuAe6ZDp27SYtTEZBreaiV
	yQil0eana1a4o2236qTZunUAL8XJSvBaFjcCCBvn/uqQI7yQYjMW1E4kgJ2ouLktZAAHl4AG/DA
	T1j3V9w63xWHkqZdVK+uEHvBzbuAdIxpELZZzLoVy+aS3khnfQEMzuT3l3nX63LPJBhKJgo1By1
	rvlthtwqujMGzLsFq+AKr1BKuqtqlnENY0KU7gFmXfr1XP+/kS3MTwTNGqhkILSiOFJiYL4Wz0c
	fmQ7yvyW5qn3Ov/mRJrEp8Y65xGSw+N9JvueQS8978gnbVBSOGGyGMAE7tq4hQdbmrfipsF4UR9
	gWPlYpYhMPm3lNBurhZbxY7H8xAy0elb5EMJoHciScGgols0pHh34Q14SnmIpyLOmyuSzVnu099
	cQqARlXlqxPp9qSlB7lo9/rE6db6MNJFuUFGTiEXi7rW7kve1MD297t0iglgVqUqD7bW3RHRS4C
	Nfl4x8CG24PDagrcC600bkgXOnB9w+Du0USYvjp88IctMTdQyQFVDQBV0RWPl45ThTlsRP/p7/Z
	1vY+xvUMrtUSpfEmEM3g1c+x2Icvfryyy3YaInavbaSDGaPgUcwTDvEz+WGymO5YfAFwCnWU7gc
	p5je28vQ4L9h+tz3PO6LZA7PwX2vRPVl/A/TQTW507/ZRf5xZFgTuCRevVcNzIzbSeLpqjaqohg
	dKUuFXkDC4Z5AqQhxMqygLbhfg==
X-Received: by 2002:a05:7300:7496:b0:387:6059:8c31 with SMTP id 5a478bee46e88-389fc941d63mr8032496eec.21.1797233324854;
        Sun, 13 Dec 2026 23:28:44 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:44 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 06/10] python3-pytest-env: Upgrade 1.10.1 -> 1.10.2
Date: Sun, 13 Dec 2026 23:28:33 -0800
Message-ID: <20261214072837.1844204-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134422
Content-Type: text/plain; charset="utf-8"

Avoid false template cycles in merged TOML tables when skip_if_set
keeps an existing value.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-pytest-env_1.10.1.bb => python3-pytest-env_1.10.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.10.1.bb => python3-pytest-env_1.10.2.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb
index fbc3f327d1..63deeaced0 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.10.1.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.10.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
 DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "40aedf0171a528da25394d6142813d3457cea57967126904e27716cd3d64c641"
+SRC_URI[sha256sum] = "2f069bf77b6924ba7c70b2f9bccf51d76220b924daabde09b2e836bae0befa53"
 
 inherit pypi python_hatchling ptest-python-pytest
 
