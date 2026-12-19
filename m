Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17545.1797696442222724279
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 19 Dec 2026 08:07:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A1101PYn;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso4322280eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 08:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696442; x=1798301242; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTXgDILSB3LAUReBF8RD6woGyhDcHSNak+H/3RWf0Pg=;
        b=A1101PYnQD7AUPI/B5PDkg1PkIJciHYznFGPv2O1Z8yJr4hnUfUYFbBPLfdD4vaKvQ
         kZVnvM3sNFCkl21Gnf1uAy0LgAPxOs0h2bUgOjSaxPgxT//J6QzjU9+vfTV1PMM/NIbF
         POhSYgNLCGM4HK8MA6tO/wD1w67GL+L8SspEu/uzDEM2Fg22Sd9jRb10IsKpFJD5PBJM
         +bg52Rw7b3b2DVQJgHpLFAHhuwoje4/7bFW3eJPZL1Ljspx3ze+/gXFLNsM+Ph0VFzG5
         4wXIOYgGuteKDJ5MWXIPhjwrw+dK7gutAoc3i7dnim2hk7mpLdAfOFo0pj/NKBiNHp7x
         us3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696442; x=1798301242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTXgDILSB3LAUReBF8RD6woGyhDcHSNak+H/3RWf0Pg=;
        b=ZI5ShtGKJtT0laioGqxCJvmw6nQfsrR1ulezVOGnef1bx+7lX9znJIx9MCVMGLPa8N
         vEC7vIRQqMBI8cBY3vq/UR7vr/Uijn6/o+Lcyr9EvWs2CdEN9GB4v07YyX2/WHOfvFSQ
         GAagcN1zL/xjik5fbkqn1EzGEyTbhACu8sxcFIcLjtXB8B6FraqdKlaTHn/qaqpmjhP1
         wxw22GDVz88LhA4BlES7nfSWlxOdo0XpujkQnaD8uzu4aYdlVJNDrnJAQf8GJ4BaLqo3
         RFfnXHUHK7xO8CfbMUi2Nh1SkFNZUGHAK3zRxMxQ9X4s8M/ta/zQ08CTbdIGQdA+R21T
         zvuw==
X-Gm-Message-State: AB4q+uHd4p/F2AFAQx2MZ2ywQ7jCLWk2Cj9gcEPxOhefHifJfjj3VjCj
	baLi7SepR/9xpW7qsjMkOz9swdzD8vUljn36XOvBWvAdClkZXFSNV/jwXB0RnQeBqt4=
X-Gm-Gg: AZFdTZeVTuWUONQxm2IMNR/GN5e/tW3qnrw9o/E/wIFT0xBJcwi51kYW6LUXLhVSqSs
	N0FVSYJScENR6HUw8H5W/6EW17pc1/+/u02ZjhhwnfufEVflc/eV+hsaRtZ5/YkhbRmzVB5uQFE
	bsyznmR8PMcIEqAqWGgl1MwtCwKp6CM0OIHKmqpb7byGGUp1iKupluEyhYlbTh/B7KrgkGqhZGY
	k/pyOUMQkn9ViirUT4o8+Wh1bYcx+DrH7nVNFJPMMOTyTLXKYbsoVJRn5I4pd0vIP+hVXttGOud
	43BUfgIQmFh6x0sjAENYxVYERfx2ODdXTZPMVjcjsBiHVO3nxXSsPqNFAHknwQ9x5bqQEa23BUz
	VwnIegcbVtQ87vKvn1AiFWFuF8TBevW/QaJ2dI7dkJe9fjoDOJAfuqBi/CaeX/AOsbw5jCcGE8N
	kFL3SotFWdI5+Uw840olG3o7vNrUZwWTrA0lMfwMXWVpQS8i2oyPhbsU4GXxJ2eG1z3IgyaSZIe
	DTlQk3ZjsbRyXXw1WkY2JjGofhw7bG0R0sKt/v3OaxniqE+uyY/Ke6xZOrA2sneKcJ5GjP2M8Wv
	L9GBBniExx18ZUcXHIgC46coSypac1ZSPLpMHRFP5/XEi094X/fH/bA0uBahTzsBpdgumO2DR6F
	cBXcC2DFsFKHEuiw9j5hTq/kQZPYjr3ts24kj4ciSzj0sR8MPHveyLmH2Youk2ozdPhScjGQjUH
	myZEalOLzSYTT3+WvmyNnUWzR0TGJpEp/onN0Nh81CLd5Aaf7yOdKI0kT/ZOA6UR12/rXrHU6Oz
	iBB+QzIt2KwQgzz+z7EELvVxPU7enW0i+rX3eBf75xMH2lPLk7mz1i17JG8bxxB+89FJxhhiqPf
	LJ6ri1FcFXB2U6ZePHEBuh/YZA==
X-Received: by 2002:a05:7300:324e:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38a9a345e8dmr3121639eec.6.1797696441541;
        Sat, 19 Dec 2026 08:07:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7212339eec.20.2026.12.19.08.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:07:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-devel@lists.openembedded.org,
	yocto@pengutronix.de
Subject: Re: [PATCH v2 0/5] rsinit updates
Date: Sat, 19 Dec 2026 08:07:19 -0800
Message-ID: <20261219160719.424923-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
References: <20261218-mfe-rsinit-v2-0-0df6905e8b95@pengutronix.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 16:07:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134727
Content-Type: text/plain; charset="utf-8"

Hi Marco,

Thanks, this landed nicely. A few small things for follow-up patches:

In delegated mode rsinit-tiny's do_install reads a path with MACHINE in it, but
the package is still tune-arch. Two machines with the same tune then get
different signatures for it. Setting PACKAGE_ARCH = "${MACHINE_ARCH}" when
delegating should fix that.

RCONFLICTS in rsinit.inc compares against PN. With multilib, PN is lib32-rsinit
and the conflicts get the prefix too, so it ends up conflicting with itself.
Using BPN there avoids that.

The deploy dir check compares DEPLOY_DIR, but what's read is under
DEPLOY_DIR_IMAGE. If someone moves DEPLOY_DIR_IMAGE, the check passes and the
init isn't found. Comparing DEPLOY_DIR_IMAGE would catch it.

Since the ptests build with panic=immediate-abort, the first failing test takes
down the rest of that run. Might be worth a note in rsinit-small, or building
the ptests without it.

We haven't exercised the glibc + musl multiconfig path yet maybe it will be good
to do that set.

Thanks, -Khem
