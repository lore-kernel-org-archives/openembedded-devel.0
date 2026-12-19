Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10332.1797657098132874068
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Nrt2nhuC;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2325007c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657097; x=1798261897; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=auOC8BCX7x23dStpi9x4QUB0HVk0EhMPrMwYgN1MH/A=;
        b=Nrt2nhuCG/YuTUGM1RakcTJHTMEQCAkLWY046GgZxUeMmWCvDFhjtvEQ47SQtfBlTB
         o4XZbSHe6cy6CYkQ94BPl1F6JhnPMbC6Gp4/n8Kaedn9JRSoH1c6xq45wLmqEtTXrzvc
         frkkrhMn7NxKGafTA65wPYPLS4avNGeYxV87h3W3ipidDN8DjuqnOLWdaz1vtoY8c88t
         yp+nKFul0PFtTNlmz2N0HjUoIstU2DRSmTujONsc4Jul5Ru8X7s31MCqbZnz86/uj+KO
         RSshCgd9C98M/gUcGika8KIGJlpFt10q9JWarX8cR3+EMb9j3fLhFI/JqLsO/xxCcu2o
         6eYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657097; x=1798261897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=auOC8BCX7x23dStpi9x4QUB0HVk0EhMPrMwYgN1MH/A=;
        b=Q0EncE7ECvig71tE0Y46VD6mRaWVbdjndyW5ds5Q+IyOuUTBNToyD3wXIPZafXLAsv
         J1jdm/L+Toz/C/Bbsn9bmy0R58HERVSc6Fg3hIq6/T16YmcMafdKFNE1IRLUjNNmvW/8
         JvmNXeaaS+Y+CdUJ4BCykyAHFgE1sXayUOSpNFC2RJJnC7jgEfkBUnrn0C/GPw2TM9vy
         fp/if0fDkqt1Pkdh/lMQrDLVgVh+MR4IUI86gpx9J8g5HM1CKgNfZdQ+HsyzO4aBwory
         zrAIQEyiiRPGO3kodWADKNZJn5BPFki/6lZPXw9bVax0lvZh/Yeh/egYwU68Ovc9A+Jx
         lEFg==
X-Gm-Message-State: AB4q+uHBxYYNS1K/EbvP/xvVJ8apFvpuS8IJ0puwGN3Q3QrJMw9C3BtF
	98RS8HkshEF6AQ3VxK1iIXtKDXyEc2m+8D8k2QQitFiobVNj9yuJ3URWgyNXQt8zEiA=
X-Gm-Gg: AZFdTZeIsQxOiFkuqbDKuIUiVevoY4oa7t4TrlgH2bT3CTZu9NYMsG2HVZAr5aL4vBO
	95F1PYo82/ZxeKwUAHpUB6s4AffgXNceGIy3M/t6//nO52Cy/Sl2jQ1kOwEHqtYK3Dte84LWyaE
	XZ+hZOmA4FMY7J20mnBNiT/R9dCw4VGnI+St9MuyaJURsgg6rKg6Guhi4dl72uBQYIGREyth2Lh
	20UekRq7hRjNhKpgA2zTS4sXtKBCxOcm9EKKQHTiKTlr9KhZm0jPwCDqHPIq/i97m9CoGd/cfw8
	p4I2XlmfeFguCsmaXsNHnPmJN42iE9jqmQV4BG29zkhC5aTKJ+BYTPJeDQbTKfBJn8GBVbsG6LF
	E4i2SQ2FzOrspFxIBVEpNL5mig3ayXxnP5UAv+W8DCexbIhZRe9Wsp7cSUU3nKmCjDnYy11eVDu
	MzdsP2BEEQQa8mN9dDNOZVxanXEjGDxsr5rtFmPcSO7p2Tp9/dunPXxoFhgeIHmlIF0NwOPt67u
	yMS9CNDdXlBsy97hhgi696h5D37xIcUSGzMHW1/yCPqCTypPOvo707HFt1arNWcFP04xUIi6ob0
	4wbk5IElIkoMBwDgdf4gMK0HnXlIN8iB72vgwGqs/IxeX7qcxb/ORIEesuIMexeHl8IrI+9m0lK
	kOhV48xO6PGBubS0Uj0IoQekr8v5sZ1Lf3hbpnGLvYM8HM5I5g6kR56Fw1rzrQiBLta39pI3d54
	1A0qyKhtYmt6jeOBmKOy+om/s/GdHkdTsaZEJlbbNTw1aULd477hKf4KcHCYQLrXezB368oqqJt
	M828gehGLiGE+Ql5WE7pYuCDdOdWxLKFt3pV9b90iVeA+ZJJI463pcmfAwUA5d9p+Nhr0p1GRwY
	QWpadk8bQYnpeAEyJrFA5zDaYUf1ouZJenX+0H84dHlMhKs=
X-Received: by 2002:a05:7022:b1a1:10b0:1bb:4ee3:95c4 with SMTP id a92af1059eb24-1c14ff01c98mr987471c88.18.1797657097456;
        Fri, 18 Dec 2026 21:11:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 06/12] freerdp3: Upgrade 3.34.2 -> 3.35.0
Date: Fri, 18 Dec 2026 21:11:23 -0800
Message-ID: <20261219051129.75099-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134660
Content-Type: text/plain; charset="utf-8"

- Optional lsa4posix daemon allowing rdpear authentication over
  Kerberos (WITH_LSA4POSIX, off by default; WITH_RDPEAR_INPROC_FALLBACK
  services the calls in process, on by default).
- New channels: rdaccess (NVDA speech/braille relay), rdeci (core
  input), rdpemsc client.
- Gateway can reuse the connection when a broker redirects the session;
  encoder/decoder hotspot optimizations.
- Proxy hardening, shadow server fixes, WinPR bug fixes and hardening
  (file seeks between 2 and 4 GiB, synchronization barrier, APC links).

New TestFreeRDPCodecVideo failed in ptest: the video probe announced
H.264 output because FFmpeg finds h264_v4l2m2m, which cannot open
without a V4L2 M2M device (qemu). Add a patch that probes the encoder
by encoding one frame.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...probe-the-H.264-encoder-with-a-frame.patch | 96 +++++++++++++++++++
 ...{freerdp3_3.34.2.bb => freerdp3_3.35.0.bb} |  3 +-
 2 files changed, 98 insertions(+), 1 deletion(-)
 create mode 100644 meta-oe/recipes-support/freerdp/freerdp3/0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch
 rename meta-oe/recipes-support/freerdp/{freerdp3_3.34.2.bb => freerdp3_3.35.0.bb} (97%)

diff --git a/meta-oe/recipes-support/freerdp/freerdp3/0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch b/meta-oe/recipes-support/freerdp/freerdp3/0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch
new file mode 100644
index 0000000000..61cb15f357
--- /dev/null
+++ b/meta-oe/recipes-support/freerdp/freerdp3/0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch
@@ -0,0 +1,96 @@
+From 81c609b20802c5334a62afd12b679b6b3b20139a Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 18 Dec 2026 10:33:26 -0800
+Subject: [PATCH] [codec,video] probe the H.264 encoder with a frame
+
+video_probe took a successful h264_context_new(TRUE) as a working
+H.264 encoder. With FFmpeg that only looks the encoder up: it is
+opened at the first frame. An FFmpeg built without a software H.264
+encoder finds h264_v4l2m2m, which fails to open where there is no
+V4L2 memory-to-memory device (a VM, most boards). The H.264 output
+was still announced, so rdpecam offered it to the server and every
+frame failed to encode, and TestFreeRDPCodecVideo fails with
+"-> FREERDP_VIDEO_FORMAT_H264: announced, FAILS" for each source.
+
+Configure the probe context the way freerdp_video_context_reconfigure
+does and encode one 64x64 frame. Only an error from h264_compress
+counts, as an encoder may hold the first frame back.
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ libfreerdp/codec/video.c | 53 +++++++++++++++++++++++++++++++++++++---
+ 1 file changed, 50 insertions(+), 3 deletions(-)
+
+diff --git a/libfreerdp/codec/video.c b/libfreerdp/codec/video.c
+index 3ea103a83..92aed5dd0 100644
+--- a/libfreerdp/codec/video.c
++++ b/libfreerdp/codec/video.c
+@@ -146,6 +146,55 @@ static INIT_ONCE video_probe_once = INIT_ONCE_STATIC_INIT;
+ static BOOL video_mjpeg_decoder = FALSE;
+ static BOOL video_h264_encoder = FALSE;
+ 
++#if defined(WITH_OPENH264) || defined(WITH_VIDEO_FFMPEG) || defined(WITH_MEDIA_FOUNDATION) || \
++    defined(WITH_MEDIACODEC) || defined(WITH_APPLE_VIDEOTOOLBOX)
++/*
++ * h264_context_new only finds an encoder: FFmpeg opens it at the first frame. Where the only
++ * H.264 encoder of avcodec needs a device that is not there (h264_v4l2m2m without a V4L2
++ * memory-to-memory encoder), every frame then fails. Encode one small frame, with the options of
++ * freerdp_video_context_reconfigure.
++ */
++static BOOL video_probe_h264_encoder(void)
++{
++	const UINT32 width = 64;
++	const UINT32 height = 64;
++	BOOL rc = FALSE;
++	BYTE* yuvData[3] = WINPR_C_ARRAY_INIT;
++	UINT32 yuvStrides[3] = WINPR_C_ARRAY_INIT;
++	BYTE* h264Data = nullptr;
++	UINT32 h264Size = 0;
++
++	H264_CONTEXT* h264 = h264_context_new(TRUE);
++	if (!h264)
++		return FALSE;
++
++	if (!h264_context_set_option(h264, H264_CONTEXT_OPTION_USAGETYPE,
++	                             H264_CAMERA_VIDEO_REAL_TIME) ||
++	    !h264_context_set_option(h264, H264_CONTEXT_OPTION_FRAMERATE, 30) ||
++	    !h264_context_set_option(h264, H264_CONTEXT_OPTION_BITRATE,
++	                             video_get_h264_bitrate(WLog_Get(VTAG), height)) ||
++	    !h264_context_set_option(h264, H264_CONTEXT_OPTION_RATECONTROL, H264_RATECONTROL_CQP) ||
++	    !h264_context_set_option(h264, H264_CONTEXT_OPTION_QP, 26) ||
++	    !h264_context_set_option(h264, H264_CONTEXT_OPTION_HW_ACCEL, FALSE) ||
++	    !h264_context_reset(h264, width, height))
++		goto fail;
++
++	if (h264_get_yuv_buffer(h264, 0, width, height, yuvData, yuvStrides) < 0)
++		goto fail;
++
++	/* a grey frame: Y and the I420 chroma planes of half the height */
++	for (size_t i = 0; i < ARRAYSIZE(yuvData); i++)
++		memset(yuvData[i], 0x80, 1ull * yuvStrides[i] * ((i == 0) ? height : height / 2));
++
++	/* an encoder may hold the frame back: only an error tells it does not work */
++	rc = h264_compress(h264, &h264Data, &h264Size) >= 0;
++
++fail:
++	h264_context_free(h264);
++	return rc;
++}
++#endif
++
+ static BOOL CALLBACK video_probe(PINIT_ONCE once, PVOID param, PVOID* context)
+ {
+ 	WINPR_UNUSED(once);
+@@ -158,9 +207,7 @@ static BOOL CALLBACK video_probe(PINIT_ONCE once, PVOID param, PVOID* context)
+ 
+ #if defined(WITH_OPENH264) || defined(WITH_VIDEO_FFMPEG) || defined(WITH_MEDIA_FOUNDATION) || \
+     defined(WITH_MEDIACODEC) || defined(WITH_APPLE_VIDEOTOOLBOX)
+-	H264_CONTEXT* h264 = h264_context_new(TRUE);
+-	video_h264_encoder = h264 != nullptr;
+-	h264_context_free(h264);
++	video_h264_encoder = video_probe_h264_encoder();
+ #endif
+ 
+ 	WLog_Print(WLog_Get(VTAG), WLOG_DEBUG, "MJPEG decoder: %s, H.264 encoder: %s",
diff --git a/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb b/meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb
similarity index 97%
rename from meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb
rename to meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb
index a472316646..a22fd1a9df 100644
--- a/meta-oe/recipes-support/freerdp/freerdp3_3.34.2.bb
+++ b/meta-oe/recipes-support/freerdp/freerdp3_3.35.0.bb
@@ -8,8 +8,9 @@ RDEPENDS:${PN}-ptest += "cmake coreutils"
 
 inherit pkgconfig cmake ptest
 
-SRCREV = "f7bb5b712d625c4213db35ec2b3d2688cf971ff7"
+SRCREV = "61927fa6a2a2176434cf9135bb70a0081da05e48"
 SRC_URI = "git://github.com/FreeRDP/FreeRDP.git;nobranch=1;protocol=https;tag=${PV} \
+           file://0001-codec-video-probe-the-H.264-encoder-with-a-frame.patch \
            file://run-ptest"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>3(\.\d+)+)$"
