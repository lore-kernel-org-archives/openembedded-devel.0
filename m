Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36150.1796056359304109233
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Gnrbxhpj;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386b8f2f671so6255516eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056359; x=1796661159; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjydwJZgfLq3r8WH2abzu2XrghKXNA0zks60ulMwZBc=;
        b=Gnrbxhpjepg7XkzDjPZNBFPlDGgVm4FmZa68Jh8ceuPP7bsi6GU7RnpUeR7DBBIpLW
         daJQfBWiw9MnIDvV5R++7FH169KQybTFrznJEKMgXCZFrsqDBIG79zeAIintiLNuPslY
         E6/ATV3dUBq6wZwy8xniz2HBrwx+mN7SDzy7APmSSSMGRPukkFAV3yyigo4DTDcO3KbA
         zPG75EKgLoiCp39y5HNwALkZzty3uBn0yB2tp7pSPVNv3CyljqRMGOsMOuOqMS1TBH8R
         MM0zq1+pV5Popm6b0DCvIvs+JpvW868UCi2tMGNXM3q54val/NtBwuWvnpdzxlMSzYkD
         U4TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056359; x=1796661159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjydwJZgfLq3r8WH2abzu2XrghKXNA0zks60ulMwZBc=;
        b=MfPakdgl5qkXkz0X6QpcTrFDA5BfjjHjGqJxvBPHnaUpgEtoh7ND5yazXb4QuClV2f
         AOX1gp0J0JmqYyO7IiNoqAxQmiZWNhcbkrzziX4FBjlEtM6QRejA5FDQmOyg/7CrH5J5
         4xro2GMJM0DrNZAq+qDXdNfPDWaWyM9oS78omu/AFkCQL1FXPuBeRYFZLN/kD95/PGKQ
         CV80qUGiu9oNEoaXtJRXvqj8dFnt/bbbnUbygucjRlMvx6/gAc8bdwoedi9QLYy8zgjg
         JDQP9Pb/Vmak9tDCMffsf9jWUo7boKAJ7EN8ZMY8RtR6MDUHkntuznpgD+RFehArfcEs
         8g9A==
X-Gm-Message-State: APuU4Z+df1rEFbV4KdPlO5YpCeNOUDVKg1lIMp9qOrNBdrPQtfa3fVKV
	G4AVOH679bXxdY9G+k20n1Oa+WT1hDi2kE7GQ2WOua0N04x8FOy0BJyewitsfPEF
X-Gm-Gg: AZFdTZeL0zVZU1N52wH1eGOW7WicTCIBMv6IRX96dKLpxdGfv0I2NS0v2+9ibk/OFMZ
	iagjKarJwlbp1zUUg5pvkpxwzaxu4oJYFuYH12xOjINorB9z1Moy3gIjjF9XYIfsvEgP27mo11v
	SFO7/wk57QCypwtA90IBQbI0hkLnx9X/NG5nbgkyIlbQvvapANmbLc3hqrKZjS5HPgv06r8uU8y
	sC9ZnhcBYnNMillb3NaTqDctyljip4plCbkgqWIjwS0rsQCW+mB3DQtXTaGgVzsDZDwviUtKn3Y
	YO1lxsEXeliht3OUahV0je+s05TNHxFoHHHci7uW45DAki/upArtrf68OgPioqD1fYakhex0wLy
	Jf3i9dsSuo2o47Au4KcGvWjHtbFSwXTvhVWjVpAt2Ip78BzpTHddEANSMWy5tHDNWqlicOyzeI3
	4RYdRYr9eB3MZEitv1YsUYP/Hq4fLZs/CfdyCJlfBebh4q03leF/EdjFBdmu+vHmgmp4cmnDNJS
	bAyBq+LQYc+gPLm6zvLH6QmF+WgTC/DnaW/Uz8fLBXDQmCTSHrythnex4q20YlS6528WDJIKquX
	67F/EXzeoWzGYBfW1H+swS5U+zAkfgoiz2XPnMh2gXEf2mgr40vCvKdFcZtsUnETugPZ0J4gJYB
	xSI3vZaSAG45LFRY+txDWDWP0M5PsniKymvUPbhIJs6Cp9HqG+F9tepX2qOuUUQlx5ZvZqlTuXh
	4ine8Qe7EYD/9gvJOAokY6iTM0zMqFN6wX5MXbvCqN8AJiNr+jssokKqGEUGWx7TIu9vb5SszTg
	GuU5ziQxmoiM+penU8/H7YszR3W2cNXDuAAG9ct08KjDTBUmWCiEkpE5/xQ84uG7L1G4RrXq6lv
	bs0E
X-Received: by 2002:a05:693c:87d0:10b0:386:b823:d6c0 with SMTP id 5a478bee46e88-386b823dab0mr22622034eec.4.1796056358494;
        Mon, 30 Nov 2026 08:32:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100921455eec.23.2026.11.30.08.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:38 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 2/4] libgsf: upgrade 1.14.60 -> 1.14.61
Date: Mon, 30 Nov 2026 08:32:31 -0800
Message-ID: <20261130163233.1629471-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
References: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133565
Content-Type: text/plain; charset="utf-8"

- Fix reading empty OLE2 streams.
- Fix a crash in the introspection bindings when gsf_input_read fails.
- Introspection fixes, test improvements and general hardening.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libgsf/{libgsf_1.14.60.bb =3D> libgsf_1.14.61.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libgsf/{libgsf_1.14.60.bb =3D> libgsf_1.14=
.61.bb} (85%)

diff --git a/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.60.bb b/meta-gnome=
/recipes-gnome/libgsf/libgsf_1.14.61.bb
similarity index 85%
rename from meta-gnome/recipes-gnome/libgsf/libgsf_1.14.60.bb
rename to meta-gnome/recipes-gnome/libgsf/libgsf_1.14.61.bb
index ea989c1b71..d79acc7988 100644
--- a/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.60.bb
+++ b/meta-gnome/recipes-gnome/libgsf/libgsf_1.14.61.bb
@@ -9,7 +9,7 @@ DEPENDS =3D "libxml2 bzip2 glib-2.0 zlib"
 GNOMEBASEBUILDCLASS =3D "autotools"
 inherit gnomebase gobject-introspection gettext gtk-doc
=20
-SRC_URI[archive.sha256sum] =3D "83e12c36a099a8a7019bf425e2c24af66eeb2ef587=
4251e694431a07d9805dae"
+SRC_URI[archive.sha256sum] =3D "59698b8fdf3db2dae03bb492826168dd9073ff762c=
cc11e980306aabe97087aa"
 SRC_URI +=3D " file://0001-configure.ac-drop-a-copy-paste-of-introspection=
.m4-m.patch"
=20
 PACKAGECONFIG ??=3D ""
