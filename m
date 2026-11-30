Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37232.1796058999402317567
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ahm5LPqV;
 spf=pass (domain: konsulko.com, ip: 209.85.216.54, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso5628489a91.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796058999; x=1796663799; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oc3hKqH0kg1HM0ltcc2QER/sDjNAMJJ4ndZ5mmoZ6LE=;
        b=ahm5LPqV5Og/RqAqb9W8V9ipcfEby3JEsh8NsDpcYmOIz507a/b7FMPBPSNj4GkBlt
         1P0RYrxGX6Z/p+wVw87sMoJjVURbS4thjysriXrCQcr0oD9znDeXCSmmmE8TBywtoiEm
         psrVJFDxT3BrJyV1JsCrPRrfgo9b+Xb/KU1mI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058999; x=1796663799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oc3hKqH0kg1HM0ltcc2QER/sDjNAMJJ4ndZ5mmoZ6LE=;
        b=yj5w/SoAhqLkB2bTXqs1uvSCZ19MN1ifVGDgQs/dpiKLX4V3ZgoirLJO2SLurLxKPq
         B9xP5yInNNt+NtvkE7CWwjgC3wrMCrrTUYyh0KajB3F1MgDhxfhju6m8xBA+yZoXiBm/
         jMxOmB76O7kXWf8V2LGmOGX0VhxhXGX7awEA/Lk3BnzOS67BMktC9FhoyA00OxXAvsJB
         2luPPU7+szk6FnMjbFOnUKzQS15IEdv9tQpe+T5v2iAtLBsf2iuNJ1vN5Z08F/AhpfSn
         0PMbR+AMeWW4IuWt9/S/tkdmGNf128E+URIbitMJlLTAr1hW8+G/F0GqNlW5uV0NxR+h
         eTZQ==
X-Gm-Message-State: APuU4Z8mOlfAeJMvTvnJWXgQn9Lg3c+y3g5goqOnb8/lQsIaxMNnka9Z
	ZXRe1P7zI5s9FJmIBHC9qTF1gKQplVHw49YR3rdvD/BzWhg5sq1iUpUk1NmRqhGjZDV/6D8/hIT
	vpdOb
X-Gm-Gg: AZFdTZex//PONZlnjTZhfVpK3s97Ii1G/2gcHKrFG1XpChf5YVQN4C/Qp1DLtu/Pao2
	9ESNlMgBeoMqJl7UN7FGNrw/2ZIcyKbn78t2uBlleLTuNvcuOy1Ls3qhm9kNVWGqBGl0mqwPKhX
	WybqPG28FZXfxPwqyF4Bqbc7VrDcZ0QnqTM5opG9vTY50shq11QfiCzjX6SgWCMByCHa3lWhbb+
	crPhRva5gJdXE/eQ0gMyqCxrWHKVd0X+MMDkKFKvBE67Dn7vw91ZzAQEslvB9ILDXVKLuvr7N7p
	YoBCXNRNbRcAJSj81/W7nsaFnhNsQoxwNUJBg+fKnmmqau94bdjUnE9Bb6mJgD+IuwnWK3W4Dl3
	yq4Fegqd7KrDaF8edsQZTWQTZ4pCgDM3K2ia2YM4Tnem69oOoh5sJtdMbIAqoWc2bSvFdMxqTAI
	19O8n8h5u+zul7aXEMWSjjPqnhJbIVPY2SH+PZOe3OQiDOPTRnyL9ougAdkWwqcY9EoWnpffQ5K
	9janubOW+uwGMAzlbRhJGouH2AyoroeKIBtA0NOmMG46Jqj/jgrGDpo7OKZlxDGq9GA9OI5w69P
	BMpYZETyskp3ku4gkCtiIiW3HKrB9lnjJxnjY0l5Zv/sBBqN2n8zTUiXwlbaDuABSqNufMH8plO
	tCXIOPyfYKUHQzO2Es+snXsVF3gc=
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b41c95b0cdmr32017848a91.41.1796058998597;
        Mon, 30 Nov 2026 09:16:38 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:38 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 03/10] libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
Date: Mon, 30 Nov 2026 09:15:31 -0800
Message-ID: <20261130171625.722642-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133578
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

The tests load inc/Test/Net/SSLeay.pm, which uses "use base".
perl-module-base only came in indirectly through the perl-module
RDEPENDS, which "perl: generate perl-rdepends.txt with perl.req" in
oe-core regenerates, so the tests would fail.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-ssleay-perl_1.96.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libnet/libnet-ssleay-perl_1.96.bb b/meta-perl/recipes-perl/libnet/libnet-ssleay-perl_1.96.bb
index 3ae4ce24af..4b37aa1388 100644
--- a/meta-perl/recipes-perl/libnet/libnet-ssleay-perl_1.96.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-ssleay-perl_1.96.bb
@@ -48,6 +48,7 @@ do_install_ptest_perl:append(){
 FILES:${PN}-dbg =+ "${libdir}/perl/vendor_perl/*/auto/Net/SSLeay/.debug/"
 
 RDEPENDS:${PN}-ptest += "\
+    perl-module-base \
     perl-module-english \
     perl-module-file-spec-functions \
     perl-module-findbin \
-- 
2.47.3

