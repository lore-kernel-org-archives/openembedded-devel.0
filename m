Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33080.1798233554107088808
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ewJFMQm1;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so4972835eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233553; x=1798838353; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2736hdfNQNVEz7nGXNyJmd9ppG/hIGlqW798p66wA7w=;
        b=ewJFMQm1o5uYBcQrMCgACT3bKjN1tqjOqo4xYVEs9ZO2GMSKw89rUm35xFnfgavJCn
         jkf94SJfAMIRYFeJNQAw4h6RKlg4mmTIeJHIOVrZz4v2q05ojhiee3jGo5VkWSJy+3+Q
         v47iKwhAnu2vEMIOWZkYcZHJC7tZKVWy/929Q/5d8SelPgifBWZmMC8jwWwGHap3Awn5
         tDRBGBIkj+ulf1zahavUL9wqG47a3kOOhSFa8RR/Ml3iqbhQ34OACbJxiqIRUIpm6+t/
         Ikg6bNVh9XnbGVvmkiXM5Kgoy7TeAl0Z3mg9Diid2O08b2aCpIBLq6hSCozrLAxEIgus
         wSsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233553; x=1798838353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2736hdfNQNVEz7nGXNyJmd9ppG/hIGlqW798p66wA7w=;
        b=ZDsiKaoE3ZKjWEERWdtu+iwGCqeNN7NXpv2zbK5B8X2dt+IiO3ptheMQUhuHQK+abD
         BocuirC6njxK2yrBxGQdSgW0IIeQalrC83A4dX10mOLdLrQa0TPNoQjAUdDKEvCQkCyg
         HB1vzXERX+8t8FHsPC1rnNbPdrbohhH2SbCQ+NHzNGV9JFdohLNcJs+FHvxQoWGf/wm1
         VOZLgqEE0Gak7Fo/4xjGVWFxRt3r6mg5EeKX/YRVzjZEDOgOv21UoyvOAP/8yL9e/d61
         B8mQgZcRH0KGQMb5WXK9pi/bBpXEc9Hgo91kVAciGmRVjmFGOD2qB08byyazGleBaS5T
         Ggjw==
X-Gm-Message-State: AB4q+uHUcMRk6wjPgRcx4SXkfgOgrxOy5gTclbnD2ufxn0BhVB0bAikh
	J/9/FP9tR+oemwBrBOjJzReHrf0CDoGj4wWaR5BPiwwe3+fScid7YQQin8qyl+LPL98=
X-Gm-Gg: AZFdTZfwB70fGf6br/N4TxwJRb/G7dswTgX0dgjMCUyBk/kzddSsuk/DDJh18HFrsR0
	bpqaT7BpTnsjMImI4Dc1EE3FRlW+LBNOB+Dq2coaHN3fEgzsQRPgy1tQ8PSFz85nXZ/mM70lFHs
	6MK0oXVksnk1LWWJ4a6DfoxSkMqBMQAXx//eqU/xGp5teI+zqDIg3m9SJhKPV/6rdeuCQp+wHnj
	fsp5Y8WdxQgruzR7t3Q4Mds6aC6qVdeIpNTtn8Hx3a8EMRIV73Y/YjnAj0K1CIdVKJgLrOJhw3z
	cna9B0WfRhpURE8+0QW9szumxKZat0rmIW9RjhD793Boj97sSaJHnBZuPrJatgQxRKuctPoTZf0
	dPEPz9w/1Cx3GL2J5XV+plcUCOHX3xYuW5+P02lgf/nl3Qya4ml18ltKZAyL0eLX6dNkqQgKG3y
	xSub+2tLRVVBY9veUh5UlD9Lz6X5Kgt3LlqRObcAiCWCbgjR3xuX7017xnM2SrRvXyzwMnVurU2
	WyHUQDnJhzhBgfR160AigstxbloqWuFvTr6Ho/BEmGKYe3lyD/3BWw3o+e3wW2YLykUn5ZDKq9N
	ZlVAnKwUwYdenXsyl+ghoh9HUOLxjZka1VRgjd9Tyv4Kuq2iGnQgZFLWV/TPgZzahu37hRNUuAX
	FWTEjGv1AsGo2cOSKGYLadV2O/XImvNlPdUdewKI17aWUN4ie5+ZeUWLSWhKXbORJlir/CMTo3V
	Sd6BW1Of2YARboIHd5p6YNHZh/BcSf+35h7uZX4Q+34ZA7INcyIrHKNmRRrrjBpjRYFIhopZeOg
	kP4ctrccDarxHm73r5BgXk8HW6Fjuyfz6uhfbaQHdGRYVgvPaJh6U5qeJQsxR6eWeEoRAlvRpQC
	uxHGCsrW57ZrdrMlcDllfuKRUg==
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr18481393eec.13.1798233553450;
        Fri, 25 Dec 2026 13:19:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.12
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 8/9] webkitgtk3: Upgrade 2.54.5 -> 2.54.6
Date: Fri, 25 Dec 2026 13:19:02 -0800
Message-ID: <20261225211904.3868210-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135044
Content-Type: text/plain; charset="utf-8"

- look up hyphenation dictionaries in the XDG data directories
- webkit_authentication_request_get_port() returns the default port for
  URLs which do not specify one
- fix touch-drag not producing change events
- fix the reproducibility of the JavaScriptCore build
- fix the build with newer libc++ versions and with USE_GSTREAMER_GL or
  USE_GSTREAMER_MPEGTS disabled
- fix several crashes and rendering issues

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../webkitgtk/{webkitgtk3_2.54.5.bb => webkitgtk3_2.54.6.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/webkitgtk/{webkitgtk3_2.54.5.bb => webkitgtk3_2.54.6.bb} (99%)

diff --git a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.6.bb
similarity index 99%
rename from meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
rename to meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.6.bb
index 779d0af2cc..974a198918 100644
--- a/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.5.bb
+++ b/meta-oe/recipes-support/webkitgtk/webkitgtk3_2.54.6.bb
@@ -25,7 +25,7 @@ SRC_URI = "https://www.webkitgtk.org/releases/webkitgtk-${PV}.tar.xz \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch \
            file://0001-CMake-Order-WebKit-process-subtargets-after-generate.patch \
            "
-SRC_URI[sha256sum] = "006a84c92c71a7f168d4dce7db8b3cbe7bd92fe6cb5c87565cdbfd56aedbd7b1"
+SRC_URI[sha256sum] = "805aa90870a94c22832cf2630acb92af3e9ef7fc8992bc70134c443483d1ca1b"
 
 inherit cmake pkgconfig gobject-introspection perlnative features_check upstream-version-is-even gi-docgen
 
