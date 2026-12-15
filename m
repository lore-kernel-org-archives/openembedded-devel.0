Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102483.1797348433659665217
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cR6Os6Zx;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so979216c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348433; x=1797953233; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPHbgsv5fv2FqW14h5a2pAD/YQWB8RnEBEKObJdSLbA=;
        b=cR6Os6ZxPNRvgOA8fx7wsmCqWcjHCSV1+h7brufsiNrHpACOuAJeiU0XCXG1Lo4WKD
         YBvgxUrX9GlhrRxzPPeeEd8WPOdpgXi+ZMt9G9K6Bl2BdIVUULmtLk2T86q1OZhRdr3M
         B1XU19znVbNTs/BnADq0phLAvTYEY4Hr5DdG1RAm5oG6EHNrwLWFY635z0TqtZ4lmHq+
         d4nVE42kwTlOOyh5XVSR/xBswNmnumqR2oc0eqs34dfvkcvSvsom0/7rAO5lT9fjpQh7
         BAyns92/SnoLn1N3b9uBTP2APszhnAOAFtQ0YiaXgN/k0I+nkI7oyW12Q5+pGbevH3c/
         vs6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348433; x=1797953233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPHbgsv5fv2FqW14h5a2pAD/YQWB8RnEBEKObJdSLbA=;
        b=kKIdztgOxSqBMZHqtMPEqR2Lh0iCC+pht5KuxZswl1pQLUNmyfUGawtYm/mNt5RA2G
         In+Nntt6FiqOMYH2qv6W5upeEfc9L+EPdGINufCNyn103TEb33fgdi/VvMJqCKJ0y1+3
         N7kNEEbLgxsnF+J0ExDOJSjCBxJ80ra9foEV6qcEJe+Bd+ALz0QGj9i2Amb1frbxsFi8
         2Voj7y4Ge/2ddXfekeBnnbMCds0bsF4cATLZLeaMOwvVATrzqJC8n7cbtx55S7ROdWbV
         Hge7K1qPft4CFhSPyH83TZwR9hEqc9DqWETaQwq0ExM7WlMPAD1xnU7IZbxn4/wqOAui
         ojHQ==
X-Gm-Message-State: AB4q+uGm8+HeueeSVzjSxBUqD051jYhweWSB2mhoklIf3adiRqXnb1pX
	Bz1JI+BkOYt3wZM9b4DDgVzhAecGaV21708SjKSLbR2L0Er4tHml0KZnD8pVPqneVls=
X-Gm-Gg: AZFdTZeNiUJbFrUZjz/8rQX1lhhLCBujSLlLzn2VT8muM7dUGVvROcHUxQNNrAxrgRZ
	7tAp3Xwzpl8PdhqOrCyxjW4LWwsZABJc/kfdU+utpt97j3IvgDIsCBAza7htcYGRuL7bq5NaJEB
	D/l0M3Y1OgbI221Csoy1gIYG/kJApcXd9uasQsTLRxYooj000Ccsww4ukGwwzFv30GneK5ZzPlM
	Bv/t8BBlrmP9BW/uAfgwCXMhwTdjE9mNSr3aw+G5SMYvYXio1l9sqFlwYfMRmUnCasrMv+Wh0ar
	34HOLrW5m550Ab6tlAlK5i9Hn+ezmxeiu/fxpzrOOfyWpfUO5gSV5/TamBse10baph1tAjgZyAT
	1fvBiH8TLud7oHuFmb462ThiDQ+d8XujqRHE9Suw8X28P1pGPUSEzMmcwrAdz/slIzE2hsIsq5I
	7oEuFGQPKSFy0qu2KF1Za246gwSEMYkxjCZcuYK/Vy7afK5MFB5uZ3Ln+KZDtpFW06eczl0oQwK
	1Ay4iVSmwWQga0pNuCKWEO5Jk+YaOCPnLyeO3eyMSAovRp+BmxX57ZVJ2/ojECKh/CMFFALIbta
	FtGqVPkv9nC8YYKpRk9QdvMEywHAajt5eEBLtS4fXQBh6nchB/hKTOkNVd4GLq/7DTkClP5rQf9
	7plhXOoluwmDBQB8tnuymm/N+uKYhHwK0WEuJe5dZ32NiMxR6kXh4z5hsG7bRjYJegBvse0Sri+
	Zfpd53gX9Op8pkpBtgMXsKRUuNpApmdCSFN3TOkRbJBmXRXrPl76ep4Zt7G15BQ/QLyenHTxnlb
	ysPrUW2gV4LKOfA2V35RxPis+YmgqiZG6KKECmnBLUAtkyY7uZzLq8Skt80+R7hd48+WtqpUs5X
	61c3GFpmCDOnrkmeSdiHp6XGcp4=
X-Received: by 2002:a05:701a:cbd0:10b0:1b6:1e04:6f2 with SMTP id a92af1059eb24-1b6250e244amr7787038c88.3.1797348432867;
        Tue, 15 Dec 2026 07:27:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm4539831c88.2.2026.12.15.07.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 2/2] gtksourceview5: Upgrade 5.22.0 -> 5.22.1
Date: Tue, 15 Dec 2026 07:27:08 -0800
Message-ID: <20261215152708.3934567-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152708.3934567-1-khem.raj@oss.qualcomm.com>
References: <20261215152708.3934567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134472
Content-Type: text/plain; charset="utf-8"

Stable release for GNOME 51: encoding fixes (UTF-8 paragraph separators,
CRLF split across reads in UTF-16 files, embedded NULs, converter
validation), highlighting fixes for empty main contexts and the current
line, GtkSourceMap scroll sync, snippet and completion fixes, fractional
tab widths and counted Vim motions.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{gtksourceview5_5.22.0.bb => gtksourceview5_5.22.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gtksourceview/{gtksourceview5_5.22.0.bb => gtksourceview5_5.22.1.bb} (89%)

diff --git a/meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.0.bb b/meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.1.bb
similarity index 89%
rename from meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.0.bb
rename to meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.1.bb
index e3c485abec..e0b2238568 100644
--- a/meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.0.bb
+++ b/meta-gnome/recipes-gnome/gtksourceview/gtksourceview5_5.22.1.bb
@@ -20,7 +20,7 @@ REQUIRED_DISTRO_FEATURES = "opengl"
 
 GNOMEBN = "gtksourceview"
 
-SRC_URI[archive.sha256sum] = "3ebce33c781e65590a450ecd3ffade480d8e3135b52ee996f1620d6c7dffbbff"
+SRC_URI[archive.sha256sum] = "b06b636c44e6bd6381ba7f9f737953492b1ef493ab2b18985426192001bcc2b3"
 S = "${UNPACKDIR}/gtksourceview-${PV}"
 
 GIR_MESON_ENABLE_FLAG = 'enabled'
