Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17752.1797503737685262864
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OaW4Eom4;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2dca7d39so870488eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503737; x=1798108537; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxEPTWraCH0DTgCVKHEveEH9CJzNeS0W1rCFH4WYbv8=;
        b=OaW4Eom4PYyuwTD2pVNga+Gxs7k+Nw5cH0r9Yxn5M3wf0iExuaZ5xt8rGFBVpDrFdD
         SCcl5K9Zv5GakQp0Roz0fwaxFaB18Knx/1GchCX9Hi5JuUvR6H2BDOMwvjm31gYdNtDM
         2W+it2w1FYqc0VJRg5Ud3TSLoKp344QMTuxJF3CgsB2TTNXW18iSjB0vedCFgth9Kxu6
         4E4lAegJ1o1zylnSTjDdJUcT7cXGS5vLXDllDk9LWe81hH69mtPxOZ/+jFNePPyAqJC0
         Kt0IpLfYdojhQriGqOxJx+/kM+aw3PawvZqYGVQZWheEM5d33eYKf/mDG4YiGNyYfxXF
         LPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503737; x=1798108537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxEPTWraCH0DTgCVKHEveEH9CJzNeS0W1rCFH4WYbv8=;
        b=Lw38xjqdDVZUn3eWMBXKwTRIL4I3A2CE6hNplM1uFaVlSIGIogOVcpcMQdn0BtyGwt
         Q6tFICv0f7wfPSUhQ09C789amo/auTlB8Y8H4GEEvNv2MdIcxtjuGtjj4wLsErjpDYmW
         lgQhADVFuZZnpXtFDDBbryQ8w6n8a5mD1Cbm+t8B8uuaWGrBRrkJ6y4HPEJH1+uRLxgE
         SQwXOK/Q0Up2Unh12s/jS6s2Dwwp63LJEJY+ahWPXNiuMpEtyPxE5xHQIhkfvnTtS0Ou
         6gec9Irb3gRJuo02zTMgzBROZtyqBvASuUDQ5KpmD9Dbplf0JLjGFMzp96GjaP4lsMLn
         AxUA==
X-Gm-Message-State: AB4q+uFiXiCm7NeJFlpmWykLsaqlvt43XUHAN5XH1CmBZ9bbFdKWS5zJ
	vsaaA2Xv1SRqXI0I4GPqBr8ceBayz4n2qEym24/7Oqx0dL9kvFJggMgrcgOYpDumneQ=
X-Gm-Gg: AZFdTZfk8qAGCGn7yHJvkYSsGiMU3ldXP8J/zvgIREEJhPl7kH27A9MsfgT2VIDqC3b
	9NzTBKBzLxPszjvD5/3v43PJGmT7tX1SHybhiWk5x60ypxd9YeEsKvw6MUPi3VLUUBsQfjPgcmw
	n5GjpDm7R91nFFKB8vQElutFUbFHugA5CTNYr6tqm9XSZTYaTNyDyFysxpSCAtBkRQq9m3E5EZN
	N0HNDKN3qn8J/2gWPiOAaVTfCO1fEUZWCJDDcEZ0QHKQe/OVpmbStEG63jngPpL2dRcWDsIE7d5
	PEmckoC13ZWbjslgEv0wu9m3rj10AMN+vmulZ/X+6SwQGPQmZd0Wk0z8VQH0C4w4FMRNaTgaFUm
	dfqxjv9M7x0gNdZSaHmlbyUWVnpReOfaI2FAOXcpN/sayFn5Y2eIZsRdajWQ3CTBDmWdTvL3Od2
	wt9n/wLb+ow2rgFcn3//GXPU7qqxpFXsqq8l2zor8uHa3PJ38sAZ+9gaRBLeme9CADzPDZrgfOn
	z7Cq2h6US9vXE8mJl/7AHzT03fotJ+C+Zo5AWYtimiwADBVBbsDI44P+2YImj2T9HFunlI0VC9u
	uaFhL8EZK19FMcHj8RlAa2WowdYEHX4Ww+P31tVGhMJaxO0qX/67Sj1NIcaYeauyYQq8Os+O4C8
	Xvju/F0LdtaJ0+8+ZuFIzCaYLZnOIJOKuvwlKpthi5+6dVMXn23bb1Y29Ysv2aYziI5Grai9qGP
	gbZh/G9PC+0vS60du5j9Q0s4vjB57Jqvt9gaY50+0QxHyrF5sqK5jL7082XclomUrySsbiikYR3
	6TarUjs0NhdGrgWv8Wxpl+gt1QFfc7Evqt2fY+D6rUS1/sg32mdUbi4rMlIIVJm1Mf6acQTWTqd
	PoALEj5jsiDJ6xY+Y70KzkWqpA==
X-Received: by 2002:a05:7300:a59a:b0:386:9f89:aa80 with SMTP id 5a478bee46e88-38a71e5063cmr1731653eec.0.1797503736932;
        Thu, 17 Dec 2026 02:35:36 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm19533700eec.26.2026.12.17.02.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 3/5] tailscale: Upgrade 1.106.5 -> 1.106.6
Date: Thu, 17 Dec 2026 02:35:28 -0800
Message-ID: <20261217103530.603318-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
References: <20261217103530.603318-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134540
Content-Type: text/plain; charset="utf-8"

Fixes magicsock reporting an error on IPv4-only networks, and updates
github.com/creack/pty to v1.1.25-0.20260601142114-9246436fffe8; the
module and license lists are regenerated with update_modules.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-connectivity/tailscale/tailscale-go-mods.inc        | 2 +-
 .../recipes-connectivity/tailscale/tailscale-licenses.inc       | 2 +-
 .../tailscale/{tailscale_1.106.5.bb => tailscale_1.106.6.bb}    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.5.bb => tailscale_1.106.6.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc b/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc
index f310ae69b9..b3f900648a 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale-go-mods.inc
@@ -29,7 +29,7 @@ SRC_URI += "\
     gomod://github.com/coder/websocket;version=v1.8.15;sha256sum=4f1d890bc5131f335737bbb6241e3958758c8774b3e6d1c905f713f604af6209 \
     gomod://github.com/coreos/go-iptables;version=v0.8.0;sha256sum=48d679f4287e901385f1707d83e8e766089feee5ec36d0810b23d3b7ddeec4d1 \
     gomod://github.com/creachadair/msync;version=v0.10.1;sha256sum=c76cc2c7d9a4b3e1c4add97584291961e438d8ae4d238cb09ffd59fd6664f16f \
-    gomod://github.com/creack/pty;version=v1.1.24;sha256sum=754e25253e76a5583b80d57d3add3afe68fc4d9f2a490968a9d1eda8c8fd8815 \
+    gomod://github.com/creack/pty;version=v1.1.25-0.20260601142114-9246436fffe8;sha256sum=7e0c6772ba6d48cf5ba971807dbf1795de8c92bc0d03bd2612b527331d83fccc \
     gomod://github.com/digitalocean/go-smbios;version=v0.0.0-20180907143718-390a4f403a8e;sha256sum=2bc498a09aa55b3417bebacce448b2d2ab757981e59b6b016d08cf97e4a7bdde \
     gomod://github.com/diskfs/go-diskfs;version=v1.9.4;sha256sum=4f8acbe8da9b3fb057bcaff97ea2e2906a4c5e588d5c112420be6ced0b106934 \
     gomod://github.com/djherbis/times;version=v1.6.0;sha256sum=21d69060967bc03ea3c39ff8c0b1a95511e96eccd3749a2daef1a02af1bc0a85 \
diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc b/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc
index 5c26052ae4..f22ea8c3b7 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale-licenses.inc
@@ -33,7 +33,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/coder/websocket@v1.8.15/LICENSE.txt;md5=6be4dff96499e563e8b776f92bf18876;spdx=ISC \
     file://pkg/mod/github.com/coreos/go-iptables@v0.8.0/LICENSE;md5=19cbd64715b51267a47bf3750cc6a8a5;spdx=Apache-2.0 \
     file://pkg/mod/github.com/creachadair/msync@v0.10.1/LICENSE;md5=b8be277519c5ee121454d43de171668a;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/creack/pty@v1.1.24/LICENSE;md5=93958070863d769117fa33b129020050;spdx=MIT \
+    file://pkg/mod/github.com/creack/pty@v1.1.25-0.20260601142114-9246436fffe8/LICENSE;md5=93958070863d769117fa33b129020050;spdx=MIT \
     file://pkg/mod/github.com/digitalocean/go-smbios@v0.0.0-20180907143718-390a4f403a8e/LICENSE.md;md5=c1653934903ab2785c09c2bdd7344526;spdx=Apache-2.0 \
     file://pkg/mod/github.com/diskfs/go-diskfs@v1.9.4/LICENSE;md5=a346cc99f8bdb4f2cb18021ef39dedba;spdx=MIT \
     file://pkg/mod/github.com/djherbis/times@v1.6.0/LICENSE;md5=3cafd141825e7a44b1c6a047b2320012;spdx=MIT \
diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb
index 693289592a..2d4c0fc1fd 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.6.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/tailscale/tailscale.git;protocol=https;branch=releas
            file://default \
            file://tailscaled.init \
            "
-SRCREV = "9427c4b5d01e9f0374794cfa58dd3afd987f617a"
+SRCREV = "bd219a1824803eebe7d61aa7454d94c684f2d22d"
 # Stable releases have an even minor version, odd minors are unstable (-pre)
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT = "${@d.getVar('SRCREV')[:8]}"
