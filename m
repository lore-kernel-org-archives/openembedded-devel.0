Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33441.1798716309537765452
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:25:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d494q2Aq;
 spf=pass (domain: gmail.com, ip: 209.85.160.53, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4932b13c4ccso4930637fac.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:25:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798716309; cv=none;
        d=google.com; s=arc-20260327;
        b=sOrQk57s6cC0C5dQKUUFRkhkIJP0ubsqsrmUcrJQ3TxWasLDD4L+xGp9W72e4dBgdf
         ROvdip80oouvWID85VdSwRXV/9Vpulo27+k9vF/8S7qPIgoz0xo/Kw2eQ39h2IEwr1b7
         aBoXc3P5+Imqfa/BvtoEGGMC8zVZ1peS6iVZ+Pxj4fvN5uiKpKJc7B/IxJ2H/nrppbO7
         IeJaCR/+Dt0zUkblLWreQBnBVILrdHggjEjQie8hLJohlq1Fap7ClfazHokKARi37C7S
         ZgYj1wbJIumckkXzR0WOtcAsjXhlHF7sk/lff9wqpFX9z9Xls6cTKUzdMRSGTGCmTy8f
         Rr9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5XxgdEWQaIa+sWmWjkUQ7VY1OhopqSczmgVEfiePBw8=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=WhtaYfKHgh99quXqU2FCLr3Kh8nvn7eNKu6jziUr7tONW7UqQ+Vp5vgZpZzY55LliD
         o7+21A7gHmfIi90gQBo0mTToFjRcde3lbPqE10Y/X7aapTQ3DMn7llRMAMBTd+8UcWFN
         KWwgfiDQu9B/RUNpsZUowcwnEW+qLdKFcrgKUX8h7xCV4Pj7ZeWzZ/d40YwtVD1vvdgr
         rJa90BqDszmgxS1BsGpAgDzf41LpqGMZII6Swtr6rIlPZGeGSmPTLP0H73zci66Etb7P
         DOyKEAGvFNAqVH6FuSs0bMBbp4cFNil6XHneV5CP3ImJvwsGGkPzpY0izZ4peyMbFQo5
         pfVw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716309; x=1799321109; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5XxgdEWQaIa+sWmWjkUQ7VY1OhopqSczmgVEfiePBw8=;
        b=d494q2AqYkWeT/rQwtfYFksBuiQF6+pyuG9HBjSltr6CIzW5A2CCcDo4NYt14tV+J9
         xPYk2KmCHNNJ3tnXLnX3QFIK3+MoDSTUcnJDLLoSRlAXioki4g1mpbWnb2ARWZSmKkLc
         Tl1K+mZ+jmelvNKsXwOjQ1HwZOsUwzFSFBBhO2WViu4jrTIJBklWbv7fmZK4+xfrd5fe
         pEZ8mLfTLn+eQdjl2rzei0JnCKyVVgH/dXFTK7TVdtIlYJDOWKI80iZPraRYaWyGvCIk
         jKgRu2iLxX+ri60FGv8VcGZuUQc96ELZv3gT3YPxUgV7TuWC1ry3sbPTYpiQNtWWBVsI
         WIaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716309; x=1799321109;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XxgdEWQaIa+sWmWjkUQ7VY1OhopqSczmgVEfiePBw8=;
        b=FslJCZAsWilVasR0D+DVHaPFxIzwV4TD5GXWOygCK+gjrDNYUJZq7i9av4DngKRwj6
         m1PXbYpxPSOyED0v4kOBz5ZrBY+l78mW1TaArkOag9baBEeFkkkcBJDqXq0IQfv6dQFz
         NdnatqWdy6upE2IIyov21FKuSjtXc9hPHWLYmcoUu6tXuF91HundY0ZN5HDuONQL3REw
         u1CrtXqmcQ0LW5/dULo8MCfEyMD54i/OMKEC8nkQ03fLWUwyBm+pz7KHhdcIteKIf4vg
         SaCpUgHUy9RjV03gYwk0V3/g2iS44+XOmYlt1dqn3PG+jg4RAgpvTy2fuCIhHdNVTSJ9
         m9Lg==
X-Gm-Message-State: AB4q+uG9cLD1KtQcEqAnhcz0Q2umDaOkFz8Z2qFLOBgpQ5JSIvB2o47Z
	YcxNXkFfV6HSBReq4Hrw2qCCon+NbQpffI0wQFkUqpUkDVszARjLt6sz8UaHf7Oonb/lzh8J47R
	R1aT+RZUdbq7tJrGKOKzLaEt17+Ycx/8=
X-Gm-Gg: AZFdTZfJGK6i/rpS4IbqgV/n+yDA1Xf2ZCwQHRAmOdpNsItc2WpWXBnlPYTJtuJMNd8
	KuRsFYf5d+AIaCAdZ5dsbKB2u53bY4AgQe8NC0vmd+as9X7ms8sfo+hNcv79ojQMdQ3iGO+THxv
	y9xDB7fHERXH5E6iXaDtRHPtTePUhc+zMGJqSzdXwu8o1o/T+OqMdth1dnJQVp57Qt5axPNP0ll
	x75hDtcaRz6f6UreGi6eXUjCwPrJjnn+VPyTbB3vVqVePNzbh3iphkoy7cLosb47gRmscDjXscl
	oLfIwclWue4QOijEQ/1VSwEYpe+9DoImHyu5D62gxfJs4NtznDKpUH2nBqg82oPPn/rY0pFD4zP
	TtRcuox39HfhtMonCxLpiAYy1AnH6QyuXiLWM39kaShHuNoBaYnzRUSlOyF8awXoy5VHiYZkH+B
	NCDs9bOCTCZ2LHVB1GT9rocTEJv3qYa9evZzPeEY5n
X-Received: by 2002:a05:6870:326c:b0:519:9a1d:4c4e with SMTP id
 586e51a60fabf-51a7a5615ecmr25729740fac.58.1798716308704; Thu, 31 Dec 2026
 03:25:08 -0800 (PST)
MIME-Version: 1.0
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com> <20261231091413.3434229-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261231091413.3434229-1-khem.raj@oss.qualcomm.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Fri, 1 Jan 2027 00:24:57 +1300
X-Gm-Features: Aa3M54o-o2PDm3VieEHrCmwKf-6oH3mJ5INdJNjhVLE-MVFvRlJP6WUvQFS3K3c
Message-ID: <CADySD0Fd6KM=G7y14u9YyxRqz5wujLS9uE_wL7p4HMykCA1osA@mail.gmail.com>
Subject: Re: [oe][meta-multimedia][PATCH 1/11] gerbera: upgrade 3.3.0 -> 3.4.0
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:25:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135200

On Thu, Dec 31, 2026 at 10:14=E2=80=AFPM Khem Raj <raj.khem@gmail.com> wrot=
e:
>
> Hi Ankur,
>
> Thanks for the upgrade. It builds fine here on glibc and musl, but two
> things in 3.4.0 need handling in the recipe:
>
> - INSTALL_ICONS is new and defaults to ON. It installs about 64 MB of
>   container icons, and the gerbera package grows to 77.5 MB. Please turn =
it
>   off by default, e.g. with a PACKAGECONFIG for it, or put the icons in a
>   separate package.
>
> - CMakeLists.txt now looks for OpenSSL quietly, and enables
>   HAVE_RESOURCE_DIGEST and links libcrypto when it finds it. openssl is n=
ot
>   in DEPENDS, so this depends on what else pulls it into the sysroot (cur=
l
>   does by default). Please add openssl to DEPENDS, or make it a
>   PACKAGECONFIG.
>
> Can you send a v2 of this one?

Thanks for the review and suggestions.

>
> Thanks
> -Khem
