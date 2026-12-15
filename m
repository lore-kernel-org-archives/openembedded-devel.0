Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102482.1797348432129865806
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:27:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BcceXcjv;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so1986914c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348431; x=1797953231; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZe79fkVkW3eObD8CYd9EpCToduidRFPCsPTBs7AfDI=;
        b=BcceXcjvw8kQ6WFjQl71rS0IZQTlDN0UwEESGayDefmD0OUch5OtDrutEAIh7yCHtn
         Qr1JXQUf1szZQKHryEbFQQyEwVYa1uMHnzFEy5gao5UaOk9hc1AZx8NnMIoKoE6Uke5V
         FsU2xHR5mUcvl91FZKQApLQw+NlYPvqJNzKpWmOjLxvUE+uRbIXodOFU3/fPbSPFbB/H
         kgheC6PWIthea474W4KTEqmKJKWAoNGyN8KITFwtbkgm9bbcj1uINypopN5JVxQFBp/4
         I/2WAsgEuM0Dkr6eAgt/CkN8KBaFIqkRIoQqPsvxa1PWIYW7eJYJwgm/zhKGD9DoAFHy
         YYwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348431; x=1797953231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZe79fkVkW3eObD8CYd9EpCToduidRFPCsPTBs7AfDI=;
        b=a38bZ67hc78O+bJVVuP7BL2ValUawNmqqaLPKKjfob5jjDHYDchJ7tjclGoZV65T42
         fcYxKd61TOquE4p5kvYt0StAhdyJCd3c8og53Oa7xFuBKIZeDeehPcHPVFHOUM7WO6Ps
         5TEo7tKrJyiiHqTCsf8NgugKOHzBhfnmH4OR1/6hLLpu7jurLLlXh5M5puES63hYJBqD
         bKuOZjNGCLgCVfNqlkbCK8Kd4u/a2aHgy0bfkAaHaWcMpZee2trPvOgJzZWVfehYbgR6
         5N57yUd/CHego2XCwflSNCeURB6AGnO7WJhmCsX9CsNzH5N69WjOgiW/dHPf5B1/73yo
         O/Ng==
X-Gm-Message-State: AB4q+uGhLQ3mK0RjU1kr+UlF6Fq8Wiu7u7WOM17jgk8eRbs1eGbInnfX
	Ntl0pHwUI72dTB8FzwnQMWOnvHjPaM2RICIlgGLIEgT6iy+9wuRG5Se2BWq8Ln6ySNc=
X-Gm-Gg: AZFdTZfHGNA510yQc3+YBisa7MfOjBxYM3wTJVjcGZRZ8Kmc/shlTbpxdn+XNHOI3yM
	p+EBmOyS8ug5XyxTyNMm8xxzm+t//aaLY6zp8s4pJUZehTbSgClUkjOnZq+982o1cn8VA07wXLj
	R3NIG3Nm5qjtCEuUtnFO9kI0qGOzc9WmMPmfVa0DN00tZzwQCQiwcswKNbq2H/Xrzu1lpwWRdkP
	qop3hSd2k1Yf9CCIOzvQKdIByAYGHJUtWO1vUdC+VJDQFnWUzmUhood4HI3DlXncI8ut420mxvP
	ccuMvNq9W9wK1NXdv/GffY8VVvDpNAjO7pgQpmt3uqChh8M3nsOwG4YDDsaptWRuC3d/uPjj1qH
	LAAoHVylmYAYMsK60L/mgdsOQ+2TAu/F/woy/DUAeYUjWaFkdB9mjQkq3yp8S3Av2pjJD+h1yQQ
	/mIuubufEPcpJ8I7I6g8kUDi1qxkTRbpVFNk+5uAd+lMoHfSUlOTFw5Mj/3GZqX1vwt+RaH/M6h
	jnq4lqZEeaG9jGDXaYOV2fsyClw/lTHnzRTNY9/IAdBn9KQ45eg1BMzoJ4v2KUD59jq07w4bFRG
	JkfOy7bZRMJXBq/3g1GaJDxZWl7MDg0Uvkb6BkYcsvh1kk/jdCCkNAC6LIL2UxbSbSGFoxvLL6B
	51p+oFl5MXYgd97woEN3Okg4wwTTxpQEJ653RRdkz+QveAksRdQytyGA6g/bRo6/pWzWiB5XQvE
	btk8eKzH2C78IQhB59izd2pClyzm8GaaYwfet2COg8dsrxsbOFjmlzFLAiljDaSdNeqik12o+N0
	dbm2ULDfbCbWTOg0lKK58ZbF9vFzWKuV9ioCgadNRFVL0G9RBAEvGsm9zoz2cGHo/YeJosSuvNd
	4F0G15+Ukv2onZdKAjTG0Vej7A==
X-Received: by 2002:a05:701b:4594:10b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1b77a355584mr4315182c88.29.1797348431404;
        Tue, 15 Dec 2026 07:27:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm4539831c88.2.2026.12.15.07.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 1/2] gnome-online-accounts-gtk: Upgrade 3.50.13 -> 3.50.14
Date: Tue, 15 Dec 2026 07:27:07 -0800
Message-ID: <20261215152708.3934567-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215152708.3934567-1-khem.raj@oss.qualcomm.com>
References: <20261215152708.3934567-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134471
Content-Type: text/plain; charset="utf-8"

Translation updates only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...unts-gtk_3.50.13.bb => gnome-online-accounts-gtk_3.50.14.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-extended/gnome-online-accounts-gtk/{gnome-online-accounts-gtk_3.50.13.bb => gnome-online-accounts-gtk_3.50.14.bb} (94%)

diff --git a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.14.bb
similarity index 94%
rename from meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb
rename to meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.14.bb
index 47a4ddf5b6..cd4876677e 100644
--- a/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.13.bb
+++ b/meta-gnome/recipes-extended/gnome-online-accounts-gtk/gnome-online-accounts-gtk_3.50.14.bb
@@ -20,7 +20,7 @@ SRC_URI = " \
     git://github.com/xapp-project/gnome-online-accounts-gtk.git;protocol=https;branch=master;tag=${PV} \
     file://0001-Provide-the-org.gnome.Settings-launch-panel-interface.patch \
 "
-SRCREV = "4e10e28d7d57bdfd9e5324f9de9536f0101bc4a6"
+SRCREV = "a418356c6bdba44fd5e9ae4bf1aa1307c985b1c2"
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit meson pkgconfig gettext gtk-icon-cache
