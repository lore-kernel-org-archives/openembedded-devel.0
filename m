Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70372.1797233310413857329
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O0/WsVN6;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3703866c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233310; x=1797838110; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOuVBhqpLD6h9aQqE8TTjehk9DfstK+szPpZnuPoINI=;
        b=O0/WsVN6oBk6SEm4ZgWAMp1qbkhsHeV3yr/kCpywUiH4TFYKxwFivSF3nkW86cd4gt
         C5MmRqPPg8podzPwem6XDNTXwnQbjGaZXF+kNu1HqiFuEh5P2oNN3TknUsdCiypx8ov2
         G3YFEjZ09KFqbK/bOqFB/T87lG8HUKd14EYaC5MZ+wYtwAYqIjFLlgmf393Kc+Zwq8xa
         Ap4nGUGpJl8KmaWp+WgjvjKoqOplm/1LzTT3C5oADO+AQfqT9u/qllrg+NGF9N9V4nho
         09MOhltC5TxkN2fHqKhOi96AW1o1F83VxEmDimJonRNsN5+RUAHqJVBDif5se5p9QwwX
         DIuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233310; x=1797838110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOuVBhqpLD6h9aQqE8TTjehk9DfstK+szPpZnuPoINI=;
        b=AfIs1tIPf+egsjYjbKsRG8Qm6RihaDY/2k9WrFN1peDInPp8eT/IdVSCYzX/IBDZSx
         HzQ8gpUsPiQ+XDJ3jvOK1HPg8wMyPj8DJJpkQvE4qO2VZZmY5ywm1niIjKRaV8XGgQ3d
         AGD6WYQBkItiKmYpF6cD47IZVr23L5GoHGbi1yxrocu5LK0MHnKoiejOu3kToxgg6vyf
         QhYDiIPxqW2Rl4QdF/fMPqtz+8r4nBxOet33rLzQWjG41AVmaX/UzbP9n/B4s9txvdO3
         tTJSl/5+w+ttHbshPVJGHSetGunExtsdN6cC7mKt0+3bgdfcHupFwBzGYltKbkd5fjR3
         gsuA==
X-Gm-Message-State: APuU4Z9qoMdz1EoU0+tsEmsZdwd3hxFq27dMNGSgzMDXnwVr9Gm5kHa+
	rfMa1N4bw8H0ihnGmBYlBULVXwPcVK1WQWyZE9FrDdObbtZXerVeCHiQlxiX4ixbIsTKjHZ5
X-Gm-Gg: AZFdTZdDoYPEij9EZpFrW8UsbbsrUkIUyO6RNq2KjUSzg+5O8we3WpYMWmbfBzON82P
	Qe6xY2Ypzuu3ohWOujbjb95nsErnV/nBab4Tu7QUywzFsSKm8kBXg31Uen2VNWYtVc7drYk+f6/
	hrD3+2qg4WXrW0fHpgyOtzDASbaTynNSiV6lswB/qsYo4lah4Xp/Y1I3yyrKp7iMEu9OOfh6EF5
	ZZHQeoY2lMwOK1N24gra4iKbVyh3QgaT+SAeLL1L2MyyuUuLzxMMq3/kI3O9LUJfvLEetNiFV1l
	qOmbHEXssYNrBRaA1PUXHpZH13l5c/8925o2iKRlVDZDRAkIj5cPxk+Igh5R5DzLWHbyaPvLeye
	r0FJ2a8cNkFn5cHUD6p8JvZRbbLfXqUi2fM3zl9lXlO3KRoKLPfRqNG2/xSMDzKdciZgRD89iMv
	RLC/n7MVXAaliS4dZ0bokthTJZW5nZxj9UkuVNxamZcxmFBebg1o4RQNj3N5pppTxkIWF5zJwWC
	nEkHbBcv2kVeuSJiQG6za4nCyvgB4dP2ac21xCEh9JmXOdX7x65zdlUiD7bQNru1roj6zQdOsmf
	8bMQ207yDWggq2fKKhaAI0Qvd/bvFp+xZroVqIm4zG2yTx+MdvfuS2mXtJRdSZj8Bu0iFOc1kTm
	xzNefkKKt/H5KVTHuuk50zQ94sqZEY+ITayTZMSEAI6Yrryl3GqgeHwsfxg7JhwOhXl0M4aSh3d
	H4L7u8gvounoEqMrcbSL/fuXaMBuYdDoKtnfQBQdceCsMeRxtU3snl54tCnD6e0Ny13DvLFzVwe
	gWMHQxWVHZUaSlpFFdnhPao/jTOC1AIIi6NNoACjDn+ABXHINDQEQFef9oTenQaa52bsQh6JL1J
	J2Sk07z3i9LOI0JwK/H0KjE+AA==
X-Received: by 2002:a05:701a:ccd5:20b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b6252ed9d4mr4002758c88.36.1797233309559;
        Sun, 13 Dec 2026 23:28:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm20239316c88.1.2026.12.13.23.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH] fluidsynth: Upgrade 2.6.3 -> 2.6.4
Date: Sun, 13 Dec 2026 23:28:27 -0800
Message-ID: <20261214072827.1844112-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134409
Content-Type: text/plain; charset="utf-8"

Security and bug fix release: fixes a stack buffer overflow without VLA
support, heap buffer over-reads in SF2 sample loading and interpolation,
for non-SF3 files flagging Ogg Vorbis samples, in server mode and in
fluid_voice_calculate_pitch() with malicious SF2/DLS files, and a MIDI
file parser denial of service (GHSA-8655-24rv-wmqg, GHSA-3h4j-9xqh-rhp2,
GHSA-98rq-5q6c-cvfm, GHSA-6c5g-22m4-4mhh, GHSA-pxcf-p2rm-2g6g,
GHSA-w8v4-vxhr-fc5m). Also fixes static linking, builds without FLAC++
and MIDI player event ordering across tracks.

The bundled gcem and Signalsmith submodule pins are unchanged.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fluidsynth/{fluidsynth_2.6.3.bb => fluidsynth_2.6.4.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/fluidsynth/{fluidsynth_2.6.3.bb => fluidsynth_2.6.4.bb} (98%)

diff --git a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
similarity index 98%
rename from meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb
rename to meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
index ff45a1a6c9..06437050a8 100644
--- a/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.3.bb
+++ b/meta-multimedia/recipes-multimedia/fluidsynth/fluidsynth_2.6.4.bb
@@ -22,7 +22,7 @@ SRC_URI = " \
 "
 SRCREV_FORMAT = "fluidsynth"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
-SRCREV_fluidsynth = "cd8b576ae6d33b805378356e5b33ec9f9c5b2e1b"
+SRCREV_fluidsynth = "38a823746e55b19aa703efaecd5933e214bc2d6f"
 SRCREV_gcem = "012ae73c6d0a2cb09ffe86475f5c6fba3926e200"
 SRCREV_signalsmith-audio-basics = "012d2be17b0eb6839628f8c73687c4ccccc1bb01"
 SRCREV_signalsmith-linear = "5668673560146a9cfe38c25315071e3fd68c8317"
