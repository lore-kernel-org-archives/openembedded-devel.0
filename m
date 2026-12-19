Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10323.1797657082287751111
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mnMGGuXf;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3567996c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657082; x=1798261882; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAihRk5Wc0E8kTSIu2p96X+5dlGlpK4JhmF5zUWAOZ8=;
        b=mnMGGuXfBRcyBJL+XG7Xkk3Sp4D8+93EVG6/gxS0t1das+NQgQAzwHKAfmVS9LZ4Sf
         Ka8pm2FUgJTQ6BA5ycKrmxbXbP8YBrSBD3dIDaa1dYy1F2zODwb68XfQ/cU8xEtZronf
         YN2s4JK8lOeT1LKdBKv3lWGVd9ZxayCP1bVFsg+N+5WyBCQ1DUgSd/wBMunx3qlR0G8y
         No9Gf1JxBI5oNwrHKb31zqE28QhOlSxNtQZnPNHUnYG/e6lGU1nN7iAyLbpHUdPg43Yv
         dOYe7MYHlj9425sfXJ4tcekuI/evbI2bOH6x07lYqwZzxLDKybVV4/agHpSj4gZzyth9
         /c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657082; x=1798261882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hAihRk5Wc0E8kTSIu2p96X+5dlGlpK4JhmF5zUWAOZ8=;
        b=aDJpP3KzhE7Nd1eBlI+MKS8wNa8uDnczVTAckt06n5ObTyErkXtLEGZLxWVRwfX8ok
         4RIkED02PgSsGxcY8Oi4j5MI1rTWfo0NaxHD8HAZUgMPq/9NuDdhhFkpm4jjAa2R8p9k
         wr+y/Z3Az3kgKrUqeSP7uxAyLHbmqESnRE6tdSqo5ieBH1Y/62q8lLwTvjt/4OVxcPOP
         KV0LnzntiDpYFgpFMs7EKE9z0mJu+DAhn/duoKE7Fftrd91q2pKVv/VyPJQLCKRS36SJ
         JjoXlf7SE7ZDgBZlTbbSAdC7gUOK/1FIOGMFs7DUaWCyQhvGOFKg1f49udkge+RdTKGI
         wXBQ==
X-Gm-Message-State: AB4q+uGmd6zSdPeCOOUkklZBjz/5y5RW2axj1/s8xO1yDEbN5oYAcTiL
	bSVg/goi7c/jIugTx8uj/Idy3kjUz8Nsrh5eiEezsYwOfsMSg8pSk/YrQSnOtdxa2Zk=
X-Gm-Gg: AZFdTZdJZruMVgrie58l4c552N5LBWWEon8YLeRj6xmf8wSCcCsPalImRJ+Yh5ennra
	ilk9MQO6DwPUwdsTFomM2qJPrvyVfVTGUEfDbFfH8fnqyjrzgulA/8422dhY+d6LcoPBLktQMoa
	OZwNoNfxg/FfGJt0BEZ/rR732brCXw0Ot7AlKH9V8impKNSOQb0PwmUT2OqP2w8qx4vhI+NDE4Q
	3rbPHdKU/9ilG4v5xcQcwMtzCyR4dzeF8efv70ZvO2VAUYGywgvyGiIRR8VgolOsjG+oo0aEWHM
	iNS1/0lPHMNFp9/lFOov97obK89E/iZKBVknVGsP/TAyOrmQI+GX1Tohkgb9VgyrtAwGGHPp3PD
	GGSCuFnZGhyxVRrcOrFZ+OaOijfH2s/Cg2Aa4evwHqGvjW1ZhLxTqSQRpjGT3gTEW+GMmL0/Dru
	Gu795xUUkyDZQ4H2FrZzaF02DjDmTEY1H73/yTud///ezTU0saMnfGog1p4JHrFK2atZ2gMm/Rs
	ZHXAEe7Qi8GF6ZBAMVDTv5CM753DZ310pnhSM3gDB/gl2XVzLnwtID3V3QRj0sf9cvpmuicd83r
	J6nB07UW24qEZKNP/0pbjQyyJQjiUtp0waOjzG36sddo2I9CuYu1NRho5L/jUbgqWzxXZqk18ET
	B52JiPzNBG0Vu/0rxexrWNinBIWIg/WJMgkKvRddYIqg9CTT9KpqbG80S7E0cQBHR08kDehCtYr
	mQoJDgmIN4NI8b7RVlpljehC3Cnjx2Zpp1vZ/jTkxL3QkgHjvLZrqeWm+X88BqU1hzxfkGrKoTk
	sN1WyE1IwfbTywO2V5Jc40Rxyk9bN/BbPugnDcQcIc8zkPCJ0rDTs3HZf21w12g/ciHG0YVQFp7
	8iFEFxIl50Rinr3Kv7ZSfTSad7ucfUbz1BJaHrFOh9xIGLU=
X-Received: by 2002:a05:7022:3a0e:b0:167:d73a:e994 with SMTP id a92af1059eb24-1c14fc1baa0mr1272364c88.24.1797657081487;
        Fri, 18 Dec 2026 21:11:21 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 1/9] cloudflared: Upgrade 2026.12.0 -> 2026.12.1
Date: Fri, 18 Dec 2026 21:11:10 -0800
Message-ID: <20261219051118.75060-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134645
Content-Type: text/plain; charset="utf-8"

Bootstrap cloudflared through DNS before connecting to the edge,
fetch the root CA for regionalization, bound bootstrap retry delays,
report negotiated edge TLS algorithms and move to Cloudflare's quic-go
fork. golang.org/x/net is bumped for a vulncheck finding.

Regenerate cloudflared-go-mods.inc and cloudflared-licenses.inc with
'bitbake -c update_modules cloudflared': chungthuang/quic-go is replaced
by cloudflare/quic-go, golang.org/x/crypto 0.60.0, golang.org/x/net
0.64.0.

License-Update: Go module versions changed, quic-go fork moved
AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../cloudflared/cloudflared-go-mods.inc                     | 6 +++---
 .../cloudflared/cloudflared-licenses.inc                    | 6 +++---
 .../{cloudflared_2026.12.0.bb => cloudflared_2026.12.1.bb}  | 2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)
 rename meta-networking/recipes-connectivity/cloudflared/{cloudflared_2026.12.0.bb => cloudflared_2026.12.1.bb} (96%)

diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc b/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
index 1faa507e02..bfd04d9212 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared-go-mods.inc
@@ -8,8 +8,8 @@ SRC_URI += "\
     gomod://github.com/BurntSushi/toml;version=v1.2.0;sha256sum=3b06b4bbe1c1e13532894194e9cb53af0068690230029bee5ea9f527dd838415 \
     gomod://github.com/beorn7/perks;version=v1.0.1;sha256sum=25bd9e2d94aca770e6dbc1f53725f84f6af4432f631d35dd2c46f96ef0512f1a \
     gomod://github.com/cespare/xxhash/v2;version=v2.3.0;sha256sum=145a26cdc7c49db566017b807c4989ee7f7ddeb569423e9cb99f995fac3621d3 \
-    gomod://github.com/chungthuang/quic-go;version=v0.45.1-0.20260529212404-a9fddf436fc4;sha256sum=1031354a97305aac5bc55ed36c6032dc18ddea75d0a1a372044603b8092ae30b \
     gomod://github.com/cloudflare/backoff;version=v0.0.0-20240920015135-e46b80a3a7d0;sha256sum=6e4994b9215457e9a8d57403eef703f8c41cf01c7bea291df25a430698fbbe35 \
+    gomod://github.com/cloudflare/quic-go;version=v0.0.0-20261201204347-3d60640f24e2;sha256sum=05e5a95243446b080a1eaaf2051ae2c7da0ad4055ba758a033baf35e276abe17 \
     gomod://github.com/coreos/go-oidc/v3;version=v3.17.0;sha256sum=fba667f687448a228315d6f0cfd00a5fa9ab8ad9b511e38575a699afc0b30aeb \
     gomod://github.com/coreos/go-systemd/v22;version=v22.5.0;sha256sum=4c44e3a6b84de4db393e341537c7124031fa98d5f98860ad31b32b4890f2234c \
     gomod://github.com/cpuguy83/go-md2man/v2;version=v2.0.0;sha256sum=f2fdd06287a80f1bea5552f572d7f2314ec829285a3040b63469e0635f66fb6d \
@@ -56,8 +56,8 @@ SRC_URI += "\
     gomod://go.opentelemetry.io/otel/trace;version=v1.47.0;sha256sum=dfffa6cb848954b5d3413007b6553ad3e508a9fc992a81ab4bd9026c236229be \
     gomod://go.opentelemetry.io/proto/otlp;version=v1.11.0;sha256sum=790b98d472e7095511fa7feddd04e1d85bd844226e03ba482bd4105ef2217e09 \
     gomod://go.uber.org/automaxprocs;version=v1.6.0;sha256sum=964c6f548f7ee6df9fa3a9080d722c7950060bda0cb84ff9e2ae065f078813c4 \
-    gomod://golang.org/x/crypto;version=v0.59.0;sha256sum=b5cff645013a39d6b3348dce3c53eb452de71309f9a6831c5b12b3f8d6caf1d2 \
-    gomod://golang.org/x/net;version=v0.62.0;sha256sum=50e869800f4921e910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/crypto;version=v0.60.0;sha256sum=9e6c799df7d9d95a47ca1773ba0d141ca6068059c9169bc79c18fe0e5b5e27a1 \
+    gomod://golang.org/x/net;version=v0.64.0;sha256sum=d6118fb0b4e314f520d73c7e3eed71f5442cdeeb49e6ef141b8826f95d5080d7 \
     gomod://golang.org/x/oauth2;version=v0.36.0;sha256sum=15bf65ff103e5dafc809d78cd037a1d1e88ccb8451824e851156002a13304504 \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
     gomod://golang.org/x/sys;version=v0.50.0;sha256sum=b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc b/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
index efc2c58576..1d0c346926 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared-licenses.inc
@@ -10,8 +10,8 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/!burnt!sushi/toml@v1.2.0/COPYING;md5=9e24c0e2a784c1d1fcabb279f4f107e0;spdx=MIT \
     file://pkg/mod/github.com/beorn7/perks@v1.0.1/LICENSE;md5=0d0738f37ee8dc0b5f88a32e83c60198;spdx=MIT \
     file://pkg/mod/github.com/cespare/xxhash/v2@v2.3.0/LICENSE.txt;md5=802da049c92a99b4387d3f3d91b00fa9;spdx=MIT \
-    file://pkg/mod/github.com/chungthuang/quic-go@v0.45.1-0.20260529212404-a9fddf436fc4/LICENSE;md5=357080a3c7c0a7c4e23100893c301235;spdx=MIT \
     file://pkg/mod/github.com/cloudflare/backoff@v0.0.0-20240920015135-e46b80a3a7d0/LICENSE;md5=443e31e98597eaad0b36c4775791b195;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/cloudflare/quic-go@v0.0.0-20261201204347-3d60640f24e2/LICENSE;md5=357080a3c7c0a7c4e23100893c301235;spdx=MIT \
     file://pkg/mod/github.com/coreos/go-oidc/v3@v3.17.0/LICENSE;md5=d2794c0df5b907fdace235a619d80314;spdx=Apache-2.0 \
     file://pkg/mod/github.com/coreos/go-systemd/v22@v22.5.0/LICENSE;md5=19cbd64715b51267a47bf3750cc6a8a5;spdx=Apache-2.0 \
     file://pkg/mod/github.com/cpuguy83/go-md2man/v2@v2.0.0/LICENSE.md;md5=80794f9009df723bbc6fe19234c9f517;spdx=MIT \
@@ -60,8 +60,8 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/go.opentelemetry.io/otel@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0+AND+BSD-3-Clause \
     file://pkg/mod/go.opentelemetry.io/proto/otlp@v1.11.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/go.uber.org/automaxprocs@v1.6.0/LICENSE;md5=513f1cf32c6e4e3236a335fa13bb1c89;spdx=MIT \
-    file://pkg/mod/golang.org/x/crypto@v0.59.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.60.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.64.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/oauth2@v0.36.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
diff --git a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb
similarity index 96%
rename from meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb
rename to meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb
index b5efb210f8..b911365168 100644
--- a/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.0.bb
+++ b/meta-networking/recipes-connectivity/cloudflared/cloudflared_2026.12.1.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/cloudflare/cloudflared.git;protocol=https;branch=mas
            file://cloudflared.service \
            file://default \
            "
-SRCREV = "735442ba3f83806cb7e9c350d94b1b3904de1638"
+SRCREV = "95a2e917c062e198555acd6c3f541636cbf0010a"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d{4}\.\d+\.\d+)$"
 
