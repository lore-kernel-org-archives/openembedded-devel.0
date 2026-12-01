Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2389.1796090164296059094
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:56:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=iE4P9FQo;
 spf=pass (domain: konsulko.com, ip: 209.85.214.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04fab527eso83713955ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090164; x=1796694964; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zkn8F7jppDhShv8zsWU/+ZtgreFEPMov93SBhDaNF5M=;
        b=iE4P9FQo77wpvkHg3OIY5xAv6hjGynZ8qtRZJH86LLx9FvcPda/TrPZMcJP9ipid0u
         51x+4tys4MyWjYkIFNi2jVuEKrHeU37O0zCCNjkHunn5fJfAFLumg7QCmccCkn5Lawbj
         AuoUZnkRrDXiQIy7kN2JBTrf64Fyu0Pl+72Lc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090164; x=1796694964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zkn8F7jppDhShv8zsWU/+ZtgreFEPMov93SBhDaNF5M=;
        b=hZMcqxdra154zOen9HAo5QiC/MGonV+RAMBTzldN782fHvjHbzMTnBHvUadw3rH6tl
         NRh+kTQmTYMbiAttdVc62xzyveOccFMD/90cB9bkkixW5dle1Z+PzxwoSEH6CMNj+7XW
         FGnPQ59pzEn9Yq42CfdxBBee1Sl1mIArFXN8XQzDvH6AqpMUQ4vWpPMiBxvcYeOhuncG
         ICECcATBcYRyzFrEr/q6ws6/9BHiLK3pD2BFyYRie6FneLDVwTsmJV58tRJdpnPGuhbB
         pWXbn/1q2i1R3rwPl6i/4MIikYt1Ov0djJqE3twEEZini21bagKtK8WvZzjSCifDd4Ee
         u8ew==
X-Gm-Message-State: APuU4Z+H1giKDxEzXGYOJQaZ/Mrm4Bk6M7v6CPF5YwGZMsUo1mq8b5Ol
	ZHJdkNMGMBobYTtHdxnzxA+FwLmKqY7kgyQ/7gcXY/ltK2ri8ML70I+eiUlBDFXPAw4J0GB/cCj
	G2t0r
X-Gm-Gg: AZFdTZdWbwvXP3oA2pj2XHQ7qbTvK5kvSm4SciRMaPkcptxIpk2MTIov9gFk3tl4OFI
	pTb7Ve2TqY8OahlFRq0/Ph6wzgTOBSTg6jHaWHe+VxIrQUbyTDhFRonEMvh0SL7OG29wTvjVrcX
	pbOLcTxMHSPOS5eMatjCJ8k1qAl9NxxVsQ9S8OKZr52CLREOcqiZ40wDoVWz38zNdb6M8fy12/Y
	irSWNN6VztmZXC+9AnJ+73VeHTpRfipBOE8LyR9Iuet8Q6ZzTX7Xv17k7pAPtbBhBFsA9XRlYH9
	R1YVDKC4beOJfUVKuUT/5OV4sr7iEossQSpIvSzRebInSWwuIBoR/pOionqiGohZzTaV+cO3Plt
	5YuuFuauc4KBKfWDUSbQIcmh4M3hwbUDo1Vm8doFVVZa/dg+mCjZhIMusBU6ke/XUifjxV8Gddj
	UsPvHE4qhhAxTT86FU85WjVD++r+CDTeGBuE07M3KqwlNwjMaD2R8/gJjX+gzTy33d3XV+tA76h
	c78tWFg+/iFwgQ0KwjMhhvvCuUCOp5g3w7HC2Flk4PGOqc0JG4XbcfOqxz8IoU0J8CsqiDisE1c
	0R3l0Rep5U0VPzv4v/qyU/hP5CI0VRaKWPPAI5uYOIQD6zYNjC2uaGuAjYDx8Rsouypaihl3SB9
	auWEa2uFZxc2TIqin0LxmOSjKl3Y=
X-Received: by 2002:a17:903:2285:b0:2f0:41c7:9a40 with SMTP id d9443c01a7336-2f041c7b268mr387954975ad.4.1796090163716;
        Mon, 30 Nov 2026 17:56:03 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:56:03 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 19/26] libnet-libidn-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 17:54:32 -0800
Message-ID: <20261201015526.1956497-20-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133638
Content-Type: text/plain; charset="utf-8"

Net::LibIDN loads its XS code with DynaLoader and uses AutoLoader and
Errno, but nothing in its RDEPENDS pulls in perl-module-dynaloader,
perl-module-autoloader or perl-module-errno, before or after "perl:
generate perl-rdepends.txt with perl.req" in oe-core, so the module
fails to load unless something else installs them. Found by the
perl-rdeps QA check and by loading each module on qemux86-64 with only
the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-libidn-perl_0.12.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libnet/libnet-libidn-perl_0.12.bb b/meta-perl/recipes-perl/libnet/libnet-libidn-perl_0.12.bb
index f5c623991f..a17e5f1f61 100644
--- a/meta-perl/recipes-perl/libnet/libnet-libidn-perl_0.12.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-libidn-perl_0.12.bb
@@ -28,6 +28,8 @@ inherit cpan
 
 FILES:${PN}-dbg += "${libdir}/perl/vendor_perl/*/auto/Net/LibIDN/.debug/"
 
+RDEPENDS:${PN} += "perl-module-autoloader perl-module-dynaloader perl-module-errno"
+
 do_configure:prepend() {
     rm -rf ${S}/.pc/
 }
-- 
2.47.3

