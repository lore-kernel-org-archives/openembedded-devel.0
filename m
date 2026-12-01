Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2380.1796090140491102304
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ShYVvB3d;
 spf=pass (domain: konsulko.com, ip: 209.85.210.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a07078200fso5890295b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090140; x=1796694940; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukZutr5YiL5GxKJ2XjbMbwtTkzIVsQbK8/ocrJV7Eoc=;
        b=ShYVvB3dggnO7GDyYpAIujKyxxyA0Ou4oJUubqsowxX2qnzS08l4AhbGUytn/nRC6O
         EshD1lihpTU1DO39cklwjkzmPQUueLlwoOyZkhPzfOIFi5N6NhQVfV91UjmOvI8azWY4
         1K/J+jNStYttpxUBxWrP1eEkCzj0Ks2ULjPo8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090140; x=1796694940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukZutr5YiL5GxKJ2XjbMbwtTkzIVsQbK8/ocrJV7Eoc=;
        b=ks4NVBBfHK4dm2Mu78+hL1PfFBh4BfprZr3pJ3UAIfqY2FXyIt1vAdGLS/B2aosGUK
         em/Qik836vNvaL3zvV4oqqMZbSY9LwHo6TYv0mEjhEM4lMHFXowWbSEAm0djURG/ePg2
         X/Xk6Ox0oCAMXAhVdHRdbcfvRcoKvPKAXWTB+f386BGFQMKpFuwDkqi4Kqvz4fkZFyWl
         oCUTwsahSc9BDjfhqRXiDsm4cpR6EQbuhjD7gdYDYOlGiVz/0AVa0SWOqr2MeOeyWsRk
         hYCpV+PqK4BUIk4dNjcdeM3Zt0D1AAmYJ1fQ9dL9g2BR7v+G8BgtBGCOSEKy7Qllb1N4
         BAZw==
X-Gm-Message-State: APuU4Z/zOqg1Twvs+trhHoGs7WpT7PaQHczZF5J6z/BMpRq4u8nU8I9F
	O8UC/9ATymczkZgjjyS3CM7penvllmzrxmIjN/R+rk3cDsefKOC16Ss4kQYrQ7SyJ70o3UAdWhe
	zURoy
X-Gm-Gg: AZFdTZexUWWo5KGLGVet7B/jQWq0liIIYHxwo73tYhl4bTHo4AjhnyoUyqt4boLqcCl
	C7eGNqNvQ8XElm4opPyfrXqAjfHWkdAnFbfDqLFQg7XEEIUPej+5MnDPcugEeXori7Q/CyGWQg2
	TB6NbVlckrGFsZNlXFPF/GjfquG/nV7kO4jkk5PeOMDLlQS+FnhpwCRk/Dx4ev/BM4D8R7X8YuB
	V8T2GdYIvNhm7WiDTJMaN8JDRO1Be5J6gie1OvPeE1Dulww/wImHMLv274tmXYuDQ8A/BVXemU1
	043hB7MrwaSHGRHHCka2V86UmYNwdRNBuMo0Hvq5WQOL1nOXsRhGvs/mEar2GhT/eumlRsBSO18
	/YSDGWYFpRF5d/PWq71JRyAJbMvpnDWSVrJJ3BOcuwIL632oe0d0rZRGdY6eRHOxaXu/4f2ZHa5
	Vv3YYgD2+YD+K6PVGspzpDskwDQjAt3EMn2fLVnZ2wSNcGbkvW7l2iLUs2b9hPtZ2/JsceDqR0G
	tJ2uiSX0rwcLgT1fkkmPs270RVzRITiKEMfoVQks+30Kn/6rPjT2/MI6/s8XfBvtCzOxdHZu0lq
	Iyxp1rcuxMrnR4QlhOvw+sREJiKt/zoYexkcRFCQjiwSf6Tm7BUhcZxtMlpxOfoAINnWhD2m0C7
	++YnwgcL8h8rsspsIbCo+DZIr0HI=
X-Received: by 2002:a17:903:291:b0:2e6:136e:f264 with SMTP id d9443c01a7336-2f03f1bef01mr380237455ad.50.1796090139747;
        Mon, 30 Nov 2026 17:55:39 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:39 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 06/26] libterm-readkey-perl: add perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:19 -0800
Message-ID: <20261201015526.1956497-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:55:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133625
Content-Type: text/plain; charset="utf-8"

Term::ReadKey inherits from DynaLoader, which so far only came in
indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb b/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
index 8136f9f1f2..744953869b 100644
--- a/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
+++ b/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.38.bb
@@ -26,6 +26,8 @@ DEPENDS = "libterm-readkey-perl-native"
 
 inherit cpan ptest-perl
 
+RDEPENDS:${PN} += "perl-module-dynaloader"
+
 RDEPENDS:${PN}-ptest += " \
     perl-module-test-more \
 "
-- 
2.47.3

