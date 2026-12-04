Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3735.1796409151214572005
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Lijwy3Hf;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b59dfe466bso1886250c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409151; x=1797013951; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVPtArcLONeIbFShawn7XaEBjP2yg1f78U1DuA45mxg=;
        b=Lijwy3Hfx3z08zPOK32MGkmy4N8Pz89NSN7beyJkz3/5b7E9v2q/L0ztfrzuaoD21j
         G/yPqbjQe2iOeOr+xy7DM0h9ZtklRbUYlZp+pbvdj8I0hZE10a/IZZ3SYmkbMD2Jn9af
         RCrqLm/KRngHWFiIiq4aQZln+aAkhisnY1766iDLWxFLwOdiqSfsvVrfXlZ+RSND3dIo
         7Uj9fIjyW5w88HL12Fs7cMkQd24twiMfbWnA/GKyVR4B9QEeF1txV121FrYP6QKsLIgo
         wJgXIN5rpEz7PeWT0IHWnptW/+3YjTljZukGsmzsvqiPMS8Je53zBHiFwGUi8eNBa0WT
         eSPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409151; x=1797013951;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVPtArcLONeIbFShawn7XaEBjP2yg1f78U1DuA45mxg=;
        b=mW8hyyQKPIsJhHklu+A2hEs3OXjd0Kf7lUiSID5XvTHu10bcxOeQnZLvvv6P1epsBF
         59zOvIRLcPcz5jw4PbSea0njvJjZNSxHFCLBwRjyGvrQ86Rfw6sP2MLvWeHMO3/38sYf
         zRiqODLBJZnxAjZuhNN4c4tRpqk6M9bcprFme9BGZv5mPzwVNHIuJOt18RCgpswTm2h+
         dbbDfTtUnp7fxWn/7vcCl08ImiV0yVkXpICB6ot/vQxtNglDeDyi+FL9G9RVjtVHZIZj
         llmew/cw/nCjjneCabxwClL000clvNKhVMzynajGzkngPwZmizT5J5Iibljas9SU5Gd1
         Jw1Q==
X-Gm-Message-State: APuU4Z+JXw/VFgRURQ+8bScfo6+gRQNlcKwjAlLT1swu7G0V4VE7+5V1
	vX7mmeR7h18lmb/i7xm8TnCeNxSinzo4aVcgjwDv6cpmYihIJefYFEM06gXLrqn8
X-Gm-Gg: AZFdTZe2UwyS5jB3mRSfh/JyliFRui4UjEp1Z2zR5Smng85oteJwyMOAXuaG7QWduKz
	bqPiNrFJgXwH8YpYUqRSe2JqXuSwChrziJ4Rt6PhKhr6LTZUe7Fdpv1Fb5KpMsCn8k5EseccWno
	OVyquCynj18T4SbNaS1bN48c84mo5x0zn0KpdX6FZ4QJLZw0iPc8tVzxvxkOpv54y/mNjwxxQ6V
	GP0mfMmgZa21e6X4qfR6TzA4dvzEcZlqqjbqaeC4XbkCogobQwRNnQ9KLvJU8HO+sqCRICaT1a1
	RtJVd2z+kn17hjjmMfIP0POd4xdLrlLAXgFZ1VhfvZMbp0yHAnvO4tfPVYnaIsR7qVtcm53inhU
	ZzpuQd/3w4DegWDLXKQ06lTKGVBSqxpTwFQ6bPa7VrwVOgjP8zfvAKpcMWJZwuTKfG3o7iM+GS8
	Ib3seePcL4WdbRPkgl63mofDG5i9b/nHelPuTSf0QKUfhKfnQnuqbdT7rnWoZKhoAZJPPasK8ln
	+dk98rZu+ZLML/9yYJNJ2k7x9TlgyA1CCj5ZYPSfGvoc5KAOZvdd06oum4pX/Qj/HAhOg7LeFnB
	nYJUvnCGYko212uNUbLGdzi5AEdkZ/iWbvnmH6VeS2QcBNN3Uugnoo6PnaJRdsAA2IyQBQ4EB4o
	d8jQHyjbNZqt2rd46YaTJT3NpG9DdEjJ0IIYDGDjXEkNy6GcYrIl/XcmvJjR0yp65ZY+TAmJQcG
	/oXNhXUyQYIXYOfBY4NIqjV7/cjZM/i9iRgMljXI2LZ7jqzX/4B5EAInVPiNHxFj3xOYUv51aHT
	xF7zEe5ztN9J/A5qSP20CkBkK/AyUmZ0l9loU1VFNeVJcrTdmBM/VSuDVARM9nBpv/2QS7bnULN
	EeAM
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr2348616c88.36.1796409150384;
        Fri, 04 Dec 2026 10:32:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10664135eec.19.2026.12.04.10.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 0/4] meta-gnome: gnome-shell 51.2 and build against libpulse
Date: Fri,  4 Dec 2026 10:32:24 -0800
Message-ID: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134052
Content-Type: text/plain; charset="utf-8"

gnome-shell, gnome-settings-daemon and gnome-control-center build their
bundled libgvc against libpulse and libpulse-mainloop-glib, with no option
to disable it. pulseaudio is gone from oe-core, so these recipes could not
be built. Depend on the new libpulse recipe in meta-oe and drop
pulseaudio from REQUIRED_DISTRO_FEATURES.

Depends on "libpulse: Add recipe" from the meta-oe series sent alongside.

Also upgrades gnome-shell 51.1 -> 51.2 and drops a patch that is now
upstream.

Built for qemux86-64 with clang.

Khem Raj (4):
  gnome-shell: Upgrade 51.1 -> 51.2
  gnome-settings-daemon: Build against libpulse
  gnome-control-center: Build against libpulse
  gnome-shell: Build against libpulse

 .../gnome-control-center_51.2.1.bb            |  4 +--
 .../gnome-settings-daemon_51.1.bb             |  3 +-
 ...c-only-include-x11-headers-if-HAVE_X.patch | 30 -------------------
 ...nome-shell_51.1.bb => gnome-shell_51.2.bb} |  4 +--
 4 files changed, 6 insertions(+), 35 deletions(-)
 delete mode 100644 meta-gnome/recipes-gnome/gnome-shell/gnome-shell/0001-shell-app-usage.c-only-include-x11-headers-if-HAVE_X.patch
 rename meta-gnome/recipes-gnome/gnome-shell/{gnome-shell_51.1.bb => gnome-shell_51.2.bb} (93%)

