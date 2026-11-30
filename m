Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39712.1796064812735583174
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 10:53:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cqMEya8D;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67da69e7c31so12138867d50.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 10:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064812; cv=none;
        d=google.com; s=arc-20260327;
        b=d/IltXnHJyNx9Y2xoe8hE62E6mDzGRrjvdDfxYW3tG4OpQ7S8dQz4MeBD7uYtHsAAN
         L5TdB6y6/4mEOgLnDOv/g0JwAABDpTmu8/V7EHFNljFjKBbpGO9RDPBc3vinLa4sDf2U
         13xeicl2TMYOPtw61TV0HX1uB+PPpD22T1XeFOaJyieekOnCGzTGEuRtIY1ZM0M2KfN8
         UOcwyN+6vZtD5yf+jL/OZjaJFZ42B3hM46BxyrHp0kq4zcusso9+vF98FcL2B1SSf+8d
         FLwX3IR5OkUSC5WLbNoWxJyISQXNm9B/Plyh9fXdvAXCKpfTh6GJ/bcgUGcl+HZe3lTe
         3AQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BkJYFqvrSy6kfrKGtZVHxhjy63WWB3yQ3wCMTjWLVPc=;
        fh=iuPgE0vqCia+ULEOAROykHtInCWNdKWkXhHUfxtB2n4=;
        b=Wi8vnXImNTCdUdtoVFoBpM/xp1FkzYfPSPu3hqLymuB/c4Mxgel40kg29B+9Uyo4Qi
         UPWzCx+KIkrHGeX1FKfnvwdOnY1zkz0bQAPJ7+kUbRj8dbhdEUCL4hMQuYbRws5qY8Oj
         8WsufQBzWfoFcIu5xzqTNirDePAImbuWYTlGYQn1nYj1SENVlRZSjBSlop/tXMriKWVj
         UB8qNkFdveMQRG+M5OyYqU4g6loQ4CGpzjCO+t1g7NIfofh6Cj3oxtcJHFUcbnJ6YAH7
         TqwiHRySXrZDO/L/iODKT6/v2NWBe0ptwff2JH6SlcDmZakR8YPJv2hNqxdoHdk7NAvS
         QJcQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796064812; x=1796669612; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BkJYFqvrSy6kfrKGtZVHxhjy63WWB3yQ3wCMTjWLVPc=;
        b=cqMEya8DuSWnTU34kfJzCjWK9+3ru8X2t+sFFvsGFTJ1ebPfxoxhD0oAqxsEVwyRhC
         m1cJjTcLUxC8YRJZwZbQOsEZ51YOBt1eN30dO5O4IwuSfYlzVV0H0T5ODHiAXchhn+Cj
         vi+h99Ld7kU0w5oD4hKdcoHHW57shZAxWNLKu9qBdq99zQOyjSojDiFEZHIWRuUEDp7v
         hnV/rqPtsF7EoGUudZF0tPJBrGwvX3k75LB1Mnibxe76M1NKDEz6KWUBugyPYT60sQnL
         tkG9vy3H5F1llyeL7wSEiv/mZRABAgE7YTn1QetinxA12M11S8ZeDcoMJHBtsSWHG7cn
         gKSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064812; x=1796669612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BkJYFqvrSy6kfrKGtZVHxhjy63WWB3yQ3wCMTjWLVPc=;
        b=M+kG6KZaj018ZtxaIu6kl1yYLBNk48P8ifHEzXg6H3WOcrdIh1Y7tWDI8wJOUaefq4
         h33V8tjf0S8X4OxMCA661qlqLyYfGtwA6rMOmiBLTkzVVRdD8szGJbArWOCWnSbv4ZNB
         LGpZFmh8n1kGAok3sbfbrS1TwZVv8yz8sPV8Kmoa91HSRR6jc9sx1bh3q5Zs/dunrvK1
         dNP63FpJoUDANAsHpIMUzOe6VxFFPHUXuZYquVZNibJM5XO3zz6Ig5KJao/Lj5jiv1D5
         FqHgZKb/3HrX0bn50eLV4dKDFb5M5PVkBI2HaUD7Q98dTB4cwTZ1T18RiRcv/V6nbDhk
         aodw==
X-Gm-Message-State: APuU4Z+955zjl2AO9pkw4Dv0ktL+cM5ka0lMga6TkvCntoIyiOlYaKJj
	f7VzukzmKFZmiCiq5C9NP5hHWnKEt3jdB0obKea8NG4U1J58kRWJb5JRfncmhddiE4xU1uUMPja
	gbM1PNf/Sto2lmTszFmSk3WH3aMbtvlQ=
X-Gm-Gg: AZFdTZeQaTnrlbSdsZrWCNEVquvihyG2RlanRplbpJ+1kFNamMROaN4DZlNYf8AMm3d
	N3U5YuboyswOWS6++8eQW5y8oZTsIIOpqWnfMOBayXxAzlcyMhiEyWBfWydaKxDljTVWRvbQy4Z
	mq8IAuC3s4OYDg4R9H1ejK3jTKMjhnPWVBPoUbGaGMIrjt25IoQA0VwCqMZdhBzD9gO6uXfL+vT
	WHa3We6YQJ7xNCVlUgGItoPfhQZsgmE0Z0bzKNtBqKlbw11P/8IsBu3hJxe7xDLGJtw3sQayLkH
	P/OYN5pbcxZuoV5xR4sHKhI4y87BO2BGawWPpj0FCdOOu3mCJPffDE37PWtZVxRcMeTAR4g2/Lm
	86kevYvyqFabaawFQIoAq75Pw/kQM/bQS723DW93Wcprfv7SYwwZta4KwNLH8m/uagNB9fKpqHW
	kgc28dUR4sXPEu3V2MZKGbmTM7NBc5ejgWs3kQtqD2td4Wjdjm+N5An9k1rm7PNsPhWJq9YHYYE
	RxithuHa8+CAZgPHFZiUT6tw3C2EB8drGPd++YSlFPOkM3fctwVMPPwGwzQR3OI6X0z4t5Z63zF
	C6CqoqKxBH9DA2hhvhUfHB9xZvHffqJsCw6GrcLI5+v9bOMJvZ35V9/cF0o/hRFr
X-Received: by 2002:a05:690e:1c1e:b0:67b:eb7a:e62a with SMTP id
 956f58d0204a3-67df40c215amr15810257d50.0.1796064811708; Mon, 30 Nov 2026
 10:53:31 -0800 (PST)
MIME-Version: 1.0
References: <20261130171625.722642-1-tim.orling@konsulko.com> <20261130171625.722642-3-tim.orling@konsulko.com>
In-Reply-To: <20261130171625.722642-3-tim.orling@konsulko.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 10:53:05 -0800
X-Gm-Features: Aa3M54pIAirB7GRhCiv9S9g-Q35a_8CixST8PZgEaPaklyrcdFkBngY7pQ8CrsU
Message-ID: <CAMKF1sqE9BnSsrLmS59kmBR9u_QvUokfrtX4DK5GmKRW8sP9xw@mail.gmail.com>
Subject: Re: [oe] [meta-perl][PATCH 02/10] libdbd-sqlite-perl: add
 perl-module-base to RDEPENDS
To: tim.orling@konsulko.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000001877d1066182ede1"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:53:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133588

--0000000000001877d1066182ede1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel
<tim.orling=3Dkonsulko.com@lists.openembedded.org> wrote:

> From: Tim Orling <tim.orling@konsulko.com>
>
> DBD::SQLite::Constants and the VirtualTable modules use "use base", and
> so do the virtual_table ptests. perl-module-base only came in indirectly
> through the perl-module RDEPENDS, which "perl: generate perl-rdepends.txt
> with perl.req" in oe-core regenerates.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
> b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
> index 77b8352dae..cbd51a8ea8 100644
> --- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
> +++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
> @@ -26,6 +26,7 @@ inherit cpan ptest-perl
>
>  RDEPENDS:${PN} +=3D "libdbi-perl \
>                    sqlite3 \
> +                  perl-module-base \
>

tab vs spaces.


>                    perl-module-constant \
>                    perl-module-locale \
>                    perl-module-tie-hash \
> --
> 2.47.3
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133577):
> https://lists.openembedded.org/g/openembedded-devel/message/133577
> Mute This Topic: https://lists.openembedded.org/mt/122519381/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000001877d1066182ede1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30,=
 2026 at 9:16=E2=80=AFAM Tim Orling via openembedded-devel &lt;tim.orling=
=3D<a href=3D"mailto:konsulko.com@lists.openembedded.org">konsulko.com@list=
s.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">From: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulk=
o.com" target=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
<br>
DBD::SQLite::Constants and the VirtualTable modules use &quot;use base&quot=
;, and<br>
so do the virtual_table ptests. perl-module-base only came in indirectly<br=
>
through the perl-module RDEPENDS, which &quot;perl: generate perl-rdepends.=
txt<br>
with perl.req&quot; in oe-core regenerates.<br>
<br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
Signed-off-by: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com" ta=
rget=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
---<br>
=C2=A0meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a> |=
 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-p=
erl_1.78.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.b=
b</a> b/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1=
.78.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a>=
<br>
index 77b8352dae..cbd51a8ea8 100644<br>
--- a/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a><b=
r>
+++ b/meta-perl/recipes-perl/libdb/<a href=3D"http://libdbd-sqlite-perl_1.7=
8.bb" rel=3D"noreferrer" target=3D"_blank">libdbd-sqlite-perl_1.78.bb</a><b=
r>
@@ -26,6 +26,7 @@ inherit cpan ptest-perl<br>
<br>
=C2=A0RDEPENDS:${PN} +=3D &quot;libdbi-perl \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sqlite=
3 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 perl-module=
-base \<br></blockquote><div><br></div><div>tab vs spaces.</div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-constant \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-locale \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0perl-m=
odule-tie-hash \<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#133577): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/133577" rel=3D"noreferrer" target=3D"_blank">https=
://lists.openembedded.org/g/openembedded-devel/message/133577</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122519381/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122519381/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank">openembedded-devel+owner@lists.openembedded.org</a=
><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org=
/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmail.com" targ=
et=3D"_blank">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--0000000000001877d1066182ede1--
