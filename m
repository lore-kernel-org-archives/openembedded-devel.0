Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3758.1796095864017067134
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:31:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yOb9yjn5;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386cf1041cdso10838674eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 19:31:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095863; x=1796700663; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VdJXUHdaM0Y7FoPNQJ845zzrIs75IbDdWO8klM52Vck=;
        b=yOb9yjn5FI8En44HbEwOZGAWKMl1+tLjcRN9gsjiCwf0h0bDBgGxacJ6+9WlEGiJX+
         6jCh/Um67f3ZJ1rJAgh31GJ/zYArYzt5li2vxiHprcaZhwQLPqNrU4H8vu91ijBND/8s
         gNlW4/Q3hC8oJ/o7m/NLQcpikNGDsK/npyCNE9rxQkjKKXBZz1WehX4U5GHTmXBUThDt
         W/X9bQGZ+c7UO5Spc++fg+j1niwPumJ/qo15IMFKuXxnnGJbl3VWQ46PF2z8yiVr7OU+
         4Owl182w2dCBHlL+/I20fBuXgZ4qxrMBGghmmrUh95FkDBT7zayegZJukx5I8y/wIEfg
         qZUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095863; x=1796700663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VdJXUHdaM0Y7FoPNQJ845zzrIs75IbDdWO8klM52Vck=;
        b=rohYe3FFiSdNfpJQCm+vBXjSsYYl7zT3yDiFQW9WImmKFqrjQwaqrCxp8aZvPHphxh
         T0EacnGm6eI+u/iFmzesPH9mLGawchpnyQhYumyXx6RjR2URNZWE/RS0aCCzureXeIUa
         fvH1Qmh4T6EvkxieZ07VUGJbX/KVjTkVermD9X6Tek2mfQV2mWDrcoZ5eUo5aHQ8dc3x
         HVzy5S9mIGcC1HgfN2Xte/tD6YyJM3S/fOI2REBT0DdFuytm6RAw3NnzEmP+Yfu/WCCH
         MK4TP/IFRNnNgsxMf2ttM/1l+btusre8hLR5GN4y7dPXKnuDJ6G39zfd6UFTo+hxpqEC
         q8Aw==
X-Gm-Message-State: APuU4Z/y1SIGXpxvmCQYeAFLuoRQK8jEBOYe4+1SsxvFjOUt5zWsBTlS
	uqIIdGAzgQciqb4L+AEfjWRaB/qAI15KMo8kBVOdSsVEW5JX02K5cCwAXld6VeKH
X-Gm-Gg: AZFdTZd/LNyU8jTcPSwm4cNSqgaZTcyE+HO0hRVvl8JWqvkistuejLFTips8yDSwhiI
	/KUm8XNrL6M93zwVqJAkamkXvDFA9MsC/HeDSlzvX3AhD4FIRmLuJbWpFTv9/IUlnJCanL/+gkc
	+Hq4IesDqe5wRgH1yAWH6jfcitHqAc49hTzHJz4Z5AyQcXn/aKE1ue4OEqFoPLyYYZdlKvcUw7J
	CWZnO36YEisl0DvD8Hfs+wp5jSmG3FJl0RHMXum+yrwzQQjx0Fa6CDpiw1UYxL52liC37CtKbUU
	jFlywWdIix4tTBShCP3dTbA9Dwl+d4txX8Kvs60+0UWiQSKzXcULzaVi4BdZNXpP2dAygyKEOeC
	Y7acuuhdFx5Ol+tbsGvMpu7Bq7fEjHNSZ720js5/KcixZ+gHZIV+XzFJqZjsE6A6b9J7MOvx2oH
	iUjiSezreysldIXuVJzFyDajQj3asG/FWg+FSeXD51vXPSqxRmh/U9KV82GNUrK8zEdNBEhNyJO
	C3qXV6UAvv9EQtO05llaQBvOwT+Kdhmt8LTFbLVkL4GIS/kLbqT2mucqxDp+KgubYUGU0Xbv85A
	l5rZitc5XIK2JJwLMXZdsOaP5dvKWVMPiJjSTVQFL3na3nSSSI6AlJDpan9DRzmApdd2CfzVIF1
	L9zUV4ulTPFtIRAtuUbId0c6Eaj6t+FoChPJjDL+l2cI0JotxWzfuVqRuzu1UevwyhOTWZFAaBr
	v6FvjT1Wo26aweYOEIN5YJGjt5Ptgoy0g0PEa7gF2dZySyFyErCrxpa1NhiRIlpLGUPppwhfKkW
	kmbKIdFjGLpeqfh7SWuUZW4sdm9MofOldrmCr3ISks/ErFgle8LaXBB3KjFnXW4teJuFi6RvC4I
	nDII
X-Received: by 2002:a05:7300:d40e:b0:386:bc40:1508 with SMTP id 5a478bee46e88-386cfc4cb54mr18280019eec.14.1796095863218;
        Mon, 30 Nov 2026 19:31:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm46385241eec.2.2026.11.30.19.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:31:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-perl][PATCH 2/2] libmoo-perl: fix missing Sub::Quote and Carp::Heavy
Date: Mon, 30 Nov 2026 19:31:00 -0800
Message-ID: <20261201033100.932924-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201023749.2889164-2-tim.orling@konsulko.com>
References: <20261201023749.2889164-1-tim.orling@konsulko.com> <20261201023749.2889164-2-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 03:31:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133687
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 6:37 PM Tim Orling <tim.orling@konsulko.com> wrote:
> -DESCRIPTION = "This module us an extremely light-weight subset of \"Moose\" \
> -optimised for rapid startup and \"pay only for what you use\"."
> +DESCRIPTION = "This module us an extremely light-weight subset of 'Moose' \
> +optimised for rapid startup and 'pay only for what you use'."

While you are here, fix "us" -> "is" typo too.

> +                   libsub-quote-perl \
> +                   perl-module-carp-heavy \

Moo uses Carp directly in several modules and lists it in its runtime
prereqs, but perl-module-carp is not in RDEPENDS, it comes in indirectly
via libsub-quote-perl. Please add it explicitly.

Also, Moo 2.005005 seems to not require Module::Runtime or
Devel::GlobalDestruction so libmodule-runtime-perl and
libdevel-globaldestruction-perl can go from RDEPENDS.

Fine as a separate patch.

-Khem
