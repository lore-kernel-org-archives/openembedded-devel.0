Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8644.1798599034600394565
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eegpzeTp;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16096728eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599034; x=1799203834; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FXTor2zuk4ZxnFAq3wzMVXafbGKqkljDH5vwsxIKtmo=;
        b=eegpzeTpXzwAXiqb9vHvORkI6peS5Cu78fskp1u0Kpk2AkdpEurXGsz9Z++pvVW7L0
         uI4l1UFOpGR1VmEyJEmv45RtcEOYntZ9cWQJunLJv2mqyawNpf3QiMYzpQ7sI8X0ddyV
         F9xTBqnLx+wPMGkdF5rcFvXtp8dkyIWGaPMc9B212pp4iLpbmzZNQIJSY66KI9viUOo+
         nktClx9UMIdGyFKAg8wh0w+tXNo0aIaSumzXBNtXyAxwRHpENFZkRmDBUZfRsX5Gc307
         SYHhYY4CY26/zWooeHAGRewA8pTTuhRqcowu9xVRRQ5puhtnRhPRcOeN+MtsEbglJaLD
         9ENg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599034; x=1799203834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FXTor2zuk4ZxnFAq3wzMVXafbGKqkljDH5vwsxIKtmo=;
        b=eKpNwF5QcGmoXfihrcguY58iUw/jdDRH0ds8V5SMkhNU3OEC9qLUZO0pBh6F4iDzq/
         qYbmCbbUd1qie/aHzEsYQKBMkgqhPWk+PK963X12SQ3P+6FPAYF6IiBBf5u4/F3FWanb
         S1L6tUdB566O3aKifBNh79k8Zb2j7E7UTg3drC3ukLKGCkwetgSQwZba7zQGljPvmOio
         zHWEleMkTU8ImoQLTy7JcSts9qUwOV9sXbEJ4ObbQtsxfvHRovzwgCs7jLWRpeLccR6y
         7+Eay0wDwZkz7fuueUeTKqot5RkVM8dDKc/j7V9SVMqzho8nUqkza4vwBQfP7bDOEZb8
         hn2g==
X-Gm-Message-State: AB4q+uEZ4daBcqUtirZ0eqKlo4bnFWxCF8RXxFhs9RF/CmVcN0YaiDZB
	W2Lh9k8Yr9jXN6NUcNPC0BYRiKHkMfk96GTmn6n7j0KrgBmYK6ZW61Y33zAvLSiLugc=
X-Gm-Gg: AZFdTZdX4bFL5lMInG1OE1E+Tehvz1+dY6rmvuTFRVJAgtk9USUfsf/SiqIotrJlL8y
	atgxevmSf5K8E1f7wGvE7onFdw6p0bCIKgL2UFST4RrlEzcsJFC7nskjYCa752czosfPHgfVfTJ
	VaNV8gv3iHh8nyaTWKVbiOBiwOKgmdXW5ER4R6uCi2dJK96mEXtmVPVzFfHHsyViVkXEe02RQH/
	h3eQ3bgao8cx75jcLFiJLh+9fy0Y9MrRgC+1vIZigzqCZ8v3CpSiLqVH2RyBAkRUdr2RAMzJFkw
	B2ceB8x7O7kuzbjUeEQjBxi331cFnEwB28f3FtWkZnkkUiFYfUtnfCiH1quJskdeLvW/RaCZtPD
	o84m3/LKnyZ8Arf0S8AUOfadDV888Lh07vmeuDscgKhWKVfErUeVcZkv/gbiE5740ihUqrl11Yr
	tPV2gj7v05Rd+45fi12511+cYFKS7OxF2DKPdIrzG+R4EfoqOsEBTwgD6wiigP55ogSx4dvAp4j
	wN9HPpk0GdNWCmUfUFKlTuIOMZQwVX58xvak+GjG8JMch1EopqXx777tPVvidHyRGRl+Rx03fbS
	vCRIjTz26be/8g4GfZDieBNVdDL58to9OLyFHLx5z9zljDzwv5NeeNO6kVcqbEIO8UZkQ/P/deO
	snLqwscC58WqVdVJa+oy7Kte0+msSzaTlFQN7fJb5ANVULQsfcw4NALbPLWQZzxg9k5mYZ2MUaL
	M8RCqFeEw+o5bQTOJd/RoaAi3NLy4ITkjKIWIoBiaaGnzEGtE1rSG+rmWoDo8Irw0434r7mgxPO
	kwqgKzzgPeHipMe0vC1/kBW47MrSmHr/uvblUhT/eaf7HzMQh8try7Rui/m6sK/FRJVxv6JKSx7
	oP4p3r1nzKiTElSW1Mr3pKGJfzEXTKDQrHf9m/s=
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr36747897eec.11.1798599033978;
        Tue, 29 Dec 2026 18:50:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm36914816eec.19.2026.12.29.18.50.33
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:33 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 5/6] tree-sitter-cmake: Upgrade 0.7.6 -> 0.7.7
Date: Tue, 29 Dec 2026 18:50:26 -0800
Message-ID: <20261230025027.67153-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
References: <20261230025027.67153-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135159
Content-Type: text/plain; charset="utf-8"

Parses bracket comments that contain "#", variables with spaces or
parentheses and nested parentheses in endwhile() and endforeach().

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{tree-sitter-cmake_0.7.6.bb => tree-sitter-cmake_0.7.7.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-cmake_0.7.6.bb => tree-sitter-cmake_0.7.7.bb} (80%)

diff --git a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.6.bb b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb
similarity index 80%
rename from meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.6.bb
rename to meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb
index 5bd346007d..a55a095807 100644
--- a/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.6.bb
+++ b/meta-oe/recipes-devtools/tree-sitter/tree-sitter-cmake_0.7.7.bb
@@ -4,4 +4,4 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=890ca54f377bbd88baa2280077889dae"
 
 SRC_URI = "git://github.com/uyha/tree-sitter-cmake.git;protocol=https;branch=master;tag=v${PV}"
-SRCREV = "a3ec2b2144daf7132e7ee824d8cab9610523d10f"
+SRCREV = "5e38efc070e1c18c494b372cbca3472fc2595d7c"
