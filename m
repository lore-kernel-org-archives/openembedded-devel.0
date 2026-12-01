Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2355.1796090135164663235
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=SK/6qbvB;
 spf=pass (domain: konsulko.com, ip: 209.85.214.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0918f9e6cso36328155ad.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090134; x=1796694934; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R10HIsGzfVbF6lguu6kmQMpQ9JwJmSXNlJSesR+lP8g=;
        b=SK/6qbvBGGmuFw+9a7NNUdhKUginjqxnEJ/Ui7iIPDbQcXzJ819+LxQlVrFdi6YWr+
         SAbsZz6+Fmf092e55yLZ1CA9F4zFtKb18BfKJcGFDvKONNsF98iQ/LpMrqqeB9F3rnr7
         ig0STGH8c6UV30VtKTSnuec0IaWR5IdM29lhU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090134; x=1796694934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R10HIsGzfVbF6lguu6kmQMpQ9JwJmSXNlJSesR+lP8g=;
        b=t9WL4iGjk47yDZnne3uiVFzI8EeIm8fbFJuc6QEkcX+N6Eyw3EYlxdehDamwNz5IZc
         PJc9MeypWDFvP5pE/Oub5Ip5bMZM9GXiOtDouOX7pHa7GUZjQjF/42hQK0f3yHUg5tOI
         Ti/sDnuGBlponzZOdafVvqGjXRHg3WJyBCA1QHu7jvBA/QnfIYqE9T3HVdw7V0jbn3FE
         /nj6ITsgGdL2dS8gCnJt+MNQgxWaGc/rebr7mpbYpziitsn9/PF312VLk3NsRu534EL/
         7BMTFLl5BBVDynSDDK7ks+8AQFrm4PSew19ifO9Jd6wE8WrB2y+4U6F4hx/sRmfFOu81
         hHbQ==
X-Gm-Message-State: APuU4Z/XwetSqrLE1ahG40hV4z7WEjrPgCrB/u38rDrT7M+JYKXIaRt3
	ml+0zAU/N5wwfyNQN3I13qUW1oLSDnwtWQhB5MICNoChHHJVS7YxD8qQTzQNW2JddSgdYthQ4/z
	jbp11
X-Gm-Gg: AZFdTZfj/m3DJU8ijKMZQtD/vYADWFcYrZUleK93RDVLUS2NtSk4E2kUz2yZWUr88Mi
	Wwxie2EwUSFxOZTKmdT9WWHNDehfcwVNm8Wiz1Q2TDXEuZf30EdvH1vhjHFjkOR1xZ1uWUkPcmW
	nhwly/jQmiy8UZ6Mwffq8UWD1ZnmBcuBZR17aKN5qwREJnWDasuhJ0n5LKOaMGaQqrNPP/jzjAZ
	HlFwogqHNetXRMIxzANwZHZmUda0vav58TOlsZgwmuMzUOc9+CjZWLeIOZ806AzzCRtu5vWM/OM
	d5vMnHsF/2YLCCrHnGm5OuMHl/VvYHhcRG0C0lQiDlF+fm1o7CvKPqx9yYcNcKagxquBL28mvsc
	U/xXhilLdQoZz40GpgBAKJMcVeiKqntcYizLcgAvJ3hVG6MUqH34K/5P2cAQ+feUpMk/OTagzHE
	5ZNcTH3dpWFf2Q7NDfQJpQWC5rU11aOWzsgv7fsI7ljh8BQ8BreeQLHpwuqmTqOTg6DJAD8x2l2
	dHENfXdNsRf8MyEM1JT+Qm85rhFpINaViBXUfHDZrVSk4FTRTpRnWeiiQ0fQoKgPGhskh5ip4PG
	1j8tOZayi2xGJpaZuOHS52pqInD44ulVJF+8Q+BqaJUXNTBFqY1yWf2yGbn6KtsYXvQCoAw47yr
	Sof+dLBqjqh6h4x62AagK53Gqf1U=
X-Received: by 2002:a17:903:19e7:b0:2e9:9a19:c54 with SMTP id d9443c01a7336-2f03f24206fmr310753725ad.50.1796090134542;
        Mon, 30 Nov 2026 17:55:34 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:34 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 03/26] libnet-ssleay-perl: add perl-module-base to ptest RDEPENDS
Date: Mon, 30 Nov 2026 17:54:16 -0800
Message-ID: <20261201015526.1956497-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133622
Content-Type: text/plain; charset="utf-8"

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

