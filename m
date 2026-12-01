Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3082.1796092589137076569
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=L0tJUqYB;
 spf=pass (domain: konsulko.com, ip: 209.85.210.175, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so4429659b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092588; x=1796697388; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wCPHjyoUBEW5F++iiqj2Jv2bh9ro/AQ/fOMPg/mAWbE=;
        b=L0tJUqYBBIXmb/vB66e+kX1i6V2X8uYKgtwyIzFLRlHpMkRKC6QLyD+0CQ3NbE1qp9
         ZIanCW6siORQCmjwDYaBEbbS20NZA0CEu4RpkpQ62J3niVFy6wjWINwra2Ebp1Hvz/gJ
         PoaFg7b3ZnZUIL4weeTq9Mtj0vtKWjbTBxZVI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092588; x=1796697388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wCPHjyoUBEW5F++iiqj2Jv2bh9ro/AQ/fOMPg/mAWbE=;
        b=Xr1amp4OWWQZ6ULqqn2thTaqQosBKNL6qrc1ARiB1rejvH4J0bG7W/5x08JmUnqyHj
         8pA27lHmN0zG+yiEmNtQhcgnH906lxR2dIy7/YfGVg7ooxR0eEiaHEZOE29Kr6uwIA/q
         6Ue5X4Fbj6d5dLobPDma564ZdQ1BL3J0R2qwgfBvtWDI5lMF+OsYb1ShycAVADJBCjvN
         IcVFgHGT6tqO0mSzrr2T/k88rm/8p5t4h8T1I/6yN9xKNatH+IwYkx0MLJA93jx3X/zg
         vdcdnuIiTGe1iWT6bM/jSfXYpFkZvhi1L24xV2CDvMXCeK9YENQEkQm+Kpsfhw+ASm5P
         kJnA==
X-Gm-Message-State: APuU4Z/4W7AL0NOYBl8ku8FxmeHOKxSPpvy2CdaKcWnviIqcIA930ULU
	RUF4HQhtP/Htu3DaLbtr3NUALN1Ql+U2bHQOX1rqFeE/lx/GzpfkM9phyJ4DzujF3F6TGhQ3dNw
	7nuJb
X-Gm-Gg: AZFdTZeHQgT7bHXTJuiPQhEB6h7pXVaOQv8xn0PqcscoWfqz7a/bMFGIWHl0zgNBV9e
	oNOzL2sry/1C+mfVs0m8rrCbr0gXYgix9K/FzlFcX+XZZ07PF7HgOudmTiCIxQ1DXZR13zms5AS
	pSRz4Y2SqeC0+5Hj3GdBeM9vjF5mHixSNqW9zfuJkAhUGO5Wp5FHc0dfl8ibRrIWzeiEHJNJVbq
	uvNJu4T/GCLOXhu/ce+/DqMJeecS6/t0UTlaCZrNZe/nEIg50yOuiYqF6nkkY0xQx9MyenhYmft
	g++izIJph3yYoZysPNmHWMBkOWcFw+za04LaGeAWOxETKXBVid0hjZKNOeJR1V1A8z1OQdCS6a4
	d34BB1QkZYoTrJS1n+185t0Z0vm/n3iLP1051W/jZv2ZOR9FdBV7rAUJpXscZB7k1sqT679lMQw
	1aZy5vhA+hnCWrJLGEfGZ6Lu5aQZv3f+3/O5yYRvvifb9vcpQ+BGaEYwZVAzV78w9XB9m9/xvsB
	R9ra6Vhm3A14Pq40W8DgquxbDlIq+YE1COQqhm58UYlCW7RVfb0l4C1JwSfj1eYGalfWwowrWRn
	30TlrVKnq0vOtUOBsYF/JjADN6zSpeA4brAHFFBb2T0Ox5KJKNGVGZz2q3feNiw0ZJAff9tIl79
	7D+/ItRl9F3WUWq+gVIFrvIO1DWU=
X-Received: by 2002:a05:6a00:17a8:b0:8a7:917:43a0 with SMTP id d2e1a72fcca58-8c87bcbdd51mr32233384b3a.15.1796092588450;
        Mon, 30 Nov 2026 18:36:28 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-webserver][PATCH 31/31] webmin: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:31 -0800
Message-ID: <20261201023529.2821291-32-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133683
Content-Type: text/plain; charset="utf-8"

miniserv.pl, the webmin server, starts with "use FindBin" and "use lib",
and webmin and its bundled modules use many more core modules that
nothing in RDEPENDS pulls in, so it does not start unless something else
installs perl-modules. libio-stringy-perl (IO::Wrap) is left out, as
meta-webserver does not depend on meta-perl.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-webadmin/webmin/webmin_2.670.bb   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb b/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb
index c6647c310f..4f32327209 100644
--- a/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb
+++ b/meta-webserver/recipes-webadmin/webmin/webmin_2.670.bb
@@ -130,6 +130,30 @@ RDEPENDS:${PN} += "perl perl-module-socket perl-module-exporter perl-module-expo
 RDEPENDS:${PN} += "perl-module-warnings perl-module-xsloader perl-module-posix perl-module-autoloader"
 RDEPENDS:${PN} += "perl-module-fcntl perl-module-tie-hash perl-module-vars perl-module-time-local perl-module-config perl-module-constant"
 RDEPENDS:${PN} += "perl-module-file-glob perl-module-file-copy perl-module-sdbm-file perl-module-feature"
+RDEPENDS:${PN} += "\
+    perl-module-base \
+    perl-module-bytes \
+    perl-module-digest-md5 \
+    perl-module-digest-sha \
+    perl-module-encode \
+    perl-module-experimental \
+    perl-module-file-temp \
+    perl-module-findbin \
+    perl-module-getopt-long \
+    perl-module-http-tiny \
+    perl-module-integer \
+    perl-module-io-file \
+    perl-module-io-handle \
+    perl-module-io-select \
+    perl-module-io-socket-inet \
+    perl-module-lib \
+    perl-module-mime-base64 \
+    perl-module-pod-usage \
+    perl-module-sys-hostname \
+    perl-module-term-ansicolor \
+    perl-module-time-hires \
+    perl-module-utf8 \
+"
 
 PACKAGES_DYNAMIC += "webmin-module-* webmin-theme-*"
 RRECOMMENDS:${PN} += "webmin-module-system-status"
-- 
2.47.3

