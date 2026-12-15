Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6951.1797372300223193540
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=DWT8oTvH;
 spf=pass (domain: konsulko.com, ip: 209.85.221.46, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1066330f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372299; x=1797977099; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Msof7K7L9ETRc2a9zjzkBCMIUr4r1M/oYhDwAXvM8U=;
        b=DWT8oTvHeaYyAE01/EVutk1yYRL+ice0tCVgdwRo2OUhxj1eC+q+iVwWl+7cXo8Rxg
         JkDMVqFFxgCHdXcPC0scol8RxFEALpIdN0FH4gwZbhddiVVNSQwrLoOfvnRIoeLdRqUc
         FZigcu3NU4c/GDtRgEM5zhuy+qv50HBlRbdLA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372299; x=1797977099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Msof7K7L9ETRc2a9zjzkBCMIUr4r1M/oYhDwAXvM8U=;
        b=2iYR+av5BKpc6bpcq1NInGJpVunAS/t4EsWOjrpQhS60+Gs7B72QWmxXObO6OdYK6t
         s1G/JZeyt/7LhltLh+ADqxrejYq5Swdz8jpbMFlJBT1kc/02xk6cikFMamNi3eVMTXu7
         SdCcHNh9VS3toUaoh4f6eGW2p2kpV2UhVSqovVz0BBCr2tYADflHOvg6l/BDKRCjSFGm
         ufMtWRtU3XkFhxRKh24wnQ7Ty/sYzmOYn/SWUgHfMzaKzlqrh185Ys9SoWXqBCYInMU5
         KEOTT/ehIxF9u0trXJTqniC3sDeCiai9V6WCEGd2AKNdC6/ZrvMJhnyjASZvoqozGAlz
         8jgw==
X-Gm-Message-State: AB4q+uGVzQMmsE6ac0qYpv2kZmJRecPyF46cb+CY9Xp9a74Z837+EgIf
	V1GCLtSvoQoe14GF0vjmBhrqW6GpaqZSf/SIbWc5MRXywZJhpKvlqTdcQNzCLckV13g8TjjeZrt
	N1Btp
X-Gm-Gg: AZFdTZeMtCC1PJogvJC7IrbR/ZGREqkIbl7n2l5ulXDEig6cMF12cZipL0a690ipGUp
	67I4Grae/z69hTz69CgRpb58xRKIgi707dhhTXCjixDeKkfzfu6rEzCWc/i+OsY7lqaEPcfdYki
	s/qVMxuheC/lfWApgDNvoJP5Hldn86DXTSaVZFoHkmPKto1wHJ0AY5pwHX+2ABjnISBGRQA4QyY
	T3rclgmJqXVpz0tZ13ejFySJ6FQxUdkRR0YQocnUUoZzGo+uLWCorQXPybW+lAVdIOa4np82sro
	C4ogjUbyvU2Dl2kXnGUz/vsEi4KIro0AAKhNhtaF3Q2bOWl843hTKokG4XfcmoAcSD7j9RDFQGA
	qjuLXfA9fWC/4ezDD8TPFfqMZbeUWI+XG3G3WwqdVvEvLVGKUP+BoLWI5Mm6bN3VnrzK2XlyTtm
	p8MPzD3/7WGTKWQo7navXGe+Vmfnpiooxq+R2kANkuwaw/LjlpNWJ6WGTawHMSyju8OTVLeXOH/
	fcBBwtcJTpW8B73jCPGyNMCWBQJEU6kyTFSymmZIxzr6cPr4FtXj+YH4qBUkwtjAhJA2iDscYnC
	eZ+uFJKleI3VWxjjX6U3HkBu1pH0KDg96Z1NyS3JiQa7ZRtJoLxeeUgvmXWOeCFLrHL/Ml8v2Gh
	CiEkT8+qWeNJRPHTiRiZpbPpShJrCJoGz3QUENBiba4WfaRyPPZWWTSO6vq7nZBjYsA2ClyZOqZ
	A=
X-Received: by 2002:a5d:5f91:0:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4ea7fc2c642mr360065f8f.44.1797372298880;
        Tue, 15 Dec 2026 14:04:58 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:58 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 15/21] python3-regex: Upgrade 2026.11.25 -> 2026.12.10
Date: Wed, 16 Dec 2026 00:04:31 +0200
Message-ID: <20261215220437.827542-15-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134501
Content-Type: text/plain; charset="utf-8"

Upgrade to release 2026.12.10:

- Uninitialised start position in search_start() (crash / stack
  value in Match.span())
- Fix hang when a repeat is followed by a full-case-folded string
- Fix runaway fuzzy repeat of a body that can match an empty string

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...{python3-regex_2026.11.25.bb => python3-regex_2026.12.10.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.11.25.bb => python3-regex_2026.12.10.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb
index ac9be78eb5..8252920a0b 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.11.25.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.10.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "d3ea8d9698f13f3fd08c65f9bed0bb07bcfff80b61dfa14d86b8cc398f886588"
+SRC_URI[sha256sum] = "85c33bab61df950b78b0084d72bd1ef636da68aaab453bd7a9852d3cbdb98c0f"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
-- 
2.47.3

