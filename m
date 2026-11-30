Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28535.1796028421402570605
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EZqh9F9o;
 spf=pass (domain: gmail.com, ip: 209.85.210.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a070781f63so4753466b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028421; x=1796633221; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFcA960TJ18svaoB2J/gyD2JqoqnurN6B/DCUh7PU0M=;
        b=EZqh9F9oXbfubUKl7k4x13VlBwIxDV5dZ8rZu7nddIJR7tKnwI9+nUjlgCobqlPe0W
         gWJp4144H6k5Mp0rF+tFE6fUdrPX9XHYeZtOizc5UWlS0aKScMZqwhsgcllu82A5RetT
         8538eXhNY/YuF7rRwRwgjGmHYZrktrl1Cn3PLfFZAHH7utH2nXqirX0HbzDa6NWmHUuk
         jz/afiGm2wCIqAQHj5mpTBvZjk55Dae+eX+OmPFdAdLJ8zVzZ0lOxeWZkFYq11nD9LJW
         kkpqRA4zj4GLeJDbhqoC7Cd/OlcvrdcxHgh9FR4uOOHT10yvNs0So/zTF77KmFzIiAJf
         GRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028421; x=1796633221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFcA960TJ18svaoB2J/gyD2JqoqnurN6B/DCUh7PU0M=;
        b=i3k+vJYDRyyrTHEi+2rKfiHg4DUKe1TbCZiRKbJHiGh9G93F7iouYVGYaPTvwf3iNp
         A59CNvAtsHkWNfEALnfS79dzkfDFAmTA8SGvYrOpMrtvw+TNX6BuUO3ZYJ8j/kv36Ymc
         tDfl5TdT4VW91ysHLV3T/X39BwVvCk/5BLciV2H1ygcsvoLYbUyc7oYZuzqC8rQgWi7m
         YVK++BDghl2GvekGL0jz+Q9JlHGk+j/x0BrtkqSP9xQ5oUBz1bU9QlqooKa80cB92joP
         9hh8+bvlKWYUw8Gi3vfkCpQDch/sHVJMbfS7QLRVdVH2Wq9T/7eJvJxvK667ob0pdo/d
         L2vA==
X-Gm-Message-State: APuU4Z+M8wc3ufGYp2m1na1P3/yBjK+cens7Ffj4xOicRxUGkrpxabCP
	Trw4DNZb/HEAyVjuGVCIaT+tSG442tKlW7TKa0Yj4AaTJi4Fcx+gHdSwFR/2qUKI
X-Gm-Gg: AZFdTZd6bXU4O9grWM7Ng8Uqp0nyLhxNh6Oj1ZvldUhJeVDwqFsZ0wwSe0gmMpvGSIe
	M4moopVY6gHKna9LgViUfPobU5hfNKcjO6cFsL/Z6m5Z3tzn9zHHhij729E2lJsrv0cffa6++qB
	89qIs6EjUVYGymkcEJGy6w8RAV0PRrvQlFYGyTAlyysCW78InU35Gt2rqYWTJsUau+Vv6F78Jyw
	D6iCei/VAhj7OVLbQFtkmOtuhDL129QUrvKb+fmq4KP0NBpnarpCwWMcbPzhhBOHfgk1Lo3ugHK
	GwTXO1f45Z3s0DAN47gmAwo+AUeVhUYXa6hBG5lUZnQwLbBmLILREcHNk6k90yvQFD5p6KmdrdF
	+6sYE+a/GJviG9an1PT3M+G+ZdW6P0LAQ0ATLjxSN3bDlg0mq8cpCyK+Ax3/Kl+BeWjuXE4V0Ey
	hYHQCtsQyMZ4OBxY8B/ZNMbQfqqMct0y8mCt8WV3DsCsyqmDP9PZzYlZQ4/RUp8UhKFH9Fem68H
	oGj3SBzoN4Bw0DXAS6NjUUs+LAX4kfvsMBhYumqqbJSnjZ137ONUPnFYGiMmvVm2lr8Cge4T3bV
	iXpQiX9q0BCdQKsdup7XQgP8KH79x4uApf1NVBZHHJG2QiQRthRTDgv4p32CuYTYi7Go0JE6gn3
	MAnFZb6RDhUqrRFoTuWrru5Ul3PNbxQI0aDAuEIZ4kC3qoUdOAmD2jQJEYHcZVEweDd0je9vQrf
	9cETvaxcYRBtwenyfSHLZW3fna1Xky4uIjGN5pBNJIiZXLa/aMePeVy/GSSosNYHJVn508H/YWS
	6WtsbBXTNvLzlOgUDHHwhrtlw1s/2cRf8suaI8RqxU+eMODCCLTMlVVqZzdISRFFrKsSQbcupRw
	5VPF
X-Received: by 2002:a05:6a00:1401:b0:8a0:2344:c44b with SMTP id d2e1a72fcca58-8c87cc4260fmr32082699b3a.40.1796028420717;
        Mon, 30 Nov 2026 00:47:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 14/72] rtorrent: upgrade 0.16.28 -> 0.16.29
Date: Mon, 30 Nov 2026 00:45:45 -0800
Message-ID: <20261130084643.1500716-15-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133451
Content-Type: text/plain; charset="utf-8"

Bug and security fixes, mostly around downloads that event handlers
erase or close while they are in use. Escape XML-RPC fault strings that
are not valid UTF-8, and ignore SIGPIPE instead of blocking it. Edited
torrents are now loaded with the new load.*_edited commands, which
rtorrent_fast_resume.pl style scripts need to use.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rtorrent/{rtorrent_0.16.28.bb =3D> rtorrent_0.16.29.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rtorrent/{rtorrent_0.16.28.bb =3D> rto=
rrent_0.16.29.bb} (89%)

diff --git a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.28.bb b/me=
ta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb
similarity index 89%
rename from meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.28.bb
rename to meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb
index bb94ccdfa2..b6455278d2 100644
--- a/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.28.bb
+++ b/meta-oe/recipes-connectivity/rtorrent/rtorrent_0.16.29.bb
@@ -8,7 +8,7 @@ DEPENDS =3D "autoconf-archive libsigc++-2.0 curl cppunit li=
btool libtorrent ncurse
 SRC_URI =3D "git://github.com/rakshasa/rtorrent;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV} \
            "
=20
-SRCREV =3D "0c23d278a7838402d4cec9689bf71e051332be67"
+SRCREV =3D "d6161bc56fab64dd2a6e4e0a39bf9fa2741c9227"
=20
 inherit autotools pkgconfig
=20
