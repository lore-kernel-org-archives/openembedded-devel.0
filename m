Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17980.1797503817926957351
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SRfXagi/;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so1536496eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503817; x=1798108617; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mms+tp0XxckU/fi3UMEy1XKxeG+aCOqnwwJza2ZTh1c=;
        b=SRfXagi/9qsVid+nLWRhpsVL4tIraTcVyoAyMBwB3isNl9hJEETgH5vNWjxClzvE0T
         jEmbPXwIu3DCv3rg0AdwLZRFMnoOgnVc1RCk9i5sCpLyfjYUlfKebBgzh9jgKbQvF+rH
         viHVAWPmTJtbyhm+m1Ys5mAmM8UL8hhFCFZi0laTIDvkDFmSp6MOUyINBWqM/svAdIO/
         8rAhriKlvOncc1/HhRIOUDSDL5poLgzgOy3qkCBkHJYJZh6wipcoe+o1r+wKZNZ0VtMc
         XlKmVVRTpLw5Qv5O1AK1xlrQGdPF77VgPozbzB7MUZkt0HTqkqyqJradDb0B91q7qAJU
         VvLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503817; x=1798108617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mms+tp0XxckU/fi3UMEy1XKxeG+aCOqnwwJza2ZTh1c=;
        b=OZWHcR4HSzJJQm6hfphjg95Agpb5Wf+NdXi02u3x+LISCCDT8fasw5yw9sF1NVuSQA
         X7E24msrv94XMbppR/mMidiS5kWoBSGi1AU+HMEgJ4piZYG+nOnos2KE4GQD7+sDOH6T
         +p4cAIvBCm4o21ynuL64xd9AQos7j29XM8GfNJ2Z/chgl09YOa/TsDqOX95Qx3ioPm6S
         hRy0c2Q0c7v/X7TkYbTawydCtRn0ePuRJ0V1dom+jkX2uaR+rZAZglOQCN8J93vpEEgC
         eJ+rOdpRQHNa+QW3nELjz9HFG7Zz2AVbRj55Z7xpy/hr7XppB2D6xgtDlVApAPOcpUBK
         povg==
X-Gm-Message-State: AB4q+uH9adA3VRyk676dFZ8LYM9ZoJwgW2pNmDlb7CwlhvTZh+u03CqF
	daO+z3ZMz8VqoAI4uJILURSxhBN0lTylZKmJyZU303byVbE2i++JBPWyjFslPYUkJh8=
X-Gm-Gg: AZFdTZfsMYYLYr0fOcCIm1j1drexQVwC2xmzk5VZMpMfyw1RJ+724KIUdF6I8vt2Ave
	l8NMv+BrIdF9NJCsDr34QUvJFY5Y1hXFnJproj2l0UembrO3dFtjWkHfdKwZJ0LOLY+AQB/aEeL
	fPyRjbUWZGAkpllOGdlELHHvyfS85/bBX7yNAE3/yQ0RfddSFB7StoUlnZiEJET47rqjtR+EviV
	LiWcUGO00ATVXHUW3FBeaKvsPlv/N5OGDw/N5w1ljWQEVWiLFMumwWN6TmKz2GWaujccj6Z8yn4
	DFnbXpTiebsuiknVjlcwZMJOekTnm82k25MgtaiZIr0O5n3NBXk0uZKDNbTSRYsD4S7rJpPiEGa
	rKernlyyGRqARuBWoWnx/khLJaq4jeJwOPRrzsSbrhFq07tbGRA4UtQLqGDy8ss6V7gQJeJ0q8u
	7qDY0dkXdQxX5NICqT1us+YQFmPUCNZw1uoie6YEGqHejzbJ24Z8f4tCYi+zgWaxpVZj/DJ9hCe
	v5b4L7XUn4pSnIKSgkhauapMnPXkJxhEriC+WA0tfPnkBn7cYXHmZleUYJJxzZiWoAQGwu9O1DJ
	ZH1YZWoRTR+ZTjhT0GkM/sZv5/IH9njFjNn4/rQYEBiVEKPhJR5CnoB3g7C/tIichYRFkdaGUCu
	ajwq1eAZTndOfywiqX2lCHt0Gb8VngIlmcN93+lWSKy7aqYCUZqUmUB73i9O7ycxKWVVdo/wkeu
	X//PhW4jV2KKYIG+Fhdv5oUArYprh0v7EHrcepthGr5XsrVnXdo0xZyd36hi+kYpkwUXM4S0nwG
	zilWndqhie5AVZm0LiSNL7YdrtoM/J864y43QCkbJPRJxo3+MOz0wLNXGEr9qjLk895E1M7BRVO
	3by/LSoW8S8o25xHoonG/ZRzJ7i1F19d37K8NRhTvAVGWs0=
X-Received: by 2002:a05:7300:f602:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-38a721ed7a1mr1682913eec.4.1797503817175;
        Thu, 17 Dec 2026 02:36:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 5/8] exo: Upgrade 4.21.0 -> 4.21.1
Date: Thu, 17 Dec 2026 02:36:45 -0800
Message-ID: <20261217103648.603687-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
References: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:37:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134603
Content-Type: text/plain; charset="utf-8"

exo is deprecated in favour of libxfce4ui and libxfce4util; 4.22.0 will
be its last release. Build requirements are raised for Xfce 4.22, a NULL
item crash is fixed, and translations are updated.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-xfce/recipes-xfce/exo/{exo_4.21.0.bb => exo_4.21.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-xfce/recipes-xfce/exo/{exo_4.21.0.bb => exo_4.21.1.bb} (90%)

diff --git a/meta-xfce/recipes-xfce/exo/exo_4.21.0.bb b/meta-xfce/recipes-xfce/exo/exo_4.21.1.bb
similarity index 90%
rename from meta-xfce/recipes-xfce/exo/exo_4.21.0.bb
rename to meta-xfce/recipes-xfce/exo/exo_4.21.1.bb
index 354a5c0426..b37a5e4425 100644
--- a/meta-xfce/recipes-xfce/exo/exo_4.21.0.bb
+++ b/meta-xfce/recipes-xfce/exo/exo_4.21.1.bb
@@ -16,7 +16,7 @@ SRC_URI += " \
     file://exo-no-tests-0.8.patch \
 "
 
-SRC_URI[sha256sum] = "26f85ca2db3bcf99d8b8af28b0d565b0186ccc3d2ed4a5ba315f6a589b8bc2c9"
+SRC_URI[sha256sum] = "a96ae5dd41d27a039e8f83668803d21d6f303f842f7f03d789196b69f236c1e5"
 
 # Note: python bindings did not work in oe-dev and are about to be moved to
 # pyxfce see http://comments.gmane.org/gmane.comp.desktop.xfce.devel.version4/19560
