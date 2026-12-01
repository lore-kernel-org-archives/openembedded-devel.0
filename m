Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3072.1796092572538636785
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=WZ938HVd;
 spf=pass (domain: konsulko.com, ip: 209.85.210.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8885387b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092572; x=1796697372; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgyMFUcX+d3ztr3U+/U/OoJf3WkAAlhiF+giwdg+DWM=;
        b=WZ938HVdH/DXvB4zTtgq5EpvIv+hoIkha7wsOVX/A3yWqkkE3M9QRCgcK/Bbe7ppoq
         W3bPVW+tjhB78g8PmI+o+qyPXu4tiC+BNEW9EdTk1SC8m1OeT10ychEuMv3Z00pwOT7x
         hmK0MmBZLDfl5h0m5vnQi8oECWT0NwSp/ep0k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092572; x=1796697372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgyMFUcX+d3ztr3U+/U/OoJf3WkAAlhiF+giwdg+DWM=;
        b=UushcNcF8abwxLzJVh3Drd86qnYWX1sUucFmSaHeEqlS1SaMv9hZl12J+fPOMu+/td
         Q1yAuoFznpKdRPAXC4DD9LzThElw14RTioMfLnH9qvBAuAyVDypQPEcBKPyF6T573hq+
         tE6l5NvqvPKKDFYagmhRgHUWT5JfIq6uRrt9fxmaKuSwqGY+Wu88rTxwu7RwzujDrbT/
         3BGCBUleWUtCLtfzaDXReCNgs4n3cj5zG7NgPThSCF9w013cUY1fIcjpUUqFFxM9zhPT
         Wh4BbkkgAwXL1c8v1IjXYgTHk8VkZfsl/kg6m6uDevEGy2MN+N0fWsx09M/p1240e1l9
         PfnA==
X-Gm-Message-State: APuU4Z80PIH8uvqUQEuIOPwbvtH7cqb0iPLif59t3ZeXyW2t5Laua4Aj
	6NB+lBqfQFYyTvkxj+S9zK7u3U5XkXb4wgCQgTsEhGGAyFpVHwY6hpIfoA1X+BQm5Zk2IXgSBR2
	IswMc
X-Gm-Gg: AZFdTZceu68EhoBu6kG7Vm9H+4Ve7XJjLwiMVeKrxCB09hJSCYA9soE4fHGuxrObtKY
	4JAZI8F96glcyYcAr68ElpKT43fAFbH1NigWd7xuQuQV+HkQWI9VHetkv8WllUZ+v1DgdR9QRdW
	kRofXKyKCCxOGeHTKcYY32UHJI3BIDHVYW1OHy/tsI/M646tnvaKZXstZ1CgZs69KZa/IhUqtM/
	yl+KWwXxcq78jPp2bqzm2de2eabzr9C2Q0S0v0WVyZamG3HW578pkpgPiYsPMcg6LINXRvtMbmZ
	udCex6+wM03uoVX9herwOpPVXCYN32550a3l3qu0VDbVzNC0TMiUy5/UIjKdjOZ2MFNqNEjuasZ
	w+0u2t4pgGq/ZgDQ45FJKQpChmUadjmCv2B1VOOdZGTKKhXeAgsPUTAHFJG2/8NC0uR3pOQSWwq
	6YCoFUnrVhrmh6rVxj5eZ3eukmNIFbmBc+b99Jo7oU7/BpBJm46mYXXLcJm3CqBvisb25InDHPJ
	FqWOFmsI7EcvSV/x2iDxaBVnaMX04cLr5hk4KoJ1yPv4WuSXuniPgsqj8j7jbxZs/w+cZvCaxOd
	WTM9VDgdaa95PD7LAd5AaBWdeh7xzyt+lTh5IZzFgCwuMEnEXN05PDyv5topc00JVKbhBVloy4a
	+AknXM0HusqzodRhEXfnnYUJWwgc=
X-Received: by 2002:a05:6a00:4149:b0:886:9187:1a00 with SMTP id d2e1a72fcca58-8c87dce221bmr34161357b3a.59.1796092571927;
        Mon, 30 Nov 2026 18:36:11 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:11 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 22/31] libnet-dns-perl: add perl-module-perlio to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:22 -0800
Message-ID: <20261201023529.2821291-23-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133674
Content-Type: text/plain; charset="utf-8"

The modules in libnet-dns-perl need perl-module-perlio, but nothing in
RDEPENDS pulls it in, so they fail to load unless something else
installs it. This was the case before "perl: generate perl-rdepends.txt
with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-dns-perl_1.58.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libnet/libnet-dns-perl_1.58.bb b/meta-perl/recipes-perl/libnet/libnet-dns-perl_1.58.bb
index f7522554c9..21353bba0c 100644
--- a/meta-perl/recipes-perl/libnet/libnet-dns-perl_1.58.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-dns-perl_1.58.bb
@@ -32,6 +32,7 @@ RDEPENDS:${PN} = " \
     perl-module-io-socket \
     perl-module-io-socket-ip \
     perl-module-mime-base64 \
+    perl-module-perlio \
     perl-module-scalar-util \
     perl-module-test-more \
     perl-module-time-local \
@@ -55,8 +56,8 @@ do_install_ptest_perl:append(){
 
 RDEPENDS:${PN}-ptest += " \
     perl-module-encode \
-    perl-module-encode-encoding \
     perl-module-encode-byte \
+    perl-module-encode-encoding \
     perl-module-extutils-mm \
     perl-module-extutils-mm-unix \
     perl-module-overload \
-- 
2.47.3

