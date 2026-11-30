Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28749.1796028475682728763
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JpJ/oqd0;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so7405149b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028475; x=1796633275; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tykRmuHU0KLBDeFotkM0iOVn4Vy5sxwvYcGfGn2HDE0=;
        b=JpJ/oqd0HDa7VIVTgzsws1rGPPlSsLsZtB0DhzeDMHYhO/hhzS7AN1MkkkmIKGdGdB
         idRlmthbSMfQaw+12Baq7pC296jpfaa61Di0jdMEKXABkF2VKcGUQH1iVQ52dy+8Kk/t
         XgyE8n0c87jXaTiClf5QuvKQ/QEa1Yul4TmgZneRVCs1fcdDg572sfvUSozgPlTfJ5t0
         TQVmL3IsfEVjyF19yYW01a0UgIrt4t0dp4ZtEIiERHJ8n4JjZ0tC1NTpwH3QbaL6i0kb
         L/IrLzlcxQbC6oGTOuOwbu2bT0wqDMhoUvPblj25AZTZUOM0rAYZiwBubQMmUzAcA4QR
         cnzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028475; x=1796633275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tykRmuHU0KLBDeFotkM0iOVn4Vy5sxwvYcGfGn2HDE0=;
        b=mmA6zzhXWwveKSCz1I63wQe2COXbaiMkhKt2FKGGp/iQMeJ1qLC7JrOzEiHszJeWIM
         UBUA9gkGXxIGQjXI+m3cWmZVZrklb9sZOgLrYWF7woIVwvbPdNGd4oXYjlDW1cMVI7xf
         LX7wJTs5jeZ6qlU5ql2rzLV5h4VAr5gr8ZE0wZrFbo0VyOCMo75wmvjoVXiBIU46ya2U
         LhdBTmgVB59EHvuurM+eJw+LWt6l314cAJQVZpgso5ECNpzO2KISlVwI3WMqztEAJy7f
         2DFGBdJyc7AoRahScArNzUcNfET0LTzY33qlnduFUXubZFzHVYHaKJU/3hLaovineU+w
         DpCg==
X-Gm-Message-State: APuU4Z8Nm5ioGoksPjLNAE3uHh8T+6RKaw3ZkVTz61yeYpkGdNeFeQ72
	z0k696awwDe3zIrPUFvLxtvhVkf6QkWmxYKhMz3QhojHjmCtr4jvKc4/f5aK1/5v
X-Gm-Gg: AZFdTZdw8oB+WGW1kQideRDGEI+MBFtUFXK0o5CEljWQei8yAYGQAdwnE6rfrpr2otC
	aRoPKNEqKRVSOVS+wkAJMbmMIqWTxNRSaMSa+TRaYAVtZPzjgRyYGcsunfneIb8l5B9/9jS7s0o
	ibyA2t/SjdATOVJpy1v04/yAa+RGZQglkzWcDcctY+PTQYZ81Miu/tI3fEcfZ0WCwImnvRH87Fz
	OCGxVmoLpn5xf1iwBGr+KdJDezTJ+XBoARBHehfTC15/MX/4QEGuCN5ftDKxwWVY03ZE7GM08Ly
	eUe1WIZGLpQibeKvqbzZbq5p+X06wrU+/WNYYYTCdTTWfBWkMbXd1dy7yCwsqoKLX6cZ52+L1UT
	nAm9eWUOMl9VfuCB+XMwLWBdaaW9LflS84w6DqTyQM0IC/TOGYSXxjFDfJjxDs8fenP6tyYiEPk
	19CP/pHQEbaMzPLsSsaTzOD6zL/4kYC/yZYNdLYaifKTkUbwoHsWPSBhLGq6DYoGyDcgLbAeZoL
	z3BO6UVMLBSvhR3u1Kg/orFbGnXaey5neEVZZp8M3W6Hd/RzPXiwwGaNsGqruIn57hyKOY+K312
	vXMpVWJtydCHU5XwvE3GhclBju3g1GHRFtS9c8g3XLRbLSmu5F31ihRFrdXgHPtArWl9GnDH1mv
	z2imjNm+aPQBpmaR2L7RKMvVVdiyF+ERvLj1itVfXF1xuUe8qjQGIL+19kYWfMMJZfzWBLeYxRs
	OAARkO42PySSGZFw4xseWjcvGt9zJ5pA/2rZwYUuBu4T/urK5vrxnctjddWXRHh1KVXGufoWK9A
	w5WhQk3nH/wGBn12By9s7CGTbg+uZhs+b9m8NLNsY8mIjAqi7d0ySTJIz+mEqvUEy5JtU7xE/LX
	jY+e
X-Received: by 2002:a05:6a21:1b81:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-4014bc550f5mr34044172637.32.1796028475060;
        Mon, 30 Nov 2026 00:47:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 68/72] rasdaemon: Do not leave an empty /usr/lib without usrmerge
Date: Mon, 30 Nov 2026 00:46:39 -0800
Message-ID: <20261130084643.1500716-69-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133505
Content-Type: text/plain; charset="utf-8"

Without usrmerge the recipe moves the systemd units from
/usr/lib/systemd/system to /lib/systemd/system, but the now empty
/usr/lib stays behind:

  ERROR: rasdaemon-1.0.1-r0 do_package: QA Issue: rasdaemon: Files/director=
ies were installed but not shipped in any package:
    /usr/lib

Remove it when it is empty. Since 1.0.1 meson installs the units into
${prefix}/lib/systemd/system whatever ${libdir} is, so move them from
there; the ${libdir} path broke multilib (/usr/lib64). Only move them
when meson did not find systemd.pc and the directory exists.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/rasdaemon/rasdaemon_1.0.1.bb           | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/r=
asdaemon_1.0.1.bb b/meta-oe/dynamic-layers/meta-python/recipes-support/rasd=
aemon/rasdaemon_1.0.1.bb
index 332ffc998a..6ccefed792 100644
--- a/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/rasdaemo=
n_1.0.1.bb
+++ b/meta-oe/dynamic-layers/meta-python/recipes-support/rasdaemon/rasdaemo=
n_1.0.1.bb
@@ -49,10 +49,11 @@ PACKAGECONFIG[nvidia-ns-decode] =3D "-Dnvidia-ns-decode=
=3Denabled,-Dnvidia-ns-decode
 PACKAGECONFIG[yitian-ns-decode] =3D "-Dyitian-ns-decode=3Denabled,-Dyitian=
-ns-decode=3Ddisabled"
=20
 do_install:append() {
-	if [ "${libdir}/systemd/system" !=3D "${systemd_system_unitdir}" ]; then
+	if [ -d ${D}${prefix}/lib/systemd/system ] && [ "${prefix}/lib/systemd/sy=
stem" !=3D "${systemd_system_unitdir}" ]; then
 		install -d ${D}${systemd_system_unitdir}
-		mv ${D}${libdir}/systemd/system/* ${D}${systemd_system_unitdir}/
-		rm -rf ${D}${libdir}/systemd
+		mv ${D}${prefix}/lib/systemd/system/* ${D}${systemd_system_unitdir}/
+		rm -rf ${D}${prefix}/lib/systemd
+		rmdir --ignore-fail-on-non-empty ${D}${prefix}/lib
 	fi
 	install -d ${D}${sysconfdir}/init.d
 	install -m 755 ${UNPACKDIR}/init ${D}${sysconfdir}/init.d/rasdaemon
