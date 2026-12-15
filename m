Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99086.1797338463188039181
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:41:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=aJ/4M/Va;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so4805005e9.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338462; x=1797943262; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EWCijbFMiysqvSDGDsaMpXRKQvt7dwuzzfmHQymnosI=;
        b=aJ/4M/VaEpXDpBSwmBobve/dwERbKuM54JQm0R+iE7x5amNz+iQen2bV0LNpWHq2lS
         yyt9qGNVZVS+LWjD8IirCJlLI8h2N6UbnRAVhmtDvkjy4yjDLQ0x3jyZdROr2sO0tvcN
         zA9sdjqdymE8R/p+OEEjr/kae2wG226yn4NYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338462; x=1797943262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EWCijbFMiysqvSDGDsaMpXRKQvt7dwuzzfmHQymnosI=;
        b=CB2NT1Fdejt478mHjdWsIKxg6RYENLLGb4DbGYFkI3+dmXy9Zdvl8HXgzl5eUBjGBK
         JBCX6X9uIsH8brn24WZgPou4gnmye8aTqWKhBnIZddCFMcuvAkv7nfThQPY70Fw+6KXk
         BHWSOeZaFMzW+REv07nYZfMENYsM+JC21rKxUODIxfKCPi7v0L2mFZQU2oCvbo+l/g5K
         IVnnA5YipBqdTgKPMZbLVAsCN0/Ruf2sJlR3PdIMOc8RdMCrL6wcoEvs52O9zTyipZZ4
         6c8YopolpvIPlXzk3scd9cH88A0XMeLzBebUowsZif36CxuYdeBcdYcGC+ZQJt1M25+z
         ZywQ==
X-Gm-Message-State: AB4q+uGS+93SQBK/5VTFk7xwOvvwIoGYgrcQdRYVKjnstabiF8l1WRz1
	ppEMQQmxV0MvQ0mlkG2gUyifG1KJ3hqvZ+L4tRSaZvp+Eq4BO3WPrZUnyZgzEPI1DWK4Z8ZcIKV
	sGEzuIMI=
X-Gm-Gg: AZFdTZdjijCM3/gQ9G7a0Mlgsore41YKos7sxYVJyn3bg3Iu7+h2af4YiFJatJde+7u
	EQUmM9AhzWeI/iMlXG8TT6b2KWzIRZ6KJNCgFetEIP+LwA18xmevFwj3MGnL+/YSth0wpuaLt3+
	Fqu068mLEAEDJCUFAmsK4P8kJY2CYPVMhioFUrUiHqnu0bEBgZj0l4ixnR5mS2Re5zEtSJrGIUP
	2nERzcjvjtDn3nfvb/kRQjeizER8gR7eGrD169jO5EeZaM2GGVhBDMcBhaLNmNhpLduNm+Dc7b2
	LO6Q1AjSu+uiTCO+pr0TYTucsOLJS5sZQKow+TgI7wVYMmRdmy9oXV6EyburWtF11w0L5QDE46d
	R4yAs8QZBsvytaQf3u3xhfFy/37SnF64MP6WYtKTdOf7n/3rcswH3AYF5meRcLu0eiNUw+CH4GK
	mGvu3Z454cMj2BTK00gZn2/gQ3+L9XsapHOlxQ6vnBZvJvGVzKdFmmNNkjNW6ScnqNGKbqZ2JHj
	3cKYG2PnvqScmwwYvHwGV17BS0geK82xZ28W37CVEMjn+M0QOLcnnQ9GYTVLLgtiWQ580rJLDAG
	9ZESw7qZ90/+300bSa5aGyuNwuKYlpy4AdsN/s0mn3fMCEKFstnM4o1e
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bc88d50b55mr134520335e9.35.1797338461710;
        Tue, 15 Dec 2026 04:41:01 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.41.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:41:00 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 7/9] meta-perl: Use booleans for EXCLUDE_FROM_WORLD
Date: Tue, 15 Dec 2026 12:40:48 +0000
Message-ID: <20261215124050.260560-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:41:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134462
Content-Type: text/plain; charset="utf-8"

Convert EXCLUDE_FROM_WORLD to boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb     | 2 +-
 meta-perl/recipes-core/packagegroups/packagegroup-meta-perl.bb | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb b/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
index f1798e2e48..1933e70100 100644
--- a/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
+++ b/meta-perl/recipes-core/images/meta-perl-image-ptest-all.bb
@@ -17,7 +17,7 @@ do_testimage[depends] = "${@' '.join(['meta-perl-image-ptest-'+x+':do_testimage'
 do_build[depends] = "${@' '.join(['meta-perl-image-ptest-'+x+':do_build' for x in d.getVar('PTESTS_META_PERL').split()])}"
 
 # normally image.bbclass would do this
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
 
 python () {
     if bb.utils.contains('IMAGE_CLASSES', 'testimage', True, False, d):
diff --git a/meta-perl/recipes-core/packagegroups/packagegroup-meta-perl.bb b/meta-perl/recipes-core/packagegroups/packagegroup-meta-perl.bb
index 9c45a8dad3..0c6b93d5fe 100644
--- a/meta-perl/recipes-core/packagegroups/packagegroup-meta-perl.bb
+++ b/meta-perl/recipes-core/packagegroups/packagegroup-meta-perl.bb
@@ -98,4 +98,4 @@ RDEPENDS:packagegroup-meta-perl-ptest-packages = "\
     libdigest-hmac-perl-ptest \
 "
 
-EXCLUDE_FROM_WORLD = "1"
+EXCLUDE_FROM_WORLD = True
