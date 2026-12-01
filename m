Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3757.1796095863218624811
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:31:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WVplf1YM;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c71feeeaso8500359eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095862; x=1796700662; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLFgQeh5JgLGBl1d3F0GN3Q8JUn8IeIWFFXqvD9eDAo=;
        b=WVplf1YMrGStF8r8sVAiQxa3mWFNE6mhwsSdX7ZZjcqa7w1zqfaS4Fn7YnuYQvMUzg
         UJk6MIU6ttXQ8nsZDjmnKv5B0V7JDaFtkh/6NAu2WgOLnbNu2EXwRxQFtedg1QHT9nZa
         iSRXbTc/7VBPTmMEbEhRziFW4uTTvBg/OVrI6sJp1qeQhdfK46hyZpM4Qym6ceCqhaMZ
         4loZqB8EMKMD6nZ72qVnByJFDr7Ti7y3sUCnx0gLFJJf6u3LGpn+0W5SB68VCNsaxVlD
         Y8l1Gz8SDqFLNjBWJUELbyJ9uOW1JWXDTSh0tpYbKa0JOhGYlPZ1yJCFKAZjFAVH9yIA
         tfwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095862; x=1796700662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eLFgQeh5JgLGBl1d3F0GN3Q8JUn8IeIWFFXqvD9eDAo=;
        b=NGCC+4WZWXq6FeBeRzmpygRO6zFrz2HxcCmdxVzw9NnPbH55iKv2Z4uYRz+QvtAIb1
         hl2gZxsX2/gZb8BvcYxScpZFw79n1dw/T5PkIqhPWrQEGT6lMDbx2pGXrRNcbSX8Ewp4
         ZF8xJ6tZtvYMRzNPEaQnKrOQZdkgJgfQ/IXyOIhWV7qHZnkYn7HbQyxbgShZtxrKAS+O
         O6/re46xP8/6LLnZ4O/0GLEyZ8zerhH53cPne5wnAulAsK4p0tNGQcJvOv7nqcrjLz5y
         h8VaxwEGq3wIG0CC0KuZafnj2QUp/zDUThdl1etGb27Z3M+RINwzoyrhl0KSmwC3UovG
         zXOA==
X-Gm-Message-State: APuU4Z/6cqtpjn+Pfgmp9bdjEyOLsrjn7imV6h3wuFY7J6pzWjMw7Zl2
	EAap0hS0T2Jz5+Y8SIxsXBNJnjcLv1/LwynREY3cWL/D2CsOMTkVSyl5
X-Gm-Gg: AZFdTZfZdvO9HPqpWL4M6xmJuZDvWbbdE5D1n/R03KzzUPOZP0oR6UtuZWLg19c8SoX
	vi7zJoFBvm8VIeeM6rn6p5l2rnzyaVsQ+MpFjh5hLLqOK6ggraDwXzffNSCrPaB/OmHBkTK0xYV
	3xGxHyYrNAm+YyUdVrOZ73keqxgiew9iEbqlS5VG2Ap0Tehb/epQ34AtoJXdFdcv25VpvwIIk4m
	OiNu0d6pvNadMJm5JYfCL8fyhgQTTrxECnqovonddbyCJ5WrSf/xbuzObYvEQzz1qWcnkK6Fm9q
	UjS7nKJnEryRwB6C3k7YB8Qp7vbAPwHc+MbDNHLfbxTlGqZJI0Bt3t2DoRb565zD0rPuxbbX4eP
	jiApciFAiSImyW5KzPbL8nrfwAy+liHXVXqWmqF6Jw4fm5WJy3cYQxs2wz2WMQZUXIyxto4Vn6J
	eyCZfFvo7jS9JYFWhEIL4EJPGHHyx6rQw+wIEuk4msMBjljQ/jr3Ppe2C82IAqRxEc0FEK73uKO
	ZsOesmM4DRIL7olVb8F9a9ONZP8wEh6dP5e+OEzeFlxWaXxPakXxDEGA27+7iKsLiLa4ycG6x/I
	FvBG2eAbNrHOajAX3VvTVYVmGk74fbfhBSyn8vT9jnbxpcFB5MjAEX+cmBk88jix7me4DS2KJFu
	YbtWkXaIISPG8fuOUXoINXNjpUHchbHyzFTLGUh378ZCTL3/OaBBiqzf4X9I1yVmZ/z+1a20XQD
	0C14a8Th3NGBSTqDceXq4V1D6Spemti/UkQk+MPZEsuS3EtPnwfJVksTLBd+O3UQiPqeBrFxKKv
	73WPZd/x+c0kDN3e21B3RxVhtOYzW3BzUlFoQq9pCvcVwa7hvLytkulDYsOSgh79BEUkScEWgAH
	wkEg
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr36840914eec.13.1796095862262;
        Mon, 30 Nov 2026 19:31:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm46385241eec.2.2026.11.30.19.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:31:01 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 1/2] libsub-quote-perl: add recipe
Date: Mon, 30 Nov 2026 19:30:59 -0800
Message-ID: <20261201033100.932924-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023749.2889164-1-tim.orling@konsulko.com>
References: <20261201023749.2889164-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:31:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133686
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:37 PM Tim Orling <tim.orling@konsulko.com> wrote:
> Sub::Quote and Sub::Defer were split out of Moo into the Sub-Quote
> distribution, and Moo needs them to generate accessors and constructors.
> Add a recipe for Sub-Quote 2.006008, with a ptest.

Please use 2.006009 (2025-08-20), the latest release.

> +RDEPENDS:${PN} += "\
> +    perl-module-b \

Sub::Quote only uses B::perlstring if B is already loaded, or as a
fallback after XString, so this is not needed. Harmless though.

-Khem
