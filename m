Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39842.1797098364086778272
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 09:59:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rd1iRBoe;
 spf=pass (domain: gmail.com, ip: 209.85.215.172, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce14f644f55so824927a12.3
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 09:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098363; x=1797703163; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vg+r5+t9y4EL5Bl6C4AK+tZjp72lAp30+bwT4V33x/8=;
        b=rd1iRBoeouGCDe+veBBZTd0L0E4mHb61+5P9ddqLEIMqiYn8SFwavgUzZFLNkADHlr
         xxwEzgIjEG+uzQOUrb0NVvu0qrx9Qksr8EpkSF8kXzhc2o2wDiAf+FMMJV/kknFVUZkP
         MuXvzLoDsx+3lWPEOERjq++ZaVq+ejHm+7fIocyR/yYC/EKaX5RwllTXCUO2RJfQf7kP
         JJlwt9KZzNSysRFOm/8HObVjEnKoqMT3MN6j0EU7A5TNIzkfnU7rl9LnAkUzpfe4daf/
         G1xDFKWbuS9Xf0vSmIyhGm1de0cSemgg2hjOoIyN/GWS3pgQD+fs3nifob3rcOuqtfWw
         0kUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098363; x=1797703163;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vg+r5+t9y4EL5Bl6C4AK+tZjp72lAp30+bwT4V33x/8=;
        b=Hetfm7pHW5hmAuBaaoVbPrj+i7lbdAShCuhb7MtReT0hiydcoFHKrvZzow6szczCkp
         8EUgUho1AFTgQXjNfS3Cf3XKbeE6IGVpmBcu42ztZCJUlhVkdKLrLY7Ztm6kxHnwtsEF
         vP1bSeOU70S47ihUDFueZ2oz4zA2zQQcqswXAhXbIhuMTfIx8vzne/W4e8mfPeQczBHk
         fvYoYijtGwuMYFz+r7sKbNhUcrxubjqrBeAmIPGUVCxwdXM0H3OpfIFYJZROQbUCirfc
         JUk2Z3/y8XeXmbqjQh1DnniBf3mDWTRTrN4k32EDDcMb9XljCU5zisHoypGHYRrE0wQn
         8uXA==
X-Gm-Message-State: APuU4Z+FbWrM2Dwr7vcbOwLgvUPmb48Ql6UyyuCsSymfG7HNaLHzrKKM
	lNXvfgkm0/c+joAOKlpD2W8ZRLK0EqQgfWuMlDU9L+o/Ii2l2wd6ei9ulQBI2OrI
X-Gm-Gg: AZFdTZcMxmXtJJYYyWAJvy1N6lww01gIWUGCfH07jYpr8i3Ub91Me/M/beAgcrWer+b
	HbWMlYGlFO2ozu2qj43cl+e2SElZCvzSfy4chGqpCaQ9AKDS3TKjdwK0AnabJ7Na9tSOwsjDNqQ
	hBtVaZNtjnOAWk+L0Zuy3u+RUUzqPWK+hsF2lRU/rkv5mYq1EkoJkv+X2B0lKVP4ASQzHUmAVzj
	Frpoxm2kDXUMdtRsZ14Lo1t7p28/ouz5VIJFalRXtW85CUu4GU0MVARWIpmJNF+XxtDDWs9CAvF
	OAlMV2h7n/GHnQDDTQWlJ5Vfc4QuGqt9tOS5jtI6EqNrm75GOaHC3Z8+JZSgib1HOwukqJrRSkT
	EJxG9LueXdfNupwtpfaJog0rd1tThI+Xa52upguLVvolqJ/+DYCV//3QHP6Bwv9ntlCQjjF9Kek
	i3TnuboTCf/QieKRA0NIJlRbMMZMarYvcegjf8A8T3rimJpe9s1E1qA/ArYJbI1zMVEP169XQdW
	mskGs9Jatbi452/UijDDBJdN/zCFyRy76tfR1N3Yiv4IysombW2uLvqvqxKG0zV1lYe5SXIKT+O
	2cazDVQai9/vVou1S18Q/sxz9WAufKQCOCEOiDKjdsOilKIYEZWO1fhZeml2APRB
X-Received: by 2002:a05:6300:218b:b0:414:a693:414f with SMTP id adf61e73a8af0-423428f7dffmr1286054637.72.1797098363300;
        Sat, 12 Dec 2026 09:59:23 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195b141e4sm3775072a12.0.2026.12.12.09.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:59:23 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] whisper-cpp: add ffmpeg PACKAGECONFIG
Date: Sat, 12 Dec 2026 17:59:22 +0000
Message-ID: <20261212175922.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 17:59:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134389
Content-Type: text/plain; charset="utf-8"

whisper-cli can read audio formats its built-in decoder does not
handle such as AAC, through ffmpeg. Add a PACKAGECONFIG for it,
disabled by default.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
This applies on top of "whisper-cpp: add sdl2 PACKAGECONFIG". ffmpeg has
LICENSE_FLAGS = "commercial", so turning this on needs commercial_ffmpeg
in LICENSE_FLAGS_ACCEPTED.

 meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
index 40a1be99e2..f1945fa6c8 100644
--- a/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
+++ b/meta-oe/recipes-multimedia/whisper-cpp/whisper-cpp_1.9.6.bb
@@ -22,6 +22,7 @@ EXTRA_OECMAKE = " \
     -DWHISPER_BUILD_TESTS=OFF \
 "
 
+PACKAGECONFIG[ffmpeg] = "-DWHISPER_COMMON_FFMPEG=ON,-DWHISPER_COMMON_FFMPEG=OFF,ffmpeg"
 PACKAGECONFIG[sdl2] = "-DWHISPER_SDL2=ON -DWHISPER_BUILD_TALK_LLAMA=OFF,-DWHISPER_SDL2=OFF,virtual/libsdl2"
 
 PACKAGES =+ "${PN}-cli ${PN}-server ${PN}-tools ${PN}-parakeet ${PN}-stream"
-- 
2.43.0

