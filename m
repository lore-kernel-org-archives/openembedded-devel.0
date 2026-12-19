Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10304.1797657143053900065
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PgDXxcvY;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so6550245eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657142; x=1798261942; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V57Y1pjJeNxULJ8SBEL919Sl1TGQHF0MZ658fEmUgq0=;
        b=PgDXxcvYsA1vF2ZoF92buxTqIdoeuAUAEEBne16E2BSbby1/28irsT6EvLQOC9VldH
         NCQ9wu86YCAiPOl28CdFsWbFXXEeBv0jRgTThZPqMYK/hio45P2E/0uF28hnb9EDELE8
         jjY8671+iFhIy9SRqygeMmoyOWDkkTkuszmXmfTYveFwE/kBHvEd5YXhsx596gynX2GZ
         aIX1Vi2NE1i+ft+33p/XG0N9wpCBBCrv64smb4kFNYSDrNH9MsgU5SJWM0KRGdZD6z9z
         vKJREL6a1+vLquBU2D//Fb5r5hAzEerTXA2W2S8UdciO9ihtLGoYoE0YtnBjeTW5PTV2
         LW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657142; x=1798261942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V57Y1pjJeNxULJ8SBEL919Sl1TGQHF0MZ658fEmUgq0=;
        b=1/2/8ks+8he7qi3gsmfuVuyhRjuoiUa0pGEUj2cfZKySoo6avREaU/Mtc+PtBMl1Io
         9rqklhahauVbC3zG+UNxsdyv5AeS4NRi57hALkYhOTPs8+D4rxbNN7xpWqbY4+M2vjJv
         7IS1sMEpuhBc1RI5PG8f6ocprrbJ/3trV98Tx4NtGLpfoie6Rm0m1VSmQiIrTfa8dmMM
         isq78+RZEVyZAjZPkzhCx+aFZZpSGvY7GjphAEylF3Qld3Kmpwd49HlfixPrCHPlFcGd
         Z66Q3dzWLYt3qpRlpNttuOsqDP7ASXIMXZyrunw43Uz5WddmFsT9FyL5Gqdnm9Lzpzla
         GaGA==
X-Gm-Message-State: AB4q+uFIG2CRZ24US2aGzFbz9XLwWfPVTmNuTMg+LB5lWFtml3Va/VLc
	r748uYiVJs1QLrkF7UlDT6vQKyjW2fvkHrBKRbmi4EEWlLpDGEQCvRNyp0/xzQFuptY=
X-Gm-Gg: AZFdTZfIPhsLwLngjmtmkXYO3A2Eoib2yqWVYxzcduH21teKwdUDQtSADHKtce3Vi1R
	nfRTjlvESX1sm7Ol1DitFRUJ/NelJX028DLpX46U+JHzLG46COF6iPz+OLSd29B19banJkmmBq5
	U6aBCCamxhry4ptt2qz1ugK1X/x/dcb038eoUpfSJJxeZqxEX1J0FuPQB0b26MIUIyNO11jDC6y
	VMRKXM1GO6Rbt14GFZeS2z81ualfg2Kd+KO1fTwATnzEn8XxtR/hrVSzHLivdsLn/eGgWfpocd9
	NVecS4IEmNfNpXJpkrYx0fr2d3Ns0fgwE4vx/asE8F5Q0p1LaouvoSt9bFj8GWulITy/DGUj2BM
	bm5VdZbFxou8huKa0ffHgCzv6Lf5Oggk4cSqsjSv6le/hMAi2s3tJlNSdzwOrFi00+PVaJbF17A
	6GFKRsKxewcPI8HUOmSyLGaO2G+uqPoUY6w/4vlkJ5CzJDVGk1g8Bz22F8lR94Ry4zgmrywkPw+
	ZjAd/PAQKfpnXkI3tNQr4eBxUeqSzdq6oNfpGIPwhAPRWWbGB62VdLwg1gOSmwxjRgWks2wkt8z
	H659LkCemeKgd7GiFScYKiphlezpTqA9E+8xto2p5b/ZmHi9VuYv/uD+/mtQxxYNzDQADT13SJm
	Nk2eejaGTB52neetQ3lj2UegOMX9vj7PlsHHTIqGmOsTQFtP9GlEMHq0slrmCzzTivHSgiNM4Ii
	v+QVkY1CMeDT+XrQEqt73jb7ceoZav2KldM4/uXQlxTcAYb8/jck00oifgb/E0sNMZjfoEIiFSc
	Yk/Tfkjc/gHbWDebNazF2XHnpnaCHo5SFWRnBSJ6G137hRnm9Lkt+aLB0p26blbiS44oXwNkV16
	OGdWO/z9i/mpmRCB7CvpaV7HKw==
X-Received: by 2002:a05:7022:b156:10b0:1b7:89dd:56fb with SMTP id a92af1059eb24-1c14fd130d8mr993245c88.26.1797657142358;
        Fri, 18 Dec 2026 21:12:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm3252244c88.11.2026.12.18.21.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Derek Straka <derek@asterius.io>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 2/2] netdata: Upgrade 2.13.0 -> 2.13.1
Date: Fri, 18 Dec 2026 21:12:18 -0800
Message-ID: <20261219051218.75248-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051218.75248-1-khem.raj@oss.qualcomm.com>
References: <20261219051218.75248-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134702
Content-Type: text/plain; charset="utf-8"

Patch release:
- Fix Agent crashes (CVE-2026-146587) on malformed Netdata Cloud replies (empty OTP
  challenge reply, MQTT PUBLISH without topic, malformed /env entries)
  and on JSON arrays of scalars.
- Fix a deadlock between alert evaluation and the alert variables API.
- Fix corrupted query responses; replication no longer holds a chart's
  collection lock while a prefetched request waits.

The bundled SQLite (3.53.4) is unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../netdata/{netdata_2.13.0.bb => netdata_2.13.1.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-webserver/recipes-webadmin/netdata/{netdata_2.13.0.bb => netdata_2.13.1.bb} (98%)

diff --git a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb
similarity index 98%
rename from meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb
rename to meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb
index 913a9e6de8..bd2d9d91f1 100644
--- a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb
+++ b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb
@@ -30,7 +30,7 @@ SRC_URI = "\
     ${@bb.utils.contains('PACKAGECONFIG', 'go', 'file://go.d.conf', '', d)} \
     https://www.sqlite.org/${SQLITE_YEAR}/sqlite-src-${SQLITE_VERSION_NUMBER}.zip;name=sqlite \
     "
-SRC_URI[sha256sum] = "510db7699c76c44f3d4bcebec854d5a29ecdc3cf3bfadfe78e27ee7ea87f8491"
+SRC_URI[sha256sum] = "324f459aca8e9d7112c13c17aa8621d7b8f68d68016cf2840c13d3468859d869"
 
 # netdata bundles its own SQLite and CMake's ExternalProject would
 # download it during do_compile. Fetch and unpack it with bitbake
