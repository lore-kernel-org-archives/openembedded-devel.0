Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3074.1796092574095126950
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=i1Khmlsk;
 spf=pass (domain: konsulko.com, ip: 209.85.210.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so7102916b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092573; x=1796697373; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nsRfgdQBZCxli8jtAgQuzSiwAFwsIWUpr8qxtNAwjYM=;
        b=i1KhmlskK77yEkhgYTLYNvVAyeW7g+d+pMzAmv2LXo1IzgGsCVcRZQm/QGllsLYy8+
         waFc4UMmQV2H3Cs172Xs/k1rFIQlpQ7TWG2Izd7F2ip4F0dGqgbPWP/xEeDpEnaeRmHe
         Kj17qg6x/jdI0Zo7Mq1qx+sP3Ax2t9KSlZ/7I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092573; x=1796697373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nsRfgdQBZCxli8jtAgQuzSiwAFwsIWUpr8qxtNAwjYM=;
        b=YI4jWUBry9g1oXgbnhoSEqHAtwYEQ00/ORGCBO9tWHaA3Xp7/R/YPo1O4UT+dHYxIv
         uGu41kUon8h2GmiMmuW4Onl8pLQdXKpGD5iiR77wdvEqprm8Y2vxD+5XOZ+v4hwJzaaS
         8OI1ezX2OWwKhmIoU0B6Y64jGry1eydX6dnwzcQbqtVkNvWZk4VWJ+DwklZOwIv4EjZS
         jvyuCs0bWyxU0gCcoscdaKUbEab7ScN3Sra48l0mp8a9I16C+E8pTldpWiSXR3quHwkH
         LjlnSRNrDVTpOlM5R5LArG2dmqcRbuhK5+/YlzPpVc3/ELB0z6HkzlDoA8lIE+Kq4vu6
         qVaw==
X-Gm-Message-State: APuU4Z+Dua0nBaBBxnXMrH777QQ5NqgMW6ayTZNcA/qr8iEBOxnmC1Ne
	o2wMOrRVOrWRbrW9Aaa2XZPCjZDUtcf4wKcNuxBK0nv1YJAHdBZ/baGz6X8vaHITJUFX32cV+Op
	H4mxv
X-Gm-Gg: AZFdTZer1EmvsALJxScA5Raepwwcl+FIkpzjm4HIw2A7vhquxN/CHAWfF6GSh6m8WY5
	e7qhL/NsB/LxVCEY55wtnPhQW3haXi960uR40dr69vCNckxE3BAbZz0xfVfXinMx6AVQfZ/6K+q
	/nVINCOEl1jBt3A+scliu0m6jcSA/4ul0fyGbYyL6lsxAQNhcD2dSYLBX8H68VRZc95jfNCwXr3
	hyC2JJQ7GGaiHfGuIxjxks/QHG88Vv80Fd/97rRwd7IcAxOcU/nUl1XtyzfsQdPE6QWcABaxVbq
	X8FNXKWLXYz07IaEwPb50jglUZKpEJXMEvnV3aQRLR8MX0yIf0hSfHShH0pEDwZ5acCTgV8biwS
	ty1DMBHeP5SNpg4SZM/R0LXbGRmoZCS5lyTWY8TZVanQP3QtUQnkqn6dwJzKLTqS9om6snEV+aH
	2M9PwcgKvKAsOiHetZ5wJfxCcbNBRtWL3Vp1gFPFLkQyd9QbtFyCT0z+8NUC2ZX4KxA5FQNqBp/
	UKRwsjSC4L0cDEX3Iqcvn3JwoU580agtT0jLCRd4bvRk+qP+VciQRvLTnljI5ps4vOsb//lqI0s
	1b+1qzBJ/FS42hBFBB1euv5oyJZYc0dLDP4bhYCq/MkauQjBHF6WN2WwUEWTmqhBZGuqFE+U/z2
	xF3w5wLiDB0v2IWY0LJNAMQbAhZw=
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr39713364637.25.1796092573528;
        Mon, 30 Nov 2026 18:36:13 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:13 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 23/31] libnet-dns-sec-perl: add perl-module-perlio to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:23 -0800
Message-ID: <20261201023529.2821291-24-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133675
Content-Type: text/plain; charset="utf-8"

The modules in libnet-dns-sec-perl need perl-module-perlio, but nothing
in RDEPENDS pulls it in, so they fail to load unless something else
installs it. This was the case before "perl: generate perl-rdepends.txt
with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-dns-sec-perl_1.28.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libnet/libnet-dns-sec-perl_1.28.bb b/meta-perl/recipes-perl/libnet/libnet-dns-sec-perl_1.28.bb
index d3565a1cd0..b26cd372d9 100644
--- a/meta-perl/recipes-perl/libnet/libnet-dns-sec-perl_1.28.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-dns-sec-perl_1.28.bb
@@ -27,6 +27,7 @@ RDEPENDS:${PN} = " \
     perl-module-io-file \
     perl-module-mime-base64 \
     perl-module-test-more \
+    perl-module-perlio \
 "
 
 do_install_ptest_perl:append(){
-- 
2.47.3

