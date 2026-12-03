Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11807.1796296528692184249
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fu8ygYwp;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so5327409a91.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296528; x=1796901328; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pcWzQRq76ag1Tl35jh4HBGyfgA56VSdlEoDPdfS+6XQ=;
        b=fu8ygYwp0fHkOSm93vnIb/UpQxU9xJEg+KgPM7mC5Ok3QvcZkoi0Zzr0Clq22MmZP5
         7HjMPNgjHdqhOEw9gT1tOoSfslkN5TIN3yWZxv+mt717IK8vBXap4W6rRfXySqriX8zJ
         r23RH3tTw5ZsjS8DeE/siyeaSNLtgiiMCkrZIE+fCRzqJyp4XeMETPKXYvlvQRqHsm3I
         ugBNEcwBUWvQDEvJoLrLkv0xD52invYbkIOfja1Q4hky4PhDd/N2dhg6Kehye9nX03Na
         5Fv8AMll0XZH0MkBMXpvOdUa3lvm0qnX75OiyIHWD4nnw/oRxA7MKxrWPfGNyqxLdFml
         mR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296528; x=1796901328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pcWzQRq76ag1Tl35jh4HBGyfgA56VSdlEoDPdfS+6XQ=;
        b=dhEW7lHhkCiW1te/aRP0KV0O34ZC16gTHwl1WVM4kgXUTtO3qTm0ZKXRZaQFK5Oypn
         O2U/2RqhNd599jaopmHkoIqAwHnp4uY5LQVa/ro+DgcQB7jta/1311/wbp6dErdhHtzU
         +i+jFhVH4Y1xoG3AzNc3ZacX0UmZxxw+t/lm74tjbdc9Gpgda80VBPQddKKxNQ3iFVab
         8WkWdNCxKdVT9pE4p8D4xMncYLSsPQ/9B8kmTgvkL+59bJN1UaDY7TOKHAuZvvXewWSx
         dUSG0rk77hL4wzq3OBGX+DALRIXE+DiwWtucSubH242LBUgRrbbFvpT9q1ebGjbnrLWb
         ussg==
X-Gm-Message-State: APuU4Z9wnXOfI2x3i6giP3Sk7hScKZTp+4DCX1Pdvu2bBYE7XjBuaTYP
	mbgsCJ/9PwWOjgXcoxRM2A5O6qDf6cLuljxPJPAYZ0Y7N+fjJ+uxYyOlqIAzONUE
X-Gm-Gg: AZFdTZeoJ7td6YZ5xMtmVThQfff81dlyauWBKDRkiN86UqDi/pIzQ3FUv78ohVBq2FQ
	Sy3iT8N/Uq28HvB5y+borbA2FFQ+CIP/R3TA9zE0Z3eBr84NuLfE8Lr+35s70D0hPrXx9apQsmf
	gYWyUTfJsEzyTgrJkRtzG28q0EYikuQLaI4PxUBhqBhmWzguQNophOqgmJgPus34mwi4pGACG/F
	g2G81wB2JSMsBYcpWezjmQp9d/9GyDnOK/D7VImDUlD+lsaBAIVQNPHxw1tOQcgntMG+RyMuYeO
	WpzMHXCHfB7ADjw2r4lzgcFXv69pTsPcqHyRlVnraikI1UFk+ZvW6ldgn71LxBnG9Mve1f7rntx
	rRobDhU58wZMi0XBjhAaK+80ogQUa7HtK71DgXTxoog9ZC6QwNx51Sd78HPuMRjMgyMqZiLN52X
	Ugo364/d47BMoXtDmP069FVa+dh6JjRgha0SnemzSgAGSBlK70Iydo2C2lO1W5DABVw+7mSng20
	EQ49YMr9OkdNeEcHeMcSKOQQWdX1iu8dXDMCv2FtEOeDiRB2ZEGvPahJEyXVrYQ8eddRc3P+cdW
	EXtP3z4wpCNpGhVIOwwLuADdHmMivAAhFQlLER/PB84+DOf1ijfIUB0pDfCYW6BDZOfRtgh2yab
	hiZwyoTIs8RMhtou/Cen7EQsrDhrYbWYfn4Cwg1Aj3r0=
X-Received: by 2002:a17:90b:1dc4:b0:3b5:7d1d:8847 with SMTP id 98e67ed59e1d1-3b57d1d8f4cmr15022188a91.52.1796296527994;
        Thu, 03 Dec 2026 03:15:27 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:27 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 23/95] flatpak: Fix upstream version check
Date: Fri,  4 Dec 2026 00:12:54 +1300
Message-ID: <20261203111406.4182597-23-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133913
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

The check reported the 1.19.x development releases. Flatpak uses
odd minor versions for development, so only match tags with an even
minor version.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 29e9a9968eb30aa1404a81c94ecac2afd49f2451)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb b/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb
index 74bfb89e62..3b1bf63014 100644
--- a/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb
+++ b/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb
@@ -10,6 +10,9 @@ SRC_URI = " \
 
 SRCREV = "a02d0ba48abe9aacc377de15699e5d8c024b5669"
 
+# Odd minor versions are development releases
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+\.\d*[02468]\.\d+)$"
+
 
 inherit meson pkgconfig gettext systemd gtk-doc gobject-introspection python3native mime features_check useradd
 
