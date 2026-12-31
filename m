Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33448.1798716341259523875
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:25:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EPhcMBCx;
 spf=pass (domain: gmail.com, ip: 209.85.161.45, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so9318298eaf.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:25:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798716340; cv=none;
        d=google.com; s=arc-20260327;
        b=TBnMyPUvvBphjZYsIPRTh/4oakiu2BrhnEjamxRwHm4Vl25XkG+nEX1vuQQnDXkI68
         DDew/RxGfpsabU+YazBGlnchlFvUo4au3yX3OusrOIPjrt+UAL6XfTMnbjxctNvu1NdL
         L32Kgzgq6S8Y5kMT6wiDYYe7f3M+aaKdQ6qxI15MR7RDM9RWvCgIYNaT6AtdcDDdtmMu
         fPmeHKNpLtRNsjj1UYPvoOm89LS/f4XvFI2oz+B1fA733rMOIBOR+k2zD4MTOj0zYl6i
         +/jHreAJJLBrv9nEEDYWT2DtUyqR8XRCM+07Cw/jBAttXPO/qkW7w6yEZM/FiV/73eq1
         KuQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5dcGY4aXUlNJYPCJGKMRiz3RQDRp2QXb6x3IiMbn7WI=;
        fh=kqtH9RvdTS8z4R7bH+N1q4tJTvX5kZFkdgAseXKYH84=;
        b=TIHJc6PFr3MUs5RlLBKQFmdoGNOrwGIHML5rGRiHUbVgBx3xSVJvfoF3v1eaQHdD/g
         UmDsOOmo0HAorVSyx0QNi5wlohYt/7cULf8t+lt9H3MZvq9ImUxIyZtbCoXP9CdBzbZE
         mvfdXz6SzcBheTIqjyl1pfJ7jj2jCECkqEoSE6V84RuAfXWsyu1yte69IXBDPh38NAbk
         E8fm2Etkccx0zEv5p6sgN/mEz7wh/tLi9Zk3S7BERmtnnSiA1oyMTgARe2OfAA362eVY
         kUPSxzXrpKPZ1+eu7RxB8SfmoVA/II9mtzJimoREnUuzHbyhCd2+PVVbL5j80gGgOZeL
         GAIA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716340; x=1799321140; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5dcGY4aXUlNJYPCJGKMRiz3RQDRp2QXb6x3IiMbn7WI=;
        b=EPhcMBCx/OO/WD7TAStrXGrYsh0v4YfDlJuMeVjS9cfHgQ4oYacf9EGUyv6AOIBTAw
         PfzOGkVf1w79m55TQF/k0TPXWcngRzOp3hKp59DXZ2KohJfEbcHYFrG6byO2foZC701h
         19bGoW5lkvGQNN4h5aaZ/8M8t45BlUFttF3LmgotDINFrBzj4tyn//q2QL7dY2kq3X7a
         Y1tmlYzdIuG0N/SqgrxOIzA142TuTwHvggk9/buLFSkiLGGo03SqG9GtyzGx8kX/+MFn
         2TfeXCxWVcnFFWUsmCxp2aj9xuvzgNvSUcwjC7TxHMNUvFVFo0ieHgDvYJ4FgVeFMi5r
         kGeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716340; x=1799321140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dcGY4aXUlNJYPCJGKMRiz3RQDRp2QXb6x3IiMbn7WI=;
        b=AJhHjE00xqHL7qWcLYZDysCodiFrvuG1wlwcis+F3Ls9y+dKAybiVIfbv5YoYzzCpU
         cspVDxhgMOTAGW+HOMfW94/JAjZ/b3Jq3CO57dl7HmPKFEnfbso79nWegge+z1gXIOwF
         sLGtdx8Ajm5MucyIAPhGirtQZvGSJelrPaDSzoJt3XS/+j/0yNKfboYZxJ9V0CfffpBC
         Wyj3D/O0BJAWoqu35Pjdmynxbwf16Wm7EulAXCmcTBLkTVAwLoi3Et1847fIx2CBd1at
         QDUGHo/kMNITVaKXF/lfOumn1mkmDOtazCQRA0cQPr3WzXjnN3tfXjRMOOVEgVZN3Eok
         O2Ig==
X-Gm-Message-State: AB4q+uEDfOW90tcQY7QYl0yg/CwRYJ0tbnw4ggG++06ZYyCixvWXoX/6
	h6IrANSfxNALxRjXguMcjh1hm2dwVVy6bpfF6ogVKu9amR9MLv7//01Cz4VHxueullNn7qZl5/H
	gK0G/mNyPryBa9MJdw6hi+J4vV0bh0iQ=
X-Gm-Gg: AZFdTZc8oWnJb87ekFKZULN2LQ4EEnTSYJu5ssoVNQBZhW5w1uZaxLBhJlV3HhTuP5j
	8elnOsQ2gm9xThbtj3PylouySD6GjRS5D1PXVwWLfaaSOI+iy30+T7NJxiQF+fAvl3duXg66H/X
	ETpnsfXDKm9PYUTJKAl7cdCgrWdey6OHtENVf6lnSMclA7uhUvSKJ4hRqbQC86Z94Kq4ZCSAixi
	zZbnCZZLxD/17nFilActxfaSA77J99hVEl+ohI4K8fncw9xXv7a+RIFoWET1ZAKc8CqOWWYulWl
	fhKbxhfz25fLikC8S292tf8CWV4kgZxb9h07KglzLMk2yRwCKzutA7jR/ZyM1UiPrR9FY/ksTmo
	twlasWIWUPEIcZSl6MOexc+lfhRwpchSbNj/+FLkoLr6wVmyfupfgNbuKXJvnb38XiA8V9uowD6
	V6bWQ+UKCEUHLGsWcNlIm3PD/AUGmW0A3d3fO4grFH
X-Received: by 2002:a05:6870:160a:b0:518:3193:7156 with SMTP id
 586e51a60fabf-51a76637afdmr24696384fac.18.1798716340435; Thu, 31 Dec 2026
 03:25:40 -0800 (PST)
MIME-Version: 1.0
References: <20261231005812.2017834-6-ankur.tyagi85@gmail.com> <20261231103019.3461797-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261231103019.3461797-1-khem.raj@oss.qualcomm.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Fri, 1 Jan 2027 00:25:28 +1300
X-Gm-Features: Aa3M54oOUX2SFKxmT3qfYgkT4trChtpAEl15JD7s-8U_nD8i9wk4-W8QaMuiINE
Message-ID: <CADySD0EuoXaCo7Qax_Oyx4eHXWk1Et8Gc1ZPAkP5RyZT_zAqZA@mail.gmail.com>
Subject: Re: [oe][meta-oe][PATCH 6/11] remmina: upgrade 1.4.43 -> 1.4.44
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:25:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135201

On Thu, Dec 31, 2026 at 11:30=E2=80=AFPM Khem Raj <raj.khem@gmail.com> wrot=
e:
>
> Hi Ankur,
>
> 1.4.44 does not build when gtk+3 is built without wayland, e.g. in an x11
> only distro:
>
> src/rcw.c:5767:6: error: call to undeclared function 'GDK_IS_WAYLAND_DISP=
LAY'
>
> Upstream has fixed it after the release:
>
> https://gitlab.com/Remmina/Remmina/-/commit/06e622c7dcfcbc97b598f042181cb=
033c3023e78
>
> With this commit backported it builds here with and without wayland. Can =
you
> add it in a v2?

Thanks for the review.

>
> Thanks
> -Khem
