Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2371.1796090165985500199
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=LzSpExd5;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so68002785ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090165; x=1796694965; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VT8Zy4DHNOXs5e7n3Q4xpGQMU9Zk7RUSKZWeMxaJY70=;
        b=LzSpExd5rF86mQKwufV1Qn0lzzA1yOZAEh0GtUg7Ack6PUXR5PX5pcRaB6YkTQzEvc
         LfMsHog0kXcndcf0X1W4b2DPdzDvBnZMtGlM20kmxBB/4m20yn7mjBncCHTIhPlT2gqM
         VNYlFbFlHD6H6mkOe6S75QOXsIsbBsDMo7NFI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090165; x=1796694965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VT8Zy4DHNOXs5e7n3Q4xpGQMU9Zk7RUSKZWeMxaJY70=;
        b=e4vloQqnNBeu02O/L8y1c3VcJpcc4DwHl/QMPusGCjThsoDx4h5Qf2vlRuU1lYL2If
         vzEN6yCsA0j7taCV9lz1BoBMa4oaPjRn7BOvPmKYj4cE2Qyli99reyYFH4xXKOQLlVXN
         vFzNFp9dbjiiV2KU7i5ehB1Rw4CFRigshevBweE4XyNQPxIxJLp4lyr2U9MUCOdcPqZt
         bsGCnIMKXCeWvxjfLdw88KCoRHcAo7kP1WP+P2RMfqxn3hy9pa4cD8U0PG2C+su/Bqit
         aeFALG1EvJ2OB/YvioggsRrbxVqoD3GZH4fLESidMidK/2JRlSsB+EXXve74qq/o3oKm
         RI6Q==
X-Gm-Message-State: APuU4Z8tP6ZzEyRMkWI7hJqBJlZEzYZLh9MSA0uGQv/M61hv2/X8T+0a
	Z8LXySNDomWEMJJAEuwKNvBXGTyhYXgYwpdphw792EqrgXPVplJgM+molBSbaNuhizzmYQilEgT
	tK2JF
X-Gm-Gg: AZFdTZf3qZBMHpWcC3BlhVM7wSKBs8aGUT3kNUDShq6WMjoDTgfgelDsyqVEm0knVXd
	+Ff3e1LvUxzebVpIbsrawAVXcexdWThnEtv2GOvU3fn1PbOVD6GL5S8SXagd8/fHeusFnB20TYK
	rk+OD0tQArox1q413aqK6zze2+TxCaWa75wXiLFEKn8Tf/bCcHhclNe8GaQVbbLMXfFPkzuMiiO
	jT553ohuKcKwhSFCbHQ3ni6xDnVybgeMUDZYK03v8CI0HeE9o7RWNd/NAvsDeOmR076c1xXTHSq
	jFjL6xSFG8KKNcminw/pMu1IehNwcUy2eRXbiGb4J5jIC2qzQeOwAPkE8S3XKqoZot2izaB3B+D
	j4yzi/i/UkaXCTMI9evfSifEdvzzUddqS8zKPXxAjBQBrQ46dgof7Ecypuv5dSx9SHki4moxAOC
	UitZ8dc0fs/wtMETRvIcOfIi3ur8Zv0HuPEj35SkLvq6tEtNR1p815nO7RQUQPSnY8S0HyDZM8c
	P42qBF3ut+P7bAlK3pLxjoQu5ZBcUQFOz3I6duOkx4OFHQkCK5NsLjCz17a75OxcC0gm52obpyx
	vhyIttAO1FauQraJfu3ZOZo7SflmBipTSPuV0GLR+aWUUx++dYvlZfX215UuQ00SHZCzw0rsdDc
	F5gNPt7dIYoaN1H3pxwSS9136miY=
X-Received: by 2002:a17:902:c410:b0:2e9:87a2:b4f8 with SMTP id d9443c01a7336-2f03f17003cmr429834595ad.29.1796090165329;
        Mon, 30 Nov 2026 17:56:05 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:05 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH v2 20/26] libpcsc-perl: add perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:33 -0800
Message-ID: <20261201015526.1956497-21-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133639
Content-Type: text/plain; charset="utf-8"

Chipcard::PCSC loads its XS code with DynaLoader. Nothing in its
RDEPENDS pulls in perl-module-dynaloader, before or after "perl:
generate perl-rdepends.txt with perl.req" in oe-core, so the module
fails to load unless something else installs it. Found by the perl-rdeps
QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb b/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
index 363d49afd2..3a2651efa3 100644
--- a/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
+++ b/meta-oe/recipes-devtools/perl/libpcsc-perl_1.4.15.bb
@@ -19,6 +19,6 @@ inherit cpan pkgconfig
 
 DEPENDS += "pcsc-lite"
 
-RDEPENDS:${PN} += "perl-module-carp"
+RDEPENDS:${PN} += "perl-module-carp perl-module-dynaloader"
 
 BBCLASSEXTEND = "native"
-- 
2.47.3

