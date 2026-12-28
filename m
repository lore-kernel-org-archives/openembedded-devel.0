Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25837.1798440298491512091
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 27 Dec 2026 22:44:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QHE0LWxs;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8814340eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 27 Dec 2026 22:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798440298; x=1799045098; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PfEFWJaEtWXXptOiX/pQ5Fwcg2iBvBPaiDnoHFBJA0g=;
        b=QHE0LWxsoD5JiP0qH6adyHtDZgmDvixU3BEzk+LlApZBjy5ZC51sZpjy3XRYjP0lRC
         lAC62GQUXmjClG+97XYrzdpHi2rUwsg6RUrmIea+2JVv9JN3Vgl/fQEI48DY2s6QAhEC
         fDif7wqxZuS9ZsFERsKjrcb6uWb/t9663PZeRUHkn1BHaBWfXcT4+dy9+KnMZyR5EV6T
         lhGmY2mUfCgSuPE2xQh+qlA6j3pKj0UDH74tRVoQy7Zu4lHgA6/VlH39EYETSZvoyD29
         X6z3XEhBHRAdzdHbeSt7S8nuvJAyY6npnKBW1PbLQUCTMUPsLvc6nz8jaGb2K1e2nab0
         ukiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440298; x=1799045098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PfEFWJaEtWXXptOiX/pQ5Fwcg2iBvBPaiDnoHFBJA0g=;
        b=hjGvy/MJl43ryhDDAXgwj/eylXQPfrYElYAK6qca6K63XIhKC2A5mBmeNaHraFDw8R
         z+nMgEHgw2CNbYtFxa7XM6ofS3vz6ooyFEkkVvnh6Icjxq+BpAQ1sl++A7S++7KcAsuU
         kFnMMhuLmEs0PPgCUOseFvKey3s3ZQRK9UZul/8/TI/XrdjggfKAETkDtmikwjP3kOO5
         EL3yDcDX4BQ44Oy+x65q1zNc5e1KkaFpjwGdgl5Xyp8qXEzkJh8hdB9dj3uBwlGCIKva
         sJ2SO2kept3JGrwE8lwbsJ2X+54AfwdLGtGAN36lZ35zgAcBpTyQpOIHmzl+rHLRYzl6
         bH7A==
X-Gm-Message-State: AB4q+uHYiNI1W5WZ2ZYJYodQrrIThkrbHfBTD3pYiy3LmlYR/L1MeqdN
	8hEI+PCQ9potEQyWIbLZr1T5+F1WTRXfv6vfvdUmfWKv8onCEoepwiFNJHUARb7He0o=
X-Gm-Gg: AZFdTZe+fCg86EJzukogLUhWi8qOfo0nn/B/h/1VrxVy4Xmlhgbl6p3pl5Z9Spqb4Jy
	qnWe8/Hl4Kh5sGptKXzgu97AccpUeMT/JkL2nxYJi27FuaTS/glg7EV6q+JRmEJKhDWqqP0rgH/
	liV4U5DcyrIbPUSFDN872ejXq2jaFmwa1XbusX+RTEbKcYnV4bTgPrel0K/9wu6j7uVtt/3EC0R
	lS6sSpK26xtQd07ZGQv6Eh6+Tqs5101pEe7wvMBSNef+Cv3GxruLzBYHOAD+IEc8IZ8AJrbtcG3
	xr3pKdHaqTQ1DcSJUP1HZvEgWkdi2jPqj8tg71SuK2AlS6UfpbDlUbIy8bSe41aUY2+G9Vkr/N5
	WgCo+0EGKxrA7K3O4xErpCK3rlpJO+U9r98wSH11MtvZluE8dqN0n6Cl3o1VQHRaeM5VRKAUob3
	8ubMHtunKnRCRbLkStPMffINLsDwRS221JGIuOiTf1m6l6BROUGrG21YBxATPmNq7ef2vbjyXY1
	7WjK0vL2JHggaCoKNl1T1T3EIaDCpLfDK+bOz/zERlvFiof+mtkRE0x21Rr0G28Jk2tnTaqgOOR
	fGkarl5g27prLnFBs1/Q1/3RK4oEwP+xovwrBsmeC+f0+dxk1FXB39zmzi8QTmGm/Xs8jnlrbsf
	W2nJ6dhmWx3dAYh5EJRQmxpY04jF951aPIBNxdJW7JeGYZ6oAMzfBvfXQZDnohVxXKie42r6Bzt
	c2rh6FxcsXXd2VnsJniFtyhTvZqg8GmsIu/qzGcLawCfchdmfcZNyyto09sQzs36g1S7lAIo6Dv
	LVTwS3T97cOC4/UJ+dJSX94WXPDXRXwN98MH9uTyNYfKqbUNBYs+STWMgGkWsj3MKzXkSBb/4H2
	ebbHXIGohvw3mV3BOMX0d9Ii3w==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr29491332eec.7.1798440297821;
        Sun, 27 Dec 2026 22:44:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm41934468eec.11.2026.12.27.22.44.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:44:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 08/19] bit7z: fix the ptest when run as root
Date: Sun, 27 Dec 2026 22:44:37 -0800
Message-ID: <20261228064448.1120267-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
References: <20261228064448.1120267-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 28 Dec 2026 06:45:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135099
Content-Type: text/plain; charset="utf-8"

The path tests change to the home directory and check that paths such as
"../../evil.txt" cannot leave "..". With /root as home, ".." is already
the root directory, nothing can be outside of it and 13 checks fail.
Use the test directory as home.

Also return an error when a test fails, ptest-runner reported success
until now, and add the ptest to the slow list.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../conf/include/ptest-packagelists-meta-oe.inc    |  1 +
 meta-oe/recipes-extended/7zip/bit7z/run-ptest      | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
index 6e17d5e080..d0df360472 100644
--- a/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
+++ b/meta-oe/conf/include/ptest-packagelists-meta-oe.inc
@@ -88,6 +88,7 @@ PTESTS_FAST_META_OE:remove:riscv64 = "nodejs oprofile"
 PTESTS_FAST_META_OE:remove:riscv32 = "botan nodejs oprofile"
 
 PTESTS_SLOW_META_OE = "\
+    bit7z \
     c-ares \
     canopenterm \
     ${@bb.utils.contains('DISTRO_FEATURES', 'x11', 'freerdp', '', d)} \
diff --git a/meta-oe/recipes-extended/7zip/bit7z/run-ptest b/meta-oe/recipes-extended/7zip/bit7z/run-ptest
index dd1776cab6..3ae1e5518b 100644
--- a/meta-oe/recipes-extended/7zip/bit7z/run-ptest
+++ b/meta-oe/recipes-extended/7zip/bit7z/run-ptest
@@ -5,14 +5,24 @@
 #   this test is memory hungry, it allocates 800MB chunks
 #   it succeeds when there is enough free RAM, but most machines don't have it
 
-if /usr/lib/bit7z/ptest/bit7z-tests ~"winapi: Allocating BSTR string from nullptr C strings"; then
+# The path tests start in the home directory and expect "../.." to leave "..",
+# which is not the case for /root
+export HOME="$PWD"
+
+ret=0
+
+if ./bit7z-tests ~"winapi: Allocating BSTR string from nullptr C strings"; then
     echo "PASS: bit7z-tests"
 else
     echo "FAIL: bit7z-tests"
+    ret=1
 fi
 
-if /usr/lib/bit7z/ptest/bit7z-tests-public; then
+if ./bit7z-tests-public; then
     echo "PASS: bit7z-tests-public"
 else
     echo "FAIL: bit7z-tests-public"
+    ret=1
 fi
+
+exit $ret
