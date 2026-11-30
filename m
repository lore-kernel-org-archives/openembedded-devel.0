Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36355.1796056358130278904
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZcboM85k;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so14093498eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056357; x=1796661157; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PzFybE2bQeo2BBgsf8nrzWSScLdV680PRBE0T3hyCHA=;
        b=ZcboM85k7K6ubFeh00WZ0VZhtpVw62SUbLNWTPIUb4BWBgH8zrgL5C9fXhhYo7Qg/z
         h7m2ryAE2jDDKqr7ZpDhxKY3jNicBqfe7LRAddc1glO3nXoSFCz9FKuus5hUsQx223tG
         0VIUMOjqNzYsGmMI94u9v07t++45xsRbYGqmaYHh+5VK2oNaGusPLDuyjjxlUVsmxy6U
         H1uWoaJwo7Y4+GFfKA8uX5GnhDufSYQtXs0XS5tHJamRKMosB6eg//CEQSPGuwxHUFVP
         PpF9YnMyXDbZHH/deux4dPcCEDxaseJWl5Msk7MsD92GiY6nAsoneIXbMV+p8uxEQD9a
         60dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056357; x=1796661157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PzFybE2bQeo2BBgsf8nrzWSScLdV680PRBE0T3hyCHA=;
        b=rhfMPFMNSc65x5FQx5ARNipgCxDhg+wAjWExgKCVxnEICwOuxoOEpFLPMo2eH4vh7Y
         VOZJwDJW6aaTKv9UUl6BA+EWG1pxzV5B8wTTNC50xoNjkg6ZmQZTUdaN/S6OzmCtSfiG
         icWV5SLauootT4/ffd7uURtf0R+nhtg3Ug35Q/1n7yZbaV4BooiK7eEtjbFK3Mzw/o32
         YUdaidWmxk53NzQi/7GTJAhHg3aIgL+sMzDGBJKxGNM6qmeCzAymoskvggcWS8/WwGif
         7FKFNyF33FghT0opT+hZDYJuUCL2QfNZJF0PHsHYp+6N+BEoZ8FWnMmReZVMCrhBgfuo
         RoKA==
X-Gm-Message-State: APuU4Z/ezji6vc7zYk5fwPbPk7xDqIYcpElBWJf3e3/ZYoihx5vwBPCw
	Sfbv1PVqyV2KlLv8KdqOrhGrbNlgRV6CPWGgV3f9T/u69YqMLEv9h/kqI8+ozcSp
X-Gm-Gg: AZFdTZeuTEal5DN8XvCc/KtzAeghDQhYhD1Gk4Y7tKkApb9fs9g/1sm94glVBN/HbyO
	a98qdiexYEyidFAWXXFvK5Vv610nGAXQrkBbUn/mrEZ5X1ef4AaUIKHOt4oMdZ4cW1z/AkHQ5U7
	Qu8EnYQdLeRnsoHkniUUgRHvp8zWrQOZGBRGHDR9Molby1wgEXFJv5T/N/CAX4OEnhnRPkXqPsD
	ieGb95WYNd/nDP9dYZtgD76vHpnjZYUml+VduhEiNqSR1Vm63wUUbghEtWoQ97aoetXQtZRYNRb
	q6y0xADMD9/Of0SU3+nKPCw03E+aWEFwRvrI+t2lK/Iq3cW5GzyzUWxLqYfw4MShQHu2dCCCFZB
	Rh2XIp7p6N9sOLXXUw2Dg2Guz0USE7TgKmn4xFsg4tPvQzNw8WZhnlISt2zIFK0Y3eCFkT8TRHV
	7KBtSp/uWBAtg9cNztXK0NUSWWyDN9GIt0/4hlNiwkWgH6QWlMdBtM2SRf5pVj/x7wJq6Rs/a2J
	dn8EhJmaNny2zP3SEHMT89ZFCzgud/IQyoVQpAjluOOD93S90oO8lIR19zY0HurUrRgYMBd1S63
	h4kNFzYU7oopXcBn/4pKymlnVMLqBdn2Wjdsf9aHdnZr74EQkAaHg0MEaMugl4Cq771iR3vgdAy
	wHhIrWmPqWBlvCRIPz0kk2iWouKTgMYlGXhSn2tFBraL8Bp4jvbNJ1vDcZRtXBvH2kcTlsqokFN
	ZCJJq7oN2iFsTZp8p7hpXrjRkuQVBbSAt8vzaySD0IVDD/TCXuZYrUpOmrIoxmgP7rxOgANTTgk
	N6HosQ5gU5Kf3hrz9sZSAwwykKDe6qBWGDSd5T9ESxCsz+bZP3Wpmuu7ap7MNG0d+Ft1osr4glS
	RlhQ
X-Received: by 2002:a05:7300:7a21:b0:384:b001:4350 with SMTP id 5a478bee46e88-3856f04b191mr38964889eec.24.1796056357447;
        Mon, 30 Nov 2026 08:32:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm100921455eec.23.2026.11.30.08.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 1/4] gjs: upgrade 1.90.1 -> 1.90.2
Date: Mon, 30 Nov 2026 08:32:30 -0800
Message-ID: <20261130163233.1629471-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
References: <20261130163233.1629471-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133564
Content-Type: text/plain; charset="utf-8"

Second bug fix release for GNOME 51, with code coverage fixes: parallel
tests can write coverage output to the same directory, files with the
same content are not overwritten, and a recursive_delete_dir cleanup
failure is fixed.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb =3D> gjs_1.90.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/gjs/{gjs_1.90.1.bb =3D> gjs_1.90.2.bb} (95=
%)

diff --git a/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb b/meta-gnome/recipe=
s-gnome/gjs/gjs_1.90.2.bb
similarity index 95%
rename from meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
rename to meta-gnome/recipes-gnome/gjs/gjs_1.90.2.bb
index 65f737f83e..0b6669765a 100644
--- a/meta-gnome/recipes-gnome/gjs/gjs_1.90.1.bb
+++ b/meta-gnome/recipes-gnome/gjs/gjs_1.90.2.bb
@@ -10,7 +10,7 @@ inherit meson pkgconfig gettext gobject-introspection fea=
tures_check
 SRC_URI =3D "${GNOME_MIRROR}/${BPN}/${@oe.utils.trim_version("${PV}", 2)}/=
${BP}.tar.xz;name=3Darchive"
 SRC_URI +=3D "file://0001-Support-cross-builds-a-bit-better.patch"
 SRC_URI +=3D "file://0002-meson.build-Do-not-add-dir-installed-tests-when-=
inst.patch"
-SRC_URI[archive.sha256sum] =3D "05ceaa80f48e3782e5c44938572fad863e02b8c4a6=
c55657a99aa81db8ce9efa"
+SRC_URI[archive.sha256sum] =3D "f52c8e3d4185a6436dde44f9f2311684c9afa7eb68=
a5b2a98e3355343ba6f261"
=20
 # gobject-introspection is mandatory and cannot be configured
 REQUIRED_DISTRO_FEATURES =3D "gobject-introspection-data"
