Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25831.1798440284209454260
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zk9j1VVm;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso6709910c88.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440283; x=1799045083; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LmizVphR8N5e5HNGtz5ICn2YAwVrZ+xay3N7xc+WvBY=;
        b=zk9j1VVm9Z9zafc5rJ9TZVkovcbln4PFy8VTlZxlsU4FUx6le0jYt0uoiovxZqoJnQ
         PCRueqFAB24CmgEMEcOvWBItTJjD7RonNvpR0o0gru40LTqPpbgv1XHzAwgEueJdvPZ2
         wNFez1oSJZMDg51pxypuHax5KAp8jNP3kYQ6J+u8tmG+C7szICAWgxrQAprGasg3Of93
         fjcwu9fT3ticSmPDuQFMjLoZi6Mm24lRV9onhzK+OImROgOMT2zT0Oe+IP17R8y12IqT
         T4sAZ0IOe7CwdShoZnyELTH/+R2AFNVLKnjCkPzZnWcynwSMZ2OV8FGw+mCf7u7vo4iC
         m2Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440283; x=1799045083;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LmizVphR8N5e5HNGtz5ICn2YAwVrZ+xay3N7xc+WvBY=;
        b=KHG64LEroxkCC9J2MP/ZT2hYtjZDhHboRzXqW1T2WcqR1EdmKguj2HvhAxSYiVUAqC
         8FV4bNpd/Q0WbbOpzUupLFmESl+li6knAycWvIlR3PLxWWYSnq+wEM5YGYA3c+t50F/d
         WqP2M9Q1ONC4koHeGhA1sfpxWYrmHXr41/h2lXIsIyYGwW6GrU/Ub63WP8pKIylS0daa
         otsRKZ/EamOFhGVdyBfm55mYNyshrrPUwdZDSU/M3rvnH7KWHe+u2Orb3P6xh6F9Zy1M
         FlRd9S6EHil3oz0TD/9hYeIKAZ768RlBsN1bGPw0LIdxBERb6P4GW79sa7KCjw5vMHhg
         lzvQ==
X-Gm-Message-State: AB4q+uGf8t3F7qY/vv8PUst/l1Uw/q81LckGl/GcRYVsEsK67WzJk9jv
	zhnmaLL+M2uo2KZsy3sZk7p8tHXS4Yphgr/qrf9lW5AOvUIkAFZWw/oN+vJszTt/6gE=
X-Gm-Gg: AZFdTZfhKQHjoIwd9QqP4ujZQZcl6z5xCp6LXdPYb9kixp5HzJ32Y4CeVborN0JAkWR
	LSJw4pvbJ5aPEEQnyeRpIG9gPd6rjuuc+Z80qTp3SKH7OCYWPFGSgORgPXuGiG/E8eX/LXs8nle
	zn0yEoL2uaDJSpX2yQDBBVHlzdkkTiumDvUD/JMC4AQhyULNO5GJiTolFHbZfXy83MBT7Y90NiG
	UuJW9kbUMWIqgzoirQcRDwiIOHqHDBXQpOrk3Nj7ad7pC/lGksnsxuYSnKa6ZtdRFlq1HBDp0dR
	eX372OFhodR8IqDPvDP/IrsYMBReoR8R89FQEgdYdpx8qYn0KzfIhE7m/yFlseuwqlGnyyEfm4E
	V0PuarG/EY19+VLp3Ab/t4fIo1bN01n+/ZIHdOZkV8clPxlDHlB1gv8b8gt+DzkqGDqJ5QJGV/7
	EnefD/R0phCCt/muPjHdNRUU1i3tTpPKYz/a9CALOyMe80Xc/Thh8Cs+rWYG9QOqbzRD4aDse+9
	H5Xb3oMYOuUTZSHMbxY7aD7ulFg/jgqQYGWbzy3o6eXFHuE+EtOP0slPmz+dgKNxDvNNv+ADwYU
	h3tqRzdZJXFQx+X7TMVXU6Q2YaqYU/PGDL69kWKwAP04EuRjM1ZLIOcdstb33o8MCeph7SpOIcP
	O55fWA4PhjQOSL66pjei/4eN50/T8SjUzNnRXD1MNsjgKJuyyxb0P6OkGJgO3sHenFT5s6YtizI
	OeY7jarTCOgKexkkmUMlo0ifH7KBVP8Yy509joTuhdX59qIwJY5hJFJuKB2yoF4Ed9Fwb1C6s64
	TGA2wiVY8UCNMTBwDq6YLEIY0ZxJmhBWBb/xlWL6npesQesE85PDuxhxejf5P1fsDbUL8UbniJ+
	k8oJOq88JgkkIyws3tZIJnA7mQ==
X-Received: by 2002:a05:701a:cc83:20b0:1bb:cd1b:cee with SMTP id a92af1059eb24-1c9b81887edmr17778271c88.16.1798440283339;
        Sun, 27 Dec 2026 22:44:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm80552488c88.1.2026.12.27.22.44.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH] libupnp: Upgrade 22.4.1 -> 22.5.0
Date: Sun, 27 Dec 2026 22:44:40 -0800
Message-ID: <20261228064440.1119981-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:44:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135087
Content-Type: text/plain; charset="utf-8"

Security fixes:
- GHSA-7qwx-x94j-m432: a full send thread pool stopped the events of
  other subscriptions for good
- GHSA-wv22-4rqj-m9xr: M-SEARCH was answered from any address, so a
  device could be used to flood a third party
- GHSA-4rq8-p546-hqx2: variable values were not escaped in GENA events
- GHSA-r59f-p25m-x9jx: an overlong host and port in a URL was cut off

Also tightens the HTTP and XML parsers and adds UpnpInit3(), which can
run without the internal web server.

Behaviour changes: searches are only answered from the local network,
applications must no longer escape values given to UpnpNotify() and
UpnpAcceptSubscription(), and callers of the synchronous
UpnpSendAction() must free RespNode after a SOAP error too.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libupnp/{libupnp_22.4.1.bb => libupnp_22.5.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.4.1.bb => libupnp_22.5.0.bb} (98%)

diff --git a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.5.0.bb
similarity index 98%
rename from meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
rename to meta-multimedia/recipes-connectivity/libupnp/libupnp_22.5.0.bb
index 8876006a67..030869ae8c 100644
--- a/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.4.1.bb
+++ b/meta-multimedia/recipes-connectivity/libupnp/libupnp_22.5.0.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "http://pupnp.sourceforge.net/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=394a0f17b97f33426275571e15920434"
 
-SRCREV = "31e62dc880c77ee0aa481e124d436a28419d9ba7"
+SRCREV = "991f753dd77d3aae750bd8df87dc95586aaf4f54"
 SRC_URI = "git://github.com/pupnp/pupnp.git;protocol=https;branch=main;tag=release-${PV} \
            file://run-ptest \
           "
