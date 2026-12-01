Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2387.1796090159380865703
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 17:55:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=aiZnANwQ;
 spf=pass (domain: konsulko.com, ip: 209.85.214.176, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso75673115ad.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796090159; x=1796694959; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZBp/tEVPzmIRjgscK1W3TfIj+RWMUv/lI4yIFggO4c=;
        b=aiZnANwQa6ffjH+dt+j/alP2+Vek7lxOL3VDLSdy3OMXiLAAts5eSjf9hSmkfHoWcW
         rYyoJkX3ZdhUwX8s1iLKH4sqOzE0ZYNmcVW0EYnKOeiyysM8xUhyOM9brdP7ZaQ0Rf5m
         gARhidpWjGSag3JHYnzyrsN8WOk2ZTN/eDcKc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090159; x=1796694959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZBp/tEVPzmIRjgscK1W3TfIj+RWMUv/lI4yIFggO4c=;
        b=kOFA6zrhepCH4GsZ1zNr33t5Kv1FQD/TQSiMrmYHUs/P70o8OZw/55reBfoqrxk/Cl
         IqnD/2yzF+sDShQ3NhM/23+lgJ92dvjJuZsp6qttCdA5Q13WnUhqXInRAmhE0PbCC6yY
         wcq0IBzzru8aXnJtaeYtr9fnpTD4Y1b1rhnRu4rQytoyDBsg1v9pwkcl7tAk/Yfr5TyD
         jTIvzkNQWyfQTq4tIIWwjOnPRCZSTY3vz/LikV0ms01ilkSXEB/cVgNrBhevqqRRnCqk
         McRc/LfjkGjYMXXK8D2TRNIDDniD4+mwryjMKU/I6BM8Kaufk3y0L58KVikBRwxf3Vyo
         JsQA==
X-Gm-Message-State: APuU4Z+oyhpD18VzzXtS1cOiKo0c02Dy0cK6CGLA9HWxb1WvFqUDsKve
	Wp4LLvN1nNg5/Cv+eohv7LAtwRKCVUbz2b8JC5Z6nJuiWu3r2hikpracFUV8v1aGj+A5UoxcGL7
	SPb4m
X-Gm-Gg: AZFdTZfLjWmAd7vEvhWJwdbZLfSfDraOQ4rHKr5p/pVAFr3/Zg+6rkuwc4n9kArzk0S
	sPqBp96BG3iRIUDRYtFasOcrnjflTXZNcKD7PLQFITH4lUL9tZbQ+8laVxLfDi44+rd3iA86kht
	dLpMMHuPP9SgikdLzREHzP8KkTjeICQXALHLGmLYCSkYzahs6uerRq+Pp0TlJRUZf5U5ZODzax0
	gusLYiepX85NG2jUU05iYbA6hWQtGADp2wTrqJEv01A26IkYJFTNg9toN6KCMnaofqcD3RvDRYS
	BOzwMeoaIET/Ntz8zIUbGTjV2Dci0Dd2RW1a+ymG7R1A/DOyw1ylWh16u3ZSiAfiOhelG+jnc5z
	MKc9rfLAY7OK71NWdJZuhV6njlF8GiTMkN5r6lFDgneMY9P2TwYXG0Adw7NQjOn8mlmw/MdTeoP
	JoOjSG6WOpN9w/BURsHycqJlbpOhBdW33eYArfvQhy1bAVhz3xqyucFnRcJAOHV4DOcZyhq/tGr
	cx05d/VrTgt8wQC6S4Fv6WfnWIjNx+mg5XL9e6l+oBn68IJaRVVPViC3toan3hz6eUEMbVd/Ly9
	S4+/Qtgh7S5elgYR9ksaMKchhtY+kJbQci8BSvMran1PEVtMj39L8Z4bQXXwhgGnb7KRmZCoVM5
	8/wcWADV8G/GmU3hBJhuQ171KyxY=
X-Received: by 2002:a17:902:db05:b0:2f0:436d:bdd3 with SMTP id d9443c01a7336-2f0436dc4d9mr263514235ad.18.1796090158770;
        Mon, 30 Nov 2026 17:55:58 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm36452035ad.30.2026.11.30.17.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:55:58 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH v2 16/26] libcurses-perl: add perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 17:54:29 -0800
Message-ID: <20261201015526.1956497-17-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201015526.1956497-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
 <20261201015526.1956497-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:56:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133635
Content-Type: text/plain; charset="utf-8"

Curses loads its XS code with DynaLoader. Nothing in its RDEPENDS pulls
in perl-module-dynaloader, before or after "perl: generate
perl-rdepends.txt with perl.req" in oe-core, so the module fails to load
unless something else installs it. Found by the perl-rdeps QA check.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb b/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
index 96c37b49f8..e2cc901d5e 100644
--- a/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
+++ b/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
@@ -25,6 +25,8 @@ CFLAGS:append:libc-musl = "${@' -DNCURSES_WIDECHAR=1' if bb.utils.to_boolean((d.
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-dynaloader"
+
 do_compile() {
     export LIBC="$(find ${STAGING_DIR_TARGET}/${base_libdir}/ -name 'libc-*.so')"
     cpan_do_compile
-- 
2.47.3

