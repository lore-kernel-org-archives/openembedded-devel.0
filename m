Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2601.1796091110352835411
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:11:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=L40vEee5;
 spf=pass (domain: konsulko.com, ip: 209.85.215.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde1479f76fso5927924a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796091110; x=1796695910; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OI6klsYBGSZnL5Taoz+G4JL3Tfm+S0Fxc4MLMapShIk=;
        b=L40vEee5rWqyyT+1FR3hKcVCB5HjDXha2namCbln1W+ZijvFuSLwv0G1u1L+cyWqJR
         Wt/HBKBWmhP7Acd+s/hIA5s7NMQEs53Qh4z/yju1lBiYJK0uomIeZm7o6BbuynsKqJKf
         P2LrndSixYqT91dcr6e9MoFeOaMje/RB7GnW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091110; x=1796695910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OI6klsYBGSZnL5Taoz+G4JL3Tfm+S0Fxc4MLMapShIk=;
        b=gMbG9jgYsj1thulgOWg/yx9R1phNdPWfJq6lY+X5gYcmt25xmLM7qQ9+Xlc5E/ff1T
         f0QxEB0Q+3KecA7Nu+l3Azug6NUCz98WvO6OzIJgijEp37FjOye3tP5qcWAs/p7+uNaR
         6JpGfrqgU2oJaZJxwTRxFGhINoXlBc5UgV+eyB+m/aV/wr8g5eh6DlQaq3UAbZHGFXWU
         UO+idkEYJcjQIb3YownYun5w2xHFnf2LuxEp4QQirwLLkjLROPNFbV8OvtTW7Jtfj/FM
         rfgRaDHn2/AWd4TVGc6DNNA+/MUT4KX8CE19oLi3RUVm9b4ET+heGV22aQlisjSnCqnE
         vplQ==
X-Gm-Message-State: APuU4Z/N/68Wh1GJ9quu0KA19n+cm/EcWv0KZDuQRdYfhfjG10IBuK+3
	aIFdBkBYyxEPKeTs7xMNMAEBg3CzUaxV93Qgha50wUh3goJ81UDG+aUOeQgLgHhPfaXLWyjBvgx
	QjHAF
X-Gm-Gg: AZFdTZdoai+CdszidJS/KUuHI/+Bn0CEDmVADJdgLAM7YamJBBaTPnIPozMovE5Qq+P
	ybGmIkJp5l5G2SzxgxgjLZ+yLUgK1XaGkyULUSZRZ6GgLvan8po3MpMTFsqlkEzV2Vxblgb0tas
	uZ2bcGk5lVSJowJxGqe+vEWo3ux+0CW9+EWJmOKQJin495oQxwFgYHOWsuOHQEcpBQq4YQx2Wkf
	myIlvMnurta0j16ZXr2KacMdWthkxwWUkMHyVsfM8kk+g2UosvdLGQ6eTx1cFerQ5qhezPxHhBK
	a8rMonFX6eO7kMTSlSxzJWVVK9fH9+kX0fTwpZCrJ6f8dTGZELAxR1KTWkHafdwb2zyZELfCy5j
	8ho/UQnWcZ1P09bTI6QXvmAHc1t02hDX/h/gePuia2WqG7P9LWZnw4Z6/rU3g1d7e+P34WzcEBf
	ceTJreng2hPoI/LJw3mwbKD6o4TzZULfifR0/+3KhOx7elc8Oo4PHv22zXhpqPoSdcT6E2VH+8t
	Ys78ye5j+rpjGAo9eg5CjTOb6c9hLKY5gzOEi/EgVfLFBAH6ny6/aq7CV4ZmHL3DxLiuPqFuo1Z
	tpa4aK9Vej5/+wCcLPhY4BMLLLIaU8zcUdy3wKEdO3Ivl2IPD+bPtvHEiNFbfcSoe5qoTfPBKa1
	20kvSGYnRtgY6Qn1ZzF6NmBcAefI=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id 98e67ed59e1d1-3b41c95dd5emr37891683a91.59.1796091109746;
        Mon, 30 Nov 2026 18:11:49 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdea2aed207sm12556789a12.11.2026.11.30.18.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:11:49 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 4/5] libenv-perl: add perl-module-tie-array to RDEPENDS
Date: Mon, 30 Nov 2026 18:11:15 -0800
Message-ID: <20261201021139.2312947-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201021139.2312947-1-tim.orling@konsulko.com>
References: <20261201021139.2312947-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:11:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133650
Content-Type: text/plain; charset="utf-8"

Env uses Tie::Array, but nothing in its RDEPENDS pulls in
perl-module-tie-array, so the module fails to load with "Can't locate
Tie/Array.pm" unless something else installs it. Found by the
perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb b/meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb
index ce776cb964..a4dc9362ad 100644
--- a/meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb
+++ b/meta-perl/recipes-perl/libenv/libenv-perl_1.04.bb
@@ -17,4 +17,6 @@ S = "${UNPACKDIR}/Env-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-tie-array"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

