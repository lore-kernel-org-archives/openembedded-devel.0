Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17781.1797503787591089782
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FU6uUL9Z;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso758146eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503787; x=1798108587; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jty1CfuG8nVdOv6gkJCiS4GrRq8T1l2RrmV3lDshEQU=;
        b=FU6uUL9ZTyk4mN5MHc2uLbvyC9/lX7aMIVADBZbCNoXn8TA0jJpsKGDso1kuvaNYEH
         Ku174DyQdw9WcXcXo9XrkodyVL0nPG1/D38QNkfBrxANjMhEPxNG4hCs6OF8egxq05eq
         cxsBb+jm5Yfisig7VNDGbJAFhiUzNLwJ2QoUwLLYnS/kA/gZ/4RrPPa2mX9BFrfwW0A/
         Kb0E016hnTEVDoy9YoHJvA/aXlvH0kPDOAOhipb/ZBrtFBf4x8Es7n2Mwn2Y6uZ7zBe5
         QtgWDR+GR6as2gsqIuhso7cQzPaX28gUVaiYAcTbB7FSTuwRqA9EMndWm1yVJP5+B+bl
         7veQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503787; x=1798108587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jty1CfuG8nVdOv6gkJCiS4GrRq8T1l2RrmV3lDshEQU=;
        b=i+rdXxh02R+M6T3Q5mFCo12sRKUFN9HgqkZ2iXOihm4GMuprSVUISHI1fc8iJ6RVx5
         stUZ+TexpzhI8aPoYrnGhyYpU2a680uc5vx0yswN9TJ1PNdl+Q4JeVMcOXkZlCv3CqA8
         LrDbka9oIenOHJeFfcIoz9f6IcMVkZ8J4OxfLmAWDvwwbhlERq4RVThItqAqe/QQBBoB
         bC/Ouy7I6FffbMhn25kUuAaR+dmNOLf4VwtGK5WpErF09nECfwBoiVyiD4gCcIRGDtFW
         t76fBo2tm3xohlt89p8OIOqtcBSMNJnuYtUPTR5F3iHhJJsRkFR7t0DZGDeOw0xcwmjv
         VrEQ==
X-Gm-Message-State: AB4q+uGNGer9i+QFo8eUt2RRTF+Wq72YCNEJkzNQsL0feXBHBQt3G7Bh
	Z1+vNLte0Mh3+faqLFIMk+2pVbeHWEeM0UK0GonhnglS1YOtne+Nto5zvvs3Xh8Szf8=
X-Gm-Gg: AZFdTZe0KVAxwGFBODIm6aIdKpt+j8xMYp8bHe2Ct0ouuFkprUMTTmu9vKcsLEXS5aI
	6BDpYIup5bbOUAgC1c9pwMrufuzIQwY7x6a4AReDe6OaMG5Jr6QSGNhPduzDAeGjy/DPVZxLc1f
	k9Qt0Q0nLyBS8Yq9i21UAtL6FlAAn4kdkVEflheXhS/uuvOAvLtzcCKXSeIt4vvBCRzK9iT9rNr
	sEPoMo1r0MjyARljpyhFH7l7Tl66S3Qk88F6oHSYBkTl8C4cVwkaZzvwhsjlR1xI8S55v6CSQln
	tWgz3yJrw6j0biQQPzXVDaFnbdkFwRCSF42CYccXGmZ3W+wbshhx5HKNY5ojWJN5USPm4kIgJeQ
	PP1bm9+lseYriK+pHjsbVVAfnQvfhsB58Q5nq9FDUEFvjdZDqicCMxRp0oHJXwaOAmgagzHM8Iy
	NzJQd2bfXGkxItXP207xdnK66MNMjPTdiyjXJOKRvJerCYDqTW11CzsfOH1d3Y3caHEX3FgcPYX
	bCh2r4+8IrNcP5vDkV41T2iCDTUXVVg0ic3f4y7e9zawWvBGXuHg669LQnb6rTxnY5kKbaeQ02/
	bggkdzaEg298NTYQWVhH8bCJyexS9rd7jBtNelotpB2QfnelngMesSahgRnOV1eXzEK42qJ9gZv
	QAs/IV6Nid+6bLJXg4nOUHJnd8Gf4NL5yfdj4gS0z7XQmjsICBClJoLTa9lj7NmQR4pl0whLYgq
	RqAcar1vczQLnK64PfDhVu8d69yNZu3o9IV4ya/SLDZ27PcBF7vn3d2z46L6jTRcGJFCkOL386M
	kf7LscuKvnn/gerCXDXWsI+G1yDUKwzYoPX6HKfwkAHP4K3cte8EsoGCBkVXerPtyynqXa5Hd/s
	AT7EjzkMUKDFklHYCzdj/u3JrQ==
X-Received: by 2002:a05:7300:1826:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a71e87ecbmr1933890eec.0.1797503786866;
        Thu, 17 Dec 2026 02:36:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:26 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 13/30] python3-google-auth: Upgrade 2.63.6 -> 2.63.7
Date: Thu, 17 Dec 2026 02:35:53 -0800
Message-ID: <20261217103610.603544-14-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134579
Content-Type: text/plain; charset="utf-8"

Rebuilds endpoints and resets regional access boundary state when
credentials are cloned or wrapped with a new universe_domain.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...hon3-google-auth_2.63.6.bb => python3-google-auth_2.63.7.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth_2.63.6.bb => python3-google-auth_2.63.7.bb} (92%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb b/meta-python/recipes-devtools/python/python3-google-auth_2.63.7.bb
similarity index 92%
rename from meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb
rename to meta-python/recipes-devtools/python/python3-google-auth_2.63.7.bb
index 5c01859ded..f5209b17b9 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth_2.63.6.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth_2.63.7.bb
@@ -9,7 +9,7 @@ SRC_URI += " \
         file://0001-python3-google-auth-Skip-mTLS-tests-in-ptest-environ.patch \
         file://run-ptest \
 "
-SRC_URI[sha256sum] = "726e51026e783101621746efabc8331ab2bf5551dd752e18f9f3af5f7e1a694f"
+SRC_URI[sha256sum] = "98b2b03bdd951e643512e34d3da528c1a7af85d4d2fead61512c3f5a89a3b944"
 
 RDEPENDS:${PN}-ptest += " \
         python3-aioresponses \
