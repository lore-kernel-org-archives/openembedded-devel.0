Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34438.1798721630116272973
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BeoeFFO/;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so16382223eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721629; x=1799326429; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbjcHEelb8kbiOWD/gvQitptBI/w+lyaWxtclnKlSu8=;
        b=BeoeFFO/GIikNsdvtN7BXNRSefJ9Hnsn3BEornJNPi17AEt7oV6v9EJIQpj+PB2R5N
         qD0vP1+4XCDYXanyHOmZfwxz11cKcnoPJ3l5z694I4tB39dXJqByQywpY2dGJ6opWzR5
         Lmmu5F331+uxZpvfS3rWf+vHaOt9HJ2TKkxBWf6dVfgl4oPZOPoYRpgmrOD6a9wrj8VS
         D6fea2KCJUm/neNPNCOmmKI0jG1qsG/tjtFeMs9Z9ymErXXYzD8uQgCERPsMflrpSY0R
         F9DiZoTVgXkBWsAD0722cYWQAziSNMUS2CxaWOjRCTZGXnXQC41zOLbCbK92xKGvwg/C
         71HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721629; x=1799326429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vbjcHEelb8kbiOWD/gvQitptBI/w+lyaWxtclnKlSu8=;
        b=t6NNdQqmWGSWa2G/G0T32RqtdkSkbJ6rHPctFU0X0bqT5euB4WjKRuWp/0Wqpz6Yfv
         OvJQNE+p3dNIR2PPRum2qj37BMkZGct21MqQWuO4+0XxYinrM5su4T9BaiPKKSUaljIL
         5v6+HG7C1pTyHC8f6Q0BxYkpPT0zT795QHpUG/BKqWD9Qxl5o4I1HvGR5I/hl7vjeTA5
         JvkmpHl8eHpeCt4dYouD3/stlH+nHdIjs6VlEJGbaoDVMyhZ/+U/YspKt7HNYrTg4ZAy
         q12N7OVXE8pwnM/Ilpnjz1SLNpbTXyylR+tqPbdDK8F82NGNV4YtC7jrbt14HkJ42WXj
         Kuaw==
X-Gm-Message-State: AB4q+uHfpF1l1EMbAlY3PUvtqJaVlREDCc7wSq0nlEofYI9rUOMm5+Cx
	4Lkl9zVyi+LF2a3STN/liuPBtQVlVuwL31T3lhXbqBKyvFl7Iv4W30gYF2+jYZPD+GY=
X-Gm-Gg: AZFdTZdLulc/k3p0IxeIUR3D5Q7OAEBgJ3L2FvhVu8y3ej4BaaTVmyE7dQaAT1APuUW
	2OfLUZuh0f77IY5kzbCpkuAeM696sUz9DmSDjQampqldmDcl+z5f7nWQSmb7/wTU//JNaQsyqQ8
	4jkgSNgBts98OWQxGK8GcQgQKttk0go2jzp8EsUKq3rFDRfwnHpJCPrPiKfg8SXZi6OFtdbbZcu
	8XcgdUaHAp+td1unaKCL+Adw9lTfWnmAvrIBi1ospo+blM6I/bIftAhvxdeCCGM2KajwPpjuwRr
	c0rgNHlL2EB5R5rLqDAcDAD/aCILjY8fKqouma+AEwjqbelFadyA0wT88OPYYUa3qVp7bi1FxxA
	pCtY+2WpLy8WdruXbd9Uo1bk7ArBr50fSuPtB/aNHzQzsAjVLN/WSuBkjJv7dQepWH1TYs0Z9SK
	bQJ144zcI4kdndgYXF566g7Eg4ge/70ue+A18SN+oqQl24NLwlmz6/NtH0Oz9hNOpmxDdjLwHGj
	jeTZ5kntDS57FIZHIxgSNIlEHEus8m2cMuIPAJeUYeuc3Be++vfVyqU/E8teb0swaJvA9ZR8OL2
	V6iE73zLZEBBGDQprd+ymTJf5iO1wipwa1eMGWnrGQwataMZLIcyhVo9ztvhbcF+y1zRpBSL5VM
	+XbOUp3UE9EKIUn0tWgViFfqMgTvl9G59sSbWF1QsHpaytLFDtaXL4pKM1OltWQB8mPswnkY3NS
	APu3+0I822t+ylXg26R/1Eh8JeciDRvGAc7S8aP+ph191/k/DWiQABzrhlU76hAzfiuKv7mAi3S
	0rS0YGwn60oSvQwQTSqziyNTQd0TCeXoD1+NCnjYJtM14k/zANtNcyif+UCXQjVzUnWix64QtOt
	mx3V/a+YJIL/iUFfWBRvMUgC+Q==
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr10674555eec.1.1798721629422;
        Thu, 31 Dec 2026 04:53:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm65395548eec.14.2026.12.31.04.53.48
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 13/13] python3-typer: Upgrade 0.30.3 -> 0.35.0
Date: Thu, 31 Dec 2026 04:53:36 -0800
Message-ID: <20261231125336.167904-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
References: <20261231125336.167904-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135234
Content-Type: text/plain; charset="utf-8"

Notable changes:

- CLI parameters support ge, le, gt, lt, min_length, max_length and
  pattern. min and max are deprecated in favour of ge and le.
- set, frozenset and tuples of variable length are supported, and options
  with tuples of fixed length can be repeated.
- Numeric ranges are also checked with custom parsers.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-typer_0.30.3.bb => python3-typer_0.35.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-typer_0.30.3.bb => python3-typer_0.35.0.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-typer_0.30.3.bb b/meta-python/recipes-devtools/python/python3-typer_0.35.0.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-typer_0.30.3.bb
rename to meta-python/recipes-devtools/python/python3-typer_0.35.0.bb
index a189ff5450..9f718f39ec 100644
--- a/meta-python/recipes-devtools/python/python3-typer_0.30.3.bb
+++ b/meta-python/recipes-devtools/python/python3-typer_0.35.0.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/fastapi/typer"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=173d405eb704b1499218013178722617"
 
-SRC_URI[sha256sum] = "fff2bdd2c6e32764c61227ce9c3a631a94af0d049e8a4f01fef528ab5314b9b4"
+SRC_URI[sha256sum] = "05d30e1894cb77b5df7f29c62daa427e9135d4e926e836eac1a50fca8cb915d1"
 
 inherit pypi python_pdm ptest
 
