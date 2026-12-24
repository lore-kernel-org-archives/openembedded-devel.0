Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.345.1798072614592245261
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 16:36:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GUAUNJuk;
 spf=pass (domain: gmail.com, ip: 209.85.160.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-483a66818edso1219675fac.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 16:36:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798072614; cv=none;
        d=google.com; s=arc-20260327;
        b=shAr8fltFEv4fPa9vZao787ozZf6tc2L/jSCh8jbSoQy0m1GzJGgrydOmaU8NuGR1V
         B2M5/sAPGQkcosl5cSPTydpBMrnKbECM9sW2EJasbfED91MjxsBBLJYbK0GXju88pz8A
         axtIBzqy+pmTAe/WWOoQnyo4qqv9sCynyqAK8bMKJ3CU7zlSSzoD4oGTckvzuJrhaW8/
         LNTX3h/uAooZX1+KHy/w6JO9RJrEMwW9GJG9tlehIYqpnogmwp79jShShACjgUNXCoqw
         VqrlA9v1u56aS1UhB+649bKywcg5HCvf0FP+dlevA2Jzm0+rFETUW4avTM7/ETZIV7px
         sdlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DY2IMy9ZizAK3QzKx9EaquLqach/4Y6GU3MjRRzpmJM=;
        fh=mbBPLglVmDhs8C3kt6Ae8H9ZzbiW1Xsll4e5itlX4sk=;
        b=ReMoHK6/26xHYkj5hA/w3JljJqT2nhh/gF+llRvg6IxBuKfHyRrJNcZRa+5YW0wPL/
         Nd4CEU90l3xp2++d+HzX9OSGQvyK+EPCCZkFEoisl3blUHuojeSCJgafRITkiiKNvYEs
         P7nm7s2OAvnS/6IBAmRNO+5PQsFoerzHjpV8Nd5YQJXcU4xKuIDQRnMGMHb8h93cUX93
         Tq+KH3ccLKWK+2nZATuhmyNrqhbRpk1GRHgKQTkylAbf/gpqne2NW15+hglE+wzE2Fwu
         IU9SK5R5m20ds0WGQfSDXQOnZZEusYP4TMr5BuNpQB3skBIgnLQLyYPdZPLhZUXLDslQ
         fhhQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072614; x=1798677414; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DY2IMy9ZizAK3QzKx9EaquLqach/4Y6GU3MjRRzpmJM=;
        b=GUAUNJukHEl6pmHUBohxr7i10Ven/Njn06724KRO6gUC/0rPXvVme6z6Ir+l6zm//z
         Yx8Sw8GffQnfmMhOhQmWta2xm8+8Ru0ckPkqD/oy2MVB19Uw0pTM2VBPR8J9rumCkaGR
         3XJ3LX2YwwjMXkEUoGX/Qbpoug5ARJVTBQxzXpJifbfB3z4HuJRCpnxZods1fKbbqTTj
         5JkdR74PPSDOkoIgHuJcD05TP7y62KR5iQoB3v9EHCeWvPXzisoE/YIuxvuYoXpMYezk
         G9nfM1eFUr7ardG8JmvxmycenB6Z1YYM624ssLUkXVwWC/WFWY0+DcUimuMaHBoshLLD
         VJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072614; x=1798677414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DY2IMy9ZizAK3QzKx9EaquLqach/4Y6GU3MjRRzpmJM=;
        b=Ta9eJ+5ALn4Tp44AracIcYWdzvL/spTiqjk1HQxNMMOOxlsqBdzZCROeYt0+Bk9LBw
         EjyEBZy+XZoBiN5tdwksdJxD/ff4E3eUVJpamkUmZhx+g+IljoMkpBDmlDdjBn9oX29z
         WqfbMURW0ElF6VWhIVGLHR5CrD0XsXckkbhNz9FfDp18vG721vv2x9JbkSbt2NDSzVhL
         lvKO9XESi9VuJzA8WkIqSBrl7LEVKSxmk4bGhldoDN4ht+6qtJsBGuihGcDfN3zNd5F0
         TsAS/+PkKhlAVPSWrM9xz0bSpALKMbN9gty30yKPoM1WUwvuJujOwQavLcQgYeam5SQa
         oU7Q==
X-Gm-Message-State: AB4q+uEkalBWkUdP4841VmHId5tvIwgnYjJMTqqACkINoXt6VPoxlaIK
	yEbhwPqRb7A7G+b036FvRDRBXWPTB3+RjA+h6kMzoSnuOHsbsmkvCSBaeTCFmb/+D1myEjtkIL+
	LvVkHFaxZXuKmhRIoiBdLH42YNMF3/x+JYQ0y
X-Gm-Gg: AZFdTZfHb68YwpZ3CIZwIlJbIp3TbJzCXURsog/8sqg3eeltI4/C9teurQEcFF2Xn2S
	uvBqXa4ygmgp8pNFu46mercTwO8qhWa0tyaOZUnaAA0MeYG4K4gdLHFY/JjggQrHDLTnXSxOUQB
	aTeohUAXTK9/NOrzqk/fwOqgQ8P3KtVeX0kPFpIIgHn3YD1t6MdW6YTXGJPbmTqfD0mzVd8Lck2
	ltmgd97wbtVO5K9aVNd37u2DoWEJP4NzmXQops9rSfbX509wqvKbriFHdbWTlB/Q+azx/iovMth
	JEuQxZyXmSpcifze04BOzB+aABPPDifpvqvgNsskVp96ItXgsip1RFI9KIWSonqenkKupim40bu
	J7O6ks2wtKKQZ2AqqOmrIrH1ralKo3V/vbKZdlnfyFI+9EAgCnC5uuBXqPVh7bxn9Kqej3BZc0I
	oMuRzhLseX5aFYqmNcD+K4FKENBflcF+xze2SdOV9OOQ==
X-Received: by 2002:a05:6870:de0d:b0:507:af8d:942f with SMTP id
 586e51a60fabf-51a7703326bmr6714901fac.31.1798072613694; Wed, 23 Dec 2026
 16:36:53 -0800 (PST)
MIME-Version: 1.0
References: <20261216184339.1169110-2-peter.tatrai.ext@siemens.com>
In-Reply-To: <20261216184339.1169110-2-peter.tatrai.ext@siemens.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Thu, 24 Dec 2026 13:36:42 +1300
X-Gm-Features: Aa3M54omexEpLcZ-iCRTkW5R5izUMPlfWbTkLP0zaTy75FUZswdXuZCV5cOY-GY
Message-ID: <CADySD0ER_4DgfsSKUWMJ7MQqBMdgM9aWOXuu_gTxcMOO+E-yRA@mail.gmail.com>
Subject: Re: [oe] [meta-networking][blacksail][PATCH] dnsmasq: fix CVE-2026-149676
To: peter.tatrai.ext@siemens.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 00:36:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134977

Sorry I missed this and sent similar patch
https://lists.openembedded.org/g/openembedded-devel/message/134753

I'll drop mine and accept yours, thanks for your contribution.

cheers
Ankur

On Thu, Dec 17, 2026 at 7:44=E2=80=AFAM Tatrai, Peter via openembedded-deve=
l
<peter.tatrai.ext=3Dsiemens.com@lists.openembedded.org> wrote:
>
> From: Peter Tatrai <peter.tatrai.ext@siemens.com>
>
> Backport the upstream fix for a SIGALRM race that can interleave
> messages on the TCP child-to-parent pipe, causing memory corruption
> or cache poisoning during DNSSEC validation.
>
> Upstream fix:
> https://thekelleys.org.uk/gitweb-noai/?p=3Ddnsmasq.git;a=3Dcommit;h=3D295=
d5467055ecdbad118748fde788c13d2966887
>
> CVE reference:
> https://security-tracker.debian.org/tracker/CVE-2026-149676
>
> Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
> ---
>  .../recipes-support/dnsmasq/dnsmasq_2.93.bb   |   1 +
>  .../dnsmasq/files/CVE-2026-149676.patch       | 164 ++++++++++++++++++
>  2 files changed, 165 insertions(+)
>  create mode 100644 meta-networking/recipes-support/dnsmasq/files/CVE-202=
6-149676.patch
>
> diff --git a/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb b/me=
ta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
> index 551b3884..7cea585f 100644
> --- a/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
> +++ b/meta-networking/recipes-support/dnsmasq/dnsmasq_2.93.bb
> @@ -15,6 +15,7 @@ SRC_URI =3D "http://www.thekelleys.org.uk/dnsmasq/${@['=
archive/', ''][float(d.getV
>             file://dnsmasq-resolvconf.service \
>             file://dnsmasq-noresolvconf.service \
>             file://dnsmasq-resolved.conf \
> +           file://CVE-2026-149676.patch \
>  "
>  SRC_URI[sha256sum] =3D "cc967771abdafeb43d10db18932d6b59fd4bed2c69c22acf=
8cb96aff6920d55f"
>
> diff --git a/meta-networking/recipes-support/dnsmasq/files/CVE-2026-14967=
6.patch b/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.pat=
ch
> new file mode 100644
> index 00000000..bd27d5fe
> --- /dev/null
> +++ b/meta-networking/recipes-support/dnsmasq/files/CVE-2026-149676.patch
> @@ -0,0 +1,164 @@
> +From 295d5467055ecdbad118748fde788c13d2966887 Mon Sep 17 00:00:00 2001
> +From: Simon Kelley <simon@thekelleys.org.uk>
> +Date: Mon, 23 Nov 2026 16:29:17 +0000
> +Subject: [PATCH] Fix race in TCP-process to parent pipe.
> +
> +The pipe from a TCP handler process to the main dnsmasq process
> +is used to return information back to the main process, normally
> +RRsets for caching, but other messages too. This all normally happens
> +synchronously, but there's one situation where this is not true.
> +
> +If the TCP handler process last for too long, it is reaped by ALARM
> +signal, and if the TCP handler process is working on DNSSEC
> +validation which started in UDP mode, but got promoted to TCP,
> +then a report of that fact gets sent to the main process so that
> +the blocked UDP query can be released to fail. By it's nature this
> +happens asynchronously and if the alarm signal interrupts whilst
> +another message is being send down the pipe, the two messages get
> +interleaved and garbage results. If this happens by accident
> +the usual result to a crash, but it could be manipulated by an
> +attacker to poison the cache or overwrite random memory.
> +
> +The fix is to block the alarm signals whilst other processes
> +are sending messages down the pipe.
> +
> +Thanks to Daniel Wade for finding and analysing this problem.
> +
> +CVE: CVE-2026-149676
> +Upstream-Status: Backport [https://thekelleys.org.uk/gitweb-noai/?p=3Ddn=
smasq.git;a=3Dcommit;h=3D295d5467055ecdbad118748fde788c13d2966887]
> +Signed-off-by: Peter Tatrai <peter.tatrai.ext@siemens.com>
> +---
> + src/cache.c   |  2 ++
> + src/dnsmasq.c | 23 +++++++++++++++++++++--
> + src/dnsmasq.h |  1 +
> + src/rfc1035.c | 12 ++++++++++--
> + 4 files changed, 34 insertions(+), 4 deletions(-)
> +
> +diff --git a/src/cache.c b/src/cache.c
> +index 6bcb1b2..ad243de 100644
> +--- a/src/cache.c
> ++++ b/src/cache.c
> +@@ -872,6 +872,7 @@ void cache_end_insert(void)
> +   if (daemon->pipe_to_parent !=3D -1)
> +     {
> +       unsigned char op =3D PIPE_OP_INSERT;
> ++      pipe_hold_alarm(1);
> +       read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
> +     }
> +
> +@@ -935,6 +936,7 @@ void cache_end_insert(void)
> +     {
> +       ssize_t m =3D -1;
> +       read_write(daemon->pipe_to_parent, (unsigned char *)&m, sizeof(m)=
, RW_WRITE);
> ++      pipe_hold_alarm(0);
> +     }
> + }
> +
> +diff --git a/src/dnsmasq.c b/src/dnsmasq.c
> +index 2023cfb..1fa4ea1 100644
> +--- a/src/dnsmasq.c
> ++++ b/src/dnsmasq.c
> +@@ -1368,7 +1368,7 @@ static void sig_handler(int sig)
> +         else
> +           {
> +             /* udp_to_tcp transfer.
> +-               If daemon->header_to_tcp is NULL the waiting is over and
> ++               If daemon->header_to_tcp is NULL we're in debug mode and
> +                we can let things take their course, otherwise, send a f=
ailure
> +                return down the pipe to unblock the UDP transaction and =
kill
> +                the process. */
> +@@ -1437,6 +1437,17 @@ void send_alarm(time_t event, time_t now)
> +     }
> + }
> +
> ++
> ++/* Don't let the alarm handler interleave messages on the parent pipe. =
*/
> ++void pipe_hold_alarm(int hold)
> ++{
> ++  sigset_t set;
> ++
> ++  sigemptyset(&set);
> ++  sigaddset(&set, SIGALRM);
> ++  sigprocmask(hold ? SIG_BLOCK : SIG_UNBLOCK, &set, NULL);
> ++}
> ++
> + void queue_event(int event)
> + {
> +   send_event(pipewrite, event, 0, NULL);
> +@@ -2252,7 +2263,9 @@ static void do_tcp_connection(struct listener *lis=
tener, time_t now, int slot)
> +   if (!option_bool(OPT_DEBUG))
> +     {
> + #ifdef HAVE_DNSSEC
> ++       pipe_hold_alarm(1);
> +        cache_update_hwm(); /* Sneak out possibly updated crypto HWM val=
ues. */
> ++       pipe_hold_alarm(0);
> + #endif
> +
> +       close(daemon->pipe_to_parent);
> +@@ -2387,6 +2400,8 @@ int swap_to_tcp(struct frec *forward, time_t now, =
int status, struct dns_header
> +      {
> +        unsigned char op =3D PIPE_OP_RESULT;
> +
> ++       pipe_hold_alarm(1); /* Released below, once the pipe is closed. =
*/
> ++
> +        /* tell our parent we're done, and what the result was then exit=
. */
> +        read_write(daemon->pipe_to_parent, &op, sizeof(op), RW_WRITE);
> +        read_write(daemon->pipe_to_parent, (unsigned char *)&status, siz=
eof(status), RW_WRITE);
> +@@ -2402,7 +2417,11 @@ int swap_to_tcp(struct frec *forward, time_t now,=
 int status, struct dns_header
> +        cache_update_hwm(); /* Sneak out possibly updated crypto HWM val=
ues. */
> +
> +        close(daemon->pipe_to_parent);
> +-
> ++       /* Nothing more goes up the pipe. Let the alarm in again, so a l=
og
> ++        socket that never drains can't hold us in flush_log() for ever.
> ++        With forward_to_tcp clear, the handler just exits. */
> ++       daemon->forward_to_tcp =3D NULL;
> ++       pipe_hold_alarm(0);
> +        flush_log();
> +        _exit(0);
> +      }
> +diff --git a/src/dnsmasq.h b/src/dnsmasq.h
> +index 5a1527a..967f315 100644
> +--- a/src/dnsmasq.h
> ++++ b/src/dnsmasq.h
> +@@ -1384,6 +1384,7 @@ void cache_end_insert(void);
> + void cache_start_insert(void);
> + unsigned int cache_remove_uid(const unsigned int uid);
> + int cache_recv_insert(time_t now, int fd);
> ++void pipe_hold_alarm(int hold);
> + #ifdef HAVE_DNSSEC
> + void cache_update_hwm(void);
> + #endif
> +diff --git a/src/rfc1035.c b/src/rfc1035.c
> +index d697896..015add1 100644
> +--- a/src/rfc1035.c
> ++++ b/src/rfc1035.c
> +@@ -1007,7 +1007,11 @@ int extract_addresses(struct dns_header *header, =
size_t qlen, char *name, time_t
> +                     if (ipsets)
> +                       {
> +                         if (daemon->pipe_to_parent !=3D -1)
> +-                          cache_send_ipset(PIPE_OP_IPSET, ipsets, flags=
, &addr);
> ++                          {
> ++                            pipe_hold_alarm(1);
> ++                            cache_send_ipset(PIPE_OP_IPSET, ipsets, fla=
gs, &addr);
> ++                            pipe_hold_alarm(0);
> ++                          }
> +                         else
> +                           for (ipsets_cur =3D ipsets->sets; *ipsets_cur=
; ipsets_cur++)
> +                             if (add_to_ipset(*ipsets_cur, &addr, flags,=
 0) =3D=3D 0)
> +@@ -1018,7 +1022,11 @@ int extract_addresses(struct dns_header *header, =
size_t qlen, char *name, time_t
> +                     if (nftsets)
> +                       {
> +                         if (daemon->pipe_to_parent !=3D -1)
> +-                          cache_send_ipset(PIPE_OP_NFTSET, nftsets, fla=
gs, &addr);
> ++                          {
> ++                            pipe_hold_alarm(1);
> ++                            cache_send_ipset(PIPE_OP_NFTSET, nftsets, f=
lags, &addr);
> ++                            pipe_hold_alarm(0);
> ++                          }
> +                         else
> +                           for (nftsets_cur =3D nftsets->sets; *nftsets_=
cur; nftsets_cur++)
> +                             if (add_to_nftset(*nftsets_cur, &addr, flag=
s, 0) =3D=3D 0)
> +--
> +2.39.5
> +
> --
> 2.39.5
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134525): https://lists.openembedded.org/g/openembedde=
d-devel/message/134525
> Mute This Topic: https://lists.openembedded.org/mt/122796386/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nkur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
