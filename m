Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28738.1796028450293934477
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i28vyQNF;
 spf=pass (domain: gmail.com, ip: 209.85.215.169, mailfrom: raj.khem@gmail.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ccca948203aso6784267a12.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028450; x=1796633250; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dse7xRIIJL5rANYRb0KShUo+JGKvYfgNyWean1mbFvg=;
        b=i28vyQNF7XthU9uix2TpnDN9RaA9F6D9skEbVkwjbgiLk2PSGNPOSBbwdkdt/QcXhc
         XkYB66ELPyQyuPz2+qb/VkYUMtVejBAT5fLUL0aGqEy192Bz4DY4W8HRnL3Ga/o3Cn2I
         B13btKtTgvQDWAAiVMYjV/JCglaHhFScYFsljwxecE0ac7hGdmrcUEr6tJ3xzHbhiITp
         jPdA6ods2R68tKqo5koHjF1hdDFKNVTmCSBGS2+NTRaAtI07/vouCM7N59uwZxEQtCap
         0EGmdCD3ihTPMHFCWH91dPqxPy+Mv4QW2+8FmE/8pBlt/mJ4RBx3iRs7WlssHHtZFhe1
         VGBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028450; x=1796633250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dse7xRIIJL5rANYRb0KShUo+JGKvYfgNyWean1mbFvg=;
        b=IczEVVGsV7jOsEPacT6DS2g995dsfTDY0bXexpSgBHrXWaPDZ0fUoCbATGAT6TT4Ux
         h9ksMfdy5p6Mxc8KgGI3SyMrSR+kgFdpAqAvb7tPwDRNMyeEkPlxMwrCuitmrGEaj0GM
         lQNRQvMgi3PiAs/qL3sBBy5vf2XUDIePYV1O/MST3nLrWWrfCzPiC7gLVfDZBEnnYGCK
         PTmlNKRCJvYl2/adJGD5+pkdKLTtEVTGoouQnGQPo3zWXxyQtUABne9NEAeS+NvdIHU7
         T0s6pQ1a0yq/lbaquhj0T3bUhWLSUpuSQf0y++J8Wye/a0W1sdCHihsgi2mgV6RCCXdi
         J55Q==
X-Gm-Message-State: APuU4Z/oEQwKsJ9D6ltQckkLlJDUQ7aWhA43smqyUEcaK+iZE2NxDrRf
	Hrsn6DI6HwXjVYmasp9wfROu+Sz8hkkg2BLdl/8n3coQOM3KRAKR/wIrFgP193xz
X-Gm-Gg: AZFdTZdylGvH9IVQw1msct9CdyZjvOKpvx43FVQhUS4iO1zHog2O50OTCD3EZumYJ/H
	LNvhqfm1UQhFo1QdMEhAPbCct/LqNsS2D4D42gSFCm/HdpisiuUyN3240l0ixUiznYkFjwUaYmU
	yCvGi+y6OdMoMRIgSnXiDtgicXL8YcLlb0ZeUuHWby89to/y6twiOijeyBlUdzdT2sc4NHIylj+
	Rqchczhk2+/knxGy4H5B6+WV8yhpmpN+WzeqI7Dm5MRBidIPo6DoU6xDcucHQClPMar+XA5od06
	Trh3TqLMkPG3KhrVEk9Vj7Lp/8q2yMZyxostgKM6BD44h5Wrll/bAaxHendXh3dGOWg4KuGmzMp
	y/1k7CKNndNhTqKmVCC73SZSV1cOLO6O7cNo4fvVpo49dTHPL4Dx0aD8CG6/KzTaFhTwbbqrFTO
	awWrGmSVuGoB5tFyPU0DYXT9YYYMaMI/SoJiyvCD9IPCd/qAFmE2hjd1QxgfQJqb2FJTt6UnG1e
	0AhQF9kKycPSlX4Xt3nygWjYaX8rtD6gRG3+ihhoYzbiFyHlpp30ZtpSQYFGYticUsw11vLdvo8
	fZCzsir0udGIRftwfn64/mvEgdTUR0GAfFZPQLiPqd9SqpHwlLsTn/PqOImZrwrhAXOtVgZjR+n
	/cobwoWxY7msp/TPpiEVymhHldTti45GFF+40872HQD0Uc8fn4gbQiAvClDNSjXpLHWH+/ApZva
	bXJxg5XN3ivFqimHsZY+SRATWt+www84vZbY0D63nNe7WZBhNPZN/NubkGo/LpzZ9U1htKfZ/n6
	toQcETloxtIhgryMhy1ZtgaXmaRZTQ7zXiEcm+MwAz9ejHVZveF7tNlhU+dSkopDfDKQNHqsatA
	1dIq
X-Received: by 2002:a05:6a21:9188:b0:3eb:b103:6ecd with SMTP id adf61e73a8af0-4014c757ee2mr29998414637.19.1796028449583;
        Mon, 30 Nov 2026 00:47:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 42/72] usbids: Upgrade to 2026.11.25
Date: Mon, 30 Nov 2026 00:46:13 -0800
Message-ID: <20261130084643.1500716-43-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133479
Content-Type: text/plain; charset="utf-8"

Move SRCREV from 5de142744250 (2025-12-13) to ccc5a57d8491 (2026-11-25), 3 =
commits.

New USB ID database snapshot from 2026-11-25; rename the recipe to
match.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../usbids/{usbids_2025.12.13.bb =3D> usbids_2026.11.25.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/usbids/{usbids_2025.12.13.bb =3D> usbids_20=
26.11.25.bb} (91%)

diff --git a/meta-oe/recipes-support/usbids/usbids_2025.12.13.bb b/meta-oe/=
recipes-support/usbids/usbids_2026.11.25.bb
similarity index 91%
rename from meta-oe/recipes-support/usbids/usbids_2025.12.13.bb
rename to meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
index 27d88ee541..a88d99bbf2 100644
--- a/meta-oe/recipes-support/usbids/usbids_2025.12.13.bb
+++ b/meta-oe/recipes-support/usbids/usbids_2026.11.25.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D84dcc94da3adb52b=
53ae4fa38fe49e5d"
 SRC_URI =3D "git://github.com/usbids/usbids.git;branch=3Dmaster;protocol=
=3Dhttps"
=20
 # December 13, 2025
-SRCREV =3D "5de1427442504bc8e28d35cca5397d64ea177456"
+SRCREV =3D "ccc5a57d84913b05486abf86696d36f7574ba483"
=20
 # The database is published as a rolling git repo with no tags or releases=
, so
 # track new commits instead.
