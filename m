Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11598.1796296477779861096
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:14:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iJKbvyc/;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cded3aee68bso469106a12.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296477; x=1796901277; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CkcFfLePpj9+rnugIm4tAjo6oUF6MFtvQwoW3Vo4U0Y=;
        b=iJKbvyc/SoqnOIE1P/7YWLB5pmdk4DAsmPa5RTa5iw2jGUf5A3nHlRBPlQazrfeD84
         abMOrb61sSSRy9VYhKG0dcfvDLTJ4h2LefGLTksitc4ml3p19myNTd+wF52IgxV/xSRT
         1ToYuzgdNS2fItg97SKyYf+LsjMYn4vFKNVSGUSAJ4EpK7Y55Ie48k+GbSoHYNNGqfEV
         7B3NDzlhqUo9QV0MrrM83HGgL4JrHifkUUQdPYq5Y+ZdBurvX6n6bTAHdErHybjfuBjL
         gernhK8oQesfxVbN3GVd/MfnnnIB5MEIsyx/56swjFe72eEsOzKKEzwt5yqpQpnh5ySr
         8CrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296477; x=1796901277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CkcFfLePpj9+rnugIm4tAjo6oUF6MFtvQwoW3Vo4U0Y=;
        b=a0gk7t0vG84kojgjPE8zoQZFJMGQg2dzwa+VTGq8SwORkwzEG4+qUka+L6dWN+VhwL
         RnwAA5JBGfimfhwCuPHZiidoPv7qo0+tdhv70uJfyQvmBn31ANkpyIvxpmO91HbPgxek
         GmH4p9QhgMSQsVl68nKBWK++DG2q5saDAgS9IhECtVsyrY1U27CTV/B0TMty3H90C+oY
         ZcvhPlmHv8JO7lMH9C6AtR2/qCBz8w7dOmopXNKbyc5511iVbye9A2NwR+dG0qx26YPS
         Qi92nXWgcicUFk9BA9FdP6IfvifsEXxyqYS4W6rUyCTpquHNqgylqQtaQ6J2+BZwsEll
         7BWg==
X-Gm-Message-State: APuU4Z/LYq055jMQi6M9ItodQaEaSJtSpxE1SE4aVon0iOBMFSw+pHWN
	OuIFadKfavdGto67EphxtCiqynWuwYjLbq1kBnUiP4b+DNocSirP+pqTOaXRbKuu
X-Gm-Gg: AZFdTZc+VoNYkC6HTiqEpY1OaVFLJZqy5oclI1fXakRGw6/pTDOAb5i3DmNP04NGxgV
	FdyK6s5o6Q9ZucyNQQ9ZxDOkMSVCC5qziMsoE01iBtPx6jzZ/PO1KkQJqw0buQ9bESgRajF7d+K
	3rVCSOBvhXezpV4vND0O/y6qnBHvPLlXqWCypbGBqVsXT9Xptmuwtd5d/ZdPjyuAx/w+5nhq02E
	rRiNbiUE+KLBfxtVL0TJ/Bqmv0+J9TEZfkpPJpjQM4z3Rzrh+3pyZncXwo1cPP7W2t/0MLul9r/
	3YKCnaBk5rH4Jsbll2u22Dq53XUnBTybiKQBycwpZbCj5l60snyTsq/AMEDakNtfcOa0cu37S0/
	wFHqkRO2UBcld+07mhTiaF5Dz4TccwEQW5JIQs24dSZ5lE+ukyhPtRgoNxJ8sn87bWkxSkeg9gS
	JW320Z9dakML9VBmsY7HjIKGT9hWkHCQyLvs2XZkn7OoLb7/GLPEHrHbc/AUNq4MmtijJCObXCX
	JR0AeS19bU655UZMcez1dZ1wbc2QKrDNXyyg0viMHj4jKj/1mjpzHmr+9KZR20ybuB0B/ucagd1
	F4TMpU/rLrJyClc+2uiiPSpBfSsCs823CK6kIGgAPSuIc+6gRso4JEiizB5cTD08G9f8XSuNOo2
	R5a/0KAxYrquiYz+t/c1W4A==
X-Received: by 2002:a17:90b:270c:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b5cb87efb4mr1097692a91.39.1796296477065;
        Thu, 03 Dec 2026 03:14:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.14.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:14:36 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-gnome][blacksail][PATCH 6/95] gjs: upgrade 1.90.1 -> 1.90.2
Date: Fri,  4 Dec 2026 00:12:37 +1300
Message-ID: <20261203111406.4182597-6-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133896
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Second bug fix release for GNOME 51, with code coverage fixes: parallel
tests can write coverage output to the same directory, files with the
same content are not overwritten, and a recursive_delete_dir cleanup
failure is fixed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9a4de80adbd2d8aa1bf7e0c53862f6dc53a033f1)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb => gjs_1.90.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb => gjs_1.90.2.bb} (95%)

diff --git a/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb b/meta-gnome/recipes-gnome/gjs/gjs_1.90.2.bb
similarity index 95%
rename from meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
rename to meta-gnome/recipes-gnome/gjs/gjs_1.90.2.bb
index 65f737f83e..0b6669765a 100644
--- a/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
+++ b/meta-gnome/recipes-gnome/gjs/gjs_1.90.2.bb
@@ -10,7 +10,7 @@ inherit meson pkgconfig gettext gobject-introspection features_check
 SRC_URI = "${GNOME_MIRROR}/${BPN}/${@oe.utils.trim_version("${PV}", 2)}/${BP}.tar.xz;name=archive"
 SRC_URI += "file://0001-Support-cross-builds-a-bit-better.patch"
 SRC_URI += "file://0002-meson.build-Do-not-add-dir-installed-tests-when-inst.patch"
-SRC_URI[archive.sha256sum] = "05ceaa80f48e3782e5c44938572fad863e02b8c4a6c55657a99aa81db8ce9efa"
+SRC_URI[archive.sha256sum] = "f52c8e3d4185a6436dde44f9f2311684c9afa7eb68a5b2a98e3355343ba6f261"
 
 # gobject-introspection is mandatory and cannot be configured
 REQUIRED_DISTRO_FEATURES = "gobject-introspection-data"
