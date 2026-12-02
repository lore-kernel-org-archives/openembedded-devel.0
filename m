Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27165.1796175464036411382
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tWLGJuSH;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1636717c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175463; x=1796780263; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C504lz3Ku7shzeY+e+XCk7ZKMgcKGIqmDx3xEzThnSE=;
        b=tWLGJuSH5nTlVI0BW3U9I8NtYgwgQeAic1CqcfUB8Ma1rxVeFqqnPgpoP4djk4LkFp
         vbr7izzqhxBerEWMzgLnliLLCCLtp/ogHXkuTyw0jiV8WTbP2mKFUMb/4mVx3y+dgAnF
         JzcI6KNqA78C616xkeX6eiMPUCkIx7MkqprJSMRrpr2+0NhxUhLN6s1TBGS1L6VY1pUF
         UmGUcOQILUNB1EbIdEBDaVxXIJ7wkgcEi3rv/dEDg6rlyv9UxtnFLE2gJZMuG5/LMvmR
         8zscc+5HPVY0wpPn7a0GoZGHydrXzDcFZtrh/qua+lh46K/UboYlV+iO+MOuNtArEooq
         EBbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175463; x=1796780263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C504lz3Ku7shzeY+e+XCk7ZKMgcKGIqmDx3xEzThnSE=;
        b=Q/TCNh2RocnbsNOGSPKDLYGTjRiu6V4R0R4FH8Q5U4eFaVIgq/KSHHxRCQTY8qiMLC
         l6Miamh9sRl7pIzicZgl0qtqAFuah/LtmJtJObkchKicnl+SgtGUCGgOOLZkRA/IsKMp
         9s1XAyh5P3GfZQK9LkAnqzP0sn10690kIlokqhRamakMC0rM6s6wG0PHTi7+7zUBXpBz
         nYN+gsteTtWSG+msG9gSRc9j4uN9tobMxjLdRNYBycP5gnyO9QhQqzSKHu149w+VpvSD
         nM/ZH9EpKnsDFYQbJQfVtMGENUGBElA4PhC2SlxKVN3WowEoq1uQTEQtwa9WcsIytHUw
         9kZQ==
X-Gm-Message-State: APuU4Z9a2PfUN/rXcMHsTU1ZRqbbacnaO7lyDW2VnGfXYXk9C4ChgLEx
	sMppOpN454LmhZ0/D2Cuei1MgZVkHPCUny5cEf5mBZiP8rdtsuHPCChF8j0J3pLE
X-Gm-Gg: AZFdTZf176YYODisITSzd1Jdt1XDNBQspLHZN+XbgeSJFETp+Gh9CfQIErIONMkvLDM
	XJPVEAiw3Ocwlr7hIdXwrWVTg6n0yIOgo2Nw744UolUaamdRIDuX2Wl6cwpbhoFxcxh3Ctdk1BZ
	YmCFUXuVOSAKtYsaW3T3amKC9YX9iuU8iwVIIT/SzvOw/TIbpwJMCb/Eo39+K/+f1NHCgomQLgh
	qxx43GChKrJlgWcGGjby/xBGdhYeVQkEYHbKyxbHTHKZbTCZqWoXqZTwpB2YUErZkb4Mbri9f+4
	KvrxyV11FnLJ8kaLH0vDPtKvHegGygNDQ3//6G6caJ674ZI/p8n13qBdf0HQq/ZI7sDWs0/KfrM
	1uQrylx9jx/3++Xv3yYDTTbDBKfF9InbAHE51a0irS7KteQPy1dXxNnMIvhGQy59Qt8RcrUAty8
	OJAkUeL9z5vqDsc2OAAcAObmax3PiK9YmiuzprZkZGCv5948FATPaiZgCVRNGuFQs0azCDCMKxm
	6FSI9DCmK6H4VTl9o3ukNNzQlmhTB0R8+vxTTLtVJVxXzalmh4Hl2EMvBfQNdh+ffkfnicbJc49
	WM6aIA5R+eIgzow+VFlKlnirXC0kXJWDsLksRsyIsATnIE35RjxSkOkqr5s1vi2AVdTUd/sVTSB
	xhoK5Nrwyp+TVhW2wxUWsBoD4W9Qo0NMB4EGQ6Hmic9kX/x1fA8SesN75s3WLJ0URKzE2BySFVr
	A33HpxEKb0II1J8s4MBvhjkA3WEyeAM3y1V6H8xyE2tZS3de2n9uoxJccfgA7AJIPVU1lPUMesf
	tfYTIHGG1xYwowGNNojJ0ur7z91yJMueASadCRRDuHF9JcfMMkc6QyY79jk5Ajv2Q925as/IiG9
	lDJn5lUBXoR0LfSlcP0aMw6L9Q==
X-Received: by 2002:a05:7022:1587:b0:168:3243:c911 with SMTP id a92af1059eb24-1b556903a3bmr46489424c88.37.1796175463306;
        Tue, 01 Dec 2026 17:37:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm89010844c88.8.2026.12.01.17.37.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Leon Anavi <leon.anavi@konsulko.com>
Subject: Re: [meta-python][PATCH 18/18] python3-versioneer: Upgrade 0.29 -> 0.30
Date: Tue,  1 Dec 2026 17:37:41 -0800
Message-ID: <20261202013741.1713367-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201203145.3954930-18-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com> <20261201203145.3954930-18-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133793
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:31 PM Leon Anavi <leon.anavi@konsulko.com> wrote:
> Upgrade to release 0.30:

This breaks python3-constantly, whose pyproject.toml has

  requires = ["setuptools>=68.2", "versioneer[toml]==0.29"]

so do_compile fails with:

  ERROR Unmet dependencies ...:
          versioneer[toml]==0.29
                  wanted: ==0.29
                  found: 0.30

I have a patch for constantly that drops the exact pin; it should go in
together with this upgrade.
