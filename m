Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.53485.1797871184122762624
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:39:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=D3XoRnc5;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so40704505e9.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 08:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871183; x=1798475983; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6U2sSXKlOffVGTK0vn5I/r8oHvCGYvrWSP3wtelTZkk=;
        b=D3XoRnc5SW3cseedVYIAtgFRckXP0GRwXrWg1D5WzHUXhQng4lSrUpSyWxfXynx9EY
         JV7/W6pO5OfJTsvRf+e6dU89JgAauVCPzKejmQHOGC9EuYnEljDiS49C7oAttdFqi9Sh
         HK2bOohPgTGgqH49/YbP6WQdAcJIYutZaf5Nw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871183; x=1798475983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6U2sSXKlOffVGTK0vn5I/r8oHvCGYvrWSP3wtelTZkk=;
        b=EC5LQhs6n7NeGzmypnCtOymDdaLDcprnvRnVj9OOnHKYGSnyus/mWg7cZkXJcpJB4p
         +Qj9A8d9lucLPnJ288OsJopWptgx7o4uHfT5jM44X/48/UyjhOuYXuYoM0nRkhWB0oPD
         V4MWKEMlGhb6M/+PCxXsy5lFNJf1//jsX3tqQ5o2uti5bO657wvEC64DH6+8ZCWDvbSa
         Z6Jl8tXq3dxQQhZHxys7sAxzhNiXmtneBXTFq1NB58kN9YZ5GT5zI44OPB/JFF80y4tJ
         TaNvECRxGmyZvu3tlp7RD8LEW0vFSId+3LflakMKrj9vXmA43Yh3+p3SGs6u7kZ6rOiC
         CrAg==
X-Gm-Message-State: AB4q+uEty6+kBxcjw2+lhFPySeyQyPAPLsiMEFV9X+Ry3oX/jQD2TXgp
	3BvrcGwX6RRHrV0JQ644GN0D3//VpgfZ8CAaxOXNl/0nOyHu+xcqDHOeGpMB5RyJ2jD26/1Lxq1
	O2KxUqjg=
X-Gm-Gg: AZFdTZfhs7WklmWUcJB8cbODeFhRm3geaLIkU7ipfe0+OBFlB6XkGyH2c+0XcUe7ebQ
	nyoA7IiuMhs8XEH0O9JAQWyU0Jj/hO8KGvC1GgHZA7aBxpxML34QxgyyaS9mnkN4A3VuOh+MAaH
	uqatyomS+JPEfuy+wwrY7+S9e7+8AV9GCvcDZPJ9hyBB7wxnTqyaLV+4qoq0a7wrWQhPuf+ebT0
	na7UWTjL2igaUNy+w3tuEedb8n6eYIOGMljsV9p/dotPEgKxiI9gqmw+cWxYInREitxtc2pCu/w
	3/EPpOUVYcvGPph28xpITADhK1Om5TTHYdHuOcojs4q5DH5ohzvUrib0+jwfe5EtS6WAR+5BY0t
	1FNEYCeZ18tFfAOwz0BENieZYNfgePxyuXnSJw69YaBzAUoh93oN11giohQ30PJdPpXj+PbMvo/
	zQX/bSANh2wvPEhHe61EGJ3KcuqsN6SMiD8TwallBm/SPqxgMt8Iw29w/VQUkp5nuvBDi/Mu03b
	OPgAZTHxMVd4lsW/eQs0kmOjPKTLHOKl5aLnoZGiUCZgiHoFh8OFEtAvpHfgJKS9wRO1JlPz7Cm
	qfVlA9EKlKXSb82k6u6QBP1Sgn7vsbmNvN1EIFFnMvrjTPJt29d0jp2qCu73vr2nOpSrBnwu5sk
	BPQ==
X-Received: by 2002:a05:600c:3b9c:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdb9c908d1mr81513635e9.31.1797871182692;
        Mon, 21 Dec 2026 08:39:42 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm115636105e9.10.2026.12.21.08.39.41
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:39:42 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 2/7] meta-initramfs: Use booleans for INHIBIT_PACKAGE_STRIP
Date: Mon, 21 Dec 2026 16:39:34 +0000
Message-ID: <20261221163939.1258362-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
References: <20261221163939.1258362-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 16:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134791
Content-Type: text/plain; charset="utf-8"

Convert to use True instead of "1", matching OE-Core.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-initramfs/recipes-devtools/klibc/klibc.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-initramfs/recipes-devtools/klibc/klibc.inc b/meta-initramfs/recipes-devtools/klibc/klibc.inc
index cf6209224e..0f76c1554e 100644
--- a/meta-initramfs/recipes-devtools/klibc/klibc.inc
+++ b/meta-initramfs/recipes-devtools/klibc/klibc.inc
@@ -63,7 +63,7 @@ do_compile:prepend:toolchain-clang() {
     sed -i -e 's#$(KLIBCROSS)gcc#$(KLIBCROSS)clang#g' ${S}/Makefile
 }
 
-INHIBIT_PACKAGE_STRIP = "1"
+INHIBIT_PACKAGE_STRIP = True
 INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN} = "already-stripped"
 INSANE_SKIP:libklibc-dev = "dev-elf"
