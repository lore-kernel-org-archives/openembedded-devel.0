Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4803.1798097493291264321
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XoUlGgpN;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3498050c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097493; x=1798702293; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3NAo9VBaEXZ4H7Kz5pExf8z8s7imwjwqcuId0mugznI=;
        b=XoUlGgpNOhT+bVBbPHHSeCwuZ+bA3vjj8S9vGchcKRENdHpdK7bSJaweBAm00K/057
         A3Qwbqd45FOwZlhDZkhYr0hKw2P6c4TTdFkV3sZf+P00wTbYMlWHxLys60aRY1KPkFT3
         zhGWOu5DhnWj/7VWSXYthiL0j6iKic8OvQ4TGyuuHnSfd858OPmWe1tlRpVWG4mBFjmM
         GGP+OuhHnpE6xpEekPEJgXnfRwoJ+FdosRzqyk0E6KzhpJua30/es2tcFQVMudA/pKNX
         DsUij69D5aY5zXBYpVf4OvTM21C9HGR39+peSCrLZ36MItckrsGanFa3W1gOyp6dhbzI
         dedQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097493; x=1798702293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3NAo9VBaEXZ4H7Kz5pExf8z8s7imwjwqcuId0mugznI=;
        b=bgpNgmrI9LcFCLlxYbv2eVXKRSNwHImENyj23lOeWlnTKbR52YdmZ8lRl3g1+HgCXL
         ImGUeYM0kbnCoL4Ne9HxJBDinaINxBH1oSSGOL79g9BhUHNnE6IlA5JYfieksl/J3Uut
         +VdQPuEAdgPOfnUUuJ2YptAWg6ZRM0pwAzWBke8ZHUfp6VonAXOCIeuCUhqOJsuKTTh+
         WhrmkvkMUwhorydYboTgwHvH6WKJp/4MRAd+2dnz0XFxft3F5269szd2GizrnFeVuy/h
         8rVLY+U3Sx/xShLfyx7impoTs2HdVE/IvwGnNF9dzv1dsTU00MhMlxin6GrrOoUoQ8/s
         3wzg==
X-Gm-Message-State: AB4q+uHemiXjWZTmNhbBTzA55EJg49dD/3JoweWz9JAs/zAfzpTrky7+
	fKMfJLclmlKJKUl7CTH1QRt8y1WVwwoDjfVFj8WhbBEKP2njC5v2OJPsYR7hXq/TsAl2DAk3
X-Gm-Gg: AZFdTZcKAnBYKQY2X3eC1ljCZQYrgKyqNPEKv6clHApVOAfBuE3JuPaNuWJb8A/akX8
	wwHTBNoVjkJY7gYrOdKv9C8a+a5BPeDmv3TENEvjpaKXmJ3JnTGRXTT95OSQs4sXLCGBTZ+i+LZ
	5nb63nv/WfqiuwEhiYaU8GXo/zDUZGxX9sY7Mt2YQNhQpBlVIHAAsavmT0ngPQXvgyvQ5Auc2wm
	71AHgv0TZaY8+xle00uig/7YckHF9bZu8T60e9ZnwRkJ8njvw8w8xvr/H+nOHyq+1kFo93mMd1Z
	rotT73pHfBkTMD0BX/WH0cGlPADBUCoIhoh/NUy9oIZNaEUgxnx2y2jon8Ogt92oljUCgurFWhd
	cBBnI17gs/PhuKoPx17lElo8YoNQcJ6+xRUG6bp7Ro7mD9FTtBurRZx5jQeLzGkqwhyTZFps+2G
	xfmphF7fG7a7qJ9w+wxK+WouHJvvCavyxLTjEwPjVBziQKzWuXQMfhqHJwfImuqLEKmp/jiSmY/
	YfQQJlnjrIrf5+OOFxAp3LBW1TktFnPh+ecyI4UtG3qaT8IGfyrLkJR1du608ZSzhLH+pxw1ojy
	9FidGlVL8XIGHYgJaUPaTEikqrKMW2snWFlbJcQBjXztzH4pdkC5MqcKMl7gOLZm64YLhxPTzBA
	7tGhK1sjgU3KZ9eg8paetGNl8WbWVMSeJGvaWneCW5xcPCfysnhk6OopjU243Oyiu0c/5giQ5CI
	uq2SFPEKFNoChdFz+QYA9dCbcWwHCYJf2geHj3j0FHby9Z+7faP4KKVWcLO0gjDtQ/3C+SZ/B1/
	Jr1CFjI2zm0hfeIvR6ren1cNrF4Hp4+1DDzgEqXIBx5ugWyVyjJDXBujVm9tf3tkBAhOWNNA7ex
	gKeO5FvfeaCfEbyEUnemfVWbtQ==
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr6550197c88.1.1798097492596;
        Wed, 23 Dec 2026 23:31:32 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm47076871c88.14.2026.12.23.23.31.29
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 3/4] tailscale: Upgrade 1.106.7 -> 1.106.8
Date: Wed, 23 Dec 2026 23:31:21 -0800
Message-ID: <20261224073122.706847-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134997
Content-Type: text/plain; charset="utf-8"

Backports support for new machine key types; no other changes. go.mod is
unchanged, so the module list and licenses stay the same.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tailscale/{tailscale_1.106.7.bb => tailscale_1.106.8.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.7.bb => tailscale_1.106.8.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.8.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.8.bb
index 320edd3e30..a75c57111b 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.7.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.8.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/tailscale/tailscale.git;protocol=https;branch=releas
            file://default \
            file://tailscaled.init \
            "
-SRCREV = "d2641f8fb86254fe12d145ff57e6846603ef0257"
+SRCREV = "0b1472be1ee128b85c6214f3076941d7ac5f877e"
 # Stable releases have an even minor version, odd minors are unstable (-pre)
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT = "${@d.getVar('SRCREV')[:8]}"
