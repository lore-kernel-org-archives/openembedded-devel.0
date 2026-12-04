Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3737.1796409152728881877
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ecIaYUVi;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1457850c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409152; x=1797013952; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bw0uYZzm75rr4sXVFYH6nKsKcbPnJ8KzzM7eirjaX2Q=;
        b=ecIaYUViG6qOagM8/PEtx7BhsKv6qqlYgf43BnqhYpRZSR6BOZstPT6Pm6VFlCD2VZ
         Qp6UTokK15TxDRkiU7U7tFITyjA0v3kOryisMh0xIt/tdGAHJARoIvSrZmjmjUaC3Hwh
         rJ+u18WT/yv5mGOfSKfPwXfjFv1fKLGgS+rOJdGVUtdrTkQolA2KIOAJUEZoM44qkIz+
         VVsXpYPJV4ICKw0SaG21EjKfG+Qv1/SFoiPocVMhLph5j39J58Rt0Uac3OVFnGPZkeQR
         hVcviL0Tg4YqCpcjllCjMmMilBu9jWyubWWniWOafTsDC4F7wrGaaRmlM8P+WtTwSdzJ
         A63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409152; x=1797013952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bw0uYZzm75rr4sXVFYH6nKsKcbPnJ8KzzM7eirjaX2Q=;
        b=kgrDiRk4gBSLPGDyyPvk44hhLKtCznBGeZO8tztI7pJU1qA/DJ4yxauvW/cLO50ao0
         XRzYZ207UfKq8gQWYwOqlj01ssjaEBkdDwurVsrmyI2lJa68+wVRWVjAGZ1LDwYK1bTl
         sJWYIwGZgR07Nl4rSz/E+dLM1RoSS0e20H/QzpewAtdABSWSfU2jOcn5S2lpdFy8+eCf
         AyXcFA5kRwMV3ffUGhs5S+0DXkzbFlPql5e7FloMltmp2+Lwl9nTbCVcR3J2gtN6cnij
         qYJFlP/y0Syzq+CXxOOxC/D07UnFgSoGZ5T+vCeen1mhPyruIpQmwm+ENgodWXZB+Pcl
         LHzw==
X-Gm-Message-State: AB4q+uGFg6Jtb+yzd+A2TV98YXLGS7SX6AKe4pbITa6PNKdCwBazMg5a
	RO+G2B6plgUilY5vKEDoRWLJBA2rvpwxdwSPPzsM+oaYMHrw6UgSwT2jzqMJtW4g
X-Gm-Gg: AZFdTZfbs2zRiJjUJFLwTSAZ9rHwoeC9kVyvXEPlkMOBuFur7erLwIBx6ztehvPmGfX
	Lw2OvpThoqEkB14fcvHI+RCiQqpTvND9KK+T/fpz5U6FJFZKKlzlQfpjGnGLSIL7qQhEDApHSby
	Wb6TbJ/cwt8PgmoCFcAvkBRczj8x98jOHmeDOsZBjKPuX/ZMCIOIciNZ34ll6wNyMgNygAQduyh
	+zYNfuNevw242AGfyjPoMvnaOmuqx8JPyDzT+R0gAxO10vkjvgiSv4kuZZpKlHnu+fWWUhG36VJ
	Wlq0877u72WsRR9KMTrQ2EylrK5sDdJUhMdUzqqoAoPqGbIHH4MeUSpI5Vncodv5DkydhBRbTnB
	oafIqvA0WjEJYf3pH3FfnFRc4aBc/mRj4sdPCOcwVF++PSr7P755niQZgtQ7DVPH6PWYDtM7kcT
	lcAYaf1QWmT15blOcSIJXoQPelJYxy4Um+XyT9pILqXgkqLOMiWcjreFum+1Xfj/RCFdNAUY2Wa
	vx5QH/Tq7U6OcapriKlnc9yQynBSZcejTQrhMeUAQoO5HggtUhPmJ2JmW9W2XvOQhPl2fDJJwv3
	QqDfcYpJnyUP5DYt9C7lI8ElZrACsdMnDUOvXuQfPsFpsg1GY1q2RUYaKms2OlBxxMUM4TmktE4
	j1fx4fUZg8oV9yo7FgkH86BZKfrxc30+0FTIkrjz1nuTB6Cy4yFquaR4MD/evRyjVbihEnkiiYx
	VqhJOKsPBhLbpPp+20gf+88QKARwSJGV9y0Y6xZr9nTh7fQxxvOVqRoerqkSUSvlhmj/3UB4ao0
	Q4aQu22O4ygyA9DaqTxQp87jRAMYu//obaXIaqliGWdysNPVXCexjfxmb1dloN67LNWnNGxuIPW
	lepn
X-Received: by 2002:a05:693c:63ce:b0:387:492c:9c69 with SMTP id 5a478bee46e88-387521fe48fmr2053570eec.36.1796409152094;
        Fri, 04 Dec 2026 10:32:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10664135eec.19.2026.12.04.10.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 2/4] gnome-settings-daemon: Build against libpulse
Date: Fri,  4 Dec 2026 10:32:26 -0800
Message-ID: <20261204183228.546082-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
References: <20261204183228.546082-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134054
Content-Type: text/plain; charset="utf-8"

The sound and media-keys plugins and the bundled libgvc need
libpulse-mainloop-glib and libpulse, which are no longer provided since
oe-core removed pulseaudio and dropped it from DISTRO_FEATURES, so
gnome-settings-daemon, and with it mutter, gnome-shell and
gnome-control-center, was skipped in world builds.

Depend on the client-only libpulse recipe and drop pulseaudio from
REQUIRED_DISTRO_FEATURES.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../gnome-settings-daemon/gnome-settings-daemon_51.1.bb        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_51.1.bb b/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_51.1.bb
index 53a262e8f2..45355d63c3 100644
--- a/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_51.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-settings-daemon/gnome-settings-daemon_51.1.bb
@@ -19,10 +19,11 @@ DEPENDS = " \
     libwacom \
     networkmanager \
     alsa-lib \
+    libpulse \
 "
 
 # all these are mandatory
-REQUIRED_DISTRO_FEATURES = "alsa polkit pulseaudio systemd gobject-introspection-data"
+REQUIRED_DISTRO_FEATURES = "alsa polkit systemd gobject-introspection-data"
 GIR_MESON_OPTION = ""
 
 SRC_URI[archive.sha256sum] = "e7de8d30ae2d63c7a9a21f8f0247219275cbc1d7f5ed09205e4a47642666f6ae"
