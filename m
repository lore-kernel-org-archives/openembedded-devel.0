Received: from mailout02.t-online.de (mailout02.t-online.de [194.25.134.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.463.1798819435416565991
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 08:03:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=f_l_k@t-online.de header.s=20260216 header.b=PM4NwEQ/;
 spf=pass (domain: t-online.de, ip: 194.25.134.17, mailfrom: f_l_k@t-online.de)
Received: from fwd83.aul.t-online.de (fwd83.aul.t-online.de [10.223.144.109])
	by mailout02.t-online.de (Postfix) with SMTP id 69990E20C
	for <openembedded-devel@lists.openembedded.org>; Fri,  1 Jan 2027 17:03:53 +0100 (CET)
Received: from localhost.localdomain ([84.154.173.154]) by fwd83.t-online.de
	with (TLSv1.3:TLS_AES_256_GCM_SHA384 encrypted)
	esmtp id 1xjf6f-34qDR20; Fri, 1 Jan 2027 17:03:53 +0100
From: Markus Volk <f_l_k@t-online.de>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] libsdl3-mixer: fix the mpg123 PACKAGECONFIG
Date: Fri,  1 Jan 2027 17:03:46 +0100
Message-ID: <20270101160346.671038-1-f_l_k@t-online.de>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TOI-EXPURGATEID: 150726::1798819433-977D38C2-5CC1018C/0/0 CLEAN NORMAL
X-TOI-MSGID: e0528792-2af7-4285-9dd8-30de2440d604
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t-online.de;
	s=20260216; t=1798819433; i=f_l_k@t-online.de;
	bh=yrJl7t7cAM04F61+QX48tRKZfPc+JC53bJh9+AP7FlQ=;
	h=From:To:Subject:Date;
	b=PM4NwEQ/xF+hRpax52eVHVtt2yFabmQ+6UYmVl7jtDcFUJlWZl4uXHIYy+onM15o+
	 1VlqCQSZYPBjLhBMA3/j93fXDag71d0wGfT3ZswcQjxIA8eGIv4nwKnvG7tw1Xn1SK
	 BdJm7mAS93jhGkt/pB0gdt2xfDLbbOru1z8xyZVpGBCQoLGBbF7aCRDlGhLvydwgc2
	 CXhvDm/a30gRRL6FNkVnNA1TyUjSpexfvmvBdLDgzUyhJ5eXDrpA/kFw2KFYsvWp6V
	 UuERLgbFlapU5fqUZetgLbOCeZ76K3t2kFiyomqtG5OvS1g2XuBapF8Pb1iP/J9lkQ
	 rjtpYaayVvxeA==
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 16:04:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135258
Content-Type: text/plain; charset="utf-8"

The option -DSDLMIXER_MP3 has no value, which cmake refuses, so
do_configure fails as soon as mpg123 is enabled. Set it to ON.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Markus Volk <f_l_k@t-online.de>
---
 meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb b/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
index ba4968efcd..db09f9772c 100644
--- a/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
+++ b/meta-oe/recipes-graphics/libsdl3/libsdl3-mixer_3.2.6.bb
@@ -18,7 +18,7 @@ PACKAGECONFIG[flac] = "-DSDLMIXER_FLAC_LIBFLAC=ON -DSDLMIXER_FLAC_LIBFLAC_SHARED
 PACKAGECONFIG[xmp] = "-DSDLMIXER_MOD=ON -DSDLMIXER_MOD_XMP=ON -DSDLMIXER_MOD_XMP_SHARED=ON, -DSDLMIXER_MOD=OFF,libxmp,libxmp"
 PACKAGECONFIG[fluidsynth] = "-DSDLMIXER_MIDI=ON -DSDLMIXER_MIDI_FLUIDSYNTH_ENABLED=ON -DSDLMIXER_MIDI_FLUIDSYNTH_SHARED=ON, -DSDLMIXER_MIDI=OFF,fluidsynth,fluidsynth-bin"
 PACKAGECONFIG[wave] = "-DSDLMIXER_WAVE=ON -DSDLMIXER_WAVPACK=ON -DSDLMIXER_WAVPACK_SHARED=ON, -DSDLMIXER_WAVE=OFF,wavpack,wavpack wavpack-bin"
-PACKAGECONFIG[mpg123] = "-DSDLMIXER_MP3 -DSDLMIXER_MP3_MPG123_SHARED=ON -DSDLMIXER_MP3_MPG123=ON, -DSDLMIXER_MP3=OFF,mpg123"
+PACKAGECONFIG[mpg123] = "-DSDLMIXER_MP3=ON -DSDLMIXER_MP3_MPG123_SHARED=ON -DSDLMIXER_MP3_MPG123=ON, -DSDLMIXER_MP3=OFF,mpg123"
 
 do_configure:prepend() {
 	touch ${STAGING_BINDIR}/wavpack
-- 
2.56.1

