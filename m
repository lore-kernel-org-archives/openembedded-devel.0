Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2543.1796366306889384113
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:38:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0naHcMLA;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so831756c88.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796366306; x=1796971106; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMlbWiKQwhftuTBMTcfsuj6M3ZxcKC5foN823MrNScA=;
        b=0naHcMLArcuO5ptPX1CaAE75ltbCb/t/pLddQNY/rE/Cd6C573t44uSL3RHIMICMQp
         RgGfKix15HkWzm97gKJ4vrsXUsHa8TXbJOp6yN0DHfrWMu9ewYpKxfQZC1zWBHZPHRF8
         AVsi13frQiRughe6n8Pmicr3tm5my/uqzjEP+R+2RSKcf5cVBnJ4H6WuhMGGsu/5iRfm
         AJERZSYhURAtwDSpdWcjykCDXFUSt7uBpRSUtCnAnhPl12yeImB63ch7CDS61b+uoB7V
         rjZ72UB8YpLbUBBl9CogFq5Hcma/VbN4P7IoLDtJYIaMsHiprg7F6UER8nXVkBaP2qAi
         v2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366306; x=1796971106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMlbWiKQwhftuTBMTcfsuj6M3ZxcKC5foN823MrNScA=;
        b=jugzy2oSAfv6rvI64i453qIRfmSMHdZURzo292y7QHExmFgm7Sb0V4ejMsVWyo07MB
         fvynaRMsmDAmVklM1GUZvQf2Sspl7a3D70ZFRQ+Uq5JmaaiScbzpetdnkAbEu/YH9jsf
         YYD/Qgo2kY6/fxhc7NyVtPFfzUn+bWeL3zEAipE9qbYZN2eUW4qSUGpPGohXetEzM5z2
         OAmD3SR1rGilSE+Q8EHh4B+7LIB8SPDAnoY+1SrH/7nKNk9WXcmro9av5yPrfo1tZVdl
         a01bTF2wn1TFtUKwbCujlUxelaORRXWYUwx2MklblfeoSOisImCAZXyyAMLPS+94eGjk
         9jeQ==
X-Gm-Message-State: APuU4Z8kcpAfk7GHM2GlsYHM6w+SnJGNni0P9hOFczZwqjG/1OQn/JNn
	2ncaroGi+qIYCEqM4P/YznBR0FQuecqpwPtaDj0f7Vha02mGriIS12njZeDSwWjK
X-Gm-Gg: AZFdTZdg+BE+/YyLpIR8O2wm6P5RXMW015zte4OQDPJuCYdW6wTSwGzXYg+p+6E6400
	8bnMMGZE6OpoWpHJUBYlMaQqS7/YJHs1yvxloA+Nv28S+GONRKe0OR+zvsOEURe9/ubJNzyvel+
	MAxMdOLd5BZrk8JorjTPbogBVoSljca3153/JUR3C2RW7MIkE0Fod1IAyrLIj1AAMypj4O3svIm
	wstVr2BGLkrMuP9Z+1pEWhLPAK0BE88pOg387RvsVEHt0LCbsT38H8Jzeo0ayD4tX8uIAQtnZT4
	eol+oQbYH6Kepv74VFekadVPsyxbt5Yr9NLI61dLOlUkfDqX7aoVV1m4+cwJPw9Ffi961ynnSn/
	MMaIFABUTfcDK+7uPo82vh2/ohnJRrw4BV0gNhDOfZi7f7aI90sgy78/68xCObGUualxXe/g8vl
	XODVCof7c4HQ/GdzcyU8JyUNLTbCOFG6nDPZqqwqqCHShMTlYtm2QuMtuL8+qf36+NAyUH+CQ8E
	c/c3krQMGAm9+A/ceXWh6QUE24bScbxBps+LYSat2yaqlwwzeaZqL5ABcgkw5uMoHlvR23gdDok
	raA3AnkvBJQ7QWKORdoWUJcaW6pRQ+oMXgOSr5o+OaCZGACrtiVb1deGU8d9IOzh5edRZRvKAoE
	l65GkZD7AjMO/ds+4PXz50+YLpyBbEnrUz/4uidodP08MCNalhdncXAPbHp1Qs4sroL+rTUeA7b
	HizBLGwK+MONjQXmwCfh8mcSi8UFUbQVlGD2S0v/jfKtTrbDpoZggo5qLUH0605Aiz4Nr+VoBdb
	9FumAphPF3A600qWBSycb8u2opSAlKZvaEV0PZgCIRxwD5MktN7eqnaIHdXl7L2OopZAtYqdxW8
	X7ee
X-Received: by 2002:a05:693c:831a:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-387521b31efmr1216356eec.32.1796366305892;
        Thu, 03 Dec 2026 22:38:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm4311158eec.20.2026.12.03.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:38:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 2/3] libcanberra: Make udev support explicit and drop an empty bindir
Date: Thu,  3 Dec 2026 22:38:20 -0800
Message-ID: <20261204063821.2452951-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204063821.2452951-1-khem.raj@oss.qualcomm.com>
References: <20261204063821.2452951-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 06:38:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134005
Content-Type: text/plain; charset="utf-8"

Besides the gtk player, canberra-boot is the only program, and configure
builds it when it finds libudev. udev is not in DEPENDS; it used to
reach the sysroot through pulseaudio. With pulseaudio gone from
oe-core's DISTRO_FEATURES ("default-distrovars.inc: replace pulseaudio
with pipewire in DISTRO_FEATURES"), configure finds no libudev, nothing
is installed in ${bindir}, and do_package fails on qemuarm64 musl with

  libcanberra: Files/directories were installed but not shipped in any package:
    /usr/bin
  [installed-vs-shipped]

Add a udev PACKAGECONFIG, off by default, so the result no longer
depends on what else happens to be in the sysroot, and remove ${bindir}
when it is empty. Distros that want canberra-boot can enable udev.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb b/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
index 1e18c5c191..3bead00c39 100644
--- a/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
+++ b/meta-oe/recipes-support/libcanberra/libcanberra_0.30-20.bb
@@ -36,6 +36,11 @@ PACKAGECONFIG[pulseaudio] = "--enable-pulse, --disable-pulse, pulseaudio"
 PACKAGECONFIG[gstreamer] = "--enable-gstreamer, --disable-gstreamer, gstreamer1.0"
 PACKAGECONFIG[gtk] = "--enable-gtk, --disable-gtk, gtk+"
 PACKAGECONFIG[gtk3] = "--enable-gtk3, --disable-gtk3, gtk+3"
+PACKAGECONFIG[udev] = "--enable-udev, --disable-udev, udev"
+
+do_install:append() {
+	rmdir --ignore-fail-on-non-empty ${D}${bindir}
+}
 
 FILES:${PN} += " \
 	${systemd_system_unitdir} \
