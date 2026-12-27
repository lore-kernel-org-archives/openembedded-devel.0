Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19750.1798407853494717400
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 13:44:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R9nZ59TF;
 spf=pass (domain: gmail.com, ip: 209.85.218.48, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c526cd606f0so613326266b.3
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 13:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798407852; x=1799012652; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWG3rhO7qKl2rB38c/I0aTZwlgLFVENkxnU1bWzpYok=;
        b=R9nZ59TFNPaYjHsvFRXZiF0lyQNVWEZt8BlXyiMB5NmsoN2hTAUAmlmavFSZDnW2Y5
         k3/7lbYGJHaqp3+aGQSCkEP1XaJPPsZOtlTQ8Q0YjpR2wkewsDlZDfxhEANV4oL5UuR6
         YxYaqKAXXIvvMCFZFHEmUTX3UaTpWmlp1Uob+4f/+XxU0vyb31PCaJdp0uZQ6pSpvPw5
         ZRBrA0TsDbwke0unuG1Bahchnnh/ibwrDzRRhr5tbS+UOpk3w+E52Edbse4hQpliBfQf
         hSZToLmEJCJDU4ZeVBo+c+B0u1r15tveFbGMY1kNQDyczg7aXs2roDMNwN7P2fEpU8BI
         edlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798407852; x=1799012652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWG3rhO7qKl2rB38c/I0aTZwlgLFVENkxnU1bWzpYok=;
        b=n7ic30+AoSbAEygTzi5TmXtR5ga9xiIZjh7bG/jiLif4KCt4mrst7m24VVuQ/6TFaD
         r4NZdatmhKfYyYlEeJsrXWbNqREmrPk5JtTV50HV8ONewLbUYQcw4cBZWKg9H0gPmfaL
         x0uIOpJ7GqdnpPcKTb5oFhpzH6U5Cqmb6oUJAeAHBMrKYjCggLe973Wf7v5dNaVFZASH
         k194zuUDX9uRkdToWwiYTJQ3eD2FNqR4ftiS1BS9G83Zb7gc36m5tNlxWWjKbdL/NPKH
         +DGo8JAQJR5rAy/F64Bw2mB5NG+gRRJKiX+54SOk7YOmvvjzlnX1kzNl6u7/s0wiAcTp
         H5ow==
X-Gm-Message-State: AB4q+uHvChLfATivQfk0J+BpiRkUWtGAReV3nWdLvLnDyy9wQMiw6p/5
	bcMFQnJn1cNOkPPCRQ28dMPrg63Ptz681Z426eiKskZZ+FHPHGNSPi9y4IWpmQ==
X-Gm-Gg: AZFdTZdDnog1mdCzEMsRQSP4Xs4JYyWXrDMYCWAKTQpoGP5WJxK3Wp3fxtTBqWDsvpr
	RnMofVH5brfQG/9bkNfXyE6jzi6gGCbG1SuQ+SibmNFSU2/Qry7yx3/h6w3WM2N0MNJe8NNtBYg
	aSdVZkEAIbl9PkLn39/eZa5zjEXdAKhvI2r4yB8rxiuPgXgdand+zFWTzZm8D4DgVguFfyd64gb
	aK0UVYYVyqGO+MrLRaET+Cx4YePnC6mBzs7yQLe25WFaIbVN2dlEzUku2B3puv97WmCUoI47VLz
	FMNOTMXLRR+rZz30ZvlzG8wqhBUI23hxHkp5KZfO0h85K7z1CiqCoheYNEemrWuVEsFmdRNLQ1T
	J+60ncTcnyJpUdCB8ogtjAEk3Kcn7z456c0PLJI5u9L0ron6VbOanO816evMjtVi56oM304iH0W
	grhuD10oF8Q/2h2a2DcNVDJn72cZ/r+aMnqfqTeohlAVnTAPwzVoZnQJOlfGjOPbeqAlar/xshB
	KYUagaPUpoErpWWIMiu3hKMHQAMCnEKnvb2PTbtI68G0JcB+GbLoarkWqe0xxI7oB0k9ZjsNE7F
	puLiAADkhaelyncja4k+0g8uFpbAbpF57WeEWze2aO2XhCKloRys/JsdQfhTif2tNyDwmbdqtTr
	JCRirLoQM6gM9j7+qB8e2v4e/SKT4p9QuuN6bqi+W5jd0OFY=
X-Received: by 2002:a17:907:f496:b0:c59:9aac:59fa with SMTP id a640c23a62f3a-c59ea7ef54cmr1015381366b.17.1798407851748;
        Sun, 27 Dec 2026 13:44:11 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm716298766b.16.2026.12.27.13.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:44:11 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [meta-gnome][PATCH] gnome-control-center: add native Wayland scanner dependency
Date: Sun, 27 Dec 2026 22:43:22 +0100
Message-ID: <20261227214321.1005625-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 21:44:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135086
Content-Type: text/plain; charset="utf-8"

The bundled libgxdp requires wayland-scanner when GTK's wayland backend is enabled.
Add wayland-native when the wayland distro feature is enabled.

AI-Generated: Uses GitHub Copilot
Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
---
 .../gnome-control-center/gnome-control-center_51.2.1.bb          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
index 0aaf7fa435..1b471f5572 100644
--- a/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
+++ b/meta-gnome/recipes-gnome/gnome-control-center/gnome-control-center_51.2.1.bb
@@ -31,6 +31,7 @@ DEPENDS = " \
     tecla \
     udisks2 \
     upower \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'wayland', 'wayland-native', '', d)} \
     ${@' libxslt-native docbook-xsl-stylesheets-native' if d.getBool('GIDOCGEN_ENABLED') else ''} \
     blueprint-compiler-native \
 "
-- 
2.53.0

