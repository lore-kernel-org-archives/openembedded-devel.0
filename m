Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10283.1797657099913271688
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=S7AkM4gk;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso5913947c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657099; x=1798261899; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJplwG+BTBpvPpfN3TX5ncHsuMEwU8YASq+On//cV1I=;
        b=S7AkM4gkrUXy4N1BU7H/pTgCvI5sdU4DbVbG+veXXb4R2LECE525Z31Noh48YTclG7
         ZAv3UTLCfkWhTRFZxb9xbYInJ+6C9BAlDwkZrfQvp5Ul0GrDcvRNtNtzEjai2YFzC9Y8
         9sxEKqL1m8rngkvHfgjGunlaayOS8aooPbIRZ+csGult/jL7k3yrtcCDD5xWG3Ky8n4U
         DhN0kYKcATXTB8xgDJwxUo72xjzq0j+1RnrAZrzrxl1n2cEDOxGeYI4y6FMMmWhgFiWS
         JPrV+M5IsccHzC7JSdKPCULlBBLNfLM5XsiORuSgQnoMaK3oujDxDt1A5sjSK+mqfRrh
         39pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657099; x=1798261899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJplwG+BTBpvPpfN3TX5ncHsuMEwU8YASq+On//cV1I=;
        b=FSeBcIzJKsXcMnQtIS/lPPLa2Hvr+JoGvvmo878fh0mukMXvrqqtQJu4yAthaCtBR0
         z1RSz8ehdt00xhiz0vwYLYtyYBU82J3A7eLa9i3ukn4QKmErgDa0ovFonRGd19g9GlPf
         8zdb2CcAMwt5s7SZSOWnZWdPA7CNKawuerJGJ4rPLNvWq4m+uHC0Mlz1zr9GXN5ABqZg
         CqhSZA199lI9HTqL/OjAZlCjfyyLNBdZo24Ue5lrxlW7A7TS+HF+RvJqmviGaO92/Cnr
         LSkJlLQxsSqlaOiha9oFBgXV6vETSqPVKnh+2XBglDApXlDmPV/hpfaKdRuoGY6qZjZF
         JW9A==
X-Gm-Message-State: AB4q+uFWx6xcSCXNubog+8VZpAv2meMNsDZHaUnGwZtmBODW2Qq0vnko
	xWNL1jo33XUt1VWiGwELPpdxvOzJ9xV2gI1+SSop/PLHSOibKQNSw/gucJlb0WPvDXk=
X-Gm-Gg: AZFdTZcaYFyDE74mapa1TG6+VEEUFEeJSn+6uHfdCGkZNkxfzsQqHavwQ/VTSr3KktN
	EXjFQ9lOfAEACizvhdr7vDtFpXYfeioxDnUX5ITLc7ySBNmCMopkv3Ya11Urin/sMe1mU7Ay88W
	64sJxZ3/HsNYlAaycNwBS3s1p5FSf6V8Tti8ETTY/oVdol0OSU9/7lTSAAhIJs0rXr0u7iO0CMG
	4xk72thrYHUQOLeCbIeLqepKKkIXav392ArcrgU19c8XQ09OhYsgBPan6otu2T4PTCrH8RGc9f3
	u78JhBUsY3rTss3zfuts0Lqz/4P2kNhrD7GtyJqlS0zpHUZm9In6J/hHz87q8J/wL5eKq2I8cGT
	325+JaBQdC5M/bWo9z76TPTkbb47sgwOTQArm9AXFkvSjpfuD0VyyxeK/W0iJJR/S6TXsp2+JRo
	HeIWqprgPf/6qC4+H20FqoaDcLDJ1lzJmJ+QQnfij1kIUmgah2xB7lEC7nCMcwU9lwC+qSrsbjc
	Bf99grScvIAF/ZtKWKmv1MidbwbfPKepAXkJb9sAB1AGAC9MFIG8RyY8CN4ZlBzlt/lvNrVA0zB
	AuKAfiQ0I2jWKlJlJQ9Dz8YISY1NZzh8q/xj2uYz4RU8oFEL4AD0FDuV7skALn8D3TnHRYqfSEH
	9kn5uwF7MycuhB68/9PLmolN9FqFLtDNpCGinH9T04OynfPkTT9Odo5UA2FPKzzCdURZCpkG+u8
	18LJlTCXnK5sJQxDmJ5AwqlOHoCjv5cRCrYEYH5k+5pUqR6KrSWf/il/dLpl+Q9KOs7rdkR/lmW
	EBhXoFR50tzIq7rcaUsNNJB7E8saOaNJb9IKcACwhPOxle9utMxcP0zpNJob4Qco06IoombuPfK
	f4p5tSlCIsa0z+zfXVNC5aCUUQ==
X-Received: by 2002:a05:7023:e53:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1c1506b30b2mr966751c88.27.1797657099326;
        Fri, 18 Dec 2026 21:11:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 08/12] libtorrent: Upgrade 0.16.29 -> 0.16.30
Date: Fri, 18 Dec 2026 21:11:25 -0800
Message-ID: <20261219051129.75099-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134662
Content-Type: text/plain; charset="utf-8"

- Tracker: UDP router reworked into a generic router (also used for DHT
  requests); unreachable UDP read errors no longer abort, queued
  completed and stopped events are sent correctly.
- Peers: close peers that keep a downloading torrent waiting, rotate
  upload slots when all are held, send NOT_INTERESTED when a peer has
  nothing to request.
- Download lifecycle refactoring (download context, start/stop
  callbacks, PEX and tracker handling moved into subsystems).

Anchor UPSTREAM_CHECK_GITTAGREGEX to the vX.Y.Z tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{libtorrent_0.16.29.bb => libtorrent_0.16.30.bb}          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-connectivity/libtorrent/{libtorrent_0.16.29.bb => libtorrent_0.16.30.bb} (87%)

diff --git a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb
similarity index 87%
rename from meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb
rename to meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb
index 8993bb68c3..60a9afed27 100644
--- a/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.29.bb
+++ b/meta-oe/recipes-connectivity/libtorrent/libtorrent_0.16.30.bb
@@ -8,9 +8,9 @@ DEPENDS = "zlib curl libsigc++-2.0 openssl cppunit"
 
 SRC_URI = "git://github.com/rakshasa/libtorrent;branch=master;protocol=https;tag=v${PV} \
            "
-SRCREV = "d23f5ef5d4b91c7592e16f9a72c13e7d537a9ca6"
+SRCREV = "df9da5fc72e7c5696ccb0c973063af2ecdd9103b"
 
-UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 CVE_PRODUCT = ""
 
