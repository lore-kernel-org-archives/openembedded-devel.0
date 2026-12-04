Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3744.1796409163782094543
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VoslHqrm;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387504e1934so1355065eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409163; x=1797013963; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeKxhXNb+H1ehCGJ4Yt4VCBE6TsGSEKGgvT5jRGZzLw=;
        b=VoslHqrmCEzQXjnIBLehX2g2mTwZp9RX+Rp3+pbdef5TYlQ97mMPkeAwK6pqi/xHX1
         apw9DZt1kwA7I3iRc8bypJ4LLgkaFQNCRGQZcfSBuahjik12BnUwtF3g4dW8cJUw0rWU
         AWLnSVCsmz7loJtaWyICwUu6/RCgo8YLEQl/St+1T7kxE1wYbjJibsO22aP4yl2r5bUH
         Iz28xZNSANn6BfjhhBC9O9CRQflhVLpMhdXFP0cOkAJNp3xgcW/MALHtt1EjzdBJv2MA
         Nsjf9Ih0nOJ3W6crA6BxHfq3dxtmRGalXl/5GXAN8+CQVi9sxmY/lBQw6O0h/0nghoFI
         tvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409163; x=1797013963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IeKxhXNb+H1ehCGJ4Yt4VCBE6TsGSEKGgvT5jRGZzLw=;
        b=q9M3NeExYkcQubisYgY5lu4BmQ7uQnrBtoTPy93yY87/UQ+k1QQEu6tipebwZJxrH4
         nY9nKCkq6qxxxAjXiL7vV7hRKFSHQtiHo93D8Ca2zABfaCiJh67g13gecwPY/q9J4WpJ
         WsE5VBqGIhFBnGje20X/cQUj43ikivHUyr875dzm56XMyLvqmoTCmMchCvnyMQcRtWBC
         hjZ90Iz9ywLW/u/EmVfYEAllD1cCCH0OX4qpsHZ4K/ysyJwB5FGut6GppiPjY0UAWaKm
         zUaq3bAoOHY8ZxmM6kOAUitbR62r/8hV3ijv/WHUJFG/tBuagNvlh7R9k602+4yXZIA/
         qBpw==
X-Gm-Message-State: AB4q+uGN6S98OyrMum4hiJI1ZNojfqUhenr2NvnsS3l/wam4fQlLtnH7
	v61h9JRuhAHgEnt3BGwfAfSFL1PWHEIScAU6+WjdjadGhL4InbrcofvpZsEwBhcl
X-Gm-Gg: AZFdTZcRdlGqShdtnCkElgBs2y3GZlrdjo/Z5szVTj9Ce5bnimbcZ8zriWEZvS0GEZ6
	KudZXm+D16DCdH1zzha8KUqCxDpviMQbJadfHCDRq+X8i0MefyDl6CShHI2IfCT38dlrnaJsHei
	svH3DTv1y2j+rlDIQRrGoIWrq6yDBAS8xWd/aC42aGlnuROs734SF18E7JiHuhzeyjmEM0aSdil
	MLOz20ILtAVHQH8ZrqONPAph5paAMN0ZrQFMCN2/+LcmwA7R8CSnZ4CZ9aDNs51QXuUuvfrAhvh
	KI7xfv8d9GpWBFjd0Hw7sb72O57fs1I6/Y5I7Sl59Jx3/oUSMA5IpaJXnkcmesd1xtTlmz+uRPC
	Jw4gdisnNEl/6LAghAYnNK6PtV/PHUj7iBLdmAvnzGKT9G5IpKP5hFBwyiJo0nsS2MRJl3qQv3D
	XrMykc1AoNe6VSvNqrbiigFMSvL5yDeJQj/3GKozHX4439a3AMoPHu4U0l3GKixeztP5hmuYO03
	ih4sLpQyQmp3hC4RQipFPRF6zX6ryCIGODncOm2MnnsTBgbOfrp4Xi8p+PLJ6TgsP3fPbs9TG6N
	jOk7s7McyqKqeb1vUCxFOHtztHExNvctLCpzex1PlHx+PuerWED6XzFLtOklZVMeV7+lKjTgboU
	eP9NfM3EFsCIim5W2rfLKJnS7IWGj4MpqRoKxhVGoa2V9i0aqBap0FMR9wJn7wW+1sZsdd5cFxM
	MxIvpDkNRqq8RGT4slSi29xkUDNFrJ0RplXM4Yrn8FGMh5ggN3Yj/T6upM8kKCWafVOt2Yz2zas
	2XAgGRX47wVxzVSNVYt087DFaGUuMFESO0wdbWWi54q6t31ASVlTrAZVlUGkQIAWAhZHH+rAQVb
	n9hE
X-Received: by 2002:a05:7301:da82:b0:387:2c32:61eb with SMTP id 5a478bee46e88-38752188447mr2581189eec.26.1796409163031;
        Fri, 04 Dec 2026 10:32:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9535553eec.1.2026.12.04.10.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 3/5] ipcalc: Upgrade 1.2.0 -> 1.2.1
Date: Fri,  4 Dec 2026 10:32:35 -0800
Message-ID: <20261204183238.546150-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
References: <20261204183238.546150-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134063
Content-Type: text/plain; charset="utf-8"

Geographic information now comes from the DB-IP Lite databases
instead of GeoLite2; the paths can be set with the new meson options
maxminddb_location_country/_city/_asn (empty by default). Help text
and man page clarified.

Fetch by tag (tag=${PV}) so the SRCREV is checked against the release.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ipcalc/{ipcalc_1.2.0.bb => ipcalc_1.2.1.bb}               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-support/ipcalc/{ipcalc_1.2.0.bb => ipcalc_1.2.1.bb} (81%)

diff --git a/meta-networking/recipes-support/ipcalc/ipcalc_1.2.0.bb b/meta-networking/recipes-support/ipcalc/ipcalc_1.2.1.bb
similarity index 81%
rename from meta-networking/recipes-support/ipcalc/ipcalc_1.2.0.bb
rename to meta-networking/recipes-support/ipcalc/ipcalc_1.2.1.bb
index 9b459b21a0..943e46da9f 100644
--- a/meta-networking/recipes-support/ipcalc/ipcalc_1.2.0.bb
+++ b/meta-networking/recipes-support/ipcalc/ipcalc_1.2.1.bb
@@ -6,8 +6,8 @@ SECTION = "net"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
-SRC_URI = "git://gitlab.com/ipcalc/ipcalc.git;protocol=https;branch=master"
-SRCREV = "e364dbbcfaf604b039649e941a7603615e674d91"
+SRC_URI = "git://gitlab.com/ipcalc/ipcalc.git;protocol=https;branch=master;tag=${PV}"
+SRCREV = "6a9207ba7bb0563c6fca93dff163a6d1ceb7c392"
 
 
 inherit meson
