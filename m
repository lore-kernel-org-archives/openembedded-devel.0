Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88560.1797289574149255590
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=DTpT2izy;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so64969f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289573; x=1797894373; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=euKzOgqDTVar0IwIBj9ulW/s0CuCVwlj+DjD3lj6HuE=;
        b=DTpT2izyNRDCdK+jbPOUINl3oUUb1GU33pngmPnHArvoI0ykL6xruh1Evufhyb3YsA
         MUM1rPLIhP1kIO85RtWjqBzkKNUL/4WEFZFPlq+fV3G7gbIVGm9kGDRka8+gfr8L1V+s
         bMDIap1WyIO+GJsw2AgTHrMkdabkA06ZPgg18=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289573; x=1797894373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=euKzOgqDTVar0IwIBj9ulW/s0CuCVwlj+DjD3lj6HuE=;
        b=mR6Y5oh4Pj4lm61yg5OQHDGAU9X8sp356ijpYzyZ56HvjrUAfm4vhMIgvkmExGMIN+
         3jClmySo09zdGi12U6Y9iDBI/xqqSHMQa1Wg42I8IQQM+MsalbQT8Hify3sXCiDJSNVT
         adRL5ImlGPkJbziRctc/41W8hFIHXoLrcCYfuY/1wgXzIL+/Y1UoAYqARUsnnZHYVzs4
         Zr1njK5lGj9KL/jxREzCNOqU78eA+SpVf3lQfScA+Ib9uRpUF2CZ3qT7ky27MdLhay3H
         wjuFgTjfvIZtro4F+q8aF6nwp2AGRCj1IMvNKPdtKrx+/UUPsu63ghV9C6pm3VMpzXLH
         Tfag==
X-Gm-Message-State: AB4q+uHzEkJUZeEehKlNcU1/iVktgVxu2+a6r1HTDQKw+YNSGQGySgle
	lAZYJ3lqwLfT8BtQMWrJ2FC9nNXVaJ335f5VqXxsCMb9VPy0PvRXBIQes70gJ+g+BrU4vKQ3U1i
	qhzc8aKM=
X-Gm-Gg: AZFdTZfiVnj0BR+CJvbu+g5njuBTL/CKI7P4I+RCF9QYUZKI+QCEqbcy8vvgVM4VnD2
	dlBF0YyQLABQA4yf0nFG6DWko2BzoVbn+9kNhivAV8df2T3+V6Wg7NC5uZPWz/mxv3Wke7eJtuT
	PpI/1hkBTbIbCErriwWr9x2jPq1qbGTn3adaz8hlSGAPDpPkqn0lUuC03/wD83URhdIcgUQFkZm
	q6Nb7qUTJdI/BqZsU1KS/b6URiNcd4Y/kyyOOPyLpn4mU23JZmOA4Hqwiq7CHtvaTTs8gAv4vd4
	WRMBWpAoR/Gcoe8o8BY93IraDKsuo+nyqQiIu/6gdP+4lnl8VRkQuVonO8BpXGNePIDfZqWfnj3
	Mu6qDWMMqt2hJVNMIZSX1/gyxJQsyDXfwebUwFlytpXyzx8iDylvxBRjPJiLKbm6mM5uL7jCGPu
	0StqdyvmHMS9tzcqtHJjTUTMrXs8uY7ac6SYV/pQF5uXWhcKTgHpszypFzepSt71uXaVv5fHQ+r
	p9XofbV3kqnNRJxdSQ0C8WxRgrfqqbD+dJceGAkG4JWYNk+XU5vNEsDzCLeO215q5pKFYXeo/IP
	f3DV63z0WFbnD6jlAx3effpnWLL86Mw7QNfv2lHO9uffkk2S6gxZP090tw==
X-Received: by 2002:a05:6000:2385:b0:4a9:760f:183a with SMTP id ffacd0b85a97d-4e55870821cmr12715819f8f.32.1797289572705;
        Mon, 14 Dec 2026 15:06:12 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 17/21] libcurses-perl: Use getBool() for ENABLE_WIDEC
Date: Mon, 14 Dec 2026 23:05:36 +0000
Message-ID: <20261214230540.44986-17-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134451
Content-Type: text/plain; charset="utf-8"

ENABLE_WIDEC is now a boolean, so 'd.getVar("ENABLE_WIDEC") or "True"'
turns False into "True" and musl builds with ENABLE_WIDEC = False got
-DNCURSES_WIDECHAR=1. Use d.getBool() with a default of True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb b/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
index 96c37b49f8..3b06446c45 100644
--- a/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
+++ b/meta-perl/recipes-perl/libcurses/libcurses-perl_1.46.bb
@@ -21,7 +21,7 @@ EXTRA_CPANFLAGS = "INC=-I${STAGING_INCDIR} LIBS=-L${STAGING_LIBDIR} TEST_SYMS_OP
 
 # enable NCURSES_WIDECHAR=1 only if ENABLE_WIDEC has not been explicitly disabled (e.g. by the distro config).
 # When compiling against the ncurses library, NCURSES_WIDECHAR needs to explicitly set to 0 in this case.
-CFLAGS:append:libc-musl = "${@' -DNCURSES_WIDECHAR=1' if bb.utils.to_boolean((d.getVar('ENABLE_WIDEC') or 'True')) else ' -DNCURSES_WIDECHAR=0'} -DNCURSES_INTERNALS"
+CFLAGS:append:libc-musl = "${@' -DNCURSES_WIDECHAR=1' if d.getBool('ENABLE_WIDEC', default=True) else ' -DNCURSES_WIDECHAR=0'} -DNCURSES_INTERNALS"
 
 inherit cpan
 
