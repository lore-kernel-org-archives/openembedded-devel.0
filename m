Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6990.1796974414560564310
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zzda9sqU;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso752951eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974414; x=1797579214; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WR8Ro1tr6doMPKlP+b5QYGxcPw/JNJ/EuQkZwhbvdEo=;
        b=Zzda9sqUFN1Mf/rRDesO27YkPXQYw62asiR4Ck7ADogItHhPEZDioyg/D/gtPKqx6R
         l+R3HGbwN65UZwk8OPQ56c0ss7X/u/9Rq9m0euEiVhEc9EgwYHd5Chs9MGSQIpNd7KD3
         +xWp2wLOiCp806p1Wpn+kXqSOqmuKGZZNJTlDTAx/7Na6BPnvLVLwoocDXC5Q9/rhNQw
         3cxiHPb5TotOGlnPGsx7UiJLtauJHxvLQPMBeMax7ufLZV30+kpdGGqSJf9Ddb2oJbVY
         hTiLBirQghSqR5FnAiE+ZWtZSg9RTvohaTehWyUCdC5SLesjhuP30XSN/46cczb2I6LU
         WGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974414; x=1797579214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WR8Ro1tr6doMPKlP+b5QYGxcPw/JNJ/EuQkZwhbvdEo=;
        b=RbyDXIg83ATRckZEJhG0dmtLY99RMyW+YHSolddJ7HFTyjWPApIt4wzWFr5iQiluLC
         i0z05jBn2wagtwLyF/itk2tsMka3Bf6ztxIXyKWTb4ht1SLA/xXHQUaSB4LEM97fFaKl
         d4HHsouzhzgrY0gA6m5l82miubFchUvJcX24lMnKi0W/H/Y6awrEV79/pjf4NWyg/DJ6
         xwBQAb5IlbvV8VO3oVpeQPiuaB/0xtSJQHpssjTicukniFhjvSux0mGVVrAJgLYU+LB+
         0ECujbL96w3V+mqC7DMvEVzb3TYNXI1Q8CuBRi6TgmZ/kBBrwGreakuNAnkt2iSJfJ/y
         KQkQ==
X-Gm-Message-State: AB4q+uFtQAf8RmAqpqPAqHmcGw5dQ3m2HnFUqrj3YTqfVygZwDmZvSSn
	pSExEZZfLqh7gVLxVZ2G8eTJEDlAyrEwVMQSYxEhk1VKBDO3tF4vMKbIrOZEzo2b8QZKxQ==
X-Gm-Gg: AZFdTZcHWAyPL68tvpxQLk7Dsi5vX2pjqEEI8KFebOlTjW1OGCWB9QrhFDIvYZyDzGN
	ucbSsybHEI9MjsAK6MaX/YvR2YnJqZ74swWMh8gIs3ivNxo3WdYQ58rMZPvEBHbaWVNJ8FE5Cmp
	V9gex8BgQIx/QFf5WpRIAG4ePtXiK+bdhreVJSMGzsmqGTyjCYzI3Zb176BL9VATjjWkE/jTBbW
	XbEQ2sNpaEyMSIMKisSx/bGdguugQm2n3m1660mZxhnKJ0pEB+h/EGCzT0s37kLiPHkMnpmDNRO
	SchE0+twBluWAIHKCCDxbzcvcSRuEbgJdq4skY05iJY7nYPHRohDKuSvt5aIxgR644UAcxzXCMH
	wGJq4Iby4XAiVX4ZvqQeT29lmeWcMwJNIVq6h76A6M8iqGAmxH1sbtRXYJHW7yQ3VMKFSANlyQH
	/CA8bpxxtDaLYPSIJNtbzwjPbfyLhXKZdQhZcqGaA2gawiuz+k4Ra/eXv88tDinO+yhdgpZiddH
	E0n4SLYV/nyKWr+SDgs1BzHodadFYv50ujGGCHAi/8cD8aCP5Oil+RmQ27/lf5mOg9hAR7R/v5B
	iF550P3dGAgP1RyrxVzIrmgr4bPzpcrJQKBk+wpjIKUzea8SMuvHvoJlrpk0PHxwJsdes6/Ht/9
	X86A/dOgb6EXJV5Kqi7wvLUhKUmIiSBYFJlM/lTbU5maBtT/PY4ki10eUBlIbrfuTtRNNiN6FIy
	XOb+tkWX16Ol5RL6OMsJqoKXVCjeOX80rlUwjtfH6zS3hskU4NykrV6REjD71NRfl+aB4XRfdlR
	9ts7TAHINhjAltZlNyfxT9Rj7EHPQWfZx341DF/zwqNKbV32zzRi/kjN1GN5DkFldlIakqjYmA5
	GdEIEvY9pRs97P9sxPoWzx5k7Q==
X-Received: by 2002:a05:7300:ed0a:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389e36af9c5mr2036371eec.40.1796974413621;
        Thu, 10 Dec 2026 23:33:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7769c21sm2984062eec.12.2026.12.10.23.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 5/5] rclone: Upgrade 1.76.0 -> 1.76.1
Date: Thu, 10 Dec 2026 23:33:26 -0800
Message-ID: <20261211073327.2956022-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
References: <20261211073327.2956022-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134327
Content-Type: text/plain; charset="utf-8"

Security release, built upstream with go 1.27.5.

Changes to be aware of:
- rc: with no authentication, plain HTTP requests on a loopback address are
  refused unless the Host is an IP, localhost or *.localhost (DNS rebinding);
  use --rc-allow-host to allow other names
- rc: browser POST requests from another origin are refused unless
  --rc-allow-origin matches
- rc: --rc-serve URLs always refuse inline remotes and connection string
  parameters
- gitannex: rcloneremotename must name a remote in the config file
- ftp: add --ftp-trust-pasv-ip for servers whose PASV reply points at a
  different data host (off by default since the v1.76.0 SSRF fix)

License-Update: go module version bumps change the LIC_FILES_CHKSUM paths;
new go.opentelemetry.io/otel/log module (Apache-2.0); license texts unchanged
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-support/rclone/rclone-go-mods.inc | 19 +++++++++--------
 .../rclone/rclone-licenses.inc                | 21 ++++++++++---------
 .../{rclone_1.76.0.bb => rclone_1.76.1.bb}    |  2 +-
 3 files changed, 22 insertions(+), 20 deletions(-)
 rename meta-oe/recipes-support/rclone/{rclone_1.76.0.bb => rclone_1.76.1.bb} (92%)

diff --git a/meta-oe/recipes-support/rclone/rclone-go-mods.inc b/meta-oe/recipes-support/rclone/rclone-go-mods.inc
index b5e6784125..9b4a815fa3 100644
--- a/meta-oe/recipes-support/rclone/rclone-go-mods.inc
+++ b/meta-oe/recipes-support/rclone/rclone-go-mods.inc
@@ -17,7 +17,7 @@ SRC_URI += "\
     gomod://github.com/Azure/azure-sdk-for-go/sdk/storage/internal;version=v0.1.0;sha256sum=ed9ddcf29aa291539b96dd81e93c66ed556cec018fdee0d93116efcb49e6d4cc \
     gomod://github.com/Azure/go-ntlmssp;version=v0.1.1;sha256sum=3b80d75f2e559d6568163e6da8119cb7118fc60288b0f62c80829ea855e1b4e5 \
     gomod://github.com/AzureAD/microsoft-authentication-library-for-go;version=v1.10.1;sha256sum=adc8dd050c3f5b194f49b40ff9c9138da3e67b112f76c1fb77d8ce650def4e41 \
-    gomod://github.com/FilenCloudDienste/filen-sdk-go;version=v0.0.39;sha256sum=dcc9ed019edc82f111f212477de7077751da7851468e119d8af988bb1fc9f8e8 \
+    gomod://github.com/FilenCloudDienste/filen-sdk-go;version=v0.0.42;sha256sum=28514292201f36a765d83701746fb6742d9114feb5aaa50ebbca08840670e460 \
     gomod://github.com/Files-com/files-sdk-go/v3;version=v3.3.194;sha256sum=ba4078f3eb828d13e93c5094e16bd0c44bce9a5a25ecd71b7c37218038b299f6 \
     gomod://github.com/IBM/go-sdk-core/v5;version=v5.25.1;sha256sum=8a2fb6ec88c76b142b98e1d4a292e033b66c29ef54c2e80dfad90d42894c80ac \
     gomod://github.com/Max-Sum/base32768;version=v0.0.0-20230304063302-18e6ce5945fd;sha256sum=884da69f365e677c1f1aa18e5404ae79324428c8063f61e9b5f01f29274fb997 \
@@ -161,14 +161,14 @@ SRC_URI += "\
     gomod://github.com/hashicorp/golang-lru/v2;version=v2.0.7;sha256sum=2eb92ff13970bccd460efae14255bfc03bb51474da0137e477a60f95561acc30 \
     gomod://github.com/hpcloud/tail;version=v1.0.0;mod=1;sha256sum=0005c9955199580a5b950e2a03416555cc0dd8d362ed9a919b4a266b837e209a \
     gomod://github.com/inconshreveable/mousetrap;version=v1.1.0;mod=1;sha256sum=1c1b15911aa8a0bd5cd0f6670ec23d1086496f3615fdf53306aff2b476ce9be1 \
-    gomod://github.com/internxt/rclone-adapter;version=v0.1.0;sha256sum=f3e2dc76bb88e12042dec6571dbeacf447ef2a30378b10324349af1e0dc52c55 \
+    gomod://github.com/internxt/rclone-adapter;version=v0.2.0;sha256sum=4a36afcd5b9542bc6ad4e9a90ba1ab2c35444504c5a2ed5f7847e4a817fd26b1 \
     gomod://github.com/jcmturner/aescts/v2;version=v2.0.0;sha256sum=717a211ad4aac248cf33cadde73059c13f8e9462123a0ab2fed5c5e61f7739d7 \
     gomod://github.com/jcmturner/dnsutils/v2;version=v2.0.0;sha256sum=f9188186b672e547cfaef66107aa62d65054c5d4f10d4dcd1ff157d6bf8c275d \
     gomod://github.com/jcmturner/gofork;version=v1.7.6;sha256sum=b7e42a499d6be8dd07069c031f9291a5615aa0d59660c7e322cff585ce39e8a2 \
     gomod://github.com/jcmturner/goidentity/v6;version=v6.0.1;sha256sum=243e6fd6ea9f3094eea32c55febade6d8aaa1b563db655b0c5327940e4719beb \
     gomod://github.com/jcmturner/gokrb5/v8;version=v8.4.4;sha256sum=8e468a1161302cb12b6e3f16bf31cd3b093f57c14325e11b348df1472860e313 \
     gomod://github.com/jcmturner/rpc/v2;version=v2.0.3;sha256sum=90c595355e5e2c9dc1e1ae71a88491a04c34d8791180098da103217cbf5f5574 \
-    gomod://github.com/jlaffaye/ftp;version=v0.2.4;sha256sum=5b5dba00fcb45a32f2bcb3e0aa1afc451c18982387976dfadc49e073ace47be3 \
+    gomod://github.com/jlaffaye/ftp;version=v0.2.5-0.20261123020948-2ec04ba41be0;sha256sum=afb4f5999e9743c02476168ee9b603366629d212b37e3daaa84fd74934659ce0 \
     gomod://github.com/josephspurrier/goversioninfo;version=v1.7.0;mod=1;sha256sum=d9b53badba01479688b78f3318c5a6dc931e9c9300cb74ab5c0da7a3eac67c2c \
     gomod://github.com/jtolio/noiseconn;version=v0.0.0-20231127013910-f6d9ecbf1de7;sha256sum=b7731fe9263cd320fd4ab4f537eaf904a01714c8afb0f718ef1c0d6d1ab376f7 \
     gomod://github.com/jzelinskie/whirlpool;version=v0.0.0-20201016144138-0675e54bb004;sha256sum=171380cee0b81436609d30e101fab6b51cd291eb0f1dfb119e840b042b12959c \
@@ -230,7 +230,7 @@ SRC_URI += "\
     gomod://github.com/pkg/browser;version=v0.0.0-20240102092130-5ac0b6a4141c;sha256sum=8524ae36d809564d1f218978593b5c565cf3ee8dccd035d66b336ad0c56e60d1 \
     gomod://github.com/pkg/diff;version=v0.0.0-20200914180035-5b29258ca4f7;mod=1;sha256sum=2404460a2259f7655b158d4826a61bd2de218b1f5114625e32bbadf6acaf40e2 \
     gomod://github.com/pkg/errors;version=v0.9.1;sha256sum=d4c36b8bcd0616290a3913215e0f53b931bd6e00670596f2960df1b44af2bd07 \
-    gomod://github.com/pkg/sftp;version=v1.13.11;sha256sum=f22fb06ecb083adb09981b0a4554fa370f2cb5accc4837cdd038312008a384b5 \
+    gomod://github.com/pkg/sftp;version=v1.13.13;sha256sum=83005cc2156ae435f0ba5b8a4125868467f6f0eab78c53e15b3ab5ee084c7fe5 \
     gomod://github.com/pkg/xattr;version=v0.4.12;sha256sum=3657614c6f28f6298164935f48af2515835ae04190ed9f6954b5cdf89b1aee21 \
     gomod://github.com/pmezard/go-difflib;version=v1.0.0;mod=1;sha256sum=74b2e766eb215377864d587badf57e95521f692d2a7860b3c7759093f9c9bec2 \
     gomod://github.com/pmezard/go-difflib;version=v1.0.1-0.20181226105442-5d4384ee4fb2;mod=1;sha256sum=74b2e766eb215377864d587badf57e95521f692d2a7860b3c7759093f9c9bec2 \
@@ -297,8 +297,8 @@ SRC_URI += "\
     gomod://github.com/ulikunitz/xz;version=v0.5.15;sha256sum=ca1830f9abc6c99a003ad28f2b145ea0af0c99d5769ddff08d23ce055959fd12 \
     gomod://github.com/ulikunitz/xz;version=v0.5.8;mod=1;sha256sum=393876046d63d90f35f21c1bb4651b0985e76d8f14a48a7279ff947b96956e7b \
     gomod://github.com/unknwon/goconfig;version=v1.0.0;sha256sum=1a9cf2086052925a275d5d25683bce7fd2f4458423e6888a447dba618967dae3 \
-    gomod://github.com/willscott/go-nfs;version=v0.0.4;sha256sum=dbdf4f05fe8dc5c2abf94f282e26d7435f878299d88c0db76510ccfe25d68132 \
-    gomod://github.com/willscott/go-nfs-client;version=v0.0.0-20251022144359-801f10d98886;sha256sum=c8d9eae7a99ef6a603ac1ac93c923047402428ca6e62b87765df8a24e3eb524a \
+    gomod://github.com/willscott/go-nfs;version=v0.1.0;sha256sum=328c84acdb99254336dca62446d0978bf20ad9296d1ea5f6e234d3872782d9f3 \
+    gomod://github.com/willscott/go-nfs-client;version=v0.0.0-20261119163802-435f28074572;sha256sum=9bcdefdef72bbfde549588ed0e298d9e0369d1cf692bf896224130a268b27d92 \
     gomod://github.com/winfsp/cgofuse;version=v1.6.1-0.20260531120352-2fa812d1bdc7;mod=1;sha256sum=e54d3ca8174a2765799c43985663080595fbd21923042bd4ea036e807c1eb0e4 \
     gomod://github.com/wk8/go-ordered-map/v2;version=v2.1.8;sha256sum=c1781435c64e4cd92dd3ca585d5075eda12c0bb719a0c5f9e6ed272b65282e38 \
     gomod://github.com/xanzy/ssh-agent;version=v0.3.3;sha256sum=19a86c2623b20cc98687bddd89e3f023db0ca51c8bc9e38b9ad9c56e5b7d110d \
@@ -314,9 +314,10 @@ SRC_URI += "\
     gomod://go.etcd.io/bbolt;version=v1.5.0;sha256sum=2c350ca36afba707b917529a8049b001c71915c99c152d5e2600ed4bac6fbc37 \
     gomod://go.opentelemetry.io/auto/sdk;version=v1.2.1;sha256sum=a08a16fc0a7041cdb875f47a260a56000632212c85f65a302a043c76380c8335 \
     gomod://go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp;version=v0.70.0;sha256sum=5afae012c182ed95c9068c4b4de772677fbfecb9fbe41605046f907abba8bc92 \
-    gomod://go.opentelemetry.io/otel;version=v1.45.0;sha256sum=65b5fc93c93f4eaef740b4bba81fd2543f248d5df85cf4d1ddf9ab459b30f7a2 \
-    gomod://go.opentelemetry.io/otel/metric;version=v1.45.0;sha256sum=8f30ef0039306bf3a4421b8c08e3fc8922d13503dce53b3438e860b3628faecd \
-    gomod://go.opentelemetry.io/otel/trace;version=v1.45.0;sha256sum=32d7d64ea5991378184b03a9ed7b7822b17691a239508a6905fdd73819cb6c6f \
+    gomod://go.opentelemetry.io/otel;version=v1.47.0;sha256sum=275ce19c11b3f26830a4b3d884e6a59f3e4ef51e519ef3fc3bcbcc5e71f9b37d \
+    gomod://go.opentelemetry.io/otel/log;version=v1.47.0;sha256sum=6f99ff1e779241c778d62872f651ea7bafce80246b5cfac321aa133f196ad811 \
+    gomod://go.opentelemetry.io/otel/metric;version=v1.47.0;sha256sum=cfa35ad1f540114d39a381cf8773ba7d2aab47f0fa42040d409e86dee9ab27f6 \
+    gomod://go.opentelemetry.io/otel/trace;version=v1.47.0;sha256sum=dfffa6cb848954b5d3413007b6553ad3e508a9fc992a81ab4bd9026c236229be \
     gomod://go.yaml.in/yaml/v2;version=v2.4.4;sha256sum=1b98a6a498cf255c5f2982d32c74633bc7969770957e98103ac1e14345aa4576 \
     gomod://go.yaml.in/yaml/v3;version=v3.0.4;mod=1;sha256sum=2989f8b800605890ad40cf49109b0b6a972bda79d92df236d40ddb798093127e \
     gomod://go.yaml.in/yaml/v3;version=v3.0.5;sha256sum=f2d70caa35f66283aec58b889af8c5f07c374c5934be27a738c1215263e19205 \
diff --git a/meta-oe/recipes-support/rclone/rclone-licenses.inc b/meta-oe/recipes-support/rclone/rclone-licenses.inc
index 61c3bab734..ca1c56300c 100644
--- a/meta-oe/recipes-support/rclone/rclone-licenses.inc
+++ b/meta-oe/recipes-support/rclone/rclone-licenses.inc
@@ -19,7 +19,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/azfile@v1.7.1/LICENSE.txt;md5=261d8686a7cf1ce9570cdc99746659f8;spdx=MIT \
     file://pkg/mod/github.com/!azure/azure-sdk-for-go/sdk/storage/internal@v0.1.0/LICENSE.txt;md5=261d8686a7cf1ce9570cdc99746659f8;spdx=MIT \
     file://pkg/mod/github.com/!azure/go-ntlmssp@v0.1.1/LICENSE;md5=7f7cc56311d298677f304d0ffce374d8;spdx=MIT \
-    file://pkg/mod/github.com/!filen!cloud!dienste/filen-sdk-go@v0.0.39/LICENSE;md5=d8588c672c152b20b432865bd837f410;spdx=MIT \
+    file://pkg/mod/github.com/!filen!cloud!dienste/filen-sdk-go@v0.0.42/LICENSE;md5=d8588c672c152b20b432865bd837f410;spdx=MIT \
     file://pkg/mod/github.com/!files-com/files-sdk-go/v3@v3.3.194/LICENSE;md5=5b1e5439f3483c0b3e5af1d44889d0f7;spdx=MIT \
     file://pkg/mod/github.com/!i!b!m/go-sdk-core/v5@v5.25.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/!max-!sum/base32768@v0.0.0-20230304063302-18e6ce5945fd/LICENSE;md5=53a7faa559b046b1571765e974438d2c;spdx=MIT \
@@ -126,15 +126,15 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/hashicorp/go-uuid@v1.0.3/LICENSE;md5=1694f6ca1fdc81a15c1fd408542d47e6;spdx=MPL-2.0 \
     file://pkg/mod/github.com/hashicorp/golang-lru/v2@v2.0.7/LICENSE;md5=dc2f3ee49116a594755b22b853cc8b6b;spdx=MPL-2.0 \
     file://pkg/mod/github.com/hashicorp/golang-lru/v2@v2.0.7/simplelru/LICENSE_list;md5=36e7e1c318b6301bd0c13090ed16adb2;spdx=BSD-3-Clause \
-    file://pkg/mod/github.com/internxt/rclone-adapter@v0.1.0/LICENSE;md5=45a0b1e011b90edf3d8754f97c862926;spdx=MIT \
-    file://pkg/mod/github.com/internxt/rclone-adapter@v0.1.0/internal/bip39/LICENSE;md5=9380d72a13094f603bec718c10f56b4b;spdx=MIT \
+    file://pkg/mod/github.com/internxt/rclone-adapter@v0.2.0/LICENSE;md5=45a0b1e011b90edf3d8754f97c862926;spdx=MIT \
+    file://pkg/mod/github.com/internxt/rclone-adapter@v0.2.0/internal/bip39/LICENSE;md5=9380d72a13094f603bec718c10f56b4b;spdx=MIT \
     file://pkg/mod/github.com/jcmturner/aescts/v2@v2.0.0/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/dnsutils/v2@v2.0.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/gofork@v1.7.6/LICENSE;md5=5d4950ecb7b26d2c5e4e7b4e0dd74707;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/jcmturner/goidentity/v6@v6.0.1/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/gokrb5/v8@v8.4.4/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/jcmturner/rpc/v2@v2.0.3/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/jlaffaye/ftp@v0.2.4/LICENSE;md5=cfa6042baa2778b246a276734c00aa4d;spdx=ISC \
+    file://pkg/mod/github.com/jlaffaye/ftp@v0.2.5-0.20261123020948-2ec04ba41be0/LICENSE;md5=cfa6042baa2778b246a276734c00aa4d;spdx=ISC \
     file://pkg/mod/github.com/jtolio/noiseconn@v0.0.0-20231127013910-f6d9ecbf1de7/LICENSE;md5=2e448287a2cf31846927205ee5737298;spdx=MIT \
     file://pkg/mod/github.com/jzelinskie/whirlpool@v0.0.0-20201016144138-0675e54bb004/LICENSE;md5=56ba9a7139fb128d57668c048a3231dd;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/klauspost/compress@v1.20.3/LICENSE;md5=d0fd9ebda39468b51ff4539c9fbb13a8;spdx=BSD-3-Clause \
@@ -173,7 +173,7 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/pierrec/lz4/v4@v4.1.28/LICENSE;md5=09ece85f3c312a63b522bfc6ebd44943;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/pkg/browser@v0.0.0-20240102092130-5ac0b6a4141c/LICENSE;md5=2c6b03e6a9b13bd75b50a8dbeed074da;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/pkg/errors@v0.9.1/LICENSE;md5=6fe682a02df52c6653f33bd0f7126b5a;spdx=BSD-2-Clause \
-    file://pkg/mod/github.com/pkg/sftp@v1.13.11/LICENSE;md5=452fc5cc5a9127a0e828d73423d45035;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/pkg/sftp@v1.13.13/LICENSE;md5=452fc5cc5a9127a0e828d73423d45035;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/pkg/xattr@v0.4.12/LICENSE;md5=4efd8bdbab9cff00dcd75f2c3ee4e190;spdx=BSD-2-Clause \
     file://pkg/mod/github.com/pquerna/otp@v1.5.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/prometheus/client_golang@v1.25.0/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
@@ -209,8 +209,8 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/github.com/t3rm1n4l/go-mega@v0.0.0-20260717075258-c6acd6a5bd04/LICENSE;md5=297dcd2957399448294b4cfa17d4031f;spdx=MIT \
     file://pkg/mod/github.com/ulikunitz/xz@v0.5.15/LICENSE;md5=3c82255323cf3d48815acdbf9068b715;spdx=BSD-3-Clause \
     file://pkg/mod/github.com/unknwon/goconfig@v1.0.0/LICENSE;md5=554f1a8b845d7b28c73f36b711b506be;spdx=Apache-2.0 \
-    file://pkg/mod/github.com/willscott/go-nfs-client@v0.0.0-20251022144359-801f10d98886/LICENSE_BSD-2.txt;md5=862147293f339bce315b57b5953a1620;spdx=BSD-2-Clause \
-    file://pkg/mod/github.com/willscott/go-nfs@v0.0.4/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
+    file://pkg/mod/github.com/willscott/go-nfs-client@v0.0.0-20261119163802-435f28074572/LICENSE_BSD-2.txt;md5=862147293f339bce315b57b5953a1620;spdx=BSD-2-Clause \
+    file://pkg/mod/github.com/willscott/go-nfs@v0.1.0/LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57;spdx=Apache-2.0 \
     file://pkg/mod/github.com/wk8/go-ordered-map/v2@v2.1.8/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/github.com/xanzy/ssh-agent@v0.3.3/LICENSE;md5=fa818a259cbed7ce8bc2a22d35a464fc;spdx=Apache-2.0 \
     file://pkg/mod/github.com/youmark/pkcs8@v0.0.0-20240726163527-a2c0da244d78/LICENSE;md5=7e949f736d1222f15e83233702459f41;spdx=MIT \
@@ -221,9 +221,10 @@ LIC_FILES_CHKSUM += "\
     file://pkg/mod/go.etcd.io/bbolt@v1.5.0/LICENSE;md5=13b2a308eefa10d841e3bf2467dbe07a;spdx=MIT \
     file://pkg/mod/go.opentelemetry.io/auto/sdk@v1.2.1/LICENSE;md5=86d3f3a95c324c9479bd8986968f4327;spdx=Apache-2.0 \
     file://pkg/mod/go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp@v0.70.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/metric@v1.45.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel/trace@v1.45.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
-    file://pkg/mod/go.opentelemetry.io/otel@v1.45.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/otel/log@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/otel/metric@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/otel/trace@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
+    file://pkg/mod/go.opentelemetry.io/otel@v1.47.0/LICENSE;md5=24dad3abbe7a8f390afc8ab967bfefa7;spdx=Apache-2.0 \
     file://pkg/mod/go.yaml.in/yaml/v2@v2.4.4/LICENSE;md5=e3fc50a88d0a364313df4b21ef20c29e;spdx=Apache-2.0 \
     file://pkg/mod/go.yaml.in/yaml/v3@v3.0.5/LICENSE;md5=3c91c17266710e16afdbb2b6d15c761c;spdx=Apache-2.0 \
     file://pkg/mod/go4.org@v0.0.0-20260112195520-a5071408f32f/LICENSE;md5=fa818a259cbed7ce8bc2a22d35a464fc;spdx=Apache-2.0 \
diff --git a/meta-oe/recipes-support/rclone/rclone_1.76.0.bb b/meta-oe/recipes-support/rclone/rclone_1.76.1.bb
similarity index 92%
rename from meta-oe/recipes-support/rclone/rclone_1.76.0.bb
rename to meta-oe/recipes-support/rclone/rclone_1.76.1.bb
index 9a3a319613..7ee29caf04 100644
--- a/meta-oe/recipes-support/rclone/rclone_1.76.0.bb
+++ b/meta-oe/recipes-support/rclone/rclone_1.76.1.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://src/${GO_IMPORT}/COPYING;md5=bed161b82a1ecab65ff7ba3c3b960439"
 
 SRC_URI = "git://${GO_IMPORT};protocol=https;nobranch=1;tag=v${PV};destsuffix=${GO_SRCURI_DESTSUFFIX}"
-SRCREV = "e982ff36668f5130d94b4f70409babb3d964df42"
+SRCREV = "90b51bb9bccc1df9ab0edb9524b30345315ab00b"
 
 require ${BPN}-licenses.inc
 require ${BPN}-go-mods.inc
