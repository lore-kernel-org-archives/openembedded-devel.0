Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88519.1797289561056900354
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=JwrRzT1C;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso83702f8f.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289559; x=1797894359; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j7V58GxzhWvisRU9Oa2DfYPv8XxuBElkmtDJ1u/V9QA=;
        b=JwrRzT1CKur0mamuo1kI/F2OGUqnImRj8EfKZMbyb5iQB6X3xh13TLzbVJTWIniKpG
         FB9UOBeqpvw9CCcBEZpUcYTN4Wene9fIQyzRvD0vLNQMGoUWduY7xCeb3hWsicoSTMEJ
         ltNwxmbyQ+uFCX+MfBbPikPfBzp+gm3dmETZs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289559; x=1797894359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j7V58GxzhWvisRU9Oa2DfYPv8XxuBElkmtDJ1u/V9QA=;
        b=HLj/ajqYkqWFx96ZtCJNd5LcaYwxoGN/8lzGSh3odiaaC5mqRZF4K2nBQXLB6AHKO1
         Jtfe8aiWH6VB5cYbTdoY52EmhUtgtrPN0P/z9x1E6oC8s9a4tZPRL5jxlFO6vWTWn9K/
         ZWKVgy2pGxMNG+oDz/t5K+7HkIQ0U8kgr1OrdA4YxYLBTpnAY5cWb9SAszjrsq4sO0T2
         CWjHwN5mOpNRrmgD5RLckyJCQZWsH0z9cWwXFQ4m95EFjv4PqoFuHWqQP3qQmM8a80GT
         8BBs8AVkqhphe2LU8+aojaEknEb0c8OpjXsvX08R6BYskC/sy0MQ8gaWtyQfzw2VAfZU
         ccCA==
X-Gm-Message-State: AB4q+uHBrtAOVxAUi1AMj0jeZRxWqo85sF/QGRnn7o6DirUQJhDVqT9d
	uC2GJj9AuKUFg4iU3Z4fTQWLwjyQ/TD1nfpviU5YPk46CjfY9LyqdDLIxr3ZKicVeNNWhGK+kLg
	UK/oOK2g=
X-Gm-Gg: AZFdTZdFE+n89wF5PFy3J0j6KxnkPOd+Ld/XTjAKt7TeikruZBTPKuSwXRjhWBj2Pba
	IzLBwURmeAb2WDFtIThhWfh+EHUi+uFydRNODDnJvlas/Pe0YKxX1xeJ60AlfJMIAf0JKWz+ict
	86tlFodDthJ51PZSfS9jh25baDJ8sdQNNv6xh0QqWjSsUqSAKO+MAKciZytoMXDvo6hOzV97las
	rhvzGVCB3jHXrxrLmGwJ84GDrRAbi+rNmwGko9XQka9sPvBJejfhm+D2p4aXG3AdWNFdanWtJgY
	TyrPuK8K/UMW7aoDWWn5SUDXU5pVBMCe+Fk4u5PpfuI/ohwGbKZ7jeABIT6Ug8E+XQt0Ooz6cfi
	PabqJEWbI4B9xxwv1UJcGEhb8kck6+BhmQcpXJ0Urdz9vKwEFu4xMscO3rFCN9bEMjgZDaRFEsg
	419OVuSIQ2g8977L3j/a+gOSeeCSyE3qKojHgSxMyWKENnDgTWMkX5L4nh8tBMYGZ33wFpItjvl
	iWUK44Cy/S33bqWHg/KOLtMCb535oS/ZMwZLkbg+cT9aHB77tV4Ry+YfZPJIdRGfzntE9CkD0GK
	le9GtBVbejmElyythujaPXMRCsBL4FrbpolXzvSO8xjiRX+JWhg59d3vUQ==
X-Received: by 2002:a05:6000:1869:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4e5587fe2femr12788156f8f.23.1797289559611;
        Mon, 14 Dec 2026 15:05:59 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:57 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 10/21] meta-networking: Use getBool() for GI_DATA_ENABLED and GIDOCGEN_ENABLED
Date: Mon, 14 Dec 2026 23:05:29 +0000
Message-ID: <20261214230540.44986-10-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134444
Content-Type: text/plain; charset="utf-8"

GI_DATA_ENABLED and GIDOCGEN_ENABLED now hold the booleans True and
False rather than strings. bb.utils.contains() fails on a boolean when
introspection is enabled, and comparing against 'True' is always false.

Use d.getBool() for these checks.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-networking/recipes-support/spice/spice-gtk_0.43.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-support/spice/spice-gtk_0.43.bb b/meta-networking/recipes-support/spice/spice-gtk_0.43.bb
index 5dc30e58e2..17ec8c4fe7 100644
--- a/meta-networking/recipes-support/spice/spice-gtk_0.43.bb
+++ b/meta-networking/recipes-support/spice/spice-gtk_0.43.bb
@@ -33,7 +33,7 @@ do_configure:prepend() {
 GTK_DEPS = "gtk+3 libepoxy libva ${@bb.utils.contains('DISTRO_FEATURES', 'wayland', 'wayland-native wayland-protocols wayland', '', d)}"
 
 PACKAGECONFIG ??= "${@bb.utils.filter('DISTRO_FEATURES', 'polkit', d)} \
-                   ${@bb.utils.contains('GI_DATA_ENABLED', 'True', 'vapi', '', d)} \
+                   ${@'vapi' if d.getBool('GI_DATA_ENABLED') else ''} \
 				   gtk lz4 opus sasl smartcard usbredir"
 PACKAGECONFIG[gtk] = "-Dgtk=enabled,-Dgtk=disabled,${GTK_DEPS}"
 PACKAGECONFIG[lz4] = "-Dlz4=enabled,-Dlz4=disabled,lz4"
