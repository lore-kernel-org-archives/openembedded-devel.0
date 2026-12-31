Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31063.1798701097973540923
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 23:11:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FuqdyNat;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so11869817eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 23:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798701097; x=1799305897; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piJfM9Ccvhk3pjEurr8lpr+5cwAe44W50kWakK1u6eE=;
        b=FuqdyNatp8nN5Dm4923GAQZ2hbfi+9sX03cQx3HVQCy1OvBSD1l44pZCDgADDEr+fA
         epanWsD7LmW7uQk6OM1pc4sMLGeaZ6nywZKYWuCx/90Nqqo8zNMaqiy22r02UhP4FP7Q
         IoyHUUmhJRY5YwMN4DMlB8oC4Q1vu/9/GjEcQlVEk8rTdw+jqmKK8/KJxjLWg6HbD5e7
         lEc5okU5rl4ocqGAqdGX/7NOf7RFAadmOe6MNmE8RMWNQg4v7HTaHIoq//cbb1KuLUPF
         d5eGcxosq2DrUHH0Xr8pxbvJUXRhc7idzCHxlsLfVqpXAzX6jSpf5Qg4V5GCbGI7gOqC
         LHaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701097; x=1799305897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=piJfM9Ccvhk3pjEurr8lpr+5cwAe44W50kWakK1u6eE=;
        b=tBqKW9MOeh5111bF9cuGP0kwg2jgqzOL/wKywjUc/2r9LvHrkLRiZ7hqG8MHhNjAsG
         OMcO/6QWfHz6WM76TMzdh6FX7C40ryJfPqZCLBDfJyWbzSicxBGjCriIezYNlFI2YUXa
         CEew1ky0j2oWWaMkcXCvS+gvsq61LFVdvSHg3lduXhMkPJAG/AEhhDqn2jI8WHUq0i3F
         U0Be6bpNZXCsRREjKXk6n5+6wBxR4+dhqO/kFx75Mag+/V2gWKALgaplDeZODvY8Wm+g
         JkEU3ZBhOR7GQZxASoEJmLRKKR/FG4TQkF4UNnGIQgJt9Az6C+yGjF0McfcI96BNNDmX
         QXfg==
X-Gm-Message-State: AB4q+uErL+veu9xFDimSH6iDFUy/cQsNnppf41+pyp7fa0iW2R77Lsel
	3KB2D7SzwwKV5iZololKIwNK234lVNU0MxzDMA+eX5ZnaqtkAqPgA0WV
X-Gm-Gg: AZFdTZdeGfmYiPEN12YC0YsXEEyArA65jpB7mFEGZ/E/rQ8qgVylZy+Z277UAfzJncD
	IA8DSzk9PaEgeMcWoH5ZwMmy2TW723C1rAY/oGWIvdq7MtbkwECAY+TD3lClM5r/8XePo0bRwJh
	qb2+WDk/c6HxN8eWLqMt8Yl77pz+ksqhW5qsqAmbC1YJbXn6AoU085bysIAjBEsPkvwR47AUxIQ
	/nlhGKtTtd+p1q9FSRKKoslwc79/LyVYYtG42UjZ0QB1OxJdqV3ub+eDC83qox4QK/44SAENMEP
	1JjT9VkjEm/vdUHYH0spuVVk0QGHn9NCi0HFqkofyUlC66wW6DQfv0TcnsNqsezm7roWm81ir2Q
	0FwZKsx8+BLywqz4g/SzTx/Oc0qyEbv7bIotvEI3orMN0UU4K0GShsRi4hhFhW6tssqonRR2LKF
	PtAf1QS0qZTCs6Ven/QkSo2cpvv6z35TQ6wCp2NsJRzepdeU4fLlaTziQFRyI52vue8isB7H6in
	zUbzR3YeW78Y23xtTai7DZZSD2+n217dFErwPNb6OgvpsSGrdNUs/WpmF0OlmB0tNh+C7SKfTBM
	057b8TSq1jA6eBPbQl8txJZuF6+v/cFP8VZy+a6yEf2A2XQ8h2djpG6QhN7qFhTKwBXQRioU/fL
	wuiUe3VigjA/TYo5Fzu88CIgJR0Z7lkSocfwc5xLr4VVpo3EBgToOcT7Q0Wp7pUU3Av5TwV5ugz
	p/XHh3/rdKkRCCe4gvaYC48vGwRTgKxi5eGy7dXqGLnzF3/pIWxYEKnDfDu+N8S3mySDuKjnAPF
	/gex0StJ73YzL3yT74j8iI/77QQ4qYOVe/FhI1H4xThTHfdoux5xCdSokS3j03ty2/QPCzMqrvb
	BLAIK3d499s7nqo62qqMGR5PHw==
X-Received: by 2002:a05:7300:1825:b0:38d:d54:5cea with SMTP id 5a478bee46e88-38d0d545ebfmr33416518eec.29.1798701097059;
        Wed, 30 Dec 2026 23:11:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm89976966eec.0.2026.12.30.23.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:11:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Scott Murray <scott.murray@konsulko.com>
Cc: openembedded-devel@lists.openembedded.org
Subject: Re: [oe] [meta-oe][PATCH 10/19] xmlsec1: fix the ptest and enable it again
Date: Wed, 30 Dec 2026 23:11:35 -0800
Message-ID: <20261231071135.2467655-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <9997e0e9-fe6a-3e60-ae0b-19563adb2c58@konsulko.com>
References: <9997e0e9-fe6a-3e60-ae0b-19563adb2c58@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 07:11:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135196
Content-Type: text/plain; charset="utf-8"

On Wed, 30 Dec 2026, Scott Murray wrote:
> I'm not sure if you'd prefer to ignore this with INSANE_SKIP or to handle
> it by tweaking the examples Makefile to have it use LDFLAGS for these
> single source file binaries.

Thanks for the report. I can reproduce it with gcc on x86-64. The examples
Makefile ignores LDFLAGS when linking. I only tested with clang and lld,
which emit GNU_HASH by default, so it did not show up here.

I prefer fixing the Makefile over INSANE_SKIP, and will send a patch for it.
