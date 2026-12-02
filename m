Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26864.1796175461733717895
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QD29zMVX;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so94659eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175461; x=1796780261; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w7k99ARLma9oYH0UvfxsQa26DN/wpN/BHLUypo5D3lM=;
        b=QD29zMVXfD12PHQbQC2lblt8gM0alX3h0Ba/YARfZCS0DTjiwbh8iqjmbBxLZZOZoa
         Fl6YZkbvEokT/wZFLTg4jMgnTeTJ6kDDmZtdHpqtQ6iIZ2t6hbWGx/ptv8H8nXJkz5cp
         0wypekadLQFginJlittLJ9mrVaTO0tlvj5ggW9HL/EYA9I+bP1JhOWTw/3KCUVfaNT31
         StAEmR/55vLwr3wRALMvaCef5aKGHUxpOXEDYXXaGr186t2R/ILn8Lc/AITCm8fUTnZd
         bHxFm7dud4a0aRoiVBWvPQonrZsUQEKZUghRpefe2HqnfXGoN8cnwNp93GjDPJjO61bQ
         aBCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175461; x=1796780261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=w7k99ARLma9oYH0UvfxsQa26DN/wpN/BHLUypo5D3lM=;
        b=d37OQg+zPF+yVoFeDqm8EqJwjRoAIKNR0zz2sAZpFC6UMyQw/VYC5dgYt5Fj2j1G0K
         uKfbSCHH/HbvEfbgZK0lzCBMFkuTj4lkrnd84h2lwzxiFE1eCx/j/OxfLBdtRXq3FHDl
         0Ig1yXt95nXdWIg0zfFDTkEk3CY72J/f7G0RBKoryXAzfMk8qJ/bzXROhsmwAY81Brzl
         pz190x/eVIEaD+Ml44gJ2bBjAVFmXbD1NzFCk96gkZH1sBSlaz/Mn5fFUAPtfXH/Q/UR
         mZAWEHf5C5PTc4gdMZTeoEvWSR3KJrTWNMqvrI86zzFbJcxNI7FZGj9slos/KBPaX6Ms
         /DOA==
X-Gm-Message-State: APuU4Z9GBOaKxXdD7vUVMh72Bycm41YFq3urCu4KDcFHlqODU2BiOcFI
	0h+Noo9H5Xu9nzb6500ugDd8S/q6o+ueoiAsPDQoywCHtGU8JRuykxOAgZqS5uqC
X-Gm-Gg: AZFdTZcIEjRBN0Xs4N1KO5R/4smDYvMkiDjM4qYXP9hXZ+bMWNvw32laTegsF/oYuut
	AVz9VIxHm6E6rkchM03M7/LlZjJ5g2ol+wAOfpTyU1nSf1JxARmHbuszBOgb2+1dJo/XtYXOOfr
	dZkInSEpIITGF1TH0OLEH7bNSzRdS09l/lHogFqMrzLnfSGGFchfdRnFYmkzWZSXt82x6bqbNpX
	KI/KMFcbmzYwHTUyAXEpNFY/RGaUBxVccoDDFR+z9Fbd5rXxPf8PltxeX/sdyNW3IxCr3BGad+j
	Kpm31d+6Z0V7Ehm0JLYw6UNu9luLfpl6sMrtLErA+gY7PqoIAdUaKvT/x2TU7sYcGgbXVeFWW9t
	s//17mFYcbT00CosQ3LJVlH8uvaN7eer4eUcnkB+LsYK/bEsAVH/ls3SEkVKAcJqXCGBY2apbJB
	pCGVoKaliT8TLZfo7osd/cwIoVdTihqDsMNDfp1Yl2HbYoUJ+p+DODXllxj0wkVTFVx5MwYJgW/
	Ck0fHR5AQXFuw5SzeozjmkZtAHi35YuLi4wTOXbSZqZbqNAxLO2vs4T/Yq1Zw8mopL/NqBeOm+4
	QO4Y5X5v4Zfhg+u9oRWERBYE9Yst58RLhsR3RzzU1zaTuGY4LNncNoDoYtiiWe/t8sEd4ALHD6v
	9xGDXrW/yf12E75XeQHGYaT7lSCoT0/1evERpBmXKNcezpBI4vD11jJOzUdjGuQTgUayvarz2VN
	jGTyTUwvZRe9dWFoe7HasTYJOANxs+ePi76T0RHEiVJ/a6W6a+6Vut5btBvcLRHZeP9rDzfOHE0
	QG5zyHAr2l4/IkixMW8FRgULaBAm9jGiF18POff4REtxfXFKGEy8RSlpaUiRNJrVd9yaNRiEZQK
	vJV0
X-Received: by 2002:a05:7301:fe91:b0:386:e392:5031 with SMTP id 5a478bee46e88-386e3925531mr19139522eec.14.1796175461000;
        Tue, 01 Dec 2026 17:37:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm129979198eec.5.2026.12.01.17.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Leon Anavi <leon.anavi@konsulko.com>
Subject: Re: [meta-python][PATCH 16/18] python3-soupsieve: Upgrade 4.1.3 -> 4.1.4
Date: Tue,  1 Dec 2026 17:37:39 -0800
Message-ID: <20261202013739.1713327-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201203145.3954930-16-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com> <20261201203145.3954930-16-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133792
Content-Type: text/plain; charset="utf-8"

On Tue, Dec 1, 2026 at 12:31 PM Leon Anavi <leon.anavi@konsulko.com> wrote:
> Upgrade to release 4.1.4:

With 4.1.4 the whole ptest errors out at collection, every module with:

  tests/util.py:5: in <module>
      import tracemalloc
  E   ModuleNotFoundError: Standard library module 'tracemalloc' was not found

The new tests/util.py imports tracemalloc, which OE packages in
python3-misc. Please add python3-misc to RDEPENDS:${PN}-ptest.
