Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37233.1796059001258875485
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Gvpo3wJe;
 spf=pass (domain: konsulko.com, ip: 209.85.216.48, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so54509a91.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059001; x=1796663801; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyipsh6axVxVCqhGDfmrng3ZYmQFPXTgAr6S8d3eDJ0=;
        b=Gvpo3wJei4eHtVcMhGnSWhWnH2yQjtpECcQldbkn8+ylOZ6B0JAneNdPpZtGxG0Ll/
         11vMaohJq6nxHZv4PnPknLwrnjlfMtcPM9lZ/Pk7dmBcfU81RUtUithD/EHwQKppwL9F
         bAfnaO+Hcl+gIo+g/rzTq8KhfeRz26UMfZTKI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059001; x=1796663801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nyipsh6axVxVCqhGDfmrng3ZYmQFPXTgAr6S8d3eDJ0=;
        b=DgDYuIaYFjxvFcmXCtIFfpo4J67MuTUwpechxYg3N0Onu2hxDNKG9M7qKbF4OCXIMr
         FRCNxQmls3swiljYzm+45LfleXmxIqs4e3DTwlLMhsEMFVqzBYz1GeaFv18MlhlsoqT9
         f3l46J1EduRYZz5beyEnCcjlt+zT6pwau4QQ6mVIFXgXbUGFFU3m5BEbuqOCdjlQ48ku
         uwwrNgHJpMN1CMk9lYnTFlDDIKjndvSDcjNXRbEq5CCFheLokq0sCleN69R7RwNP90Vf
         CkG//H/TC1Gj7W3qhcuYt23E+UnYuMRVb1kaLrc/He6eoerYs8k5wtvrsXGfcR+forEh
         jtfQ==
X-Gm-Message-State: APuU4Z9Wj+z0tybMJ1YGa/j2+ktUbmImc/nvydsaWymt+aZBNwfBvE8/
	h5yzXxB9cRoWCNPiR/4DoEjPvdFHxwo/MHE+pvCr38KDme55xVAZvew4enZHdYAwiiRVuAhm9RQ
	xWWwo
X-Gm-Gg: AZFdTZftAfcYe98fC76dMBbE66Us9TxKl5f0Kn6fIQYrUC8Jg+e0G/fpz3V9ACbbRIk
	zqgg7kXrP/nBFVgsK7WFUNdUwtSM9jYV81vRTtt6U1EsR4rDP3wbKjxvR+S+Ct37NAJDQi/nDd9
	oF+dRs7Q24/1QCzUwuIU7ajEW9GH7MhxHsgaOHWqpogeU7Is0AXNYi9PHwea+ZuV4O805Q9oje/
	eCSGVgGCVgZAefX5pD1CjgkEdVeFjpwdguCXKsZFJ5sBnscJia3bLS1UI+Q14GWIJw/7Q0K6zyC
	w3rTDPo/euoAUzbeijve/Eaz3xSzCuJ3VrPosBoDTWNKdGVwcNuSZKjXQLxijzCaSIZhHkfta5A
	ik4i1tN7gco1DdqyJyacI5JiiKaOOYdctdPhYYcQObf96zOkTvxyvjSf4xGmjGL2QbOzptjIU5F
	dgxvZwyhO7YzfHwvx+1NXLlfcRv8QOtX5pVgTFigT026/S1gMG+VuETW7N/20/q0yyRZRlu4j5e
	J91QV3lqzIOAvDYOqxnoku1sBQcsYYfxpJQDw8RnbPdwC89rIcpIbuXefbiOltf3HgP3aGIJJC8
	TY0Dfk/B+5sIilK9bdSIF85yBAlsY7fLw/d0xe+/ISwRUDAq593Q12S3vR6kyi/PNAQkm7gGIGc
	E1ZF392dFoXq8UUkXqVWKvVgyTq5Wg9zU088dTzKve0V8CvCk
X-Received: by 2002:a17:90b:3e81:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b41c7bc57cmr22560171a91.6.1796059000509;
        Mon, 30 Nov 2026 09:16:40 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:40 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 04/10] libnet-ldap-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:32 -0800
Message-ID: <20261130171625.722642-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133579
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

LWP::Protocol::ldaps and LWP::Protocol::ldapi use "use base".
perl-module-base only came in indirectly through the perl-module
RDEPENDS, which "perl: generate perl-rdepends.txt with perl.req" in
oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb b/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
index 1c7a1b8432..b69c14e910 100644
--- a/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
+++ b/meta-perl/recipes-perl/libnet/libnet-ldap-perl_0.68.bb
@@ -30,6 +30,7 @@ RDEPENDS:${PN} += " \
     libconvert-asn1-perl \
     libio-socket-ssl-perl \
     libauthen-sasl-perl \
+    perl-module-base \
     perl-module-integer \
 "
 
-- 
2.47.3

