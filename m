Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1955.1796453660728248479
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uz1HmPZY;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so2021932eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453660; x=1797058460; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvfREItobf0PGJS5WnljSqMPtJrYWiClR01XxcZ0z+0=;
        b=uz1HmPZYrSlcw2cgcnvpaKDI+WDxR3hwDwmlbugpV02Tcm7O+74o2mjIQUsjPXORrN
         3rly30jfqCqQDYBa/KXOW/RB71Yj5zDnxlriCI79uWB/JZae3TjDFJxvAPlibS4iyZ4q
         COihC65elIor8ByBioNoQDUt/1PJQdm9NtLCY755vKa5DQfJ36KGCmhCKfZaFqHYVv82
         gtHaO5ud/U4CQsAZ0WNTBjMiU7zS73dD6l83r7wGPmzcj/Gf523zmkIQ3QoS6TbkJZrD
         TfYb7nMdQ5t3PLdNdpNQ3niAW0JR301PsHHcdm8WydfwF+k7i1U32QBlef4x3j/H9tl7
         M4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453660; x=1797058460;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvfREItobf0PGJS5WnljSqMPtJrYWiClR01XxcZ0z+0=;
        b=DzqKu1pOy5BydlTlBTb9F1lS4D3XYWdnLkyDI/wFSJ+8ms0RnMVYIiZgCk4n1Pjsd1
         889O7HMSMXLmQmz1+dYRIpkF5nw4xhfsZSqia/HbnOIr+kdVyj8AdF9tFKPMVLoAQXE0
         CsLDUMulL9P9f5MC3+0vhmsBfIeVzRaALWZPZWYsrwYhSG24hbPf5awoIZf3I3maCyQ9
         86B1vdxkU/9XZumwgRsg3L6At84L6LBzbF/AUx3BKQQnSv9cxl5838fFl3ftu/V70xsM
         VMnpGbA2BxfI7x/YCV+Q0G3pUAJ5Y2eAvGvoVHm4iDje4R6eHUy0jWuYsm1JMHT23Lc8
         0AVw==
X-Gm-Message-State: AB4q+uF2apx4g5wEXoqisjQ7OIJwhxk5RH7BpyLOt2XtIq2qMw6aEZDl
	ERVGTdj36yXcC66O624fYUnQtJH5bCB8L1uaWLLbkYpsHR5OEpWNq7rFNCbA+ahvG04=
X-Gm-Gg: AZFdTZfoX/v0OvIt9y5aFtDMXsKZDS+wbKEY3tkOzsqnOcBIHmAmajvrmC065pMZO1g
	NcBPcjPI5FRBHDmLIAiX2E8BTA/LGcHdZaY/wuPqAXTnzLe0M5OLvPqFDl9jF9jcxfVrUMxtc6g
	IIcWK2tyd3HKrIaYtWhftfbdsnQ5W95uj4oP97Azes4nB33yLYBxVPnW35cttvVWOFNv1kcJx6N
	j6gxBp+cYjAJNJsmtwAzZLHWcd3obJTQTGRB/WR0hS9eNAGqJhVdHTRHDZrNVYtDwhqyOpREZ8W
	tLp3oZC55ZXc5wtWwc4ZEB/XLX1slZZe1c/YThPTu8Njx7s1u+zgvbpU/jLrziIPogSFeS9y1im
	u8IZT/Egz1raS/hwdbVffNJHCEFxwR6VteGeJ+bnDyqg7oRidZmvrDyeUgwD9OgU+OC8o3cprwZ
	mYlkQdE4pnZOdAZhM3WQnGHIPKkxz3PTiIOEgSM66CQ5w6QkwIXmkkS9Gt/dFpNvpOsJDNzkkqg
	7n/efNwCyOmgBh0kZ9jTGQuGlbvvufgJUeHHxJKc7hHfdyj2W7BxSVISLiPBdhxEIyQXvUXAtxO
	vsIQiQ+p8icUkuSQmvFplV2Lrd8F2GteJDkgflsfus32Oc7pCu3rBuoib4D3z+p5Oo2jiVatlV3
	e6pQZ9X3HCpUgDa+e3MH5kQUI6wW0C7Ky+STn1IQ12aOAuvhZmu2b17fQE6ej8V5DmAQFgfQjlU
	TqAJofDErY/iQLBlU3KR2dAdZJv7yRzG916YB315iDHdzYZZS8GTDQt9YJgxttEYSd/PFWtgwdB
	wlOs6pNKIiNxIVUYvSGtj5biuDNgkoF0XLAlCEMBs3cWNR/YQeqfzTSam7DcKyGXUyKeaNLy8nV
	8RDd
X-Received: by 2002:a05:7300:1899:b0:372:14fb:2573 with SMTP id 5a478bee46e88-387521946bfmr5705218eec.20.1796453660118;
        Fri, 04 Dec 2026 22:54:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm15388893eec.27.2026.12.04.22.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 4/6] xfce4-pulseaudio-plugin: Build against libpulse
Date: Fri,  4 Dec 2026 22:54:11 -0800
Message-ID: <20261205065413.1022724-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
References: <20261205065413.1022724-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134094
Content-Type: text/plain; charset="utf-8"

oe-core no longer has a pulseaudio recipe. The plugin only needs the
PulseAudio client libraries, which libpulse in meta-oe provides.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb b/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
index e9080898fc..c4a690e30c 100644
--- a/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
+++ b/meta-xfce/recipes-panel-plugins/pulseaudio/xfce4-pulseaudio-plugin_0.5.1.bb
@@ -9,7 +9,7 @@ inherit xfce-panel-plugin features_check
 
 REQUIRED_DISTRO_FEATURES = "pulseaudio"
 
-DEPENDS += "dbus-glib pulseaudio"
+DEPENDS += "dbus-glib libpulse"
 
 SRC_URI[sha256sum] = "8e1f3a505f37aa3bc2816a58bec5f9555366f1c476f10eab59fd0e6581d08c47"
 
