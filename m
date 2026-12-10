Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13816.1796875476133927455
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 09 Dec 2026 20:04:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=O3K8qcRi;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so2889460eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 20:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796875475; x=1797480275; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzsF+j3aLrvdZf0EAvxqubaci9oId6yyoIjR7HLvSPo=;
        b=O3K8qcRiRWMHMzI25xfZqiFEUOTwXt41n4SdE+o6uyqXkzfHwwWwjZCAIsvBruKNCq
         B0+lLKZcIwi/7YkM0rNbiflYiiQpw1r6072j8cyyqhK8noW2Ds7QYRYIx2ClMUkx+691
         tREPZCg9Y6GbUj3oUaGRN64GPkqRlzvHuxbK3b9pcacAzE5WTUJ4J41qspKgDVmIhQeo
         Tb16tDRkYCu6+4M93o47/mtb2IRUzok09ckS+pa4eyWshNoCIGwH93pPYuYzkNslBCtt
         pP+UKzsW0j2CwSs2k50gkwParN7c1qQPz4LhDQjj8RbK0GnNQKXg5HphjzD0s48whLtU
         DZfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796875475; x=1797480275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzsF+j3aLrvdZf0EAvxqubaci9oId6yyoIjR7HLvSPo=;
        b=ixYSE6ZpvWm3clSGuM5D0JnZ23pw1JQLkvSM9U9X72W3RTzVhkp/vZFQzRlXt1rY5U
         g5yNiHWQB/jaR7XJX+/D3tLutz2SUFp0Cs0wJz7wFgQ2LOA7oQo/1jmJoy6JKrliPfKy
         8LFJjmajptdDOFunQei3kchc9wGg5nQJ9KF3ivDzZGlwttushWSYPF3yDEDCSYbx/bOJ
         RSUv2ZJPy83MeCjwfYViGETc9r/+cDJiMktEX7hZJ6zBi7sS44s2kh7ix+jAof6Crq4p
         dK6uTpnE6FVh4DOp0qDDG01Gapy6/yo1EeANtjoJECVPiaLwfVDJc9MSMMlwa0S+qkLm
         80lg==
X-Gm-Message-State: AB4q+uFNeNUVjILvrQ8H1ygQXQ9qnVUnlsNUnlVamahvvW5fF968fqx0
	+HpoR1/+Y9sTftNOHX/onm6r2t6bIlwfqIX6FCGnjUAaCkiooyUP217RlhNJbodz1B3NLA==
X-Gm-Gg: AZFdTZdJqs8d2O3SHTrKDkg71Ilm8w2eyF4GG6W7x7cjv3Hz0h43zRT861avK4muiTP
	37f3iY5AAbUP3LD8plQAzinO/7/nK/rNMfuRi1bhhfG5iefb4A126wJNtwMLmsr6axK7V4PjK0R
	mULl89DcvRX7ys0cy4H6aW4VmIUdwicVi20YhgpAyqDCxonE6Vi8GWLolAMJmOd/2NZjUaudzwK
	xrMamXYOuRoDy3h70tRxUaNnEdV/3Jeqeyl91NR2cm0SyaWW1wdSai+uE32A1oJJ7Eho4xFLGRo
	4svd1wUqHEm9a2fdu35DZhECdFl/HiHLwQSaTbD8RI9XmuvSsfn8iEdKNDVORHPWl6GxlGHmIhl
	A+z1BtyKTPH6dsgZcHjc0ptBNGYe8FlHS061XHj4IO9YdBlYvDbCvhNBAtm3BTH7ZCXPkH4nfpC
	OuATuMw7vIVDNWjuteA2SZLeWsphsFKP26BJtV+dghELTxbSi6446elZ5FWNVpZeS16n2jkt/NJ
	t7aA4god2LNDNXASsv+y4itB7BwWnC8ChsqkwHgnv73HwpxQ6JI4w73fLHCsnEsxlwY1vNf4Q2Y
	mJvItnGt5JpL2BRQbvxKPlYpfM2Q/wCa38sg98sxd8QPexz4APAIFn/vUzR7K/cG5z3WgBPLtJN
	XfmFwbUZXTmXgal+F7mIe1IjHAjqbwbNGK8kBaRfnH/mOvh6vP69aWvVyOAo+ay9T+VsU/WwlEH
	2ONKYTQRA+Fthl5dPuyOrHMzxFccjm44MnmN+rVkZH3m3VBxDs41SZV3PgBwvaw4Q6Cg07oXZzN
	fzht8/dKhIYnqm7OZ3k2IYrjbMSPZ7VlqwALyl+zNC7ECJyKzDMskNEDGkt5LdY/tKouDoUid2D
	W1nr
X-Received: by 2002:a05:7301:144b:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389bc3547f6mr4048290eec.16.1796875474546;
        Wed, 09 Dec 2026 20:04:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm12572333eec.26.2026.12.09.20.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:04:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 2/2] unbound: Upgrade 1.26.2 -> 1.26.3
Date: Wed,  9 Dec 2026 20:04:30 -0800
Message-ID: <20261210040430.1701595-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210040430.1701595-1-khem.raj@oss.qualcomm.com>
References: <20261210040430.1701595-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 04:04:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134270
Content-Type: text/plain; charset="utf-8"

Security release, fixes CVE-2026-129515, CVE-2026-129554, CVE-2026-131913,
CVE-2026-133557, CVE-2026-133569, CVE-2026-133572, CVE-2026-134904,
CVE-2026-134909, CVE-2026-134912, CVE-2026-134918 and CVE-2026-137154.

- crash on an empty CNAME RRset on ANY and RRSIG queries
- heap use-after-free when a stream transport client query is jostled out
- possible code execution in the DNS-over-QUIC ack callback and when jostling
  a DNS-over-QUIC stream
- uninitialized heap leak on the DNSCrypt cleartext error path
- crash with fast_reload, respip and tags; TCP outbound race

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/unbound/{unbound_1.26.2.bb => unbound_1.26.3.bb} (98%)

diff --git a/meta-networking/recipes-support/unbound/unbound_1.26.2.bb b/meta-networking/recipes-support/unbound/unbound_1.26.3.bb
similarity index 98%
rename from meta-networking/recipes-support/unbound/unbound_1.26.2.bb
rename to meta-networking/recipes-support/unbound/unbound_1.26.3.bb
index 8894a59d07..969499550d 100644
--- a/meta-networking/recipes-support/unbound/unbound_1.26.2.bb
+++ b/meta-networking/recipes-support/unbound/unbound_1.26.3.bb
@@ -14,7 +14,7 @@ SRC_URI = "git://github.com/NLnetLabs/unbound.git;protocol=https;branch=master;t
            file://run-ptest \
            "
 
-SRCREV = "f0cd7067d950921427c91ade4ecf060e944f88eb"
+SRCREV = "23ce5c3b5d2e28160abe81a5cb9cc2741ca4f5f6"
 
 inherit autotools pkgconfig systemd update-rc.d ptest
 
