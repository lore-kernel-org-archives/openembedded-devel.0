Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33079.1798233553492610691
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T8OGTrIY;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so5884656eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233553; x=1798838353; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b38P1s/X7h1/hkIRn7ljp7IlUSTBBZP8eF4izKLElOU=;
        b=T8OGTrIYmxAVaG4KRVbiu28pVHvF8DN2nsGcfC4FHzY/o1ds5qj9j4OQHFPp2Ar+Nb
         FtzdmWhBlSE+sGf9I6t5Nw4e0eH1FpkU1ZFktWfFMdYRWJ1munStRyh1G/2ZgmQ0B+fG
         8AsEvrLknvH2MGF5WE5CjBwjEx6347aNai0+uwEDcJwTw6nHhszI/9wwZM6E5rHLvGkl
         e0ETeqvzh9FV1Sbv76pS1wkhCGs3voCWuqw1+SLpJoy5QPYfhoNn2m5Fki3oAZS7XcAx
         9EKYqX0c4pNORIx2SOZiE4uceX1pjH9M+q97ncVZkxX8GkIKJo9uj4n1AH4rPsT8q9cX
         I7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233553; x=1798838353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b38P1s/X7h1/hkIRn7ljp7IlUSTBBZP8eF4izKLElOU=;
        b=gH6b4fZpEQflw0C38VWxsT8zk7auxpD4Durl3qMPuDDqNB0DGcxGfA0/49uZZS/pq1
         IUno0pcaN1xCTBKvrhW5bj2jPR0aydRNQyY6RGN1hZLWdguFKADKhjNP5au1pRE8wvmo
         i2/u/A9Qle8HR2cGNc7572sYR8PiIdFEIEccJ2l3CK4YqhSWX68yhtNtl/KD1KADhoAB
         FXU2lggXL2eRR3e6x5KhCzyDXfyGI2yLG55zrQtBnNEwRfNVi4At1WeXs0wBwNfmuDUW
         qFiD9mDqetWjrXsW1pguq+MwUnbXJABiybBYX2sSvmPCnvuEgAaRbMk3/Ezc1rwfWM9R
         KA0Q==
X-Gm-Message-State: AB4q+uFVZMu+DgypQIfNLthE9MtniRXSMlZXNZPD9SDUarfma8myx4kJ
	0usLCS1gXhsj36TN+NwGpUtDQSqjV45BGYYtfX71s86+mVbnL8cKiXnwtI1sfQe726s=
X-Gm-Gg: AZFdTZcEjusMSc9ccjA85zUqi2J9T4LqqBUkAHPxHExsvSwraK4tjo9SWM0gb3f9HNK
	w2ENLrh+Z/8C+6b6QBMdJR4+NtgDBpX7Ty2iKeIrR0F86XA3EKWnT5eUNCQdj2t/B7pOcBORncI
	2xWP6s8xNiwWEJ718UQ4zCSdMAE90ySTOi81srM6sGYQS+f0Z9o3ga4gBPBDe+xCkUMyrzY1PwJ
	+rSkr2T4QxA3uX7ufgzjZEbShsltvokm5CaNIKhmBkWJQQO0CMcxYTc+NRw+umzfYa5YDyBBf/+
	HtZVggiWSgFbmWBz/ZFpZTHdqjnwLSRA+A0T3aOCwi3M9GbqvuNqdYcORuh+2CMML2eBoULTzh6
	XTsHExIYgl9yhGTfXjU2jeqeGUGnSW9/AUDdL/BSb8VObkRCjaFuzSNZ2kLZGoZARKZ3Di7oazp
	7lYWDNKmhrWu7WWKIu9rjR4XolR9KzwnnTjuLjZYGveUxTmwElphXlvyJVJI4jVmixF7fVf0JQV
	5sbTdi+uR9D4UQ3gi2yzQjBdSMxGri1MTk6BELmrmijT7ZYDUZCZPtdyb5KE+09O5Sn66WDc4X/
	wsEksdellj5t9V54HXYMGo3BecOYiGKLYrPheLzptgBOpqCq0iMladwVldTpni0NinHPSyaACDX
	K8tmS4n3PIQEk4n84FKERTpy8WyAL4jpZXmUDtSKm7e7w0599Da1rp2tzx+57t/N8ANu5s3tEcm
	rQfO7u+F/rWxKO5I/TrinwujZQsOpu9SOG2Dfi5ccfUsEowAFjWp+PtS7tc4KAS7kiXsCd9eeyq
	Qh2fe+8ttfTGCPz3o1L1VlCmsBE1YTe+qL9nwRhBzog8Ki9hMwK76ZPWqhLSpFrTPOKL0j0TInF
	zgK/b8gdwA5vqLEGSQSvcKDr/w==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr19221693eec.15.1798233552543;
        Fri, 25 Dec 2026 13:19:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 7/9] simpleiot: Upgrade 0.36.9 -> 0.37.0
Date: Fri, 25 Dec 2026 13:19:01 -0800
Message-ID: <20261225211904.3868210-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135043
Content-Type: text/plain; charset="utf-8"

- the server checks every 30 seconds that its store accepts writes and
  reports the result on the instance
- a store running short of space trims old history instead of refusing
  writes
- metrics can track the embedded NATS server
- points can hold up to 1 MB; an instance on an older version cannot read
  a point over 64 KB
- rules play audio with mpv instead of alsa-utils, so that action now
  needs mpv on the target
- sync recovers after a brief network outage, and rewriting a node no
  longer grows its stored edge

Regenerate simpleiot-go-mods.inc and simpleiot-licenses.inc with
do_update_modules for the updated Go dependencies.

License-Update: licenses of the updated Go modules; the new bundled JSON
package of antithesis-sdk-go is BSD-3-Clause

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../simpleiot/simpleiot-go-mods.inc           | 29 ++++++++---------
 .../simpleiot/simpleiot-licenses.inc          | 32 +++++++++----------
 ...impleiot_0.36.9.bb => simpleiot_0.37.0.bb} |  2 +-
 3 files changed, 29 insertions(+), 34 deletions(-)
 rename meta-oe/recipes-extended/simpleiot/{simpleiot_0.36.9.bb => simpleiot_0.37.0.bb} (98%)

diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
index 062dd5e14c..3d32a2a345 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-go-mods.inc
@@ -7,7 +7,7 @@
 SRC_URI += "\
     gomod://github.com/Wifx/gonetworkmanager/v2;version=v2.2.0;sha256sum=18ade00b4f176832df17d82c4877c7ddd415631f2e5622a83fd82efc98e30693 \
     gomod://github.com/adrianmo/go-nmea;version=v1.11.0;sha256sum=fc3a281da709b93cbd05e6a4edf9e28984cd053f6e9359bf350959469138a470 \
-    gomod://github.com/antithesishq/antithesis-sdk-go;version=v0.8.0;sha256sum=dd04b26ea465b9a90c8d4c87c4420091ed582df4ff384aeaa92d12e6be23856d \
+    gomod://github.com/antithesishq/antithesis-sdk-go;version=v0.9.0;sha256sum=1661c329916e7b07ce3161d1a6bfe16d927ac8aae209234b64e131782a0bf2e3 \
     gomod://github.com/apapsch/go-jsonmerge/v2;version=v2.0.0;sha256sum=b5fbdf29dc23b3ce98f5215b125ccd324b7673f0e940bc122080fcf2c77bbaf7 \
     gomod://github.com/beevik/ntp;version=v1.6.0;sha256sum=385cb6c9913b2e7614dc29f66c85de12861071f65f16c05eb858672b497891f5 \
     gomod://github.com/blang/semver/v4;version=v4.0.0;sha256sum=96a2bbe11960f3a3c16db0da822c69ce9ac4b738ee731a0476031bbb71987504 \
@@ -15,10 +15,7 @@ SRC_URI += "\
     gomod://github.com/dim13/cobs;version=v1.0.5;sha256sum=7a7b47629fd498d3f7108c81fd34f3ac50605194ced93c6a8d115c71a7f2f416 \
     gomod://github.com/donovanhide/eventsource;version=v0.0.0-20210830082556-c59027999da0;sha256sum=cf2e0fb54521715528f53d7030b286bb0896b4d6f11ee4478a456efcc25c4269 \
     gomod://github.com/fsnotify/fsnotify;version=v1.10.1;sha256sum=b2c6a334e0d518da2e046066bdd9da34cb26bad6df9f17701802d3de522ab016 \
-    gomod://github.com/fxamacker/cbor/v2;version=v2.9.6;sha256sum=f336ba6592c33671f7c331f3182ed60dbcc5e946c9cc9aef7818344634486652 \
-    gomod://github.com/go-audio/audio;version=v1.0.0;sha256sum=67d0a0608e5938058051a424e0ddddc351f14d053af4cc3b912eb0ef3b03d7a6 \
-    gomod://github.com/go-audio/riff;version=v1.0.0;sha256sum=1fb211d7f24bd1bbadf764ce92debf386fd4d86d17c5d3ab5198eeda0761e2fa \
-    gomod://github.com/go-audio/wav;version=v1.1.0;sha256sum=884d351372627717f4779da1fa58751481db5bfe9a623bdfd9a9e887c13e2e62 \
+    gomod://github.com/fxamacker/cbor/v2;version=v2.10.0;sha256sum=8e096655d4d41d8aa27ba2516539533d246b833b450f9ff48ab1c5d0ed21accb \
     gomod://github.com/goccy/go-yaml;version=v1.19.2;sha256sum=9ea8b466385c1ecf61fa55b68e409ea048b3d7fb1178eba66c1e24a7a30dfffb \
     gomod://github.com/godbus/dbus/v5;version=v5.2.4;sha256sum=2a3a2996c274cbb735aa7f634dbcc0b292c0dff154447896d3a95955d078fb83 \
     gomod://github.com/gofrs/uuid/v5;version=v5.5.1;sha256sum=1f3a1af9f73c5934482bccfeb3bca76779d0ea6668e1f21d7e8771052c6c8ada \
@@ -32,15 +29,15 @@ SRC_URI += "\
     gomod://github.com/kevinburke/rest;version=v0.0.0-20260604005914-d145d8a0294b;sha256sum=a2a8a071b6c823f4ef8798239f17e1d58e535e93e7e184e071a71327aee0f6a7 \
     gomod://github.com/kevinburke/twilio-go;version=v0.0.0-20260522200016-74f727d55757;sha256sum=88755c6b8b7f329e12171e9a33287c5e5dd91089e7037c0fc481bf7c833db279 \
     gomod://github.com/kjx98/crc16;version=v0.0.0-20190915014410-d407ba22e1b5;sha256sum=26290d513e54c37f15290333a12cbc1186ccdbf082b439d54ff7c2f3765b7809 \
-    gomod://github.com/klauspost/compress;version=v1.20.3;sha256sum=1eb710a814c44bf21332a512a19f496fb5c489ca8eb72244bb9c49f80900848f \
-    gomod://github.com/miekg/dns;version=v1.1.73;sha256sum=bbed3c53b503db53002598615bf9bdb59918a6f9d72bd9151e0c52ab19e22a6f \
+    gomod://github.com/klauspost/compress;version=v1.21.0;sha256sum=625f2ab7c16b8d8e4052cc361f9b2fb294f1866b04ff5f91c583e545fba6dcb7 \
+    gomod://github.com/miekg/dns;version=v1.1.74;sha256sum=185cba65412b17aabb691752f57e3df6d1b5d009f13dc5f6fd7704495ce064c3 \
     gomod://github.com/minio/highwayhash;version=v1.0.4;sha256sum=7161afca7e587e4e3b5f76f6b7b9422eb14b2246c13cc1e7d6a7ac374f5f219b \
-    gomod://github.com/nats-io/jwt/v2;version=v2.8.2;sha256sum=5e0760f093da6da081edf1940adba0d8bb03634075c8cbdc83639e6dab7713d0 \
-    gomod://github.com/nats-io/nats-server/v2;version=v2.15.2;sha256sum=cd32ac3e814234d2b99368ad1eef71c3c76334a5595780b5c32166eee49aaba6 \
-    gomod://github.com/nats-io/nats.go;version=v1.55.0;sha256sum=18e655f24519136d879af6017897a33e7d472174b3e4516306627e3e3acbff5d \
-    gomod://github.com/nats-io/nkeys;version=v0.4.16;sha256sum=622f43893c8136fae2ee5a3b4375e5e6812ad564fde63fc80b806c1438428a31 \
+    gomod://github.com/nats-io/jwt/v2;version=v2.9.1;sha256sum=6775483f32186e875b90f82d7b04813c1ddd23c601e6090d6787ecc4cfe39c13 \
+    gomod://github.com/nats-io/nats-server/v2;version=v2.15.3;sha256sum=b99a7f555f721a021b7679b3c4860c1affc9fbd4f5e5af1e9c52d6dc2148226e \
+    gomod://github.com/nats-io/nats.go;version=v1.56.0;sha256sum=5b709b0a0bd62acf04afe8f0a585adb368a6755b4e7ecc05018d5c28a606a59a \
+    gomod://github.com/nats-io/nkeys;version=v0.5.1;sha256sum=dbb4fe39a7e6a09152444263c409c84de30e5226daae6a62272e0842bbce6741 \
     gomod://github.com/nats-io/nuid;version=v1.0.1;sha256sum=809d144fbd16f91651a433e28d2008d339e19dafc450c5995e2ed92f1c17c1f3 \
-    gomod://github.com/oapi-codegen/runtime;version=v1.7.0;sha256sum=cd296c9a4b9d6d8e47de57c3e07b4f192ce5188253f8c29581f380404f99bb4b \
+    gomod://github.com/oapi-codegen/runtime;version=v1.10.0;sha256sum=4937a1d1dca24f12c190d8b5e1e8de80846490bcf27caa2fe06898e74c290015 \
     gomod://github.com/oklog/run;version=v1.2.0;sha256sum=730451ad4b759a648873e99b72abb9e8b3f7e23a4949f808d0238b827594073d \
     gomod://github.com/pkg/errors;version=v0.9.1;sha256sum=d4c36b8bcd0616290a3913215e0f53b931bd6e00670596f2960df1b44af2bd07 \
     gomod://github.com/shirou/gopsutil/v3;version=v3.24.5;sha256sum=95ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
@@ -54,11 +51,11 @@ SRC_URI += "\
     gomod://github.com/x448/float16;version=v0.8.4;sha256sum=73b24a41037ea999ab66851e3798a0973dbb1f214925915b01f0820f7b2f1500 \
     gomod://go.bug.st/serial;version=v1.8.0;sha256sum=378c14e9abfbee0dcf681ce6603a5d21ce10bdb2930a4aedc571aa0e6eb2fb93 \
     gomod://go.einride.tech/can;version=v0.17.0;sha256sum=636fcff5905e020f5ec9f390c9189231fdb2a4956b7a8101158cb1944e4105cb \
-    gomod://golang.org/x/crypto;version=v0.58.0;sha256sum=b0a45594cda20ddb4264d84aeff9b588b8570bf6a2833c51a0b821734a298d95 \
-    gomod://golang.org/x/net;version=v0.62.0;sha256sum=50e869800f4921e910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/crypto;version=v0.61.0;sha256sum=65d1f92aa6115ad9e15e0e636e2ab81ec10e3975a91c648a42b63183cc2c0bc0 \
+    gomod://golang.org/x/net;version=v0.65.0;sha256sum=b3aebf558583782a18b000993e0c0c0322fd011db5170718cc4650a4c4dab36b \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
-    gomod://golang.org/x/sys;version=v0.50.0;sha256sum=b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
-    gomod://golang.org/x/text;version=v0.44.0;sha256sum=e51c60a7d121a493048b1638023983ce183bd5d70df1db495423ce1415663202 \
+    gomod://golang.org/x/sys;version=v0.51.0;sha256sum=10f9cb628114e11cc863455fadc93013e1b666dc99267c37eb9125dabab4b02c \
+    gomod://golang.org/x/text;version=v0.45.0;sha256sum=548fc71c2caac7220b40ec9df5dd11f66f75879f9e27e674804825fb008521a0 \
     gomod://golang.org/x/time;version=v0.16.0;sha256sum=ac27777be8088859ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
     gomod://google.golang.org/protobuf;version=v1.36.12;sha256sum=68f8a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
 "
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
index 0821ffa7b8..92d060a251 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot-licenses.inc
@@ -9,7 +9,8 @@ LICENSE += "AND Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND ISC AND MIT"
 LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/!wifx/gonetworkmanager/v2@v2.2.0/LICENSE;md5=6141b9302c8d2bf2b55e88f6b544aca4;spdx=MIT \
     file://pkg/mod/github.com/adrianmo/go-nmea@v1.11.0/LICENSE;md5=6e0535478493248dd9a4800d34e3c5e4;spdx=MIT \
-    file://pkg/mod/github.com/antithesishq/antithesis-sdk-go@v0.8.0/LICENSE;md5=d4acd312580e85f1c3581f3db0284c3f;spdx=MIT \
+    file://pkg/mod/github.com/antithesishq/antithesis-sdk-go@v0.9.0/LICENSE;md5=d4acd312580e85f1c3581f3db0284c3f;spdx=MIT \
+    file://pkg/mod/github.com/antithesishq/antithesis-sdk-go@v0.9.0/internal/json/LICENSE;md5=4a893a5052c571eb94577bd3c919ca37;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/apapsch/go-jsonmerge/v2@v2.0.0/LICENSE;md5=d28a9354af0254dfae10c119378968c3;spdx=MIT \
     file://pkg/mod/github.com/beevik/ntp@v1.6.0/LICENSE;md5=6eb8be47a6e20b65c54e10079cf78fed;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/blang/semver/v4@v4.0.0/LICENSE;md5=5a3ade42a900439691ebc22013660cae;spdx=MIT \
@@ -17,10 +18,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/dim13/cobs@v1.0.5/LICENSE;md5=03347de97baa07892a6fd07d08c7d69f;spdx=ISC \
     file://pkg/mod/github.com/donovanhide/eventsource@v0.0.0-20210830082556-c59027999da0/LICENCE;md5=b8c58c415ca3eaa2fd30f0e87a1f6d0b;spdx=Apache-2.0 \
     file://pkg/mod/github.com/fsnotify/fsnotify@v1.10.1/LICENSE;md5=8bae8b116e2cfd723492b02d9a212fe2;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/fxamacker/cbor/v2@v2.9.6/LICENSE;md5=827f5a2fa861382d35a3943adf9ebb86;spdx=MIT \
-    file://pkg/mod/github.com/go-audio/audio@v1.0.0/LICENSE;md5=754bb36ff8a144c2b48c0d94a7d4dc93;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-audio/riff@v1.0.0/LICENSE;md5=b56ab64450854def91d77fe6e243bbbf;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/go-audio/wav@v1.1.0/LICENSE;md5=754bb36ff8a144c2b48c0d94a7d4dc93;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/fxamacker/cbor/v2@v2.10.0/LICENSE;md5=827f5a2fa861382d35a3943adf9ebb86;spdx=MIT \
     file://pkg/mod/github.com/goccy/go-yaml@v1.19.2/LICENSE;md5=346470d8ac0a6ffe1eb8635a452cec2b;spdx=MIT \
     file://pkg/mod/github.com/godbus/dbus/v5@v5.2.4/LICENSE;md5=09042bd5c6c96a2b9e45ddf1bc517eed;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/gofrs/uuid/v5@v5.5.1/LICENSE;md5=ae4ba217c6e20c2d8f48f69966b9121b;spdx=MIT \
@@ -34,16 +32,16 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/kevinburke/rest@v0.0.0-20260604005914-d145d8a0294b/LICENSE;md5=227f6afd9446fe7966184746a27f5242;spdx=MIT \
     file://pkg/mod/github.com/kevinburke/twilio-go@v0.0.0-20260522200016-74f727d55757/LICENSE;md5=b791e6d3eb7e39934aeaedd48ce381f8;spdx=MIT \
     file://pkg/mod/github.com/kjx98/crc16@v0.0.0-20190915014410-d407ba22e1b5/LICENSE;md5=591778525c869cdde0ab5a1bf283cd81;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.3/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.3/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/miekg/dns@v1.1.73/COPYRIGHT;md5=2ba6b7bd91e16af46a856eca87db2504;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.21.0/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.21.0/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/miekg/dns@v1.1.74/COPYRIGHT;md5=2ba6b7bd91e16af46a856eca87db2504;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/minio/highwayhash@v1.0.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/nats-io/jwt/v2@v2.8.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/nats-io/nats-server/v2@v2.15.2/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/nats-io/nats.go@v1.55.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/nats-io/nkeys@v0.4.16/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/jwt/v2@v2.9.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/nats-server/v2@v2.15.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/nats.go@v1.56.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/nats-io/nkeys@v0.5.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/nats-io/nuid@v1.0.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/oapi-codegen/runtime@v1.7.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/oapi-codegen/runtime@v1.10.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/oklog/run@v1.2.0/LICENSE;md5=c19dbea2f4885137f8d45fede9891755;spdx=Apache-2.0 \
     file://pkg/mod/github.com/pkg/errors@v0.9.1/LICENSE;md5=6fe682a02df52c6653f33bd0f7126b5a;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=ae6de3dee02712a1e55b280671be53bf;spdx=BSD-3-Clause \
@@ -57,11 +55,11 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/x448/float16@v0.8.4/LICENSE;md5=de8f8e025d57fe7ee0b67f30d571323b;spdx=MIT \
     file://pkg/mod/go.bug.st/serial@v1.8.0/LICENSE;md5=6d76123cc4ba1191dac3099b3828cdd4;spdx=BSD-3-Clause \
     file://pkg/mod/go.einride.tech/can@v0.17.0/LICENSE;md5=4b52f8fd14bd4d6b199350d4963091e5;spdx=MIT \
-    file://pkg/mod/golang.org/x/crypto@v0.58.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.61.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.65.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/sys@v0.51.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/text@v0.45.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=02d4002e9171d41a8fad93aa7faf3956;spdx=BSD-3-Clause \
 "
diff --git a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb b/meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb
similarity index 98%
rename from meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb
rename to meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb
index 960db1be8c..8cd7a24f51 100644
--- a/meta-oe/recipes-extended/simpleiot/simpleiot_0.36.9.bb
+++ b/meta-oe/recipes-extended/simpleiot/simpleiot_0.37.0.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/LICENSE;md5=3b83ef96387f14655fc854dd
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;branch=master;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
 
-SRCREV = "53bdcc5838856213ce950887dd4252a391a07e9e"
+SRCREV = "e4f80e9dccff7aaee85a03b80fead7f9a3685139"
 # v1.0.912 is a stray 2020 tag, not a release
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>(?!1\.0\.912$)\d+(\.\d+)+)$"
 
