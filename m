Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102480.1797348431231980717
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oY+CBoAM;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so1986883c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348430; x=1797953230; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B+usa6nBmAg8vCuY4eaeZbq+SXbf0LVREsDE3JP5L5Y=;
        b=oY+CBoAM+qrQeNwWdGq42F56NJkWBi8kwN6/dkEn/f8KrRaYGx9+wOtGuhCWMa61/O
         A2HNh9wk/QdJHBVwtWYOS1JGITtrkk9mA8V+H09QnjAcXbgTw1S/Nwry0R1z3r9AQrq7
         vx1AyNBv0DyRcc5kvd6RrIuEcKWbIm9LIWPhGMSZvqBjVu5poRJWvzMJdhkjEXpdJYpF
         FWtl0L2a8PpuqSTChz9+GhFHMthhiktInWLvANF3c6tzPKxIUvKcEaNSXVRLT2AdLT/f
         PbkDApoK3UfGWGkXWicGa6Wb1L9jOaCRN7YVUvVq/jBSqz5RQbRCt7FPNnmZV7ekINFu
         KkRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348430; x=1797953230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+usa6nBmAg8vCuY4eaeZbq+SXbf0LVREsDE3JP5L5Y=;
        b=M9scvrLIFbQyJxJXSwE9CmRkgnmPdyLDNTyPlDnCjoc1N+NV/p0JqeGJlaSfw6A3ZF
         s+XGn48M+Fl/hd5cZTEcV3o8jc1+ed5+kxKdOZbnDwb474mxtg0eAEy/+eQuwraJSLYY
         ehZhi65Lmn0DeAQzsYckqMSMnf2rQz9JS2OUD2QyExZfvw5SbUX+5xZgQgKoh8Opib7j
         m2t98q0QH0/1nmqnIRO1MKOSCyd3HiGzP1wM8K87aYmXVLOZQNGchcwVB2MGOuFeAKyA
         h7VVJTEWKctBVDJ6betHoM7y/UM1ZYEGyIvpCfQM1YKP6WzExq6R9h8oXvEsBIlGfqP7
         dmtg==
X-Gm-Message-State: AB4q+uEnJ7CStk8ihRQEdx/tMLgzxUiZM2AvNjLVGHppEsS37Q54qexm
	LfqbZRSgt7g2hws81qTESxAVK5zWVDvmtivycr81rVqjKCg0e/okM3z8CFRPM4QFO40=
X-Gm-Gg: AZFdTZfPrs1pwISM7plZ3CdaoloNzL5rkV2nRkTF/kgvrv+eB7lRBYscCu+CqVfRADM
	XSxmMqoJzwbV59j5NDouLbEkaIAw7xo0K1eNC3edJL29ZRcPCX+553lQXyxgTK5R9tHftyBCHh9
	XHpxRB1KlwxRZUCLoIrcnN7txrH9zs4b2Pgu6qcPcnbp9ZgaWOwHIotX8Avng06bEHP4D7YOBQA
	/CI/pVEBl83R6TNSxl5eLac6QzGo4vZBcq1/ljcQYsnCBpf/RrHWOtEOAwT4Sbosoh9k/7PZxTe
	Ft+0HBAmo7rjUV+jrFsIgFPsKNoruACxIQmaUT5bWclp64m8rmpgZ46TDV+L7GrB9AJeZoV4Bct
	0n36Bff6vMGMHx726v4fTBJgfx5bzUv4jGzCdR/PIGq5ueGyxIXITHHwVzaOb4WmmUWIhxMvmgK
	/C82+QYZkiaCZTkVqaeWwy9H9CUx0KYooCYnNT3Qg4yiRXUbrxpAVCpvOvDhCC5L5V2hz66gTYU
	2u3xhtfP+jW6CefojbgzUO2B1o0oK/XDHTXdROAtu5+vDYQzo5psuxpPdY73nvJG7n5xf3MI86p
	hDJbRojxSIOxNDDOUqKL5mcR1WE1yfNtlQ5xOyZ91sXSrf52It4Dlymm/P1+wsIHMht76VxNISd
	7vrPjqpu6YXDnuSXH7cO/dEWxmi8pgfi/7xjgEi3ZHufGkya+V7ZwtgWCatybvgMvxYRlK7Lhe8
	NTmFw7R14D2NXcFhmqu7zXqiDCL1MYjuQR+dd/kiqAXpgS0Sk5HIIxc41U5Aml80IxMCO/j1Ffi
	YjsFtjxGquLQG8mMN1/8WHvkDNyf8WvyRxmhqntZmABarE8eCq3VpmppNzo6qf1RiGPTXEs03iA
	BEKJf7gi0a5gefdOGaPR1iTtpnPRk8JIKRYDBo4Yh7viJlI=
X-Received: by 2002:a05:7022:281:10b0:1b7:71dc:8d7c with SMTP id a92af1059eb24-1b771dc9446mr5734842c88.1.1797348430361;
        Tue, 15 Dec 2026 07:27:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm4539831c88.2.2026.12.15.07.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 0/2] meta-gnome: Upgrade gnome-online-accounts-gtk and gtksourceview5
Date: Tue, 15 Dec 2026 07:27:06 -0800
Message-ID: <20261215152708.3934567-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134470
Content-Type: text/plain; charset="utf-8"

Two point releases: gnome-online-accounts-gtk 3.50.14 (translations)
and gtksourceview5 5.22.1 (encoding, highlighting, snippet and
completion fixes).

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (2):
  gnome-online-accounts-gtk: Upgrade 3.50.13 -> 3.50.14
  gtksourceview5: Upgrade 5.22.0 -> 5.22.1

 ...unts-gtk_3.50.13.bb => gnome-online-accounts-gtk_3.50.14.bb} | 2 +-
 .../{gtksourceview5_5.22.0.bb => gtksourceview5_5.22.1.bb}      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-gnome/recipes-extended/gnome-online-accounts-gtk/{gnome-online-accounts-gtk_3.50.13.bb => gnome-online-accounts-gtk_3.50.14.bb} (94%)
 rename meta-gnome/recipes-gnome/gtksourceview/{gtksourceview5_5.22.0.bb => gtksourceview5_5.22.1.bb} (89%)

