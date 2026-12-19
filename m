Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10296.1797657126907787049
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=s7zyC3lT;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so1208283eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657126; x=1798261926; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hDYEdRwWIifuUJi4D6IU2VfFsvtRZ7OtGDi/OXxmWAc=;
        b=s7zyC3lTITm3eaDFe/7rKpLesr7NKVjOyp+ww1DamFUce6oD2s6Fe0DyUdPfdDeqd5
         VPCZlDuu2Ko2FXZe/NT63cdRJ7oKZ1grr4aTWqG4J09U4RfVwJEEjsk5zEwlv3kTAWZo
         45Lho1Hg4nK217iHkNJf2sSKtsJ5MtzEto+tpdV4raEekwFwdjuxESXL8hdohnx5uw1F
         +Hv5rfReEAsUD6b9Y/E8w4bUCAvyJ7d6CUIVNpl+/Ie3kQ2AC0nIZgtfD6IFgFLfAWm4
         78vTpevsAtgY3g28eN7Eg9EWK08LAM2VCFdaghghiCEKXyMD/H3VRxPLB+x68vrUnc44
         OOxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657126; x=1798261926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hDYEdRwWIifuUJi4D6IU2VfFsvtRZ7OtGDi/OXxmWAc=;
        b=Ly+l2jeF06hNAT4ewcBTwGbd3ayb4ekTVbdW2xHcE9YnGY0q0R3fUO5GafxZbElzIS
         u8OAzvNF0spQblBa3cOwHaV2MbQxysO7QO2PuCtW6v0libdRV4uK4N+2uy6iMS6pjUaM
         +4f2rHdOJlxSoLJmDo6p+tUQdemiCT13P0wq4AoCwqFvS7ihMuIRGkZyD/L7//s+ADzd
         OAAK5jNrxmcheWfxIXFJEfUbKy9WadagvWELiB0m4ALb9u4+JTK1Y7pRTp5ZjTvvMspL
         vqe8Wc2GKmvfPMuMFf9r+uaBOXFfTfQrCKpFEwneFBWUwU6IIdhp2OXOQUgEZUdj3T/F
         BRhA==
X-Gm-Message-State: AB4q+uHUKMbp14vag/PtZsb36LRYkrOMugVQ8pA/uCv8Ie4kIDF9q5tl
	6qjJ/vWnPZ6ZA4Bz4znpA0NtxoJuLIZlSQIL0MzISu6SalTp7V/TF9/46bmRdlKV93E=
X-Gm-Gg: AZFdTZfK6Pw5ArXf3UnGIhwfIbwlcW+gwMmZz8N+1O+CAKO5EyJhUJC+ofHworMVytQ
	s9IsHhULY/2uGr7YvJ+1Q+BLBnrClcoRXU9sK6kk/SR8r9vt/bGXULDCisHWXK6jYLZBF+QQU3w
	Y4aAzs0TLsO/TUU7KcEB27sPIBVVmoNqIwK5OVVULkDfHC+L1E0bFGVNqj/Moh9C54pgZ7kuoNl
	5hTZESjjrLOfoKuctLPoiDkB5UcUEgwxFSOHEjpHdFomLGmWawRKqckjGI6TYjWDNmTWEujmyLl
	SLGNjUHcmvPqaCNUBA+UmLKvECZ5HwL8fdYbnAJVVa29MQ+IMXXYSNUFLH6ytvl9Vw07/1hlZzh
	uXMqv3H/wbje7UDtHIAHrF4tFKQXKOUoDobiv3ol05hIulrJz5vuZoMZUORYIsPD1jDenSxjPlu
	DYNQTl4XPXfjVfts5ezcfbYcgbTuBMkGfFCDt9LztrmsCTrdO6NAXDl3L1uFz7VlctFOMCm0S5X
	DmSKcyCcXuvkwA5F8jXKenDiRmEmCmxEPMj7PaxisNyRfWUd2wsP+NyqXvUVTe/aRQHeZGb341K
	MEsoFJNWI/71TyCkuK8XFo42+2GPkjFm0GiZyNO7ovhygtHJfWq9v0NV6yF5gk5c+Q80XQbf9ol
	Lb+3vBQ/+BD5V4GVnLk44usk69J21cl4lfn0nWz3XDoRUbM7UCxdOg9SPVf1wXffPbYELQiyqGA
	GIu1/AqMxgo9D+WeX325BUDuzqVdQfyab7lEp/+AZcU94QHjXrXxbEE0m2VsPVp8n9zdl//v57t
	MLS0NnPvmgDccDLgOzXmbfwvdcAf1f5PACBlNyGLqGhal2vpMGnPgkrszqC/0EM+qdqqcSy0+qH
	xmieihUktrIHCOVTsye+Vc+Tiw==
X-Received: by 2002:a05:7300:2215:b0:38a:71e2:8bed with SMTP id 5a478bee46e88-38a9a0dc38cmr1396582eec.9.1797657126260;
        Fri, 18 Dec 2026 21:12:06 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:05 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 20/32] python3-faker: Upgrade 40.75.0 -> 40.83.0
Date: Fri, 18 Dec 2026 21:11:32 -0800
Message-ID: <20261219051144.75146-21-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134687
Content-Type: text/plain; charset="utf-8"

- New en_IN company, currency and internet providers; valid en_IN phone
  numbers, Aadhaar numbers and bank codes.
- Fixes: unique proxy with list/set/dict arguments, es_AR name_female and
  name_male raising AttributeError, mixed Latin/Cyrillic words in
  provider data, ko_KR postcodes, zh_CN SSN birth dates, MAC address
  first octet bounds, current-period date providers.
- Cache cumulative weights for weighted random_elements draws.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-faker_40.75.0.bb => python3-faker_40.83.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-faker_40.75.0.bb => python3-faker_40.83.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-faker_40.75.0.bb b/meta-python/recipes-devtools/python/python3-faker_40.83.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-faker_40.75.0.bb
rename to meta-python/recipes-devtools/python/python3-faker_40.83.0.bb
index 90cf3af686..4ae4b0e875 100644
--- a/meta-python/recipes-devtools/python/python3-faker_40.75.0.bb
+++ b/meta-python/recipes-devtools/python/python3-faker_40.83.0.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/joke2k/faker"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=53360c4126f7d03b63cb79b0dab9e9e1"
 
-SRC_URI[sha256sum] = "ae6caeba3dd9927c8d91cce71e326a8242fdd250df5bd4a5d5fa911d6924779e"
+SRC_URI[sha256sum] = "f3eccb1df45a24323b374a7a4c9a3bf2ed3cac6d22b82651a6e0f312cf662c73"
 
 inherit pypi setuptools3 ptest-python-pytest
 
