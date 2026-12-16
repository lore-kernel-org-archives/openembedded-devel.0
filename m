Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3359.1797392741782949312
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 19:45:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BASQ9SSf;
 spf=pass (domain: gmail.com, ip: 74.125.224.54, mailfrom: colinmca242@gmail.com)
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6806ed4e83aso1530421d50.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 19:45:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797392741; cv=none;
        d=google.com; s=arc-20260327;
        b=Bz3RmpFbJ+94F1jr7znceHsFVkPX1MwllWmwFqSxnYbOTYj6B++7IG7fNgedxh+VAb
         oyj3Ep1LsvagqzfDuZvSySWixvjrztFr4LFqk7wx+rSdrauUVow8U6JzJjrrBwLlZG1n
         X+RzoSiy7qBttzX1cc6jOi2pV/lxQhObZnn8ddjC9KKqFm4ge6eNbz9flWeKgSceJI82
         XSBoEbcKNHQeFXNDt3awCmFU4wb5IzctQ0bABo+6+ny3d+9aTWfA6UA1CYV47AECd0rk
         r0RBK9/JjWdXLxg8QqrfPbDl31NDTnpBW7OkVQFXHLoJJHIIZGo9eiNy8E5whdn2xyvJ
         f2SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        fh=pgSuNtBd9WV+mTof3gYKFZAQkk03g+8G5+Acac4ed14=;
        b=EmDDa3XfuG7ne63vbPVRMn3VHHev7y2YLyZq6hqfF03foPxXuAtGDc6fjhcOvwLGqm
         7+e6dWLelCEcQB7AEWbhuRNv6xAvyiapnLa26gd5rclu76d81NONXNj7g/0yjkOaVlH6
         chShxYc/BTZZVUjjO6gYkoWVvi5ynIkHKLdZfO7cR18J7WjsnMc/wkqDELlsYhp8AInw
         sOaXv9H2PhhRtZ2X3kRKDNvOq81C6nfRgHd5at1PFQDgaUn15F3go7KtMEs5hQxmYSMd
         ldpBmRyJ4giV2cKehAdqbLhjjYNFIW4gM7tIGHmZ3DHyyBTH3XNHGu+UmPRGG0onBiCJ
         eu0Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392741; x=1797997541; darn=lists.openembedded.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=BASQ9SSfygHTJWreSlbj/+1XvyPq+IG+/OUp0t+u3az9Rok5YBvYV+JLNFn1+Qx1pq
         DA/2ywChbA/erUI6LEaUnTgAB1UwKPsBux1tlaK5bsty+3JzSgxJxQV0oJjopn1FA+BT
         XrZ5BGBvCN5hmarbSEz3dz1iO+RnYzyg4qLGWnFGNxq1xX0ZV3R60QjvuaBwRkbB8zsY
         +Y2q82E8hrdOmCu1zubKXwibHlyX3Nk16b0nJrmEYf4NWiXeodNtG097RnR99/nmKnZL
         ybtKEzucFGBajr4jHKh/A7UMhsaxZXuWP1jWNOPyXgS+es/IPShlTGI+wTScJJoSxbFw
         FKhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392741; x=1797997541;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQ8EvQ3FqCTSTm5dx3AB40DRhie7lz1ejZTR2D/UX2Q=;
        b=SWXYFYho2FyBmkBtnuwPtlwo6/+TeQ/yaaTReEOVBNMX3n4tYhqlX5XzJRt4lcO/ZN
         NNFpKrG+jfzgf8JYaR1p4yHpkBhSPHdrdgGrdgVeNedi/IqL9PDinwOY5zZ+qTw5RBKu
         LNya+uSTJXaX3onQ3vJ+l2nE5R3EDv2LiTgxu8ZKrpoQl3ZQVpsgohk6WqbzqaEyc70y
         iA/0pLq+pj4Ix+Y5wNngvciuPXyNFfMVVoQYuR5/8gooBg6MAHFdOHcAY2hJb2kf/Jp5
         Zsp+gY2LEAf3KhnvOcBhyplgzIvEX5VLo3J5LEQnp7Jd6vDVpebw5MLl7RGCHALASnJD
         RKtg==
X-Gm-Message-State: AB4q+uFnIEAL1ada7ZRavZhfvt0a97lql0uSq1bIDCmlBuSWja0QgBRm
	OIDOPxWWKmqjwXJUr7BlJwzZFH6CEQf9S66nsv/6kNC4nL6/NX4or6LVHmr1Fxm+6D8cAdH46c1
	pD78YoBL6IRCi+yk59EhjM8p3jsk2UDWWio8Md8w=
X-Gm-Gg: AZFdTZc7mwWqtv3purM4wi5ayrdRa9CtMVbUjdsTp3jpthfCZyRgSdQn2bCmsf47mpP
	FhWicDDxwOSVQQuV+xp1u/6Jymfd2Se9mktk2AUZxhNpLYwYkK+KoUltqscwmEuKHXAxmCcanIC
	6rgs18YBznhlyOoBJe1Oh7a/6bDsIprLqNAXOsafQhwnRh1RiF0vU9BJhughgVBgcNJOlPTrwvA
	BJtorkNmMVoY4SygVaEpaGQy1SGPdd/zdT1+y0g5yfyD7cyaxHU5Votr+AX/zpMmPvmwAHQzII4
	2jen2A+IsglysXh1jtG+rTDv9yJ7+UR2hgvzG2gwVW+qMTbGZaNIuhsVwf1ohHk3vUXu+oIkp9c
	ro8ARnPx0QH9OrVHKhGMxxM2DWM7pzYaUsRYksTWIBCztbgN4LWHaHR7ErZh1A5fzloXZB+kQXD
	fAzLl+tndfT+S42HOB3ZEi1Hv1f6a5KS4YW6FjLGCeC+ayhy/TcpTGdg==
X-Received: by 2002:a05:690e:419a:b0:679:90f4:3227 with SMTP id
 956f58d0204a3-680a58c4e8dmr293684d50.0.1797392740958; Tue, 15 Dec 2026
 19:45:40 -0800 (PST)
MIME-Version: 1.0
From: Colin <colinmca242@gmail.com>
Date: Tue, 15 Dec 2026 21:45:30 -0600
X-Gm-Features: Aa3M54qH_Uc1fX9jT612BBU6g_jkVF0RW7hO8Ig39WJLP4QYRH1rntLtQMLjN8o
Message-ID: <CAAyLwgR0km-UXMKH42buF4FuQNGY4aw3JrKCr9jCmuncs5iNtQ@mail.gmail.com>
Subject: Don't be on Santa's naughty list: OpenEmbedded Workshop 2027
To: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 16 Dec 2026 03:45:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134510

Season's Greetings,

Santa's checking his list, and he's not fond of people who procrastinate
on their CFP submissions. Don't end up on the naughty list: the
OpenEmbedded Workshop CFP deadline is December 20th.

Treat yourselves for the holidays and buy a ticket to the workshop on
February 1, 2027, at Silversquare Bailli (Avenue Louise 231), Brussels,
the day after FOSDEM.

YOUR TO-DO LIST BEFORE THE HOLIDAYS

* Submit a talk before the deadline on December 20th:
  https://pretalx.com/openembedded-workshop-2027/cfp

* Grab an early-bird ticket. 75 EUR until December 31 (or until the
  first ten are gone), after that it's 100 EUR. Business tickets
  are available too if your employer is footing the bill:
  https://pretix.eu/OpenEmbedded/OEW27/

* Tell your boss about sponsorship. We're still looking for sponsors
  for the after-event social hour. Nothing says "we love embedded
  Linux" more than providing other developers free beer and pizza.
  There's also a supporter tier that includes a ticket and public
  recognition. Reach out to board@openembedded.org or me directly.

Happy holidays, and see you in Brussels!
Colin
