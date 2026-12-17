Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17977.1797503813031584867
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TC89IT9Q;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so1579297eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503812; x=1798108612; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxUCZi2AK1cTisi0w4EF7ul8wrooh5ZcUQlMQ592ihw=;
        b=TC89IT9QuuzJPC/Gtrn++W3aP3+DjsBg3mtMJpc1qDHx/2qr9uyAUhks1AxaDIRREi
         dMzmjQiLDmO8O2a9/22CxvCN/eH1aWx99+vQm0xFoup8nAPCm7LT1+lghX6NCjSVMyXH
         fUbDultEAaA6pKi/5rZDf5047BdSZ8Zr6j1kZ+rJnn9LwsK5/Vrg+lN4S7un+82OEET/
         Lq4OOZNkbwV3ArS97WFPbTjI4HulI4/J4uUNDV4yskC0DvotY4CDBeG8aWsV7N5aLArB
         WzmheZxT4TRyrXoJN4hcVNCKvM6f0x1k4U1HQxAoE7iunglSFLMF9cg6WPw/jAYg4bUl
         lv+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503812; x=1798108612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxUCZi2AK1cTisi0w4EF7ul8wrooh5ZcUQlMQ592ihw=;
        b=reu0T16yaEdfxcjU4Lqv1C6MpXRycjswnxKBsRE3PemCokvWXNFZrQ0QEwfle5vh3A
         YZhYed6wpD34yglsA+CuXYz1KhlGA4Gcp6GBC0nSBb8DroE7b2tfLqdnNh71pnLyFSar
         3nA/3uyNWOFiDZhdAWgMAjxiXPNZyIcmeag7hiPRKGSuj1bj7FjbBVQdJCc2NbevzBMF
         49Seg3oB8lFzq6bj4gB254YBy9NoJOY//k0lfMN/qKTPv5lV0HiaroUL53FIYSuTDL18
         suDZypf+LCBCSIwRuayPrSTo1C4hTM6AbHR6mZ8H2T/ylrszsNfhWLhG5qk364duDeFB
         F0XA==
X-Gm-Message-State: AB4q+uGriLE63Qm5GkZFNHlaliIXi2GUKdjeZ5H/9wuvz2SP17b2psVF
	fR3wHYIUFXQ6aSO1GBPvSAFQtHIql09uXKxaipUDmrUyQ9F7/jz9DNh64S5ehkcMfmw=
X-Gm-Gg: AZFdTZcE+hD6NwKqmCbVw4Vmjih6YG8WZ7VVsLTJiaRlmEyW9/0SaWuF1euuIB6yYvr
	EWDLri+mS0g+8yTLBuOuVTVJJw7UeFmsaGwrHvFGgzCMpBOn3XrkACESU1OpQW/9YBgtZtn23c9
	2BRCHUq4FB8JzYqp3fVx7KUmzJ/R7m0cmdYxqbHg2IarfqSDiqC9w4yYTxu3A4LzXo3qU00wfI1
	iWY4Qld1SF5d9ffxrNll/OYxfPz4ZWjhOmNjY6WYbQo6oRKQP5aGyCxnddHbhCrQVR1rgo3AnLB
	fS1Px1nqIqkdF46L4ymjgF1MzuRvtdK/oxDeGOacMISPZsGMtrEJkd9LN21tqA/Oc5qmjqjf8ia
	HvlvN/eYNHCqICkpD/JUofMMiyuxi1At649X+OXctaGAUKdhuIkQnYUuXM/P7nF/xOr9GXc73CF
	HyMIt+1fkTRQs2h/K1Igchk0+4VMbK7Am1rC9jF2Zxs/IkLg1kXMxq6P+/abuvhRNRsX7otYvck
	GqxCG8hPSPZQt8GrnwTiK16+cO8vcEDhrkvwL7ofQ3VKUhWWmR0BiT8ioyhtpbMoopYi9oNlN+V
	uIB7A9rCvAneL0Y5qoLs/qY6sz5lIvvHlv2NX0T2lhRIUlWvxPR+tQLhJiEhSQXl8rfMQkYP1uT
	nIOpDdDRoBotMhaQKKjAsiFD2hb5m4i48Ip1D4ryBHV/i0OFhXV0HRsYufql7yn4in8fbdSyL9g
	UXe+qNINw76Xd/uz3EJcbKVuzdAV5NwwmjDngQG5DEIObfGlm4ts+5zrf4ImmknscsVxFo/1tNV
	iReaDaTg1ZyNP3gx1Y288BmJn1B1PgZHAJFB06T30FqhK5yK2gCExbytfr6xiOymwx6hNL98j/J
	7wNykXTlvOaW/mdTltvoZXB26A==
X-Received: by 2002:a05:7300:7b92:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38a725d9be0mr1800520eec.17.1797503812291;
        Thu, 17 Dec 2026 02:36:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 2/8] libxfce4util: Upgrade 4.21.1 -> 4.21.2
Date: Thu, 17 Dec 2026 02:36:42 -0800
Message-ID: <20261217103648.603687-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134600
Content-Type: text/plain; charset="utf-8"

Translation updates only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libxfce4util_4.21.1.bb => libxfce4util_4.21.2.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/libxfce4util/{libxfce4util_4.21.1.bb => libxfce4util_4.21.2.bb} (82%)

diff --git a/meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.1.bb b/meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.2.bb
similarity index 82%
rename from meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.1.bb
rename to meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.2.bb
index e484a9e27d..ba5ccd60ec 100644
--- a/meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.1.bb
+++ b/meta-xfce/recipes-xfce/libxfce4util/libxfce4util_4.21.2.bb
@@ -11,4 +11,4 @@ GTKDOC_MESON_OPTION = "gtk-doc"
 
 inherit xfce gtk-doc gobject-introspection vala
 
-SRC_URI[sha256sum] = "509e0ead3bc98c4f04b79069be7521b7cc35b63702262e148c5364b5a08e2e9a"
+SRC_URI[sha256sum] = "e90eac6ae3def53947917bd31a404fbeb3287375259a824a4927c175d7858895"
