Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9383.1796284322339846410
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wwpKhnmt;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7691377a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284322; x=1796889122; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB/GJNzoilJrCoU5zxTY/fsJ2aG3qDnkXWC3VRVoVU4=;
        b=wwpKhnmt55ZZPbHhV73DRBdtpYhWMjYlRoDF7XumGy4iLkEz+Nlr7mQP0Coer30HV3
         tsk0h8VHG0S4kBJjr080Rf+Oh+iHIhpxQMUnEldygXaPR+KEBKdhiMdibdCPnW9kyRb3
         w8Opj/CXVh34CSWkDdpj1MzeemdWiLUcOkX+57T/LKyi7TreVPwGbLdlvEnz1Xpo+qUR
         tJDzY41tfTcyYT4RCHmfVJAP1pI83V97NMbwgQn4lV2Ux8bR+mzZqH6BUAlR3gCjCWsZ
         QuOYoQEan+CuFy1vdgQ6WylwMI3aqeQDcgmA5HNpdJqawUm/yRrUt44/VPGVl13tmePg
         ISrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284322; x=1796889122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CB/GJNzoilJrCoU5zxTY/fsJ2aG3qDnkXWC3VRVoVU4=;
        b=ggmdwKC69nLbhS3N7PaqGwmjpWyVXVq+WfZskX55I0/cyArXZCmIAVv+nLRs0PT+uQ
         a1e6BfkAhDwYM/meBsAv5F4932TNqVZwlv8xGJ3cyvhHhFqAzMEal92jVg5AAbTrha5f
         45FGN8ddGO1i29Wt5EWBUzkAvU+5Te1EVg/pdSp5cMc942G6Vg2B8jCOMgZNT47mZb9S
         vkimEUGfIN7XzX6rXpWXN8bj9FaOxKdCqZhm5iYpRsJDSTUWnPq57LvinAsTQptTyLE8
         G6PoeKHpDGrR+ZMaW9uIHCk3XHAWLBUDusoY+AzolbwZzT/qNClEr1p1PUWCXkNJT5uK
         MxZw==
X-Gm-Message-State: APuU4Z+68D8lDuhPya5OL4zb4Kga/uq9PsjX1VVH61taNMA75V8O/3+Y
	kSpm3QX2AoWKihkHZEcxsOqhXw8+XgTRr76cwdp3gWw6/AZTmZtVpsdBiizh65kZ
X-Gm-Gg: AZFdTZeAwdjzdP/XQ/4JjuUnedd4BYRDxY9tyzUI2sfqp9fzSvpBrDR+sUpBDpDiE8Q
	WxKWau/mP9fTD3ZWbXNScYmZ+IpYIgjZV13RJRUVXQabIJcYy3WXM9dTu+YBc90bySVSrh212KZ
	xhqTFSihjEDPaVC0/4dqtMm62WP4hy06ULf5NgUaYMznL/QjePu97cxpmoMphBBftXB4996YjBk
	7I8o79oyUEJhe3I9Ko32kamBXSRLK8fcbcBxxhH8ebXNJ9HWEm/9K2g9zEEllFsXgC7NEvxvhu8
	yHJHyfl5RhL/TbJQ5gg9vNIgqboJxfyBEV371WoV1PKtzUNEBqayQZKrgjJVbTx4Qm/FtAkYnGv
	FeS8+x3ZTgfbsfo+4HGdMQs/Cc+GQ7D3l7ibU+ASi4iu+SIvawn3uyjrYyUkq0zZgaXegizjOOF
	kJqlludk8yppZJ+K8Zpj9JzFpuxwWW0dfkmsCFP0vr556/DC+XsndEFLkqsvqR9Xi4Ln/8Ot+A7
	qb4vNHkU67MwxyaUf15tKmhtCeyX47xop/+xBk0H9ATiAFr9sC95fcnP+yb+mrrpPWpJU939TSZ
	WMKj7tJB/B8xQZL1JrfZr+Xr9Xu0Oh0pngRdkkMsdKIhCC0TWsY/8pOyzIEVUOfAY5iewamxPav
	BDHtjeLbS03EmS5bozFN+6xNdLO6bYnUeOsJilOSb9lOEVCdUKi1d1yYZmGUrR9TUbVuRKHkauc
	nETrdZGbfQFWdP5WzZ12kBwoB8bN+7IcL0FAxp6Moq/rM20OVUR4wkD5Wfc9gTTr6zBT2B1b8ic
	grBGZE+1tgB0UUAby0EVtY4cLp21LF+3XI/X9feTWHZRCPWlDhzqnBEIruFbiITH9R/yEMO8EVf
	trop
X-Received: by 2002:a17:90a:e70c:b0:3ac:96a3:77d5 with SMTP id 98e67ed59e1d1-3b41caea948mr35528729a91.36.1796284321639;
        Wed, 02 Dec 2026 23:52:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 9/9] python3-tox: Upgrade 4.67.17 -> 4.67.19
Date: Wed,  2 Dec 2026 23:51:50 -0800
Message-ID: <20261203075150.3403376-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133863
Content-Type: text/plain; charset="utf-8"

4.67.18:
- Security fixes for 38 advisories, mostly in config substitution
  (host variables, {[section]key} references, ${NAME} expansion in
  deps, multi-line INI/TOML substitutions) and masking of URL
  credentials and secret flags in errors and warnings; also create a
  recreated environment in its own directory instead of a replaced
  symlink's target, keep the work directory owner-only, and reject
  -r/-c/constraints URLs with schemes other than http, https and file
  (GHSA-x6h3-7262-cprp, GHSA-fr8f-x54h-mj7x, GHSA-w693-j59x-jf7r,
  GHSA-rvc4-v86f-44w7, GHSA-jm68-4p79-vjpq, GHSA-jvqj-vmh8-rh5h,
  GHSA-h3hp-7hf3-v24x, GHSA-x5cf-5q6w-j9mr, GHSA-8c6w-xxj9-xw7v,
  GHSA-973j-cr58-r5j4, GHSA-r896-w2xg-246c, GHSA-25fg-rr6h-j853,
  GHSA-cg5x-g2vr-5pqm, GHSA-rpq3-qxcr-j53q, GHSA-hrj9-4287-r44r,
  GHSA-9f32-7248-w2cv, GHSA-652r-w8g3-hqqx, GHSA-8g3g-cp8x-2xf2,
  GHSA-32wg-pmq5-f6ph, GHSA-46m6-vxc8-x459, GHSA-4ch2-rc75-f96w,
  GHSA-5r79-84x3-f5fq, GHSA-7f9v-qph2-3pfw, GHSA-92rh-4qvm-r7q5,
  GHSA-94cx-46r6-fg4m, GHSA-h3gv-qq8x-xvmx, GHSA-hq5q-qhh5-xrhm,
  GHSA-jj6v-45f9-r696, GHSA-p792-5wh6-qq5c, GHSA-pjfj-p8g9-hh9q,
  GHSA-q3rp-hcjj-58cf, GHSA-qmw7-263r-wf3g, GHSA-qpvr-c299-fj87,
  GHSA-qvr7-gm47-pc48, GHSA-rx4r-9qj4-rx5v, GHSA-v2f9-v2c6-c3v8,
  GHSA-ww48-327h-hvj8, GHSA-xxc6-7758-898f).
- Read a dotted patch version (py3.12.1) from environment names and
  refuse undeclared -e environments whose Python version is unreadable.
- tox -p without a value is limited to the CPU count; unknown -f
  factors are reported and fail the command.
- Bug fixes for sdist extraction on Python 3.11.0-3.11.3, TOML files
  passed with -c under another name, out-of-range --hashseed,
  --exit-and-dump-after and negative commands_retry.

4.67.19:
- Plain tox now honours TOX_PARALLEL and the user config parallel key
  like tox p does; invalid values are a usage error.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-tox_4.67.17.bb => python3-tox_4.67.19.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.17.bb => python3-tox_4.67.19.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-tox_4.67.17.bb b/meta-python/recipes-devtools/python/python3-tox_4.67.19.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-tox_4.67.17.bb
rename to meta-python/recipes-devtools/python/python3-tox_4.67.19.bb
index 1fddb29e80..ab8599f402 100644
--- a/meta-python/recipes-devtools/python/python3-tox_4.67.17.bb
+++ b/meta-python/recipes-devtools/python/python3-tox_4.67.19.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://tox.readthedocs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "8b170aa8d97cd3020f221fb876902aa70878b9fcbdbd1440ab3a33502b6c4d4e"
+SRC_URI[sha256sum] = "b9e57faab4f49219f65551ceb13e8c2df827b0bd4069e9f9ed6d21b899674106"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
