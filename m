Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8637.1796280692254467355
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 22:51:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xd02xpJB;
 spf=pass (domain: gmail.com, ip: 209.85.210.170, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a594d313a3so8969375b3a.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 22:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280692; x=1796885492; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=28HOfQUV2v6851bthuMn1jQfBVH7voktepNFw8EKspk=;
        b=xd02xpJB5qZGlGW6pQMJqh1/zoMTLPkPyKd1QbHNZ+/43BUPWoehGSk3HLQeEeUNEo
         9tR3ux9NcBTZia04zwLfDocxZqFGmxH4UjNN3+bf0X/B2BDmbnlisftlyRlGXq3yg/6o
         0/AIdlWeNpxoap2SBYzZlVvulx5EYSNO+kpu2mbQrPSOgGeQAhVbQatoZQuntvjiyDR9
         eADkV2ecI9lGwi1iXVnOOHctFm6TC2V5EngiZ0s/mWYJl1W2zHWVlvz+zhyxRWSEALzs
         UlmCkQS6TdL/Qsd4QZSik0v6yOw37itho/Jkk28DZJvQMwyPovUKB1hDAq6+2v+IcStL
         3ceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280692; x=1796885492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=28HOfQUV2v6851bthuMn1jQfBVH7voktepNFw8EKspk=;
        b=k7eGECPc5ES6IN34p9EAIPfnV1J2H9jfcp7ml04/g8zavbkyguOd4dWoQMWLsTNsOw
         v0FHtrEccF3H8nOcw5hCdVBIFmRj1wHxPQzldbSp6HQDKcxVAmFu8VdVPVOk8XtGphrG
         ojd2b6qWMvUadiwI4PespSpItPZ9kTATo+Y+zSSseogsLASeyt781LyOyzi6Uc7EDEce
         LC2qWrVaEQUvYZIk1bqz0ZyIhRyASAjR6lbkmYtdVbSrL2nvEGkl0YTRuLvIepJoze6L
         4nz9uk3/EmlgIkWm2J27ZQwDyNd2afiI4xdxAvvqOX/Ndcivr1NO7NPEAMdbkDduhs8V
         S4gg==
X-Gm-Message-State: APuU4Z/zcSNS3CCQmVKFx2nMGb9bp5E99qk7IacWKa03NpnCEcldQO+b
	39FzhglAoK6WvTMi0n/FAPV9ZLucGQpZ7l99L06OhsiiPZ6x0Hpuz/v/
X-Gm-Gg: AZFdTZfjuKMTPunSiZmS3VpW2LZXsG8fHhItwqsj0YuL940qxntFiWTvc/TQzbVWJNQ
	suGNC78kiE+nY44pgRlfUry5FHtoiBQ+GEpFuUNtPUFMZPB4Mtn+b4MFs3MYE9kupzDoQyP9S8A
	A6Pccop9qh5LhfZ0YDJaOQps+4cVF2XlTzGDJGJgdAvwLo+QY398T0AesE7I5ypiCyW9MWbSzQj
	E+UJo1ph3Dms75yJJED6bEd6Ua48doJuV1KW40XwlroSD6dtRsrIvnFmUgCfcUP85vOCltiGJKJ
	/ZvuV5mdnO5VpZ/52d4cOK96aArjuQfg2mNrrEicVgN3jNaidgsTIrcS8EMrN3xE/yNRqLzDN5h
	gBZBA7YUFmP5aplM2BCtdPKWs8GonwxDNnMWK6XiQdFFA+Q9N1D2i00s2/g9NozCqCVNsYIYzrg
	lWhunyG/oh/267Gi+SPR/M1sJQ8zBx7hUE0P39DFsh6+kIsEROo2INqOvixaYBVNe+yKSLsj8ch
	srQTkFYZDQrjpsT2i+KCjENnKBx0Vry+3gnWCyYKoCr4Ze0F+lxsmQ0lcxo0UUaGSEArmlHZNwr
	Sb51kx69hcG5gCkIC+QICOzrjYnoJm05byMAnkAcc/jIGFIB+bKqQYGFhIZyUlG1FAnEtRfishw
	zyelLHMJ/7Y2hZgoxZZLFUco+cArCit13G+1uTvZrNPEgqxah4w/VhAP9QO2CgQtlcsLlCLIroC
	kcV08FaQO/pgYDSl+yIp661tESlvq60jCq3ACwRdX0iSdzfWxX41MlQCnbId8Oe0mA/ruXTM6h/
	mVjl83YhU1m7vj5ATep7XdN0CIpDhWrib1ShcgU0kujAeewHVuKO7XwWArBNQw1b4kzaCLpiLdS
	rSif0tNygCIF4KyW/tK8EZn45g==
X-Received: by 2002:a05:6a00:2393:b0:890:92c9:9630 with SMTP id d2e1a72fcca58-8c87dddc030mr43705205b3a.60.1796280691554;
        Wed, 02 Dec 2026 22:51:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4d7basm22557383b3a.21.2026.12.02.22.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:51:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: ahmed.chrif@ensi-uma.tn
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-oe][PATCH] classes: add a systemd-confext image class
Date: Wed,  2 Dec 2026 22:51:29 -0800
Message-ID: <20261203065129.3354440-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+HrRZdsfH+6uuUXKTpMDL7hcK6pUG=wC95vnqo4X0zTMQGHMQ@mail.gmail.com>
References: <20261118225022.70660-1-ahmed.chrif@ensi-uma.tn> <CA+HrRZdsfH+6uuUXKTpMDL7hcK6pUG=wC95vnqo4X0zTMQGHMQ@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 06:51:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133853
Content-Type: text/plain; charset="utf-8"

Thanks for the patch, and sorry for the delay. A confext class is
useful, but this one needs some rework.

I built two images with it on qemux86-64 (squashfs), one with
IMAGE_INSTALL = "systemd-conf" and one with "chrony". Each is about
5 MB, and well over half of the files are outside /etc. More
importantly, it ships everything the regular rootfs construction
writes to /etc, and systemd-confext merges all of that over the
host's /etc:

  /etc/machine-id          (empty file, hides the host's machine ID)
  /etc/ld.so.cache         (built for the extension's libraries only)
  /etc/ld.so.conf
  /etc/ssh/ssh_host_*      (same host keys on every device, if the
                            distro pregenerates them)
  /etc/timestamp, /etc/version, /etc/buildinfo
  /etc/systemd/system/sysinit.target.wants/run-postinsts.service

The empty machine-id is the worst of these: once the extension is
merged, systemd sees the machine ID as uninitialized. Copying
sysext-image works for sysext because only /usr and /opt are merged
there; for confext the class has to control what ends up in /etc.

Suggestions for v2:

-  After the rootfs is built, drop everything outside /etc, and fail
   (or at least warn) on files that must not be overlaid: machine-id,
   ld.so.cache/ld.so.conf, ssh host keys, passwd/group/shadow,
   os-release. Skipping the rootfs postprocess commands and the
   ldconfig run that write /etc would avoid most of them.

-  Keep PACKAGE_EXCLUDE += "os-release" from sysext-image.
   systemd-confext refuses an image that contains /usr/lib/os-release,
   and an /etc/os-release in a confext would replace the host's ID
   and VERSION_ID, the very fields it is matched against.

-  Document that a merged confext makes /etc read-only unless
   systemd-confext is run with --mutable=, since the class comment
   mentions systems whose /etc is writable through an overlay.

-  Most of the class duplicates sysext-image. Please move the common
   part (naming, extension-release file, xattr) into a shared class
   and parameterize the hierarchy (/usr/lib vs /etc), so a fix lands
   in both places. EXTENSION_NAME = "${IMAGE_LINK_NAME}.${IMAGE_FSTYPES}"
   is one example: it breaks as soon as IMAGE_FSTYPES has more than
   one entry, in both classes.

-  An oe-selftest that builds a small confext image and checks it
   contains only /etc and the extension-release file would make this
   much easier to accept, and it would catch the issues above.

Thanks,
-Khem
