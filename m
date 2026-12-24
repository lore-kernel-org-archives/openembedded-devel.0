Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4611.1798096481911239016
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:14:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=u+s+Oy4d;
 spf=pass (domain: gmail.com, ip: 74.125.224.45, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68215b119ddso1904735d50.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:14:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096481; cv=none;
        d=google.com; s=arc-20260327;
        b=NkQATxsEYafhrRflnklAIb5Zw/zcsW6gVazoyVYHUs1b2HDu1JW61iaxUq23x4CrxW
         fcoa2dqIQ3adkVSzVRSCQU36xtcwqZy7s+RYrkMG57D3mWqiffQubOfZ9oT5VFpTb1JH
         rQEdkeqPyYUQF15xDrHPC16odHFk6A+5ztIXAjrjDVMiZ2mMNp/IUjA0Z19T59cjoT8I
         arVKN5/JA398fV/P6DXWaygLlJxahzJ4xJRuCrLwu3QN9It3iOPzD09H2gPCYW3iZ9Vl
         /S+R5gwHj8Bq5lkKWprvYNEMhs+Ib9j1Pi2cF3cYUsktPXzCnl9f7RMb0STi6AZD4a0i
         U+6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WX9o2BYxzqAKe+M0DkYYYTIWQjGXSxrJ+4D3Y/xFaNk=;
        fh=pT8Xi8xUQ+jJDDlzDHNl0k4eGtOR3aDBv9xsM2oeaIw=;
        b=HPI22R69hVneNngZOEOklviYrV98+EEr4D9UMsPEE/O24qOckqtaz090g9nU4K4lye
         K8OxgeyMEBbo1EXjDJoIUCO+jqF1tSKpz10HtAA2iMt6cgEY3Mg0e7xb5+NXKyev+nb9
         mxld+LCuaQ1cId3x53TSu0bgWifqCM3WvBq5nDzYNWs8yhAcFLbIpyC98zqsNxm+yng/
         WlQ/RDBhvXR43nzrrMdAFKSS12QDwIx1rTCtCgLyvtrrhX392pjVjx7oWvqBTJt+aGjd
         JftGuoXND61o/bO66NX478hJYG2IWVVOdllVP7JXyPXGkVqeNRwHQ5YbMH5awXECfuqU
         s+Sg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096481; x=1798701281; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WX9o2BYxzqAKe+M0DkYYYTIWQjGXSxrJ+4D3Y/xFaNk=;
        b=u+s+Oy4dnJcqN9eqok1M9LE1pHA+NmIHaEpliqMWkYpg7oqSIIxVYM3OWsDKH5RrSO
         wmaIlsYDlKIYkFLuLiwvFi/xwn9OGDqjIm/F+lyw+FklLjWmTSYYNAvWlAD9NWJQ0k3V
         AHR632D4ifCwj9lLJ9mJ2SrsnLqvSEX189kYlayDUAMmMFPZBRLUr83F3nsQTeM9zuAS
         CSDvH8eid1fTX4hgR6g9P6B+po+NtmG/bU3QmsX4CmIXoRBIo5OD9pMXuMAzvtDC2cY8
         KMh1stLBt5eDnEYGr7jc5rUHxwx27z/pRsIaOcbUD5P0Gm6S51gv186AD5T6qkVdEJK5
         qvbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096481; x=1798701281;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WX9o2BYxzqAKe+M0DkYYYTIWQjGXSxrJ+4D3Y/xFaNk=;
        b=lkMZfITw6AL4wJjr0baCgro/nRc+H6kateBA+F5G0gJ2QFOQz9c6ct96XhUc9h8jV3
         r1lx91SgtAHRL15Z4g77cX6cGHGN9Glx2bMuY6Sx6ZCJkSbBoy5vZndHpgBn3kzy/zF/
         IwZ6bFTZA5C8sefKvoDvojgSGr2tmYEUNbylk2L3qAHtE47mPgs2PWJqp0+N81xtKOd3
         3cOIMYBomvCG4nbw+QNzJFJ5EJ0ZQOOyUpdVC8/UjYLqloVn72YK0D6A0+krslczsuOT
         9z4asrNoi2SGRYawPBIC5/qQYgT2qArsONyBp6ouv4bLSwWkZrhmcXDPvbZysNrBT/jw
         lHaw==
X-Gm-Message-State: AB4q+uGWJ+UOEHK5QazdB9xgq5yqaW1ZeBacg0QYOR4/MhnbFmcXtpjD
	ltAFGrx6qlHy4qgr7KiP24+SPlF3LER27b8zcoilSWkjgABhOFspaG2Ole/0lX4d9toS9YMKS2h
	JEeP4CKcD0ifMMlx7leqJff06tJSr/8o=
X-Gm-Gg: AZFdTZcuYsX000OsunJWkhCB7BJllzTmMDdjMmdajms6l5jfMUm3HQpd7pSVnS5nfEe
	0cokPt1VGfTgCplALkiuVoOQw3y7eBGBp5EDcM1Qy5foUZQkIx8eQuTEncxvEkBWDvv5TCC4A8G
	sewoNd8Bz3rHGB5Z8iByO31TpXPQTInmh8EaB0KM+sezRsOQ2O9W7HXgA9sEgxxGZfgBewgzt1I
	6mg019daNCOWidL6MN6/bPuwHrkbpNvkl8RI5zz+eu4jSBtLgGR3i6UWGzAu7k9qLiL49pHVnyo
	H919anJ6bA1YhRcR6thNzx3dQ3AHEMGK+V+xq6jGG0L5BNa6LcxQc9qhl2iWokDiAjxkovuzyOg
	8owaJxDoZWPKRqehvihEp4V7K0ZYPS+C1iSvvm0uy9wPw4vJfYx5KqqdObu18GgPSH/ZGBnrUJp
	1O7qBkjU8k7zNCic0YtXvFhAS+UhwjP8dKZYeIJGF76yLbbFtsT2BqqXtzXGWR+pNNqtwEzM+of
	M3+XHBM2sQe/ROtw+WonnVA0qpRcS55MhNocusbh6rB9Urtfkpt54PMGgj/fLIp9Uhcmp91MAdh
	Zk05vnYBXzfZkl7j0sgyyYuxv/jPsB+/v4duMgFPWwTP9dyPitPyrzE4VS66yZlfEe+b0lvhhhX
	QMVcI1xw=
X-Received: by 2002:a05:690e:12c3:b0:679:9bc3:5546 with SMTP id
 956f58d0204a3-6820eb4d2b3mr2472576d50.60.1798096480996; Wed, 23 Dec 2026
 23:14:40 -0800 (PST)
MIME-Version: 1.0
References: <20261223074614.1410557-1-cvirendr@cisco.com>
In-Reply-To: <20261223074614.1410557-1-cvirendr@cisco.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 24 Dec 2026 15:14:28 +0800
X-Gm-Features: Aa3M54rkftg6VparubF2vs3im2ubPcS7q0H44ubv7mmkwdeESmkyVybx6uXvnXw
Message-ID: <CAMKF1so7UkFYv_HmF2NuDFvu7ENGnKa01Hk4_RNjZ8=LtpHpCg@mail.gmail.com>
Subject: Re: [oe] [Internal Review][meta-oe][wrynose][PATCH] net-snmp: fix CVE-2026-138295
To: cvirendr@cisco.com
Cc: OpenEmbedded Devel List <openembedded-devel@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="0000000000000591bc06635bf69c"
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:14:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134981

--0000000000000591bc06635bf69c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

What is internal-review tag in subject mean ?

On Wed, Dec 23, 2026, 3:46=E2=80=AFPM Virendrasinh Chauhan via openembedded=
-devel
<cvirendr=3Dcisco.com@lists.openembedded.org> wrote:

> This patch applies the upstream VACM parser fix cited in [2], using the
> Net-SNMP commit shown in [1]. The backport keeps net-snmp at 5.9.5.2.
>
> [1]
> https://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4beb51cf7cd7d89=
f1e342f9eed
> [2] https://security-tracker.debian.org/tracker/CVE-2026-138295
>
> Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
> ---
>  .../net-snmp/net-snmp/CVE-2026-138295.patch   | 111 ++++++++++++++++++
>  .../net-snmp/net-snmp_5.9.5.2.bb              |   1 +
>  2 files changed, 112 insertions(+)
>  create mode 100644
> meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.patch
>
> diff --git
> a/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.pat=
ch
> b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.pat=
ch
> new file mode 100644
> index 0000000000..cf2205eb55
> --- /dev/null
> +++
> b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.pat=
ch
> @@ -0,0 +1,111 @@
> +From b5398cafe301616d39bf6fd3df86b456ee51011d Mon Sep 17 00:00:00 2001
> +From: Bart Van Assche <bvanassche@acm.org>
> +Date: Thu, 11 Jun 2026 13:03:22 -0700
> +Subject: [PATCH] snmpd: VACM: Fix out-of-bounds reads and integer
> overflows
> +
> +In sec2group_parse_oid(), change oidLen <=3D 0 into oidLen < 2 to
> +guarantee that oidIndex[1] may be read.
> +
> +In access_parse_oid(), change oidLen <=3D 0 into oidLen < 4 to ensure th=
at
> +the following expressions stay inside the array bounds: oidIndex[0],
> +oidIndex[groupNameL + 1], oidIndex[groupNameL + contextPrefixL + 2] and
> +oidIndex[groupNameL + contextPrefixL + 3].
> +
> +In view_parse_oid(), check whether viewNameL < oidLen before
> +subtracting these two variables. Remove the subtreeL < 0 test because it
> +is guaranteed that subtreeL >=3D 0.
> +
> +CVE: CVE-2026-138295
> +Upstream-Status: Backport [
> https://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4beb51cf7cd7d89=
f1e342f9eed
> ]
> +
> +(cherry picked from commit e96e212a101d4c4beb51cf7cd7d89f1e342f9eed)
> +Signed-off-by: Virendrasinh Chauhan <cvirendr@cisco.com>
> +---
> + agent/mibgroup/mibII/vacm_vars.c | 29 ++++++++++++++---------------
> + 1 file changed, 14 insertions(+), 15 deletions(-)
> +
> +diff --git a/agent/mibgroup/mibII/vacm_vars.c
> b/agent/mibgroup/mibII/vacm_vars.c
> +index ad6f6ddf9..43ca491a5 100644
> +--- a/agent/mibgroup/mibII/vacm_vars.c
> ++++ b/agent/mibgroup/mibII/vacm_vars.c
> +@@ -683,17 +683,17 @@ int
> + sec2group_parse_oid(oid * oidIndex, size_t oidLen,
> +                     int *model, unsigned char **name, size_t * nameLen)
> + {
> +-    int             nameL;
> +-    int             i;
> ++    oid             nameL;
> ++    size_t          i;
> +
> +     /*
> +      * first check the validity of the oid
> +      */
> +-    if ((oidLen <=3D 0) || (!oidIndex)) {
> ++    if (oidLen < 2 || !oidIndex) {
> +         return 1;
> +     }
> +     nameL =3D oidIndex[1];        /* the initial name length */
> +-    if ((int) oidLen !=3D nameL + 2) {
> ++    if (oidLen !=3D nameL + 2) {
> +         return 1;
> +     }
> +
> +@@ -987,21 +987,21 @@ access_parse_oid(oid * oidIndex, size_t oidLen,
> +                  unsigned char **contextPrefix, size_t *
> contextPrefixLen,
> +                  int *model, int *level)
> + {
> +-    int             groupNameL, contextPrefixL;
> +-    int             i;
> ++    oid             groupNameL, contextPrefixL;
> ++    size_t          i;
> +
> +     /*
> +      * first check the validity of the oid
> +      */
> +-    if ((oidLen <=3D 0) || (!oidIndex)) {
> ++    if (oidLen < 4 || !oidIndex) {
> +         return 1;
> +     }
> +     groupNameL =3D oidIndex[0];
> +-    if ((groupNameL + 1) > (int) oidLen) {
> ++    if (groupNameL >=3D oidLen || oidLen - groupNameL < 4) {
> +         return 1;
> +     }
> +     contextPrefixL =3D oidIndex[groupNameL + 1];  /* the initial name
> length */
> +-    if ((int) oidLen !=3D groupNameL + contextPrefixL + 4) {
> ++    if (oidLen - groupNameL - 4 !=3D contextPrefixL) {
> +         return 1;
> +     }
> +
> +@@ -1468,15 +1468,18 @@ view_parse_oid(oid * oidIndex, size_t oidLen,
> +                unsigned char **viewName, size_t * viewNameLen,
> +                oid ** subtree, size_t * subtreeLen)
> + {
> +-    int             viewNameL, subtreeL, i;
> ++    size_t          viewNameL, subtreeL, i;
> +
> +     /*
> +      * first check the validity of the oid
> +      */
> +-    if ((oidLen <=3D 0) || (!oidIndex)) {
> ++    if (oidLen < 1 || !oidIndex) {
> +         return SNMP_ERR_INCONSISTENTNAME;
> +     }
> +     viewNameL =3D oidIndex[0];
> ++    if (viewNameL >=3D oidLen) {
> ++        return SNMP_ERR_INCONSISTENTNAME;
> ++    }
> +     subtreeL =3D oidLen - viewNameL - 1;  /* the initial name length */
> +
> +     /*
> +@@ -1486,10 +1489,6 @@ view_parse_oid(oid * oidIndex, size_t oidLen,
> +         return SNMP_ERR_RESOURCEUNAVAILABLE;
> +     }
> +
> +-    if (subtreeL < 0) {
> +-        return SNMP_ERR_NOCREATION;
> +-    }
> +-
> +     *viewName =3D (unsigned char *) malloc(viewNameL + 1);
> +
> +     if (*viewName =3D=3D NULL) {
> diff --git a/meta-networking/recipes-protocols/net-snmp/
> net-snmp_5.9.5.2.bb b/meta-networking/recipes-protocols/net-snmp/
> net-snmp_5.9.5.2.bb
> index 1e3d1eba9a..b0288e0b5d 100644
> --- a/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
> +++ b/meta-networking/recipes-protocols/net-snmp/net-snmp_5.9.5.2.bb
> @@ -26,6 +26,7 @@ SRC_URI =3D
> "${SOURCEFORGE_MIRROR}/net-snmp/net-snmp-${PV}.tar.gz \
>
> file://0011-ac_add_search_path.m4-keep-consistent-between-32bit-.patch \
>             file://netsnmp-swinst-crash.patch \
>             file://CVE-2026-89147.patch \
> +           file://CVE-2026-138295.patch \
>             "
>  SRC_URI[sha256sum] =3D
> "16707719f833184a4b72835dac359ae188123b06b5e42817c00790d7dc1384bf"
>
> --
> 2.44.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134943):
> https://lists.openembedded.org/g/openembedded-devel/message/134943
> Mute This Topic: https://lists.openembedded.org/mt/122908170/1997914
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000000591bc06635bf69c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">What is internal-review tag in subject mean ?</div><br><d=
iv class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gm=
ail_attr">On Wed, Dec 23, 2026, 3:46=E2=80=AFPM Virendrasinh Chauhan via op=
enembedded-devel &lt;cvirendr=3D<a href=3D"mailto:cisco.com@lists.openembed=
ded.org">cisco.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">This patch applies the upstream VA=
CM parser fix cited in [2], using the<br>
Net-SNMP commit shown in [1]. The backport keeps net-snmp at 5.9.5.2.<br>
<br>
[1] <a href=3D"https://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4b=
eb51cf7cd7d89f1e342f9eed" rel=3D"noreferrer noreferrer" target=3D"_blank">h=
ttps://github.com/net-snmp/net-snmp/commit/e96e212a101d4c4beb51cf7cd7d89f1e=
342f9eed</a><br>
[2] <a href=3D"https://security-tracker.debian.org/tracker/CVE-2026-138295"=
 rel=3D"noreferrer noreferrer" target=3D"_blank">https://security-tracker.d=
ebian.org/tracker/CVE-2026-138295</a><br>
<br>
Signed-off-by: Virendrasinh Chauhan &lt;<a href=3D"mailto:cvirendr@cisco.co=
m" target=3D"_blank" rel=3D"noreferrer">cvirendr@cisco.com</a>&gt;<br>
---<br>
=C2=A0.../net-snmp/net-snmp/CVE-2026-138295.patch=C2=A0 =C2=A0| 111 +++++++=
+++++++++++<br>
=C2=A0.../net-snmp/<a href=3D"http://net-snmp_5.9.5.2.bb" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">net-snmp_5.9.5.2.bb</a>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A01 +<br>
=C2=A02 files changed, 112 insertions(+)<br>
=C2=A0create mode 100644 meta-networking/recipes-protocols/net-snmp/net-snm=
p/CVE-2026-138295.patch<br>
<br>
diff --git a/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-1=
38295.patch b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-=
138295.patch<br>
new file mode 100644<br>
index 0000000000..cf2205eb55<br>
--- /dev/null<br>
+++ b/meta-networking/recipes-protocols/net-snmp/net-snmp/CVE-2026-138295.p=
atch<br>
@@ -0,0 +1,111 @@<br>
+From b5398cafe301616d39bf6fd3df86b456ee51011d Mon Sep 17 00:00:00 2001<br>
+From: Bart Van Assche &lt;<a href=3D"mailto:bvanassche@acm.org" target=3D"=
_blank" rel=3D"noreferrer">bvanassche@acm.org</a>&gt;<br>
+Date: Thu, 11 Jun 2026 13:03:22 -0700<br>
+Subject: [PATCH] snmpd: VACM: Fix out-of-bounds reads and integer overflow=
s<br>
+<br>
+In sec2group_parse_oid(), change oidLen &lt;=3D 0 into oidLen &lt; 2 to<br=
>
+guarantee that oidIndex[1] may be read.<br>
+<br>
+In access_parse_oid(), change oidLen &lt;=3D 0 into oidLen &lt; 4 to ensur=
e that<br>
+the following expressions stay inside the array bounds: oidIndex[0],<br>
+oidIndex[groupNameL + 1], oidIndex[groupNameL + contextPrefixL + 2] and<br=
>
+oidIndex[groupNameL + contextPrefixL + 3].<br>
+<br>
+In view_parse_oid(), check whether viewNameL &lt; oidLen before<br>
+subtracting these two variables. Remove the subtreeL &lt; 0 test because i=
t<br>
+is guaranteed that subtreeL &gt;=3D 0.<br>
+<br>
+CVE: CVE-2026-138295<br>
+Upstream-Status: Backport [<a href=3D"https://github.com/net-snmp/net-snmp=
/commit/e96e212a101d4c4beb51cf7cd7d89f1e342f9eed" rel=3D"noreferrer norefer=
rer" target=3D"_blank">https://github.com/net-snmp/net-snmp/commit/e96e212a=
101d4c4beb51cf7cd7d89f1e342f9eed</a>]<br>
+<br>
+(cherry picked from commit e96e212a101d4c4beb51cf7cd7d89f1e342f9eed)<br>
+Signed-off-by: Virendrasinh Chauhan &lt;<a href=3D"mailto:cvirendr@cisco.c=
om" target=3D"_blank" rel=3D"noreferrer">cvirendr@cisco.com</a>&gt;<br>
+---<br>
+ agent/mibgroup/mibII/vacm_vars.c | 29 ++++++++++++++---------------<br>
+ 1 file changed, 14 insertions(+), 15 deletions(-)<br>
+<br>
+diff --git a/agent/mibgroup/mibII/vacm_vars.c b/agent/mibgroup/mibII/vacm_=
vars.c<br>
+index ad6f6ddf9..43ca491a5 100644<br>
+--- a/agent/mibgroup/mibII/vacm_vars.c<br>
++++ b/agent/mibgroup/mibII/vacm_vars.c<br>
+@@ -683,17 +683,17 @@ int<br>
+ sec2group_parse_oid(oid * oidIndex, size_t oidLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0int *model, unsigned char **name, size_t * nameLen)<br>
+ {<br>
+-=C2=A0 =C2=A0 int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nameL;<b=
r>
+-=C2=A0 =C2=A0 int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0i;<br>
++=C2=A0 =C2=A0 oid=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nameL;<b=
r>
++=C2=A0 =C2=A0 size_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 * first check the validity of the oid <br>
+=C2=A0 =C2=A0 =C2=A0 */<br>
+-=C2=A0 =C2=A0 if ((oidLen &lt;=3D 0) || (!oidIndex)) {<br>
++=C2=A0 =C2=A0 if (oidLen &lt; 2 || !oidIndex) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0nameL =3D oidIndex[1];=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* t=
he initial name length */<br>
+-=C2=A0 =C2=A0 if ((int) oidLen !=3D nameL + 2) {<br>
++=C2=A0 =C2=A0 if (oidLen !=3D nameL + 2) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+@@ -987,21 +987,21 @@ access_parse_oid(oid * oidIndex, size_t oidLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned ch=
ar **contextPrefix, size_t * contextPrefixLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int *model,=
 int *level)<br>
+ {<br>
+-=C2=A0 =C2=A0 int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0groupNam=
eL, contextPrefixL;<br>
+-=C2=A0 =C2=A0 int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0i;<br>
++=C2=A0 =C2=A0 oid=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0groupNam=
eL, contextPrefixL;<br>
++=C2=A0 =C2=A0 size_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 * first check the validity of the oid <br>
+=C2=A0 =C2=A0 =C2=A0 */<br>
+-=C2=A0 =C2=A0 if ((oidLen &lt;=3D 0) || (!oidIndex)) {<br>
++=C2=A0 =C2=A0 if (oidLen &lt; 4 || !oidIndex) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0groupNameL =3D oidIndex[0];<br>
+-=C2=A0 =C2=A0 if ((groupNameL + 1) &gt; (int) oidLen) {<br>
++=C2=A0 =C2=A0 if (groupNameL &gt;=3D oidLen || oidLen - groupNameL &lt; 4=
) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0contextPrefixL =3D oidIndex[groupNameL + 1];=C2=A0 /* =
the initial name length */<br>
+-=C2=A0 =C2=A0 if ((int) oidLen !=3D groupNameL + contextPrefixL + 4) {<br=
>
++=C2=A0 =C2=A0 if (oidLen - groupNameL - 4 !=3D contextPrefixL) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+@@ -1468,15 +1468,18 @@ view_parse_oid(oid * oidIndex, size_t oidLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned char **vi=
ewName, size_t * viewNameLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 oid ** subtree, si=
ze_t * subtreeLen)<br>
+ {<br>
+-=C2=A0 =C2=A0 int=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0viewName=
L, subtreeL, i;<br>
++=C2=A0 =C2=A0 size_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 viewNameL, subtree=
L, i;<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0/*<br>
+=C2=A0 =C2=A0 =C2=A0 * first check the validity of the oid <br>
+=C2=A0 =C2=A0 =C2=A0 */<br>
+-=C2=A0 =C2=A0 if ((oidLen &lt;=3D 0) || (!oidIndex)) {<br>
++=C2=A0 =C2=A0 if (oidLen &lt; 1 || !oidIndex) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return SNMP_ERR_INCONSISTENTNAME;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0viewNameL =3D oidIndex[0];<br>
++=C2=A0 =C2=A0 if (viewNameL &gt;=3D oidLen) {<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 return SNMP_ERR_INCONSISTENTNAME;<br>
++=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0subtreeL =3D oidLen - viewNameL - 1;=C2=A0 /* the init=
ial name length */<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0/*<br>
+@@ -1486,10 +1489,6 @@ view_parse_oid(oid * oidIndex, size_t oidLen,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return SNMP_ERR_RESOURCEUNAVAILABLE;<br>
+=C2=A0 =C2=A0 =C2=A0}<br>
+ <br>
+-=C2=A0 =C2=A0 if (subtreeL &lt; 0) {<br>
+-=C2=A0 =C2=A0 =C2=A0 =C2=A0 return SNMP_ERR_NOCREATION;<br>
+-=C2=A0 =C2=A0 }<br>
+-<br>
+=C2=A0 =C2=A0 =C2=A0*viewName =3D (unsigned char *) malloc(viewNameL + 1);=
<br>
+ <br>
+=C2=A0 =C2=A0 =C2=A0if (*viewName =3D=3D NULL) {<br>
diff --git a/meta-networking/recipes-protocols/net-snmp/<a href=3D"http://n=
et-snmp_5.9.5.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">net-snm=
p_5.9.5.2.bb</a> b/meta-networking/recipes-protocols/net-snmp/<a href=3D"ht=
tp://net-snmp_5.9.5.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">n=
et-snmp_5.9.5.2.bb</a><br>
index 1e3d1eba9a..b0288e0b5d 100644<br>
--- a/meta-networking/recipes-protocols/net-snmp/<a href=3D"http://net-snmp=
_5.9.5.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">net-snmp_5.9.5=
.2.bb</a><br>
+++ b/meta-networking/recipes-protocols/net-snmp/<a href=3D"http://net-snmp=
_5.9.5.2.bb" rel=3D"noreferrer noreferrer" target=3D"_blank">net-snmp_5.9.5=
.2.bb</a><br>
@@ -26,6 +26,7 @@ SRC_URI =3D &quot;${SOURCEFORGE_MIRROR}/net-snmp/net-snmp=
-${PV}.tar.gz \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0011-ac_add_search_path.m4=
-keep-consistent-between-32bit-.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://netsnmp-swinst-crash.patch=
 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://CVE-2026-89147.patch \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://CVE-2026-138295.patch \<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;<br>
=C2=A0SRC_URI[sha256sum] =3D &quot;16707719f833184a4b72835dac359ae188123b06=
b5e42817c00790d7dc1384bf&quot;<br>
<br>
-- <br>
2.44.1<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#134943): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-devel/message/134943" rel=3D"noreferrer noreferrer" target=3D"_b=
lank">https://lists.openembedded.org/g/openembedded-devel/message/134943</a=
><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122908170/199=
7914" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.openemb=
edded.org/mt/122908170/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-devel%2Bowner@lists.openembedde=
d.org" target=3D"_blank" rel=3D"noreferrer">openembedded-devel+owner@lists.=
openembedded.org</a><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-devel=
/unsub" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.opene=
mbedded.org/g/openembedded-devel/unsub</a> [<a href=3D"mailto:raj.khem@gmai=
l.com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--0000000000000591bc06635bf69c--
