Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3702.1798321608493248658
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 26 Dec 2026 13:46:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RcpIJqfQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so8141528eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 13:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798321608; x=1798926408; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vcxOOMRXgQCk6gPmwRl7kySQMfJnrZVRlsU3bDwQ1EQ=;
        b=RcpIJqfQj6O/fFirlubI4XSGgf+BcLaB7FBa1rjVs09ZCe2skYCSeTddA/tmzTuMor
         r2ZSqrkqxR67yu6LW3z79+8Ma6PhIJwxWivaYlIPZj2CYu2r7kfxw1lSgYfjrmQkqxj4
         l0br9o9a2S69ACUJl5S8PIhygKjpJiqp1p1fxUR8MLj2Ym4U82gMLxrhXIuAHTQxXqBp
         aUD73PyziA0xGT9RdZ2dP5BTyDGF/hsNjbUTWloCCW3NAd7hJxZHhWe1PqgLSrLJd6Tx
         Flk4uNwbWpMMYhIG29HCgWUD90jtYOmI/Csq2Cu1s16UvWQFHxYfRTBoI/y9csQzeZMZ
         q93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798321608; x=1798926408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vcxOOMRXgQCk6gPmwRl7kySQMfJnrZVRlsU3bDwQ1EQ=;
        b=LxHrUSZFghtGG3rz0H8aJHWS6WfDG+NRMO55vdnIQTG30Tk/JnrOPcoJvYbFE4RcGV
         Ejs0FFUj3EMpgwH59oRL5oHhfLxhOWThJaXfK1zMW4+jVw6wyUJ8b+aaYbZJEHEuNBS3
         vjlTlHQ4MqkPwT/38qArqN9uhkS9Op/fK+5tpcGueoKyvRVdnoN629i8mKd6TppPttTF
         ghaZCYyAUnOkx/cNodP9+Gzr12H0UVvdRo9aOFbAXRyWFrNCfp9k6OG7qWesTzzn/IoY
         Nn1ZZ3Q8asVB8dC/x7FabE/384Ml33H5LHec9cah1U2qKSA9r/TOijYa8olrh0XC5KSc
         6PSg==
X-Gm-Message-State: AB4q+uFSjiOA+j2uK6agcCXg+0vF2OPDUyjk3oVlSg3cWPh9mdAuZVnB
	LFb10hoMK3ixvVsbm5CoPryYlayv9pxx8b1C/dQMuhtgzM0Rc13swf5S
X-Gm-Gg: AZFdTZclfHP86g8UT9JeY8RqSsIbi20VD24mpgqW9GYu0jRB1cXxOv+5rLX1W/sRd0G
	c4Z6F2rLm2TJJEy9/kZAf5NlrxVCdgncpSz45cPFdJBSGZZaRxUcK1y7WL89MpyP5tMUuC9VrP4
	hc85NApNlUmTAmAN4bzXUy+BE/isqcwrCn02dKnHAuv03oqLEDnjhYsUgMivLaIVTbht+4dIBiM
	zMmNwwNo4IqC8m12SPBkzHoDEAjYWnaX0aruFo2vUIz0eaoYI1H0EcKOfVRrWFbKGsSFiECi3Di
	GbKD7+SWEfZgnM3w4VKsIcQ7ZQWyaj7/ZVqBbCCRxuIAR9PvuDLuwzlqCePbn37rHzedrCsdO3q
	vTkaGyQDrgIb49jWpq/H2xv2RWwsX5FfzQyXFpkaDTZ2O/xSTOTTaIM6mxum7hKsNBSnY3WaBNl
	IjDilp/N2Gmvut43mNv27DA6vn/r/hPkZsSshVtUKWAwaNc/ssIDn3stcMRerHkO5CXx4hZVU7O
	UIpWaHdaaENSGH8ZYr8u343TPZTSrmA6QYCVf08CGIg1DYFXvx68yziTcHpkkdK4Zscdk62TbTe
	1CM10iwC37XexJadB4CDDbD2FTGtjkOTwBkWGIQez6cit1MZUPsewONoWb529057S1K3d924mVS
	+qvpzGUk+K9rBf4XYNA4yuNhUTfiZzuscG8+8nIn26XLbvtv/eFFo4ZtrT0S3Nx04LLUjVuQT+z
	0GDot3UIHI8noVHS5NDbuz4GvgV3SkxTQj4q2lFYUqCFwGoZQ0f6PA2kwnxKOqmNcUemqFBuoT2
	4T2GoVdtkORcj4I4us2a9gNngrCUmXo42jPI2SsB5BD69zATOVLGL9I3qHZa0mzh+B/9sO+IJUs
	VAaxxwtL2a6Y+QaU
X-Received: by 2002:a05:693c:a8cb:10b0:38d:2baa:fd58 with SMTP id 5a478bee46e88-38d2baaff7emr6377786eec.26.1798321607638;
        Sat, 26 Dec 2026 13:46:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm9736907eec.19.2026.12.26.13.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:46:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
To: Leon Anavi <leon.anavi@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [meta-networking][PATCH 3/3] wireshark: Upgrade 4.6.10 -> 5.0.1
Date: Sat, 26 Dec 2026 13:46:45 -0800
Message-ID: <20261226214645.2298894-1-raj.khem@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222203822.1885633-3-leon.anavi@konsulko.com>
References: <20261222203822.1885633-3-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 21:46:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135081
Content-Type: text/plain; charset="utf-8"

Hi Leon,

Thanks for the patch. Master has 4.6.11 now, which fixes the same
17 vulnerabilities (wnpa-sec-2026-150 to 166) and stays on the 4.6
series:

https://git.openembedded.org/meta-openembedded/commit/?id=36f493a2ac

I would like to hold off on the move to 5.0 for now since it is a new
major release, so I have marked this one as rejected in patchwork. It
was shown as accepted for a while, that was a mistake on my side, sorry
for the confusion.

Thanks,
-Khem
