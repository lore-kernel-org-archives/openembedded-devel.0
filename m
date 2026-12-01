Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4027.1796096710974667253
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:45:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Csts3zRR;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so3843915eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796096710; x=1796701510; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mccpm8J5I6ROjHSpueDS/lvlDwvimtVnpZeO/G0f+xY=;
        b=Csts3zRRIB3dHiPyqM+AGRQd1V/u1e43W10PkyE3k+zA7JQWLgDJoMIw9o4OI5klua
         X0nL7j8xPe9eoLKvPXhJWd1Sng6JLU1Ldxo2+e9uwEEN3NwLHl8M0E6XUdLBy80pT1ao
         xzkvBJnowNlPOfY+vmm9rCk+3xnCmstjlUg+I9lwZTMtsTUu4dk50uVBuNLKcqfnRqvl
         vCihJ3LHL9r2xgkeK8tuSbgMDLObpz262iyRQgkHzCDgwBXShV5rD57Y8iASFeAr1qbY
         zmp7yEstF26G3gUEHiXSCbaE5SB32Jpfc8OcEZwfGCxD79Y6iIUWlRGfejsSnRD0ecIZ
         5ukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096710; x=1796701510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mccpm8J5I6ROjHSpueDS/lvlDwvimtVnpZeO/G0f+xY=;
        b=bgBiputTIrhq//HeizRaWZfgeJuziwZTI7dMMIqkjCsF7pOWdrT3YZ2B6Bvun/0JZT
         UnxhMqVDwiPwiejAP212r1BQ0ci6v1wubThhNWkPM2GlvFUuKzLYWPd7TuBLD5TGmzKk
         fsKfsuHUtGlwJDsC7BOXcld5vb8Ho1v+DCrGdKkiPxfEkFHwozgOYXhPP2b6PkJOdEj5
         X3UIqqpH8/fSh6Cf0AXpBCtnRfda7nuDks85L+SiESxaT0pOGFWm34zCI+3NLbZ+2NnC
         7Q7fu0rQIMA4DZDKjkoVHglbYYRu4kEcfiq57atecoLHR4xyq7Wy/xd/ztrFZJMknMTd
         Pzxw==
X-Gm-Message-State: APuU4Z+qKCM2KyO4fAn8wKtP7RtlbgbMCqflwn5mE9FYmjjfpVQLEpzE
	m8lBKRCFKo/jWzef8+C2yJDKO9kBHI2q8+HjsKb9oyaRVh1bLxzoUq3rr4000ds9
X-Gm-Gg: AZFdTZesmYObhU+8BtplECaVDpBnUwz8r3mPCKoi9Tpkg38N26yJVHrcrDaNxz1WK2l
	4wQDfpJhkCXpFINEptClaQkzSmbrBl7uNDWJcNEwVAOVn86/qO7baxcTDqjvR8YD/ybCsb/nwrm
	oM93sUVxpqGBDw/pwav0of5RvoTjl1oCGoAUM6M/coizIFVmMsN2jM8zPSSiJFWIOVG8yLFPlu5
	idNmGEnBX27DbAzeCia+yhnqe0WDiOsUYbIu2oh0xS1jHbUc5vw+Dol0ZzqbI2F+w86xs2nMwyi
	f4Q5+y08BYzZcpOGXSjioZUoCw5dkaFAo+bpiKZfqJLs/gCqcpIiyQieh+Et7jZgO914xtHCCzz
	4EqmxaVMEaXJ2wIIvn3MCoDk+szf5C4NYzjm935lbW5VgOs3XG/AZrz9wflxgF7nOWp2CqAc2oP
	LmTwHQJ0uIb9zF8QZPvgS+iCjCZ6UH0f5lDECyNMdDW+4gTqkzV3HssJMrm6u9x3idYJic6l6XU
	rzT6SQbISriSol5szWP6xJX1DaEOG2EWUsKkIbqoOg05iiuRwfMaZ7fVZI+XVm8r7jd244udDiS
	OZfxliYkl8x1jaByhqkno+Ftk45efNPnqzTbMde3hzvIHw8zOGDPeZQ9BLTxI/rrte2E9rxC4sG
	oco4/XnZXLaoosJKIJnmau1nyNueN5z0wggbidCOuYc4ljXMiv5e94tT+h7C/eISFSZbxjFzL8k
	O2Md5n07gkFf7b03cHFCv2A5zr3taUMsMzqv8ui7XUOQ+sYZmOyfMesnyf8qKl0AN9yaJG6lxCO
	ByWtdGduo9OeHfaM3PKo452T/8M88NUtMbITcGFE+E8WpnUyIcEhek7yffguoy2syFqFaPYtFxt
	WNxa
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr27222270eec.5.1796096710288;
        Mon, 30 Nov 2026 19:45:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm94051483eec.29.2026.11.30.19.45.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:45:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 22/31] libnet-dns-perl: add perl-module-perlio to RDEPENDS
Date: Mon, 30 Nov 2026 19:45:03 -0800
Message-ID: <20261201034505.936445-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023529.2821291-23-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com> <20261201023529.2821291-23-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:45:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133691
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:35 PM Tim Orling <tim.orling@konsulko.com> wrote:
> +    perl-module-perlio \

PerlIO comes from Net::DNS::ZoneFile. The same code opens zone files
with '<:encoding(UTF-8)' whenever "require Encode" succeeds (the UTF8
constant), so if Encode is installed by something else but
perl-module-perlio-encoding is not, reading a zone file fails. Please
add perl-module-perlio-encoding to RDEPENDS:${PN} as well; today it and
perl-module-encode are only in the ptest RDEPENDS.

>  RDEPENDS:${PN}-ptest += " \
>      perl-module-encode \
> -    perl-module-encode-encoding \
>      perl-module-encode-byte \
> +    perl-module-encode-encoding \

This reordering is unrelated to the change maybe separate this into separate patch

-Khem
