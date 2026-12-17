Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10175.1797466799535554340
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 16:19:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lhYRIxz+;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso397463c88.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 16:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466799; x=1798071599; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKjXz16ecbplXY75HXhs5F6ACG04OIXBIKFMDEZ/Wd8=;
        b=lhYRIxz+Xx7eE+vkFoY7ly6pwoBPIK60lRGdOkkAERXHBGxG+okPVRPkD09yOWrohb
         Zu/rO8/GOKT0CWRNh6wbZLAaQdCP3Xbu7PyTI6t5cAnqozV2v6bswffmmmuTIohRdRcO
         kZZ7bGOlPcXL+NJNIDmvSjeQ4zyeSuPsy4jOHfX+Xmj9F730JEzUmHWen86nqS0S0jvx
         dJpwGVTL51SZdNNWTUEDxf0gIDTY5syUo6R1ptbuXJz8FUMQoxUKVnxQ3rKuvkwlbzSL
         ZoVSSBKfqm74XcS9Atn0OcPQIzYMsCh1c4VW1GobvaK4PmkS3ObUk6BvmMjePS16C8oD
         Mutw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466799; x=1798071599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TKjXz16ecbplXY75HXhs5F6ACG04OIXBIKFMDEZ/Wd8=;
        b=2AyVFhRfh5oFvbNqfjQgwL3i9fPapgTWnKSHqyz61ExRAWFzG9T+fl7IHonibz6kHt
         teDbpUhX/EhyDJ6JVZhkhbtnkyK3e3BF+HgRPaF7vyNmq/H1PQFLgOTnEx7SKSH5UPRC
         CaFxA5Mr++VaLGAkpFzH/+cyYTnCZ/DcPCb8l0flQHHRq5g3b6wSF5TmRJPlINagI3Qz
         WouHXpBmLTiCU28U4URd+gZsY0s+Ph1znhb6dVeoSxZVUnWWwyDNWw54XtceR/+6gXAV
         eQIeKVW12rvYtJc21s9z56s/bw05sQ5FtjgZUQrEkplqoctI8QzSeoJxDNeZ1bzvvR5A
         8BFQ==
X-Gm-Message-State: AB4q+uFDKcgJ3GSaWEbA8qbREAGVMoWDOfKmIZqMlJnhxIshG31pN0Mh
	1PxcPGrOGgdO/5C1fNEDyKVYsMRbJdni/rMJl+lXmurUgdNUYKHi2lb/p9oEx5GMpfk=
X-Gm-Gg: AZFdTZfRdrKD5MybTXumhABnwD/L+Xi83aFi8p3OoDghgvo/vn2FoOA9vSooWEdmGnN
	eXlqThep4yCrNPI5uLkLvP5f3WAV2+aWrD5OudtUE73t+ycy2ocGMpzKWyfU3733os+epRVxiqO
	3QojEovK2UDj8kO20ybNguWD8zXK+MbjZC+QlrAhgn8r9q2/AMI9KxbwCFYJbZ4R/wvNSTw2zUg
	9vzhWm+RXwFiHulVSu1m0/3uZv4BIbGyGCkl7os4BNSn9WGJQcM9G+bvEaydUyTLJNHFZGtOUqn
	FJ/7mygFu/twc3nUkybhzjVF10iwCv74fkgTQv2NgEC4SLAu/8t62pn681hr2DQGAQZ4cQSOHVq
	yJK4xqLr3R2whkuythwRzpo8fkxPEZI5B8/DzdmZ8u/hvRMsMeXA52oxUmmbwN90CJewuK8wXoe
	MSkeAFCgGjhRR+ac3Yhyu0NtcZNkWJJ3i9AFfjRntGiw/o2t2SQh48y0rSsONGE2lhzyG4Btp6c
	Bh5t4O+JPXaiv2HxlEMzkEISSzHeRrsjB/C19aTZHDEFLEZS4sG/Wc9SigaiBqqxm2xkrAoBZkE
	WJwDoyKZSayUKXPYEq0pSKYF5BNvPdkXhsr5zrrs5kcfbOgtGtVnPEgBBaGYhbCZdXn/ByfS3Lo
	2ldrwbHKYgY+VKQKrjicbz3NC0/TiXzyvfBWWJYgJGLYkSW+OmNj3tlsPg4BXSwuFwyrGyvpjwy
	+KDhALfpL3XvYoINy+VGh6AfV2gDbWfTII35RTLgOBRsc9PBjs8Ir+QweTdil3ypvqm/hGmy3N3
	aFLx8cNqHoFNJb1r5vMY177dSe7AC9y+7TW+4DSqwkRdDH6B/FIvxoZ9JqETAIDQOMu7qZ/uyAA
	haA9iQ3wPo+V853Yj7GDseSmjw==
X-Received: by 2002:a05:701a:6950:20b0:1bb:5bd:be0a with SMTP id a92af1059eb24-1bc0c4e5b70mr25803c88.29.1797466798702;
        Wed, 16 Dec 2026 16:19:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm13976388c88.8.2026.12.16.16.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Marco Felsch <m.felsch@pengutronix.de>
Cc: yocto@pengutronix.de
Subject: Re: [PATCH 4/4] rsinit: add support for different build types
Date: Wed, 16 Dec 2026 16:19:56 -0800
Message-ID: <20261217001956.551897-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <lfsro2wdxh7dvo2rmkqddcausrjhcnbi56oyml37czn2spamvu@pea3fibnehcw>
References: <20261216-mfe-rsinit-v1-0-08d9b28d87ae@pengutronix.de> <20261216-mfe-rsinit-v1-4-08d9b28d87ae@pengutronix.de> <20261216173151.1907437-1-khem.raj@oss.qualcomm.com> <lfsro2wdxh7dvo2rmkqddcausrjhcnbi56oyml37czn2spamvu@pea3fibnehcw>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 00:20:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134530
Content-Type: text/plain; charset="utf-8"

On 26-12-16 23:56, Marco Felsch wrote:
>> The /init taken from the musl multiconfig's deploy directory is read
>> directly in do_install. I am not sure a change there reaches this
>> task's signature, so sstate could hand back a stale binary.
>
> Sorry I'm not so familiar with the sstate signatures. What shall I test?

I looked into it, and the dependency itself is fine. bitbake turns the
mcdepends entry into a normal task dependency, and OE's signature filter
keeps it, so the hash of the musl do_deploy goes into the glibc
do_install hash. A change on the musl side does make the glibc side
rebuild.

You can confirm it like this, after a tiny build with RSINIT_MUSL_MC set:

  bitbake-dumpsig -t rsinit do_install

The list of tasks it depends on should include
mc:<your musl mc>:...rsinit_0.1.0.bb:do_deploy. Then change something
that only affects the musl build, for example add a RUSTFLAGS append for
rsinit in the musl multiconfig conf, run bitbake rsinit again and check
that do_install reruns:

  bitbake-diffsigs -t rsinit do_install

should point at the do_deploy dependency. Also compare
sha256sum of ${RSINIT_MC_DEPLOY_DIR}/init with the /init in the rsinit
package, before and after.

What the signature can't cover is the path. RSINIT_MUSL_MC_DEPLOY_DIR is
guessed as ${TOPDIR}/tmp-<mc>/deploy, while do_deploy writes to whatever
DEPLOY_DIR the musl multiconfig really uses. If the two differ, or the
musl TMPDIR is changed later, do_install either fails or quietly picks
up an old init left in tmp-<mc>, and the hash will look right either
way. Please document that the multiconfig must use that TMPDIR, or
check in do_install that the file is there and newer than the stamp of
the musl do_deploy, and fail with a clear message otherwise.

Thanks,
-Khem
