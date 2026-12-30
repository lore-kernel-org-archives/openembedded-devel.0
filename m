Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8643.1798599032796438627
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bMu/2XQd;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso12935223eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599032; x=1799203832; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mU3yg72SOjlfBb8fKBUC3F+iEFhJ8Q6BOGRWxuMSoZ0=;
        b=bMu/2XQdNkx+EhfmF4leKG7h+QVHn4LwSTEYbaIyOlwyPHuLAxiChMszfebD5wBrOg
         5RZXmo9r+GKc4mxseT75Wq+O9e/64ErFRHmBmb5AZx3fDkSRiac/1ZUeMFuojy4oLxTH
         inBn12hvqdrQzw/IkrjZoLsKLFBpg5RkkSOvQwhkcsdfQ+m5ofqaZuBn3Mst38K+SX/o
         O/fVHxcWIl7Dy4i3d4OxxN8tkRdSFaTa3D3ESBjwC+dJgOfelKSCtkLxbHIY2iFodVW6
         dIPFEgC5UBDKGFY14wkx3QT4s+w5uEVbcORW97BC3jz/t5uW9H/JXRLCjoy36r4xoqPn
         zLqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599032; x=1799203832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mU3yg72SOjlfBb8fKBUC3F+iEFhJ8Q6BOGRWxuMSoZ0=;
        b=G+xT0D7hUEdFV8nXxxVQqdhrFw9OXyttQ4FOOEAo9VlxxFAsbVoDTK5tG7l4JBGq1t
         KOYkm/QWwj4wQInE9h+LuJa+QAsJ17+b6/9CyEPsuFfYA1xUypFfsF9F+h5fG3wCzujA
         ivyVpk1IuITJZa3vrVhK2QiyQK5jLqulmfk+ERu/GAO/ltQpVBWLr1cARy2BSHV+ENk6
         KkPsWtXoeXBe28HR+Ry2d7ncDOq3VokOBNBFxiUU+Je1MsEFehz0hu43zmdMgnJ+L0WW
         jbASjwnt8A4nCveF+NJHQwo7xht2efOCBpYnw2MpSeKIT5quwjEvKD6H/ih6icC0npgG
         74nA==
X-Gm-Message-State: AB4q+uFBdf5LDwCj/hszCydMU1sP11ZhZOJCV8LwqSBkuQcTD0vwWxt5
	8RNU3VI9bfvu8cSVXk0M+3t3tWC90RMCB+m85GIo4mecj6SbYI4H9nU0XBfRNY4MnVg=
X-Gm-Gg: AZFdTZf7si8biUqvpgqPlW2wnH/SYVB2ccjHcMiwcscWFDsTAzxOx4Sgfq232U+D8wY
	uv3pSgHCR1IgpnakGSi8zq1mQW5LYfe3oz5kdtsOR6hNr3QT7bkx/MdanejseZ/oQDI0HrGV03n
	AGLaY9l9z8g3yE+Cgt5APOki+qC5qLWOAhob9IfPs6sip9zh9ZM9Iu/Wmut8yPZHMQWECBUnmjZ
	bQQQmivp/5Zd7pNFYYFfs6HykNZ35QxVtVTW3+Nlw1zZMVQEndfYBac1lbomUcnRnMxTmnBx/kO
	0B+1ZtRzW3KaC2Or2jq71+YyNQDLUILnpNCSRYZBbrgT2OpNgX7Gssxf03I5xDwHANNU7D2nodo
	YZ3bjUs9xxAIkkix6zelrqP1BFtM+o60MIOXz/XkiIXvFx6Mo7CmQqy+Ux06i3aTgdvCw6IYCGz
	hSFWNnVC/nlB8CX1mFPsPe0tK5SazAozSxXbdxTBhxA3r8xpv97XzM7/Mc5ONta+qLnUvWzjSuq
	+vKfi9TrnMhuvwpmrY5LDXjNPBu3BRozC25cYp9Mb/F/4YsOT3//6xPpf0NdoHMbviSUxQiZ77D
	Fov9jbKGS3+OgfsaDR6NoY7eCZExyrnZkypi6M2V5iBKCoNyaPPDApjcR5TWw40ZC+fasPUh/4y
	v8I1h4oyzFm/fgxcsyU2geHL7Jlx8Pav/K/PUICpimsLcNoqpbgF9jiT+zyTJa2M29qLPC8Zrlu
	66VnR5yIz3NAHjbeGiYXtYCJCrFcbcNu/bKaaqHM+ddRPFgmkMHaAc4PQ7e3CSYEvOzKd07nsre
	Fp9HoPCJLv3pEToDkab6c/9+d8bfminU/Thzr3NZ9OYj2GuFtpPLihVwB6qSDnepIyGkIHwws3C
	aVesSVlTlOh/yFMqkA==
X-Received: by 2002:a05:7300:5415:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38b278338b7mr34875607eec.19.1798599032127;
        Tue, 29 Dec 2026 18:50:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.31
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 3/6] libtorrent: Upgrade 0.16.32 -> 0.16.33
Date: Tue, 29 Dec 2026 18:50:24 -0800
Message-ID: <20261230025027.67153-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135157
Content-Type: text/plain; charset="utf-8"

Upstream announces a fix for a denial of service when reading bitfields.
Adds the fast extension (BEP 6) and HTTP range requests, and applies rate
limits in shorter steps. The library version changes from 62 to 63, so
rtorrent has to be upgraded with it.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libtorrent/{libtorrent_0.16.32.bb => libtorrent_0.16.33.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.32.bb => libtorrent_0.16.33.bb} (93%)

diff --git a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.32.bb b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.33.bb
similarity index 93%
rename from meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.32.bb
rename to meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.33.bb
index 7cd1c90e06..393e5f6fa6 100644
--- a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.32.bb
+++ b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.33.bb
@@ -8,7 +8,7 @@ DEPENDS = "zlib curl libsigc++-2.0 openssl cppunit"
 
 SRC_URI = "git://github.com/rakshasa/libtorrent;branch=master;protocol=https;tag=v${PV} \
            "
-SRCREV = "ec16aea3c7770278ce22381096ec0513fe51d00d"
+SRCREV = "050777513bc3d91382a7f0bf9ddae8c330b63aa3"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
