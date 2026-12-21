Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51518.1797864958844866360
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Yt7WBQ9L;
 spf=pass (domain: gmail.com, ip: 74.125.82.53, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3295587c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864958; x=1798469758; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QztJ78H8p/5SmA3BW5CPH9th2gv2HR8eU/SRRxPsFgI=;
        b=Yt7WBQ9LOBsYPqtrRAvQBLaNHM4hZ8G2Lc9/648PRnZ/evpaZPx0dbt7wOwRtmonFh
         zFlFU2/a9NECze6/NZeqXa472CwYKZdp5UthAKRmXQENtmzbkLiMorGPObUpQggmwaBt
         4jjNm9ToqGeEaxglEiqxkqjcpF+nLOIctTo04o9biU2uHA0mb56yBne2KtZX4CEv+KK7
         Wg1DsdzHBLO0mz8i2b9ZsilxOhoAR4xIdURD7MIygXynV5pBxUph1rroXz5jEZijFTtz
         f7X14vnpN37/FU5gcG7QajET59rhM4gyypsTefApGYwqqWGq2DBcdm/nbxZaNTluMVJY
         oDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864958; x=1798469758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QztJ78H8p/5SmA3BW5CPH9th2gv2HR8eU/SRRxPsFgI=;
        b=XZiSnca91aH6KOQC5a6a83cc1JeoZHA5PqW3MnyrDGyWYF2puhCPkhJJepWC9tI33p
         XREPDOijoO6P/O3B8d3BQj3oFpvIQZxlnZsKLVDW7yGi7LJOP4QFwOAG8nSF4Np5nMrC
         MON3nBAgPDL3kbtKGwWQRYGiarqlnpsPc4UccZ9uRmsBE36q5ShhsnucViyNfNjqJJui
         KF5A5umEMeUhE4T95D1S6f8OGB546gQ0kMAaddUBbutUiG1oRkg+uAPBU/1HKkELBx7C
         j7YDDrXHw3RKr5TgtPvmIh684J5Dbn4tmMWSs9DTeNOujlVm6jqIIFOsQn39HDZ3W16x
         Ya1Q==
X-Gm-Message-State: AB4q+uEg/Ie+RWq+SAdwnRR5EOKZiUcy92yn24lHEHqfTejCiXIHdhqi
	baTwzyYTTxI7mxA2wWUQ9dT268kpMLFqkY5hAYWmerEDz874M8mlirJIYaBNj9BSvCy25UOH
X-Gm-Gg: AZFdTZfcOXmC58hqKr/04UUxsWvtj8RFpycvuOnaKdvy4SfzTl4eZ80M3D59QaGgBGa
	3/CjASciVk/Autg2ZG/hhO/HfdExYhNnYXZrX+FCBwh0VjISAJ+8312/J4fx7XbKMRpy4ftLEE7
	4dxqASgwBjuTJVzCey++RBgcP76kIZ1id233MBwunjbs/rjzRZP0C/M0KueR2jDmK/nq5XV/pK4
	N7vMip8g0QgXZ0f8mcTCqGnGZZ5QJDS+uNJvppXr3dWGaEOPQIziLpinG31EHj/bsgNYQqW/7j0
	vCNiQHNDNZKw2S9a5kX7nAI4vRsVd0sXqie+BxBNQ457rG6ZmxFpVvfn3qFmq9AZFruyRvwbNvU
	C7xL110A0XMuZZhUe1rhf+DyBxW2RYNfFUZsRoE8YUwbP6PS9jTGCJN6KlO+B7g4Ld2J6l9OiKe
	Gqovpx4fkgpD/AXgBvm1xJwCRK169dbmJ8I9AOBhEOOJlmMmaGUImHhN8y27rUDcRoipoDX7VJA
	J5jLPN/NDpJXna7YWW3jD+QJZQF8EEP8SXMqxZHIZzrTKi83glQkMSiZQjvr0JAWNRqYVaU5SNL
	hRG/rnmBmBe0do/axrcF2zXyHCgtouUzCt8oUTKq2ZnuswXVkOzoPtI5EjbPy2x6Ax+5z6DxCpW
	CP/vr45rZkH8pFwegD1xd40MUHuFJuEum+ZnH76HD+jx3b8VKmNvxNLDrFHwcWynnQAh+UoN2Qv
	FwL9dJ+LBnjMQSnX7QKl9y7ob1wUcHYUVZ3H5X0k/8Nb06LjKiATSEntpepTM5PjqfZ/Wz9w3Yk
	XFf79rGlFOjsv+RvpgvyAOkcGwXKVmPu9Pq2+eIea2NCxjFYljuIwkgRHO9eWf2f8TsKljvwWkL
	ASNX69YtkAa41kQkdYhU2enL0w==
X-Received: by 2002:a05:701a:cc16:20b0:1c3:8010:ee2e with SMTP id a92af1059eb24-1c38010eef2mr4191102c88.11.1797864957962;
        Mon, 21 Dec 2026 06:55:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm29634474c88.11.2026.12.21.06.55.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 2/8] libtatsu: Upgrade 1.1.1 -> 1.2.0
Date: Mon, 21 Dec 2026 06:55:48 -0800
Message-ID: <20261221145554.4042684-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
References: <20261221145554.4042684-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134765
Content-Type: text/plain; charset="utf-8"

- TLS certificate and host verification is now on by default; the plain
  http TSS URLs are only used when it is disabled with the new
  tss_set_ssl_verify() API
- Embeds the Apple Root CA to verify the default TSS URLs and custom
  https://*.apple.com URLs, as most Linux CA stores lack it
- Preserve the optional Rose live nonce in TSS requests
- Check curl_easy_perform() and plist_from_xml() results and fix a
  memory leak in tss_request_send()

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libimobiledevice/{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/libimobiledevice/{libtatsu_1.1.1.bb => libtatsu_1.2.0.bb} (84%)

diff --git a/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb b/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
similarity index 84%
rename from meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb
rename to meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
index 5eff8c8693..3661dfe16a 100644
--- a/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.1.1.bb
+++ b/meta-oe/recipes-connectivity/libimobiledevice/libtatsu_1.2.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=6ab17b41640564434dda85c06b7124f7"
 SRC_URI = "https://github.com/libimobiledevice/libtatsu/releases/download/${PV}/libtatsu-${PV}.tar.bz2"
 UPSTREAM_CHECK_URI = "https://github.com/libimobiledevice/libtatsu/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
-SRC_URI[sha256sum] = "18f471f131c1d55ccc02fa09565d870030c6ce92f737b89fe1b3849941ebb303"
+SRC_URI[sha256sum] = "db7aa8129d942ab176391eb8e175f7bf514fedf738adf7a757e85025bbf28796"
 
 DEPENDS = "curl libplist"
 
