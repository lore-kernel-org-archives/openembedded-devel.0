Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25858.1798440322971873275
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:45:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GuJurTh/;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso9380198eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440322; x=1799045122; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u3XFEIfy595SIw8jdMJNQHIZuQDorzHXVwf/5/LBzXE=;
        b=GuJurTh/Op5vDjeEXsoft+XjujiaGqwfciS4W0sI3r5B/bc2mKdglWm7n1QuHecMsF
         35cYBMkp+O1muWYrgnLSJP4kcIeN2RZuBdP+AUvxb3mPndis7MMxYooUhug33jNCCQcv
         8bJA21urCHBItj0rI+3aFPKaAc/GMGIqFfqjQlm6bf4k5NdV3WvHVD6F+AmQSir1Tmlo
         OvSuo0YVCRn9vEn91Gv+0POkuENXQYca0XRYffYzmOIyHIBpVj5roiwEHU+CAkbqnGHn
         P+XkzwuClHaBXq+BWvtPAHEtJHh23PgZvSu5w1RQfb6KEoC56C1GSIMq4/3g7A2gyzXX
         W1kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440322; x=1799045122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u3XFEIfy595SIw8jdMJNQHIZuQDorzHXVwf/5/LBzXE=;
        b=jSX/6jmuWtExHyXHhUUEhXY17wxJ16XTcVni/7JoYcQtVZSJtclgOCab9/yDV0Gyhk
         QIiqD+C05w56iI10NtZpYWVMS6jLSmRXDlgn+zDaoVNQOvUQs4UpGgl3tPje6leQfCqX
         gJE1d4e4UwUxSGuXQfAM6A7IZvxYs87CP4Wz3B65dAABHr+UpJDlVHUkeiv+vXJSbqJl
         Te7vWhK8YV6vWmOWn70bYFKS3t2n9muazwupZYNrf3N6fHIdNMX7rHI53MwzWkCIx7aV
         a/ceP6kmyW9NnsKV28BtNVtRxJQXTgPk8KYNxZXt2stppw51H3jsS3+kMGA3R/yQOH2u
         /dhg==
X-Gm-Message-State: AB4q+uHO1miZ8eGMg4xBmRfF79y3MzWfZ2cgKjScnYSEpsyGk4v4XoQP
	9MbAi4x55fUyayxS01uf8LvB9j+z2MT2uCZ2SDP/2MmNlhWbBPO9P9eQ3qa03euRU6o=
X-Gm-Gg: AZFdTZeovZLZITkAP9ToRRNFULY9nQx+s0l7bpjE4G+gAm5JARC6oOE+o4ieV3qJBI5
	JzDeGxaS0zlRCPRRlBDsbMbr2onJWP+nzttbZ9p5WLML8MrrbKtnMGM9rF8WXW0wWJAmKwhU3TF
	VuYd0eqyJrX6GkDNhT8lqNC6+q/vK3shPrVGokqWdY2ImUWpbXreFJLijBsDBg08BXgacS+nIly
	9SH4OwOP/IPhtLZInmNic07tZ4osuDlBslq7Oe0zsUP22noCP7IaqAXIhUOu7uVc/ec8quu/tzc
	mLGNHu39tjYrTdbpq8lLG3P1X9uvmRCEFU+G1op9tgSH1ttAarNE6Fe3QOxeupQ7HX6g50/HWe8
	AP8ra3MqmksNY2w0nsSkbHLdBzJiDuk9J/n8+w60pwM9ONQN1BozLedefk0nzsPoYokfeprLz9F
	urU5vYcXZtsqbZ6kRKZ4r9UEFYM07yiAjdIwk6nVmjCvJ0ufJ1OYAE0xIxfgE7HkHYvvcYLe9NW
	SVbs9Ag+RQB+cEX7a9dEOp6ayQmIrufX2PX/ms9SVQFmb7CrwMVBLSPmfrjBimLk4s7BWBwjnLQ
	igHk+axyUmJ4OddeRJ3Gvtidw1qMmHbgK10LSKAqGK9I/oaW8f84hrxLTisgoGdSFYs7CzNkjRw
	hbEStwrgO89ftkgvUEplFbGmKjCpHYbMxgNyQxMht5qI7gCx0OR+Xk3Lgo5SIdRGTNR2mVvu8nd
	kBGhhFx8vafOkMZrWGn5T4toloTKrp5CfKQF88mI4xDmtgavLCPGB3RwSlVLz0E9gQAlk6m2p4/
	tk7wB9LiqZvY0BDhzM7X3b1Nim6KmxXlsp5VfWJUz4ErPxCIZ/GgL1mBQZvbJA43j4/H50J57M5
	dCYikt6cQ4+hq/7wb4M3vbC/sA==
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27367167eec.0.1798440322299;
        Sun, 27 Dec 2026 22:45:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm63494087eec.3.2026.12.27.22.45.21
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:45:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 2/2] python3-regex: Upgrade 2026.12.25 -> 2026.12.28
Date: Sun, 27 Dec 2026 22:45:18 -0800
Message-ID: <20261228064518.1121396-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064518.1121396-1-khem.raj@oss.qualcomm.com>
References: <20261228064518.1121396-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135121
Content-Type: text/plain; charset="utf-8"

Bug fixes for partial matches, lazy and fuzzy repeats, BESTMATCH, full
case folding and (*SKIP).

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-regex_2026.12.25.bb => python3-regex_2026.12.28.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-regex_2026.12.25.bb => python3-regex_2026.12.28.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-regex_2026.12.25.bb b/meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-regex_2026.12.25.bb
rename to meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb
index 7d7725d03f..efe2d9c1d0 100644
--- a/meta-python/recipes-devtools/python/python3-regex_2026.12.25.bb
+++ b/meta-python/recipes-devtools/python/python3-regex_2026.12.28.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7b5751ddd6b643203c31ff873051d069"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "2a8f5a70259819ff8c10f2065eb28219e9ae30b2faffd85282203d331636bc4f"
+SRC_URI[sha256sum] = "41f106140bdecc9b7bda70c0cfd6ea45e3295ce283e45ca1e4b80788836841cf"
 
 RDEPENDS:${PN} += " \
 	python3-stringold \
