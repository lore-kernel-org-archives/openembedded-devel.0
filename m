Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.499.1796519044017751296
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:04:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ee6uTHZ9;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso5081856c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519043; x=1797123843; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frbrwSEP2WMVfIY+MsjMFQB30JizR/fAmuINBA59w6Q=;
        b=ee6uTHZ96IYIvZerlL2YFXj7YlmArY38hrfv18ZkU/0z9ROiSeuvNbwk4OT775B/EP
         TYsqxwY5kqb4PYK7jO2vrxWNVK4c/Xse7Y4tmbo1LqTaUcJGMf1fO6Mc1nzJFdJTfPNq
         gjx1UV4vzEjUVaJaNMzzK01aGQSPwHVMCFLZFb2SdhT4of3R9koEWtt/0LCMkeGhSUR8
         /xIu4dNxGEJ+XXfWX+cExw5zHHDBrnUy2dvWZBBCigpZyyPNsGn1id2KXz/zIFHn3Tqs
         HmbUA+6+AHRjsbiZgwV7C2vAk6DOceFTOHtcfKnyEi91aiF1msNfv7tk5YsatUXni7bv
         IdbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519043; x=1797123843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=frbrwSEP2WMVfIY+MsjMFQB30JizR/fAmuINBA59w6Q=;
        b=eK/JfpoRb+BYZKKByTz4PdXHHr1fow5NwnYY4Ohgy5QkL+MHHVYe4/RDW8ec56NyCc
         fCa0c3zDv/jsB1ec3hjzeu/N3CmXRCLs/OP2NBtI3haoNB7KWcWmurhmixBemCfX41o6
         WoX2LH+ruFNx39ULdAFGsz7vkY14h+dkQX9/jzCRuVb/L9YBOvVCjhYmOkR07DTd0nGK
         K6AU+o4GlPLp3iKRQPFHQNZgoAMgrqOj6cpqJR2ZS3HdNbmSkwIzRpcJKFmn+3bcfTCX
         Ras3H0joHXZr6EUefUHWeyU5f7tqoi89L1Z8ZxYvfyuQI6Qf+J+fmC3JO57VHSQn9+rw
         d+ag==
X-Gm-Message-State: APuU4Z+ngqVtPfn3A7LN3V3Gc8LOr8FYBzU+/Oy0i6O847pOEqnbJBUg
	lEcLy9drXUONdDkjZZY0PryUp8TATdkQlLldYaYpsnAbSmYVAi41rndfnr3vOD+2ia0YCA==
X-Gm-Gg: AZFdTZcmqDxD5HUQgn+D2nGtvN0cF/p4qWQK57MP+f7Bms4rQ46UJpJcLEFjOy2odJt
	Ed0XDVywLp76Gx35jOb1B6E6eU9uMunyTetQ1vhSqDTpw+ytoTW9XkET4jvEyKpCe2WjKKYIIiq
	2enihD8z6zSf/+7pP/8uq0h9iv14kE16910RKxyj9pKopBYVzSO7xo9oI53Y+nTaPOogUwyogVW
	8oLc0XmDzNFZxrRO3ferdknVvYAop4eBVFylYlzgeVnzn8/6uZZ5v8Q47HUTOC6CK+Qhn2z0+br
	7XAlzHuJgWggaFq4+uNgC4oIS6gABtpvcZat/3TYojpCa9HDj6bhwASsFDLLMjno/YGFTWljKq2
	WagJrufuvV2IqGR00Nzfe9DW7kG2fKdIeKODSzCPStbrCNhN4gfmUWuJqG7jpjx4VxgApHnlXGc
	I6FhythW/9jkAYhKpwnsti51uOe+r+BxeKKYxRHtqekrfwB+BllKyYi5UchObvPO6Rw+D7ZPca8
	yeGnGuJOisagoE1ep4im8u3TUVjgUNJEgvxUL1eWc6xG+0itMXc8FeeTcPkSXEsDtUgP8xn/O8R
	q+dVk6urjR6E0ogBbgvNhzNbWmg+yWGYMkpfcm/hiknXb82c2hMBoGwTQEISFLtUIFlrGo3CjCn
	UZUijnpmCGusS5vTsVvcDTJRk7Oj5tC6xYcFdQzM5ZEivCU9TVdQuh3jfkz8rS9k9shMWf244m7
	zKRjwZoIYnIZLR7UPOnbWCnYy59CK+vjv5jDwn8FzRrebOXHP+ZAxUhBeO1cCj3+d4FxcVutacZ
	2nBE2JhWk/DLO37FTJfPljvcbkRNHWTAd57Fmk4WUrhLpS96N5fArTP87llWmXeULn678I/BVml
	NUWS
X-Received: by 2002:a05:701b:2715:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5d71129b3mr6383706c88.36.1796519042965;
        Sat, 05 Dec 2026 17:04:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm20716454c88.13.2026.12.05.17.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:04:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/4] minio-client: Upgrade 2026-11-12 -> 2026-12-06
Date: Sat,  5 Dec 2026 17:03:56 -0800
Message-ID: <20261206010356.1254269-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
References: <20261206010356.1254269-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134131
Content-Type: text/plain; charset="utf-8"

PGSTY mc RELEASE.2026-12-06T00-00-00Z:
- mirror: preserve empty directories, and keep empty buckets and
  existing backups during reconciliation
- ls: new --sort size option, listing the largest objects first
- rb: use a non-recursive bucket deletion without --force
- support perf: keep partial results, honor transfer deadlines
- Redact credentials and custom Location headers in traces and errors
- Go module refresh; juju/ratelimit is no longer a dependency

Regenerate the go-mods and licenses includes with
bitbake -c update_modules.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../minio/minio-client-go-mods.inc            | 46 ++++++++--------
 .../minio/minio-client-licenses.inc           | 54 +++++++++----------
 ...26-11-12.bb => minio-client_2026-12-06.bb} |  2 +-
 3 files changed, 49 insertions(+), 53 deletions(-)
 rename meta-oe/recipes-extended/minio/{minio-client_2026-11-12.bb => minio-client_2026-12-06.bb} (97%)

diff --git a/meta-oe/recipes-extended/minio/minio-client-go-mods.inc b/meta-oe/recipes-extended/minio/minio-client-go-mods.inc
index 29379620e5..d17fdea4a5 100644
--- a/meta-oe/recipes-extended/minio/minio-client-go-mods.inc
+++ b/meta-oe/recipes-extended/minio/minio-client-go-mods.inc
@@ -14,7 +14,7 @@ SRC_URI += "\
     gomod://github.com/charmbracelet/bubbletea;version=v1.3.10;sha256sum=8afc524c11d18878b0ac3426fd3318fdf05ad576e65883c597996296c1b27117 \
     gomod://github.com/charmbracelet/colorprofile;version=v0.4.3;sha256sum=656472ff48f01a098418a31667f3253cf34e04d4e1cb6c1a0a80f76ad370b689 \
     gomod://github.com/charmbracelet/lipgloss;version=v1.1.0;sha256sum=22512fd8c211302255bb6f57d8018eed9b8d8f6dd51310512901240bde9b061a \
-    gomod://github.com/charmbracelet/x/ansi;version=v0.11.9;sha256sum=9815535699efc21636755cc84dbc92250182246e876e4ea83e87464d871cbf82 \
+    gomod://github.com/charmbracelet/x/ansi;version=v0.11.10;sha256sum=2abd6eca05456475e5b9ae68c28a829cfa00ae16918e0efadba01220a0801df8 \
     gomod://github.com/charmbracelet/x/cellbuf;version=v0.0.15;sha256sum=2c5c421edef869c7f4b7b3fa29530a66897134764d95a750eed59ed5886d84f7 \
     gomod://github.com/charmbracelet/x/term;version=v0.2.2;sha256sum=0452a430f7e6882393f81ba19a70a63709960acb9743e1199a7b04d908e6b506 \
     gomod://github.com/cheggaaa/pb;version=v1.0.30;sha256sum=3ac3eac5f33fb478edbeeffb6072eb85c37d15908e2332c99a153a2d5d8450ba \
@@ -22,7 +22,7 @@ SRC_URI += "\
     gomod://github.com/clipperhouse/uax29/v2;version=v2.7.0;sha256sum=67b1278f1ffb4e4d783a390e48fe7396864650138e785d4b4bfca5914333f761 \
     gomod://github.com/coreos/go-semver;version=v0.3.1;sha256sum=e72820542b5913afe0a52e956e0b3834e9fbb080641fed183117f862fab74e8a \
     gomod://github.com/coreos/go-systemd/v22;version=v22.6.0;sha256sum=7759d251cb9c2f020d8b7b5fa075653cb11cad4861e3e194bf3484267bbabc2f \
-    gomod://github.com/dustin/go-humanize;version=v1.1.0;sha256sum=b87af6613bff30e9b4f7e7b8e740eabcd921dee3bf0bda563af2278e1be9aaed \
+    gomod://github.com/dustin/go-humanize;version=v1.1.1-0.20261013030903-212246793da0;sha256sum=bd25d0853bfb4e0e489cdec34cf1a4f5c835e0d707b871b08be4a98cc8a42602 \
     gomod://github.com/fatih/color;version=v1.19.0;sha256sum=694b4265dc678e2a65b196371d5a6ec4eed3739f12a16021dcd2f0c1355d0ec6 \
     gomod://github.com/fatih/structs;version=v1.1.0;sha256sum=a361ecc95ad12000c66ee143d26b2aa0a4e5de3b045fd5d18a52564622a59148 \
     gomod://github.com/golang/protobuf;version=v1.5.4;sha256sum=9a2f43d3eac8ceda506ebbeb4f229254b87235ce90346692a0e233614182190b \
@@ -30,13 +30,12 @@ SRC_URI += "\
     gomod://github.com/google/shlex;version=v0.0.0-20191202100458-e7afc7fbc510;sha256sum=1bf70bdb4c889b47b1976370832da79060c36cad282f278f279603200623775c \
     gomod://github.com/google/uuid;version=v1.6.0;sha256sum=d0f02f377217f42702e259684e06441edbf5140dddcc34ba9bea56038b38a6ed \
     gomod://github.com/grafana/regexp;version=v0.0.0-20250905093917-f7b3be9d1853;sha256sum=79e15003a12157d71a1e851a680586b6a42bb8117005972c61673222df4b15cc \
-    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=v2.33.0;sha256sum=37dcc2ca4d3be63b766803ac1c077d4acf7ea6591ec7997070f9df4481066a1d \
+    gomod://github.com/grpc-ecosystem/grpc-gateway/v2;version=v2.34.0;sha256sum=8c466c5ca5120d5df3ecd8e3c44ef22262b6fd8cea624689685beb885bdba80b \
     gomod://github.com/hashicorp/errwrap;version=v1.1.0;sha256sum=209ae99bc039443e28e4d6bb66517d1756d9468b7578d31f1b63a28103d8e18c \
     gomod://github.com/hashicorp/go-multierror;version=v1.1.1;sha256sum=972cd841ee51fdeac69c5a301e57f8ea27aebf15fddd7f621d5c240f28c3000c \
     gomod://github.com/inconshreveable/mousetrap;version=v1.1.0;sha256sum=526674de624d7db108cfe7653ef110ccdfd97bc85026254224815567928ed243 \
-    gomod://github.com/jedib0t/go-pretty/v6;version=v6.8.3;sha256sum=f6dfe2ff3f738dd91ba406aaffebdeb81a1b85edb240aec33f64306551373358 \
-    gomod://github.com/juju/ratelimit;version=v1.0.2;sha256sum=881dd22b8ec7dadbbb1e9d08ed7eb2c1f1ce8b6b4c48f739bb65f4c7d2ec12ed \
-    gomod://github.com/klauspost/compress;version=v1.20.4;sha256sum=680860caaacbb74f2010f32e4eb81f14cdc597e8a4633c7316946ab7cca5895a \
+    gomod://github.com/jedib0t/go-pretty/v6;version=v6.9.3;sha256sum=db1f0b5ff40efc9e903ba4c17d9fa865b2ec85110ec82f1126e2b7f8a277eaf9 \
+    gomod://github.com/klauspost/compress;version=v1.20.6-0.20261126150947-fd36c55f3dcc;sha256sum=4df0647b80cb14c8457ef2a07238ee2067066b62fd8e2ca458a06dd73b26b2df \
     gomod://github.com/klauspost/cpuid/v2;version=v2.4.2;sha256sum=4cd77a9cc99022734e2efdaaab8c1b6459c55490d75b954dc4d2560f50b178a3 \
     gomod://github.com/klauspost/crc32;version=v1.3.0;sha256sum=95e490929338e405a34537bc66dcb286d196055c4cb34cb526fbe5aef8d7a847 \
     gomod://github.com/lestrrat-go/blackmagic;version=v1.0.4;sha256sum=4775ca8eab443a882cc1772c25716810a889d478746c6a405f559750de42dce6 \
@@ -54,10 +53,10 @@ SRC_URI += "\
     gomod://github.com/minio/cli;version=v1.24.2;sha256sum=f5387f89db17177f9373702fed1a34c3665f63bf0fed9f279119c04f178d49ff \
     gomod://github.com/minio/colorjson;version=v1.0.8;sha256sum=a6bf204ad95817dcb32157a7dbfb455350e5091f0050ae873530a27bc5e1a9f1 \
     gomod://github.com/minio/crc64nvme;version=v1.1.1;sha256sum=276041e361bdd81dc28d03e3de9f7c80f784c616f0a7fa94fa34855fe2d0aa88 \
-    gomod://github.com/minio/filepath;version=v1.0.0;sha256sum=0ebcf3fd5327893e82cb3904b43bd2cc0cff8c8ccbde12aef3e5f7c99d45afad \
+    gomod://github.com/minio/filepath;version=v1.0.1-0.20261013083817-ecb35e3eaabe;sha256sum=0a70c50ff696d29a8c42b5e9bdc457e95abe01f58563823cc3455daed9b56ddf \
     gomod://github.com/minio/madmin-go/v3;version=v3.0.110;sha256sum=6407ccbc984889cc282eec90b75025cebd80e25c3335e0fc174669f21a213758 \
     gomod://github.com/minio/md5-simd;version=v1.1.2;sha256sum=f829d35a6e6897db415af8888c4b074d1a253aee0e8fb7054b4d95477a81c3d6 \
-    gomod://github.com/minio/minio-go/v7;version=v7.4.2-0.20261025165926-320af050c445;sha256sum=6d89ca3c9c691def7ba446fccb71d88f44b81d25b0131bd9269abe86cb05498f \
+    gomod://github.com/minio/minio-go/v7;version=v7.4.2-0.20261201125331-e5ff8843d678;sha256sum=7e75c5a9951cc84d2e2f0fbc79382d399dc5d1c83d275f837d8628bfb6319b2a \
     gomod://github.com/minio/pkg/v3;version=v3.11.0;sha256sum=03b540f9155d2b9acdab545b27bff292940a74b07fc8473bb1839bb6e0bbaed7 \
     gomod://github.com/mitchellh/go-homedir;version=v1.1.0;sha256sum=fffec361fc7e776bb71433560c285ee2982d2c140b8f5bfba0db6033c0ade184 \
     gomod://github.com/muesli/ansi;version=v0.0.0-20230316100256-276c6243b2f6;sha256sum=59c0d420908d51df3c701510337fbe42bfb4d48fcc5f490b5eb2f36fc25f91b9 \
@@ -66,49 +65,48 @@ SRC_URI += "\
     gomod://github.com/muesli/termenv;version=v0.16.0;sha256sum=ba02d3ebd9c1d87e2c2133b1f2bb61a7001b3765196e8016029ce9fe54c5c0fc \
     gomod://github.com/munnerz/goautoneg;version=v0.0.0-20191010083416-a7dc8b61c822;sha256sum=3d7ce17916779890be02ea6b3dd6345c3c30c1df502ad9d8b5b9b310e636afd9 \
     gomod://github.com/olekukonko/tablewriter;version=v0.0.5;sha256sum=ba678c0fddd0645293afc2ac50a5943730d755e31059f588f4b4a8c581b65dad \
-    gomod://github.com/pgsty/silo-pkg/v3;version=v3.16.1;sha256sum=b646b3dd7d38cd48643f8d38e7cbd203779bbf5990a7f018cdf43e269514f4ba \
+    gomod://github.com/pandatix/go-abnf;version=v0.5.5;sha256sum=66f3e5a08438d897f3ffe1caec5b57888dc51736370473ddd896dfe809ccf192 \
+    gomod://github.com/pgsty/silo-pkg/v3;version=v3.17.0;sha256sum=a5682de4197b2d3c69cd3a973d9ed03f44a2539895d4853a749178590df29d88 \
     gomod://github.com/philhofer/fwd;version=v1.2.1;sha256sum=9ec2258d5158e79d534c60e4460bb3201eaeaf64ad7f5cce9dc4bea17b877bb4 \
     gomod://github.com/pkg/xattr;version=v0.4.12;sha256sum=3657614c6f28f6298164935f48af2515835ae04190ed9f6954b5cdf89b1aee21 \
     gomod://github.com/posener/complete;version=v1.2.3;sha256sum=88b48005b995dc6592fa6fda08130488c83f63bcaa4ccb0fb8e926fee63112ec \
     gomod://github.com/prometheus/client_golang;version=v1.25.0;sha256sum=677986b15218e6e5f740fd0801a6024726e71bf909ca1a504417eae281df4519 \
     gomod://github.com/prometheus/client_model;version=v0.6.3;sha256sum=92f5d9a39b75bdc3f6733563934438148a3c3661420a8f742fea8cbf40d39abe \
-    gomod://github.com/prometheus/common;version=v0.72.1;sha256sum=4bc895838ac3416153ab67a1459400ca32dfaf8d19220c1bda6133481bcecefd \
+    gomod://github.com/prometheus/common;version=v0.74.0;sha256sum=54dca5cb458714e856dbfae947ff5b01d56704d53cfa93e17ff4cc699edd55f1 \
     gomod://github.com/prometheus/procfs;version=v0.23.0;sha256sum=324b25b3ba7f7c759c4099029912054fa52e3a922d832b18888ed425454d11d0 \
     gomod://github.com/prometheus/prom2json;version=v1.5.0;sha256sum=249c1fb7535c6970214e80ee082432e17b1434f01b79d0d3043cad92f51517ba \
-    gomod://github.com/prometheus/prometheus;version=v0.315.1;sha256sum=432865bfdd90afce03cea80536b315166e0f6f1463b38322bfa9b8c07ea70161 \
+    gomod://github.com/prometheus/prometheus;version=v0.316.0;sha256sum=16e803646507150e15b974b362620a2197193ab72dd91e48d93fedc2f1a3fc9a \
     gomod://github.com/rivo/uniseg;version=v0.4.7;sha256sum=b995e4aa0cc1e5779cc61138ac925cb8c1e963e40c80e4b93ee8553812ebb792 \
     gomod://github.com/rjeczalik/notify;version=v0.9.3;sha256sum=1e4deb1a7723ed8cff074f6d10299f35f07caf6a90f99ed34f33d0a9cfb1b07a \
     gomod://github.com/rs/xid;version=v1.6.0;sha256sum=395b1caa8a7e835e4721291e629dac4f6608db3918d6fe1eb2ed5e7561b62eb2 \
     gomod://github.com/safchain/ethtool;version=v0.7.0;sha256sum=7a285eefd304a1b429db0c40e3a33308811e2e0a640b747703537ab94b34b0da \
     gomod://github.com/secure-io/sio-go;version=v0.3.1;sha256sum=2a0a9a8b14859d50f534eeb0499b11e7665767e1f7f64f4d10bd615366f3722a \
     gomod://github.com/shirou/gopsutil/v3;version=v3.24.5;sha256sum=95ae6f59bf23d3400d96bdd3b8c84117effbd59cfab6ab37bd667d4b0ed79518 \
-    gomod://github.com/tidwall/gjson;version=v1.20.1;sha256sum=fd55a3a17fbb68a19d33be52d95efb4f2f2d93a185da4e4341c8416cfc51ca7d \
-    gomod://github.com/tidwall/match;version=v1.2.0;sha256sum=f35502f3dd450fa84ddc7b028310f7fecc86c8112f2397fe7ff7941c5afbcbc1 \
-    gomod://github.com/tidwall/pretty;version=v1.2.2;sha256sum=07b70a5fc342be8cb14a5287f961bb00225354509bee373cd6b2b0cd7697927e \
     gomod://github.com/tinylib/msgp;version=v1.6.5;sha256sum=e6f3afbd505feb10730f985afe2d3012372cffea6c33720e264efa7589b0b416 \
     gomod://github.com/tklauser/go-sysconf;version=v0.4.0;sha256sum=61e89253bc4d7091170601be12633dc02e94a3bc30470b081a2449944fa18784 \
     gomod://github.com/tklauser/numcpus;version=v0.12.0;sha256sum=56c22a112976df3a4d8db776b41288658070650ae6382ec86d0a32fc07af0276 \
     gomod://github.com/valyala/fastjson;version=v1.6.10;sha256sum=9b4ec65a79a668f4948baf45f53d127f6c36cd37f78c1f5cfee672bd377afce7 \
     gomod://github.com/vbauerster/cupwriter;version=v0.0.5;sha256sum=cea8b9b175ff633cb79efe909439e3145c8fd1ed635d06eab97df39939592175 \
     gomod://github.com/vbauerster/mpb/v8;version=v8.16.3;sha256sum=2ecd3a8f7298c8cd913ee0f23faa17dcf375c173fe2a15a4aac65a3838a53bb2 \
-    gomod://github.com/xo/terminfo;version=v1.2.1;sha256sum=1c38b091018802bd7a9de9086f42d02816932b8fd77e9849994c199554cbb488 \
+    gomod://github.com/xo/terminfo;version=v1.3.1;sha256sum=6b2d619ee049f5856ad9378237d228c4e7eef3772f01354c07419d299a6d7c83 \
     gomod://github.com/zeebo/xxh3;version=v1.1.0;sha256sum=0cd36657902317f81f3d31b217ebaca6f98dfb665f1af611d1db0904a689bcd1 \
-    gomod://go.etcd.io/etcd/api/v3;version=v3.7.3;sha256sum=4d98288903017ca4e12a3faf3040bc544ea09e43b7b12987391d2b74d4f4089a \
-    gomod://go.etcd.io/etcd/client/pkg/v3;version=v3.7.3;sha256sum=d1aeffeaa1bacdc6ddd76b83fcad1da3fa55868232eff032f29db6b6ff9c6433 \
-    gomod://go.etcd.io/etcd/client/v3;version=v3.7.3;sha256sum=3200e4babc13b7bd6fa7e014dd66ede5664108d6d5f0cf9638842e216ac4438c \
+    gomod://go.etcd.io/etcd/api/v3;version=v3.7.4;sha256sum=38d6c60162ca0251abc129f46ada168d1697506ab4b6cef107b065026bd0c55d \
+    gomod://go.etcd.io/etcd/client/pkg/v3;version=v3.7.4;sha256sum=a2d8fb8468e52d16d6fa6f527b36f5aeb95748373b4b976ce2f438cc24126799 \
+    gomod://go.etcd.io/etcd/client/v3;version=v3.7.4;sha256sum=4e273814b624f5e9ac3c872eca20c8e1afba78ddc9f54dda8acf5bd5973e27e1 \
     gomod://go.uber.org/multierr;version=v1.11.0;sha256sum=2249b5d2fdce61f6ee661a679d8552599af084a761cbbc871da77641bddce0c3 \
     gomod://go.uber.org/zap;version=v1.28.0;sha256sum=49d6287497537480c2e9330e3dee9c38ac793fbf9fd2257dbc4fa5697818919c \
+    gomod://go.yaml.in/yaml/v2;version=v2.4.5;sha256sum=8256b49ab7288808bffa9da47ca7508ec4b0fa63b349433d6bcb471e7193e660 \
     gomod://go.yaml.in/yaml/v3;version=v3.0.6;sha256sum=5ec6b154ced05b5fe8b15aef1287d647a70c9a53f43aa14e42d2bb5aee6cffac \
-    gomod://golang.org/x/crypto;version=v0.58.1-0.20261009181718-2f1f834330b2;sha256sum=62a5986cbd861e8f9e2e50ac18b95d5adefdc650178eb0cd5c59dd5c9c41b462 \
-    gomod://golang.org/x/net;version=v0.62.0;sha256sum=50e869800f4921e910eb6550369f937c7187d130a7f7f78a26ef9b589a7071a6 \
+    gomod://golang.org/x/crypto;version=v0.59.0;sha256sum=b5cff645013a39d6b3348dce3c53eb452de71309f9a6831c5b12b3f8d6caf1d2 \
+    gomod://golang.org/x/net;version=v0.63.0;sha256sum=e155ed7fbcd5c8b799daca68c0a7bdf31eb793bda052eda207d1faf25863fffc \
     gomod://golang.org/x/sync;version=v0.25.0;sha256sum=c27da17d7e217dec0c2f8c715e5ce2b92815fa76fc08da13c41a73dd6a67dfe0 \
     gomod://golang.org/x/sys;version=v0.50.0;sha256sum=b115e8a144a7c9d1df3ffb8af20b283e162844b5b624a97ee342955cca69b9e6 \
     gomod://golang.org/x/term;version=v0.48.0;sha256sum=3f6dfe1b6031005d556ad54027c191636299aa4496fd631d1b1dcd23ada8bec7 \
     gomod://golang.org/x/text;version=v0.44.0;sha256sum=e51c60a7d121a493048b1638023983ce183bd5d70df1db495423ce1415663202 \
-    gomod://google.golang.org/genproto/googleapis/api;version=v0.0.0-20261026165753-2ffab32bce7e;sha256sum=6d872eef1873405e3684d392ba85bda1a928f30626989860d902643ab3224033 \
-    gomod://google.golang.org/genproto/googleapis/rpc;version=v0.0.0-20261019180522-ce908d29299b;sha256sum=ebb3873bd63f34cf4d2af26f50bb671546c8ea2aff6ced0f4661c2d7e50c2719 \
+    gomod://golang.org/x/time;version=v0.16.0;sha256sum=ac27777be8088859ba3b1bea3648064dc95ff8bac3023b1b059d1ab126dc729e \
+    gomod://google.golang.org/genproto/googleapis/api;version=v0.0.0-20261110000943-09e21b237f2c;sha256sum=868b49e2f25132b60add001565a286e6502dd0bf9445f238ec04848b556a37a6 \
+    gomod://google.golang.org/genproto/googleapis/rpc;version=v0.0.0-20261104224025-d1e00e9f33ab;sha256sum=70aaa00c9968e6d210472e60676ae855569bcea28d494d80ad244176eb7d034b \
     gomod://google.golang.org/grpc;version=v1.85.0;sha256sum=bd1ce651075f55e5bad492f9e1ee7cc013f1b96770981556d2a9cb5ee2c31e1e \
     gomod://google.golang.org/protobuf;version=v1.36.12;sha256sum=68f8a3174aff42950fd9bd02c11b45c6986eb8060508d124d1c3dd6bf86b9be6 \
-    gomod://gopkg.in/ini.v1;version=v1.67.3;sha256sum=20ab7e3150a9d0a098b5f642cc2a1ba1886da48ae0ec4080240bf33f7a7086c2 \
-    gomod://gopkg.in/yaml.v2;version=v2.4.0;sha256sum=ede49e27c4cca6cdd2ec719aed8ea4d363710cceb3d411e7a786fbdec0d391fd \
+    gomod://gopkg.in/ini.v1;version=v1.68.0;sha256sum=8b22660a246b3154b204b1fa8e5a548bea558f972359478a66f9a2c0c4e92a4e \
 "
diff --git a/meta-oe/recipes-extended/minio/minio-client-licenses.inc b/meta-oe/recipes-extended/minio/minio-client-licenses.inc
index 3c416d4b44..faf7942a69 100644
--- a/meta-oe/recipes-extended/minio/minio-client-licenses.inc
+++ b/meta-oe/recipes-extended/minio/minio-client-licenses.inc
@@ -4,7 +4,7 @@
 # Do not modify it by hand, as the contents will be replaced when
 # running the update-modules task.
 
-LICENSE += "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND LGPL-3.0-only WITH LGPL-3.0-linking-exception AND MIT AND MPL-2.0 AND Unlicense"
+LICENSE += "AND AGPL-3.0-or-later AND Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND MIT AND MPL-2.0 AND Unlicense"
 
 LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/!vivid!cortex/ewma@v1.2.0/LICENSE;md5=02f9c958f7269e29e5a7bcb918fce9d5;spdx=MIT \
@@ -16,7 +16,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/charmbracelet/bubbletea@v1.3.10/LICENSE;md5=24297d6ab33df1cd44f034382c99a685;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/colorprofile@v0.4.3/LICENSE;md5=83ead22f5bc37c4924edf7005d04f8ec;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/lipgloss@v1.1.0/LICENSE;md5=d9906fe5084aa289bb7c18d752aacdbe;spdx=MIT \
-    file://pkg/mod/github.com/charmbracelet/x/ansi@v0.11.9/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
+    file://pkg/mod/github.com/charmbracelet/x/ansi@v0.11.10/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/x/cellbuf@v0.0.15/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/charmbracelet/x/term@v0.2.2/LICENSE;md5=8de487b5d6882617671fc40361af8ce4;spdx=MIT \
     file://pkg/mod/github.com/cheggaaa/pb@v1.0.30/LICENSE;md5=e5924c49a49bca5da11266e5cada5dd7;spdx=BSD-3-Clause \
@@ -24,7 +24,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/clipperhouse/uax29/v2@v2.7.0/LICENSE;md5=39b00daa69674119df37aadf8ab34aeb;spdx=MIT \
     file://pkg/mod/github.com/coreos/go-semver@v0.3.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/coreos/go-systemd/v22@v22.6.0/LICENSE;md5=19cbd64715b51267a47bf3750cc6a8a5;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/dustin/go-humanize@v1.1.0/LICENSE;md5=8c6127b79304a5e0a5756d03c7a58766;spdx=MIT \
+    file://pkg/mod/github.com/dustin/go-humanize@v1.1.1-0.20261013030903-212246793da0/LICENSE;md5=8c6127b79304a5e0a5756d03c7a58766;spdx=MIT \
     file://pkg/mod/github.com/fatih/color@v1.19.0/LICENSE.md;md5=316e6d590bdcde7993fb175662c0dd5a;spdx=MIT \
     file://pkg/mod/github.com/fatih/structs@v1.1.0/LICENSE;md5=9ee102d4ddee082e91c1fce103a8cfdd;spdx=MIT \
     file://pkg/mod/github.com/golang/protobuf@v1.5.4/LICENSE;md5=939cce1ec101726fa754e698ac871622;spdx=BSD-3-Clause \
@@ -32,17 +32,16 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/google/shlex@v0.0.0-20191202100458-e7afc7fbc510/COPYING;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/google/uuid@v1.6.0/LICENSE;md5=88073b6dd8ec00fe09da59e0b6dfded1;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/grafana/regexp@v0.0.0-20250905093917-f7b3be9d1853/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.33.0/LICENSE;md5=c510a2a01572b82d27f28fd4d02ca318;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/grpc-ecosystem/grpc-gateway/v2@v2.34.0/LICENSE;md5=c510a2a01572b82d27f28fd4d02ca318;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/hashicorp/errwrap@v1.1.0/LICENSE;md5=b278a92d2c1509760384428817710378;spdx=MPL-2.0 \
     file://pkg/mod/github.com/hashicorp/go-multierror@v1.1.1/LICENSE;md5=d44fdeb607e2d2614db9464dbedd4094;spdx=MPL-2.0 \
     file://pkg/mod/github.com/inconshreveable/mousetrap@v1.1.0/LICENSE;md5=7ea8c6c3cf90c1ca8494325e32c35579;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.8.3/LICENSE;md5=dfa583903393a7d3fef6168e278a58ba;spdx=MIT \
-    file://pkg/mod/github.com/juju/ratelimit@v1.0.2/LICENSE;md5=2d1c30374313ae40df7772dc92ef9fd5;spdx=LGPL-3.0-only+WITH+LGPL-3.0-linking-exception \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/gzhttp/LICENSE;md5=69b0fc8968f6bb69f0abba8730fddff9;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/internal/snapref/LICENSE;md5=b8b79c7d4cda128290b98c6a21f9aac6;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/klauspost/compress@v1.20.4/zstd/internal/xxhash/LICENSE.txt;md5=802da049c92a99b4387d3f3d91b00fa9;spdx=MIT \
+    file://pkg/mod/github.com/jedib0t/go-pretty/v6@v6.9.3/LICENSE;md5=dfa583903393a7d3fef6168e278a58ba;spdx=MIT \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/gzhttp/LICENSE;md5=69b0fc8968f6bb69f0abba8730fddff9;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/internal/snapref/LICENSE;md5=b8b79c7d4cda128290b98c6a21f9aac6;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/s2/LICENSE;md5=2460814a2b25a7277556c2d89de915d1;spdx=BSD-3-Clause \
+    file://pkg/mod/github.com/klauspost/compress@v1.20.6-0.20261126150947-fd36c55f3dcc/zstd/internal/xxhash/LICENSE.txt;md5=802da049c92a99b4387d3f3d91b00fa9;spdx=MIT \
     file://pkg/mod/github.com/klauspost/cpuid/v2@v2.4.2/LICENSE;md5=00d6f962401947482d082858f7ba2ff3;spdx=MIT \
     file://pkg/mod/github.com/klauspost/crc32@v1.3.0/LICENSE;md5=591778525c869cdde0ab5a1bf283cd81;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/lestrrat-go/blackmagic@v1.0.4/LICENSE;md5=8144a188cc06dee37074f74ffc17c90e;spdx=MIT \
@@ -61,7 +60,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/minio/crc64nvme@v1.1.1/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/minio/madmin-go/v3@v3.0.110/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/minio/md5-simd@v1.1.2/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261025165926-320af050c445/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/minio/minio-go/v7@v7.4.2-0.20261201125331-e5ff8843d678/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/minio/pkg/v3@v3.11.0/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/mitchellh/go-homedir@v1.1.0/LICENSE;md5=3f7765c3d4f58e1f84c4313cecf0f5bd;spdx=MIT \
     file://pkg/mod/github.com/muesli/ansi@v0.0.0-20230316100256-276c6243b2f6/LICENSE;md5=12785123c9c3b5bfe3b39c9a2d17d41e;spdx=MIT \
@@ -70,50 +69,49 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/muesli/termenv@v0.16.0/LICENSE;md5=16f73cc575bd3ae2372e63dcfb76aeba;spdx=MIT \
     file://pkg/mod/github.com/munnerz/goautoneg@v0.0.0-20191010083416-a7dc8b61c822/LICENSE;md5=0c241922fc69330e2e5590de114f3bf5;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/olekukonko/tablewriter@v0.0.5/LICENSE.md;md5=0b3be5790ce7a5a6c959f60a5ce4c138;spdx=MIT \
-    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.16.1/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
+    file://pkg/mod/github.com/pandatix/go-abnf@v0.5.5/LICENSE;md5=d3af9189e0a449a8402ddf72567f0748;spdx=MIT \
+    file://pkg/mod/github.com/pgsty/silo-pkg/v3@v3.17.0/LICENSE;md5=eb1e647870add0502f8f010b19de32af;spdx=AGPL-3.0-or-later \
     file://pkg/mod/github.com/philhofer/fwd@v1.2.1/LICENSE.md;md5=cfd452e4c91aa5191e3af8f3e4b67a9a;spdx=MIT \
     file://pkg/mod/github.com/pkg/xattr@v0.4.12/LICENSE;md5=4efd8bdbab9cff00dcd75f2c3ee4e190;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/posener/complete@v1.2.3/LICENSE.txt;md5=6778be8533804ed9e25f746e2f0ba0ee;spdx=MIT \
     file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/internal/github.com/golang/gddo/LICENSE;md5=4c728948788b1a02f33ae4e906546eef;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/prometheus/client_model@v0.6.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/prometheus/common@v0.72.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/prometheus/common@v0.74.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/procfs@v0.23.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/prom2json@v1.5.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/prometheus/prometheus@v0.315.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/prometheus/prometheus@v0.316.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/rivo/uniseg@v0.4.7/LICENSE.txt;md5=4393c339bf180cf6e188b6ea32d8b93c;spdx=MIT \
     file://pkg/mod/github.com/rjeczalik/notify@v0.9.3/LICENSE;md5=5a41e5a7b5e217cf89a431827cb5b6cb;spdx=MIT \
     file://pkg/mod/github.com/rs/xid@v1.6.0/LICENSE;md5=785017b3cd2e2cd7d8fdd30f36d67a93;spdx=MIT \
     file://pkg/mod/github.com/safchain/ethtool@v0.7.0/LICENSE;md5=8e1a430c9c6b9fa0c191191e83efa169;spdx=Apache-2.0 \
     file://pkg/mod/github.com/secure-io/sio-go@v0.3.1/LICENSE;md5=aa38a249bb75078740e89ad4b4a8de3c;spdx=MIT \
     file://pkg/mod/github.com/shirou/gopsutil/v3@v3.24.5/LICENSE;md5=ae6de3dee02712a1e55b280671be53bf;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/tidwall/gjson@v1.20.1/LICENSE;md5=f1ccda76a282fada49760e27335f1c28;spdx=MIT \
-    file://pkg/mod/github.com/tidwall/match@v1.2.0/LICENSE;md5=f1ccda76a282fada49760e27335f1c28;spdx=MIT \
-    file://pkg/mod/github.com/tidwall/pretty@v1.2.2/LICENSE;md5=898bc94f87439245e8cf1c5797098e90;spdx=MIT \
     file://pkg/mod/github.com/tinylib/msgp@v1.6.5/LICENSE;md5=37acb030ba070680be4a9fcb57f2735a;spdx=MIT \
     file://pkg/mod/github.com/tklauser/go-sysconf@v0.4.0/LICENSE;md5=d4eb2084b3083d2c275ec52ef4ba9ac1;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/tklauser/numcpus@v0.12.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/valyala/fastjson@v1.6.10/LICENSE;md5=7780bf961575e8d21fbfb56f09632be7;spdx=MIT \
     file://pkg/mod/github.com/vbauerster/cupwriter@v0.0.5/UNLICENSE;md5=7246f848faa4e9c9fc0ea91122d6e680;spdx=Unlicense \
     file://pkg/mod/github.com/vbauerster/mpb/v8@v8.16.3/UNLICENSE;md5=7246f848faa4e9c9fc0ea91122d6e680;spdx=Unlicense \
-    file://pkg/mod/github.com/xo/terminfo@v1.2.1/LICENSE;md5=61f81b062030209a0f311e1266386524;spdx=MIT \
+    file://pkg/mod/github.com/xo/terminfo@v1.3.1/LICENSE;md5=61f81b062030209a0f311e1266386524;spdx=MIT \
     file://pkg/mod/github.com/zeebo/xxh3@v1.1.0/LICENSE;md5=aaba05447288333a478938c7e45c0cb2;spdx=BSD-2-Clause \
-    file://pkg/mod/go.etcd.io/etcd/api/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
-    file://pkg/mod/go.etcd.io/etcd/client/pkg/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
-    file://pkg/mod/go.etcd.io/etcd/client/v3@v3.7.3/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/api/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/pkg/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
+    file://pkg/mod/go.etcd.io/etcd/client/v3@v3.7.4/LICENSE;md5=3738c96878fa39c8a0413a84fab1a4ad;spdx=Apache-2.0 \
     file://pkg/mod/go.uber.org/multierr@v1.11.0/LICENSE.txt;md5=721ac51ede11efb667ff53a866be23c4;spdx=MIT \
     file://pkg/mod/go.uber.org/zap@v1.28.0/LICENSE;md5=a48e22dd4170c1eb095a423a50302852;spdx=MIT \
+    file://pkg/mod/go.yaml.in/yaml/v2@v2.4.5/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/go.yaml.in/yaml/v3@v3.0.6/LICENSE;md5=3c91c17266710e16afdbb2b6d15c761c;spdx=Apache-2.0 \
-    file://pkg/mod/golang.org/x/crypto@v0.58.1-0.20261009181718-2f1f834330b2/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/golang.org/x/net@v0.62.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/crypto@v0.59.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/golang.org/x/net@v0.63.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sync@v0.25.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/sys@v0.50.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/term@v0.48.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
     file://pkg/mod/golang.org/x/text@v0.44.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
-    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-20261026165753-2ffab32bce7e/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
-    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-20261019180522-ce908d29299b/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/golang.org/x/time@v0.16.0/LICENSE;md5=7998cb338f82d15c0eff93b7004d272a;spdx=BSD-3-Clause \
+    file://pkg/mod/google.golang.org/genproto/googleapis/api@v0.0.0-20261110000943-09e21b237f2c/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/google.golang.org/genproto/googleapis/rpc@v0.0.0-20261104224025-d1e00e9f33ab/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/google.golang.org/grpc@v1.85.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/google.golang.org/protobuf@v1.36.12/LICENSE;md5=02d4002e9171d41a8fad93aa7faf3956;spdx=BSD-3-Clause \
-    file://pkg/mod/gopkg.in/ini.v1@v1.67.3/LICENSE;md5=4e2a8d8f9935d6a766a5879a77ddc24d;spdx=Apache-2.0 \
-    file://pkg/mod/gopkg.in/yaml.v2@v2.4.0/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
+    file://pkg/mod/gopkg.in/ini.v1@v1.68.0/LICENSE;md5=4e2a8d8f9935d6a766a5879a77ddc24d;spdx=Apache-2.0 \
 "
diff --git a/meta-oe/recipes-extended/minio/minio-client_2026-11-12.bb b/meta-oe/recipes-extended/minio/minio-client_2026-12-06.bb
similarity index 97%
rename from meta-oe/recipes-extended/minio/minio-client_2026-11-12.bb
rename to meta-oe/recipes-extended/minio/minio-client_2026-12-06.bb
index 7d4c7ca4d5..d4c19da23d 100644
--- a/meta-oe/recipes-extended/minio/minio-client_2026-11-12.bb
+++ b/meta-oe/recipes-extended/minio/minio-client_2026-12-06.bb
@@ -11,7 +11,7 @@ require ${BPN}-licenses.inc
 
 RELEASE_TAG = "RELEASE.${PV}T00-00-00Z"
 SRC_URI = "git://github.com/pgsty/mc.git;protocol=https;branch=main;destsuffix=${GO_SRCURI_DESTSUFFIX};tag=${RELEASE_TAG}"
-SRCREV = "a37a9f054fba828a0bbbceb4e9ff247ccf09c28d"
+SRCREV = "81296ef3fe79c95bd906641429ed2fdb1278a020"
 require ${BPN}-go-mods.inc
 
 UPSTREAM_CHECK_GITTAGREGEX = "^RELEASE\.(?P<pver>\d{4}-\d{2}-\d{2})T"
