Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12788.1796634900114245282
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:15:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oeFZAfL3;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso3011289eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634899; x=1797239699; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdKwN05RzXdC4MRcqEO2GRhEvla3l1IszZmTZJDci00=;
        b=oeFZAfL3v0MxYra2PZkABPLIIag70VaDraNROAt0+u8V6DIohy3TplpUahBaONLBxZ
         M1D+t5X7UwDvgzi+GD/16+BxpN1kNBVZeapZXFhWjMDB1L+KbTIdB7kIpHewGwGQsZrb
         OxwgiZJhJV7dG/8ymus3HPyqnE1bgdVIdt17akGat50le/zxTb9ecMsZHikEaltc37Xu
         sRxJUEr6FoXH1wO//ddhXhRUKP4PF1TipJ52SQ1eWRkGqnwQtymfrnVKVwqhpI9LtAi9
         pb0ouvOt+9ULNDTnpRh8gHjosg7mTmDEm1p1yBBHkREPMO2DdIdXxg0oReMhGBWxE0xl
         crCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634899; x=1797239699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JdKwN05RzXdC4MRcqEO2GRhEvla3l1IszZmTZJDci00=;
        b=0IBHnyoN6hbw0QHv/gRVNRqdVdLWk+2C57dRhWRdEvJqVpF62YSf7AcDS8BCnwsyOb
         A2rZALsASOwqt2Dlq9KlFvAd2Y2pwOHeVGF59RinZgdOfDORqz7kQqjFTDIov3Dw2wRV
         ORO3Sun2GriVltYmxH8r484i1r4O9YRHFtsNSNdJt68qTftxfFcBL0ULrZAIIySEoCYY
         4w2sD0tN7buMYdHjJDcUnAvVznvCYDsCMQ0/4AO8xYHiKjfCSb38Mcz92iLMeoPwnYyL
         zQhdOj3VJE513mX2Qhp6C6Gjmi5CCDgzJ8KlgNHlFIBbfImoQvhAYLbGODHAoPZM/t+d
         niWQ==
X-Gm-Message-State: AB4q+uFwH+DlkI1jAbL/Zzc/vH69bgokRfl9Ig4O8YONtmKjbMOdU+rq
	/JMvZzhqaOLXzA869HRLxvPG6VNx9sMynLdIp6CKKu+9aaIXCK6WoNLfjVWf2GP+cBI=
X-Gm-Gg: AZFdTZc4TTm+7OQjw0EzYrJQOkbTT1rDWurQf4oiw3f8VtfPy7Sv/giwM8uNYmp6UvN
	6Em1T2/hrt5RMdVFY2rizCBG8ELnDfeNs2PoAHYkkFBm3N+DFU0p37gtLJ/JORe2hFo/h0xlkbF
	lkxJlMssRuN/Gj5UCLjt4q/FmTvtbdOcbodhbRnf5UHP5XcHSVCrEETrA6ujlt3FqfSB4w2uEmO
	sZQ+SINpKf7UJG/h40goxUOF/Hi/WbbHGp50FqBfI4nNJF7kZj3tWrTds9xp3FReznpfKXmnjDr
	2yzWwGwNOgF7myhV+mdwn1eDEud1iWv0otG2h6Mq0DmfU2/GRfw4xr5Ly0UjHUrTfVlWtlC3yy3
	oY0q61wQ2ue/jP3EDdwyxdLrTGAdCDHuTgM7ugj9npHZeLlFMX6naZ0l+WbGd5UyJyL/0aLXGiK
	F836deHFg4rcJqZFI97kc3LwZOCwaTeDjZMwNtoxiuwpFl4iMf51uxN3M6IKffXKbpi10yeUzvE
	XWWRBpCOCauYKReOEqirs1QJ9tKUks4C9NEdD/GCfybjxgj6277yKy1BcizQjpUORdpxVnw95Go
	bBD/rM9buGC4yopDDyC+51rKY0UqnLKG+HUUFFcdESG9KzmdrIzye2FNiCw4dNTRunvflqXNw/r
	v4wRR49Ta6L8hyNtacD9JovHdu/K9mc6Hk0g7Pd3kutRLwEyB6Y0o84v2tBParxxGu5cHTmXCQ9
	0ZoAloCl0LeSHc+nMp9knVCFMSsUmJdxLMZchYhIbmt/b7skuaDDJmJVXEnOVn4BSS9qL0NjKCq
	pxH1GGo269K7Cp/z/U7J46RrOZ1eNjuW1P6TuoMOWjlRqdrkDHWHCEIqXi2NnyW9JmC1+0Ep1ZT
	Q5LB
X-Received: by 2002:a05:7300:881c:b0:387:174a:3905 with SMTP id 5a478bee46e88-38742cf7d3emr13918370eec.9.1796634899313;
        Mon, 07 Dec 2026 01:14:59 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 5/8] python3-semver: Upgrade 3.2.0 -> 3.2.1
Date: Mon,  7 Dec 2026 01:14:50 -0800
Message-ID: <20261207091453.3768259-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
References: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:15:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134188
Content-Type: text/plain; charset="utf-8"

- reject negative fractional version parts that truncate to zero
- methods returning a new Version preserve subclass types

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-semver_3.2.0.bb => python3-semver_3.2.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-semver_3.2.0.bb => python3-semver_3.2.1.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-semver_3.2.0.bb b/meta-python/recipes-devtools/python/python3-semver_3.2.1.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-semver_3.2.0.bb
rename to meta-python/recipes-devtools/python/python3-semver_3.2.1.bb
index 31e6cd1f76..1ecdb47c96 100644
--- a/meta-python/recipes-devtools/python/python3-semver_3.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-semver_3.2.1.bb
@@ -4,7 +4,7 @@ BUGTRACKER = "https://github.com/python-semver/python-semver"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3ce011bad2c5218ddd4973952a6db93a"
 
-SRC_URI[sha256sum] = "adf2c822d2d8908a1dce0121da7da6511851fbd33080e61da8d2ba1e0677e8f3"
+SRC_URI[sha256sum] = "0758c6e930eaa92d1fa6522cdfaed9f1d7d960e969e690a9438bbcf87fbe8cde"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
