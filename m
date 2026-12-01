Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2378.1796090136776152478
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Ujmx4w+F;
 spf=pass (domain: konsulko.com, ip: 209.85.214.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0634667aaso43214515ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090136; x=1796694936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tug/VzoyL+eQwS9qaZSOjBOul2A65F5rQaqRUPBFwHc=;
        b=Ujmx4w+FE79A1TcmchExc7a/9y7Dom8/yPHg155pgluahhiN2Z2aKO7m07ncL4mWWA
         y0zYNQxtEFEZ0k8P54RUWbu5k0ap+NL9KxwSfOzOiIx/3YEO3Q1T17d/7hqGgXt/Ts77
         tN2gqqj8k7c1JDLd8Y56rO25AsUx1sjUApanc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090136; x=1796694936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tug/VzoyL+eQwS9qaZSOjBOul2A65F5rQaqRUPBFwHc=;
        b=ZL/hut53WsfATJ7iy/mqo7aT6jMxBW/1/BnMNKEOY8ELJd5GBlqcWmUvrCYQKLH9Mf
         zydBo7F8vZUgqfRb2gJGhrjr8DqkBFNZ5148kICvOeIvi6kUwghdcPyApyjmnZ0fr792
         LxmFhmCXArvpZH9YcMnzZzQLVUuV+8qEZMOMFEOvsAGrKotWck8dq70sfNMl0AzSEMYK
         gwhIHS10e3OPtazBeL3RFbNvXf24PuHSGPwgCZZCfFtvx+Il6O+0ewYuYMdWkqhL/QkF
         gfNzcqxrHdkq1jckhvfsPy/ROh2CnXuptOa0SmkE9GYYtcOpndcNmSS6mMfY352IBQZU
         HGVQ==
X-Gm-Message-State: APuU4Z/QnGdVgJkagycpUVt3LbwKUb+wQCX1F/pVnC1apFqRkEcJsuWz
	fYBcZNKuc4I09J/znv2jL26+0wbbuT/JmiiWlbEW+ygRMyrV8qxjvlMc/vFWuGSPw7CkAB5eQyK
	e+2Hv
X-Gm-Gg: AZFdTZdN2P+OO6qU3f+TlLUYRsKGElqXBMcuHe4uw7IyBLhRPRKJVSKs9jzgL8Ki3Iz
	bt1H9f+XQQ4FACJa9DQ1ooUK3UmBW3ja6kIz21e28nKmEudNBMueh5W5qVt/g9dCwDTK93JyNxf
	Oe8DquAv6AOv4jDB4Wgi8TbyenXOohxsJKLJubzFlOMLOsvXVn32Cf/CD9vzJTnFkCOvXm7AAvg
	9QBVSpqj4KKIm03e4mD92aAXKOwktizCxvUuYzLt6MadiE22hDsBhR7H8GyaaYPo4lKH2DQ1kjm
	FjuNLhv8FxJ03d1IUT/ule00UDdDjtvNyRBi+ZLMEGclcgn5tu/3JiFa8mYc1GMbO4kUx1GPif8
	2zpESs1arSTyATuLYl9ORNPlUROypu9dE2yspUAIjhqi3PHMzoyALxHCS2slAn2gCQ98XI3ds3v
	fpxE8K4US8MR18avPBBsqqs8cmSWys6s2yJnNRJOpe13W449pHNIsto4sHF5wQ0Lq8Lexw92IIs
	irUzYTUnasJHKysReiqnPs3uympgcIFNS7Y5LNTBUpYxzCbsldPLL56XDLaJXovd6Xyf8Wy22eQ
	Pn0mZ+20Vz2H7vVF/V6l4acla+r7pq/Y8tIJTI1uFPC+ZS4bL6+i0U/66ggH6QG9xXFoxx1PzbK
	3xazYNtnx+5WYKPPewZrMUs96XH8=
X-Received: by 2002:a17:902:f544:b0:2e9:4f49:111c with SMTP id d9443c01a7336-2f031fbdaddmr311928285ad.27.1796090136131;
        Mon, 30 Nov 2026 17:55:36 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:35 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 04/26] libnet-ldap-perl: add missing RDEPENDS
Date: Mon, 30 Nov 2026 17:54:17 -0800
Message-ID: <20261201015526.1956497-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133623
Content-Type: text/plain; charset="utf-8"

LWP::Protocol::ldaps and LWP::Protocol::ldapi use base, which only came
in indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates. Net::LDAP::DSML
also uses XML::SAX::Base, so add libxml-sax-base-perl. Found by the
perl-rdeps QA check and by loading each module on qemux86-64 with only
the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb b/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
index 1c7a1b8432..c13fc8f00c 100644
--- a/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
@@ -30,7 +30,9 @@ RDEPENDS:${PN} += " \
     libconvert-asn1-perl \
     libio-socket-ssl-perl \
     libauthen-sasl-perl \
+    perl-module-base \
     perl-module-integer \
+    libxml-sax-base-perl \
 "
 
 RDEPENDS:${PN}-ptest += " \
-- 
2.47.3

