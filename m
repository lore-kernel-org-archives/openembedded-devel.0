Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4826.1798097490874385745
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VKIIWhgM;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so418847c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097490; x=1798702290; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=O4Has/4gKOXX37ZxWHa9dLocH8Dad0moz9C8yAMHcfI=;
        b=VKIIWhgMVvwAXiLUSkt7jzdnx4OxKpAAlreIZZqVaAjfvhrbCUz7v4N5uklIi2dtkj
         12f24RRWN8gePcufUklsBD4Pj3QPpksYZgZsk7s9ijIPrI9wsMoLnoNCDuCQwQm3nT/8
         NzwUiR7DIHxMvxLWaMFReYhY76nRNSo5H3q0jafX5VNVJE4bzp/hKyKjfCOnv3o/uWjg
         YyceJshayylstgD3pEOa0mQ2wqJHfIhbKnnvBmDNHC0+sITgTcJ9gmeal2mErhX7g1Sy
         sfTHc7gFLK6AVFnIxib9GEDtXULoiBspBB4Su65bJl6DA4puvVUfpDCAJk4BFHGYOnsl
         1WJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097490; x=1798702290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O4Has/4gKOXX37ZxWHa9dLocH8Dad0moz9C8yAMHcfI=;
        b=tDNpKIHBpoRB33rTNkHts+3ZamyPdCDKYPuAxt9FugrqFhAJ2ljmHwHxVxqAm6GFeF
         oS1CbfLO+sa2/fVr/Dj/ZDaaWdbq2gjyTOmqVv0qclohtQKOtNyqKA4TKch2YwEMdDbj
         HxTVtmynJA2cjFLJay+XJEfvP6Q7qQTK++NYASp6kOxhiwaBxrtryQj2J84JBX4Caibb
         T/0KOyon4t65d+LjjxOipxDFzZjtea/rU+awA/Hi/RRNQBtZPPCzK6VHXyBVrwROE3oN
         +XcZj2vO2JMr7YfYC3mydtzgoygu7XvYSW4IVsl/wsp/KqZqUlo0tMMQG+xjR7Fg8NOM
         iDHw==
X-Gm-Message-State: AB4q+uFPswRbReAwOm8L1AtqJpjzAJyUbVtxrT6silXybdEsoalv9N7C
	McI86QmQFOQdeyqfAI9/FdHBfRnlXOw+1H7qzrqLvLj+Oisc9E3u8T5kDAsnhU9kwU+PMCO4
X-Gm-Gg: AZFdTZfFMkr0roQ6jmXoabiRXSIWcQIfyGurFlKN0jswDOsXr/+jf5j0I65gbNt3PcS
	fZoRUhy63QZC2l0wwDbJeTrdO4dT8POVtXG/g/DTNxIghDSJ+HP9/ZhFVy5s524FlIPAQ6XqFbR
	b4i40TtkfRPyWrqEECIv92puKGw4x601LovtSpN1iQjGte0R17U5Of8O2mipZ2ywGACDyr9RJit
	339D8UhcuJVOEFtKZs3zn/uPLXEwXbxyMuYuReojpVPLlsfjYgFosXpldz9YhfsN20B9+o5Zlip
	rDbLuaGr+ODakfLiCjOXttafEaDPVqLGyvLk0AHjPhTJi5m7aT7vyixfVjqaRYzbGbVlZgBtM2B
	yfCaV+MSctd3j7z1KD5tQ+Epf4Wa/sy3HK/gW0h4RRJ25NXIQphzbtPaDjBvUslDRfjP3ltaLQA
	b3yHy9XpQhw5n1FCTGTIuBff/TIf5UY8UmXbkiKfsRvvLou49LobJlvq2Udbt02BYYoH4mdHUqH
	w22ivK1yi5PjnXRb0jD3Lskr8nLfr22YtslBJAMHrhr/gngSbKgEPjT3Zlb2ggAeqQ1jP6Amefx
	+PiegbG+pk3NRjWs0pQsFPrTulR28G7Szm+cJccBD8js5RMEHQ4GBfsM/jGATG9TO+C4J77TN/7
	NUjg0c0kkzLJh54akqz2FRWImYyeJjtcpoethSb1GC7+TE0bGOzdll7prqwq3r8TfAgzAByYz/V
	e5n06ecxr1mF9ViknGfNEYnx+o/3YnrCGY3R2LJLbvFWiApMUL98ifzKFN71HZk6Z4XZIYhjY0j
	ti9XY7gZOk3krkAClyw/clbGEGQzT+eRRVM9KtAnS3s0Umcs2j/1bXpykAUPXkEj2Opo5+UUsg7
	E0kmio8nzTjFAk3dmQ4Hd7IG6A==
X-Received: by 2002:a05:7022:28b:10b0:1c3:4d6e:9718 with SMTP id a92af1059eb24-1c9adab888bmr8134526c88.0.1798097490211;
        Wed, 23 Dec 2026 23:31:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.28
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 03/17] libmikmod: Upgrade 3.3.17 -> 3.3.18
Date: Wed, 23 Dec 2026 23:31:08 -0800
Message-ID: <20261224073122.706848-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134993
Content-Type: text/plain; charset="utf-8"

Security fix release for crafted module files:
- dsm loader: fix out-of-bounds reads
- mmcmp depacker: fix out-of-bounds writes and unpacked block handling
- pp20 depacker: fix an invalid shift exponent

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb}         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-multimedia/mikmod/{libmikmod_3.3.17.bb => libmikmod_3.3.18.bb} (90%)

diff --git a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
similarity index 90%
rename from meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
rename to meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
index da9dcc6eef..90f57eb2fe 100644
--- a/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.17.bb
+++ b/meta-oe/recipes-multimedia/mikmod/libmikmod_3.3.18.bb
@@ -8,7 +8,7 @@ DEPENDS = "alsa-lib texinfo"
 SRC_URI = "\
     ${SOURCEFORGE_MIRROR}/project/mikmod/${BPN}/${PV}/${BPN}-${PV}.tar.gz \
 "
-SRC_URI[sha256sum] = "5bc13934eea726d6a8d6494ddce76b5a56a0388c1439bc48b857e384b164726b"
+SRC_URI[sha256sum] = "5d875a9e15a5579bf35fbbda163f7dc5ac445d50afd67e6bb726e2c72d15439a"
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/mikmod/files/libmikmod/"
 UPSTREAM_CHECK_REGEX = "/(?P<pver>\d+(\.\d+)+)/"
 
