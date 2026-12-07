Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10381.1796622360952899527
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 06 Dec 2026 21:46:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=XL/lHNPB;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=IQym4NrT;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Kq71962957
	for <openembedded-devel@lists.openembedded.org>; Mon, 7 Dec 2026 05:46:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LmS8dx91wjcSVOkQqwh6hVKL1uaTB+x+B6eStrMq+5A=; b=XL/lHNPBmj3WliWL
	jnlsgyvXRIvKjftvNQqMKxJVNKaahDEHrTHYuxusZjGqB8n1BbjIQch+aOT3U9og
	D9wqgVKfZtDu+eOzX21IgiyCaQCBOWMd2UlKjqAjtDS+d873VuwiU/g1m4G6Y7QY
	IHeFtScmxE39JpWdm+WAfmRkqkMgET460+QpC09qsq60xVj/9UOaSqQe8DMcvgGb
	mbwyd4R20L9olBww0Ym4dSdpoTP4qf5/fyqQgen+adcQYmU+EtFI/kYXAZ+Cneat
	R1DTqkfxzSAeb8GBYAgnqVZjXZG/OMjxXZKAL9QldUhQsIFxgGUFCkWrS3YdgMcF
	R74CSw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5shn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 05:46:00 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b155f4eb8eso38399697b3.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 21:46:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796622359; cv=none;
        d=google.com; s=arc-20260327;
        b=X5JKxtOEfLFq+1tMp34SM2hIKiFzXC7K7WGpHCt9To9m4dwQiyaAvOULYzmQ6iq8Ee
         E9LhumM5qe0loZ0PHgd+GtburiCKklYL0/oqj1fRl4GUTMdOca7WyqKc5HeEuoJ3x3Zm
         +Br1RFwGrEZXrjQnxZVwBAJPXVc+ADHAAbg9ugGPlnlZxayAajf696yUB1bxeXShrZ42
         qPXEEE2IwcxSglOJ4cfJaQ06O/Gu8TdKhyQaOaWfw9MfoqBjUr0zICvC8SrpW3bDSAAx
         KX1dW/bP6CWU9eiojcS+DqphV6TmnFssP8yBqzkDGfme8BG80FViUbUPLV/BTaIJWy7U
         tuiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LmS8dx91wjcSVOkQqwh6hVKL1uaTB+x+B6eStrMq+5A=;
        fh=Yt4AU2TNBidiO51igDqmq2XLzL1MNbyXmDULvyxEbyE=;
        b=a7Btbw0Sm3Ss29oSZzpZAU2yMNSelVe5mORX6M6ZSm97/2CTR7mq4O+OFswPVQpZvk
         ERL70C2TZcmXBP47WJmd6i3AY8CS0FHgdmyLaTGXBm4/uAXZwQEvpKwOFayGRX2pFg0E
         AzOfrELJ6ZlEYEoeQm2lW0VfaMji+g6Scy93vG1I00DrNkxPHIOAvK/kNMPYN/dddUTQ
         08YIDu+9Hu/0Ksx69CTuyFDqc6+ZYz16Ap30sIF828jTFKynugF1d3JbxXhUiSN15NFK
         N8kiIbtI0fZRMf74YgyZZiIf6VBZ1q4qVihSKPs/pPvi/av8KKAnDLkStt6whw2yiz4V
         Ki4w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796622359; x=1797227159; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LmS8dx91wjcSVOkQqwh6hVKL1uaTB+x+B6eStrMq+5A=;
        b=IQym4NrT7shg2Asj9Kp/0BdCootzJQyfFI0YvFtHLbQ4fvaywK5DoaplClReduzBub
         gC44dufwVrhfB3LzfmgxRSZlGLxR6YPC+vsVe3k0uB2+0KNsJTP1ALzg+WbG8MuGWNEm
         fhaFWH0Kgb/GjxReFYN0yMnzwT+18GlaqbrhglFMxs/MrECO0JH472wAmSt6nZ4XNXhn
         l6aoOGVazTand0+GVzq7n5JlCmCPBefzK4Z054MB/pegRvbhwLiRxtcCqh5aBl/rdV6k
         XjddCQv/E37Qi4v6tWasJlbjPdeVW4Cq7OfXGeW24LNb2QYCv/mRI4tz0lA9X+UlqpXC
         hqZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622359; x=1797227159;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmS8dx91wjcSVOkQqwh6hVKL1uaTB+x+B6eStrMq+5A=;
        b=FDJt6SElSDNozkyUz7unLp9hzsCKhVXxMf2zo6LiNeJ2TlpfsbNk8b6ZLhp5qHMYWZ
         e1QundR65N8aT5c6uUVDUnbjPskuxXqZ2hR/n59kTnJS1k3M+QpoClETrDE8YLibCe6a
         YpXECTmzRslIV157R4dej0+3S1MaWim8floJqjh9jsx2ncJ69eBjxfAMct3zaHWKH8I7
         KZfqxrgh1DyQfdK8fsC+mP6NgWQlyRcOw2/ZQseyoPrDA9Ei3UM2X/OYWAAaY/LX6aTk
         C3hEYruPQZ4phEKvfsQYZrV2sB67LBL/uAerocnoFXdFu/DSdT5CJPxj1BW+/RmNxrlI
         F5IA==
X-Gm-Message-State: AB4q+uGNcYYaslX7KeRhnG+lpbUpgjPyeBZq8OmZUsDG/V5UXa8J1Xu5
	SoYWZf5SZQy6xaaMlaTZT8gm5zZRQhZfY4qr4FYrPz3ZqRf5bHShhdOaWbnkILEnNlSrHO6Rgy0
	omdHu0zjkchL0sxC8X7P9k/QixLspL8m6ClkdNcaWbXqgyCDHaecUZr9lGfyq15Y87JJt6ezdH2
	jl1P5QdBep/8qB+XrRfwzjKOXPMtSixngwuemkpxYyS2bd+S0y5CUNEPW5NZGaRiaRQ5VOWqn1K
	5w=
X-Gm-Gg: AZFdTZd/mUHLwcyxmkYZvjgU+pLUbuzJniDi3fdSIlGEP0t6cLJbrFPd4/I6eri1/lu
	2uo6Qm8LSoewkXaSK/b+f6Sst9TKOL7c4yR5BAz/MOTSDlsZVWuqvh2CtG/Cj77GKBOGbYCFAqO
	nTbrDaHRCOZxMA/pMhTmFm7HwZjNt39u1hPphFNBX1EGdgnWpulFCvo6ffIg==
X-Received: by 2002:a05:690e:a47:b0:675:5fb9:b75a with SMTP id 956f58d0204a3-67f7d3a2bbdmr2948142d50.157.1796622359452;
        Sun, 06 Dec 2026 21:45:59 -0800 (PST)
X-Received: by 2002:a05:690e:a47:b0:675:5fb9:b75a with SMTP id
 956f58d0204a3-67f7d3a2bbdmr2948134d50.157.1796622359013; Sun, 06 Dec 2026
 21:45:59 -0800 (PST)
MIME-Version: 1.0
References: <20261201105601.599279-1-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261201105601.599279-1-joaomarcos.costa@bootlin.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:45:47 +0800
X-Gm-Features: Aa3M54r_6JmriIpNNAT3jB7Rf9HN_SlhCIzTQYW-TOUd_mCMgwPj-o_20i1K9ho
Message-ID: <CA+s=J=y7JWv_s9Xw6Ut5o1a+vbZ2NBQnR5wQux_fD+usSoCz5g@mail.gmail.com>
Subject: Re: [meta-webserver][scarthgap][PATCH] nginx: fix CVE-2026-92705
To: =?UTF-8?Q?Jo=C3=A3o_Marcos_Costa_=28Schneider_Electric=29?= <joaomarcos.costa@bootlin.com>
Cc: openembedded-devel@lists.openembedded.org, thomas.petazzoni@bootlin.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfXxF+NgW7CnPON
 2gHDeGGVAsAIdB5NQoUKyzQCWWibsEfeVqLKfoIhCPBDLu+TgXfYaiPOPjGSxHAyQ2On74Y2fdn
 sIbFPIWbj5mDYHaVZPOKGNkABcGDFTQwtwTPSU2XpooX9nlis5IibNVw8trP3CCnxJNHWaUzSpZ
 0dDfjWliWWKzZkSFDc1EiCh/0cOJ7LDwfekZ6/Mn2iY3QChjjG3wZIyk9mQaAFdDYgHu+vlJpFg
 LIH1A5kEa4ODEm7960ZimNlL5zX81k5lEPJ57B78Ro4kBB+/iaD6LaU8nzFIMLH6yxmnD8pIOWx
 XHPtrUvpw2ShQ23/UIGJEecK881l+LobuWpIg/zfw5vVjaz/s6rxkx1WjbKCutMO7Jq3RktW3/+
 ROtAmcJObqO7+AfgWr5MdniwD/ApBxl1deEStSa16XMXfE0VxCZrzUrGmhPCWoSQvgDJpYl4lT6
 v7Ado3keLrTCvBSo8mQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b164818 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=NEAV23lmAAAA:8 a=xNf9USuDAAAA:8 a=P-IC7800AAAA:8
 a=n2LCcfabAAAA:8 a=4WgjJCop_ykyHriIzAMA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=d3PnA9EDa4IxuAV0gXij:22 a=4Yw60klCxmr9x6OUr44h:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMiBTYWx0ZWRfX4s2bgBogOo4Q
 /qvsZwGAJQ9mf9/IursiTg35jpC3j/pf6Mci2GHON6wubh8UfoTASacz9k7RBe1XIUET6UTZ9l7
 dN0AwBCV67C3s4GTMDK5R41A7zbcUdo=
X-Proofpoint-ORIG-GUID: jiPjrbDwY1KY2gxvuAZBq85QZhC6zfbJ
X-Proofpoint-GUID: jiPjrbDwY1KY2gxvuAZBq85QZhC6zfbJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070012
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 05:46:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134162

On Tue, Dec 1, 2026 at 7:08=E2=80=AFPM Jo=C3=A3o Marcos Costa (Schneider El=
ectric)
<joaomarcos.costa@bootlin.com> wrote:
>
> The fix comes from the stable ('stable-1.30') branch [1], and
> CVE-2026-92705 is marked as Critical [2].

Should be CVE-2026-97205 here and in subject.

>
> Backport it to both 1.24.0 and 1.26.3 versions.
>
> [1] https://github.com/nginx/nginx/commit/587c47aed19ddec799eee953a388379=
36e585b39
> [2] https://security-tracker.debian.org/tracker/CVE-2026-97205
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../nginx/files/CVE-2026-97205.patch          | 156 ++++++++++++++++++
>  meta-webserver/recipes-httpd/nginx/nginx.inc  |   1 +
>  2 files changed, 157 insertions(+)
>  create mode 100644 meta-webserver/recipes-httpd/nginx/files/CVE-2026-972=
05.patch
>
> diff --git a/meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patc=
h b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch
> new file mode 100644
> index 0000000000..d29e67e074
> --- /dev/null
> +++ b/meta-webserver/recipes-httpd/nginx/files/CVE-2026-97205.patch
> @@ -0,0 +1,156 @@
> +From e0e871490fe4ec1df60659aab5f0d495da18cea7 Mon Sep 17 00:00:00 2001
> +From: Vadim Zhestikov <v.zhestikov@f5.com>
> +Date: Mon, 17 Aug 2026 09:19:46 -0700
> +Subject: [PATCH] Limited the number of pending operations per request
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +Each pending asynchronous operation holds a reference in
> +r->main->blocked, an 8-bit field, and the increments were not checked.
> +With 256 operations pending on a single request the counter wrapped to
> +zero, after which the request could be freed while those operations
> +still referenced its pool.  This is the same overflow that 4ec67cf86
> +addressed for r->main->count, and left unaddressed for r->main->blocked.
> +
> +Operations beyond the limit are now performed synchronously where a
> +synchronous path exists, and refused otherwise, so that the counter
> +cannot overflow.
> +
> +Reported by cyberlancer.
> +
> +CVE: CVE-2026-97205
> +Upstream-Status: Backport [https://github.com/nginx/nginx/commit/587c47a=
ed19ddec799eee953a38837936e585b39]
> +
> +Signed-off-by: Jo=C3=A3o Marcos Costa <joaomarcos.costa@bootlin.com>
> +---
> + src/http/ngx_http_copy_filter_module.c | 36 ++++++++++++++++++++++++++
> + src/http/ngx_http_file_cache.c         | 12 +++++++--
> + src/http/ngx_http_request.h            |  1 +
> + src/http/ngx_http_upstream.c           |  6 +++++
> + 4 files changed, 53 insertions(+), 2 deletions(-)
> +
> +diff --git a/src/http/ngx_http_copy_filter_module.c b/src/http/ngx_http_=
copy_filter_module.c
> +index bd3028bc7..9ad953717 100644
> +--- a/src/http/ngx_http_copy_filter_module.c
> ++++ b/src/http/ngx_http_copy_filter_module.c
> +@@ -87,6 +87,13 @@ ngx_http_copy_filter(ngx_http_request_t *r, ngx_chain=
_t *in)
> +     ngx_output_chain_ctx_t       *ctx;
> +     ngx_http_core_loc_conf_t     *clcf;
> +     ngx_http_copy_filter_conf_t  *conf;
> ++#if (NGX_HAVE_FILE_AIO)
> ++    ngx_output_chain_aio_pt       aio_handler;
> ++#endif
> ++#if (NGX_THREADS)
> ++    ngx_int_t                   (*thread_handler)(ngx_thread_task_t *ta=
sk,
> ++                                                  ngx_file_t *file);
> ++#endif
> +
> +     c =3D r->connection;
> +
> +@@ -140,10 +147,39 @@ ngx_http_copy_filter(ngx_http_request_t *r, ngx_ch=
ain_t *in)
> +
> + #if (NGX_HAVE_FILE_AIO || NGX_THREADS)
> +     ctx->aio =3D r->aio;
> ++
> ++#if (NGX_HAVE_FILE_AIO)
> ++    aio_handler =3D ctx->aio_handler;
> ++#endif
> ++#if (NGX_THREADS)
> ++    thread_handler =3D ctx->thread_handler;
> ++#endif
> ++
> ++    /*
> ++     * each pending operation holds a reference in r->main->blocked;
> ++     * with the counter close to its limit the file is read
> ++     * synchronously instead, so that it cannot overflow
> ++     */
> ++
> ++    if (r->main->blocked >=3D NGX_HTTP_MAX_BLOCKED) {
> ++#if (NGX_HAVE_FILE_AIO)
> ++        ctx->aio_handler =3D NULL;
> ++#endif
> ++#if (NGX_THREADS)
> ++        ctx->thread_handler =3D NULL;
> ++#endif
> ++    }
> + #endif
> +
> +     rc =3D ngx_output_chain(ctx, in);
> +
> ++#if (NGX_HAVE_FILE_AIO)
> ++    ctx->aio_handler =3D aio_handler;
> ++#endif
> ++#if (NGX_THREADS)
> ++    ctx->thread_handler =3D thread_handler;
> ++#endif
> ++
> +     if (ctx->in =3D=3D NULL) {
> +         r->buffered &=3D ~NGX_HTTP_COPY_BUFFERED;
> +
> +diff --git a/src/http/ngx_http_file_cache.c b/src/http/ngx_http_file_cac=
he.c
> +index aa5fd1917..cc3900320 100644
> +--- a/src/http/ngx_http_file_cache.c
> ++++ b/src/http/ngx_http_file_cache.c
> +@@ -440,6 +440,10 @@ ngx_http_file_cache_lock(ngx_http_request_t *r, ngx=
_http_cache_t *c)
> +         return NGX_HTTP_CACHE_SCARCE;
> +     }
> +
> ++    if (r->main->blocked >=3D NGX_HTTP_MAX_BLOCKED) {
> ++        return NGX_HTTP_CACHE_SCARCE;
> ++    }
> ++
> +     c->waiting =3D 1;
> +
> +     if (c->wait_time =3D=3D 0) {
> +@@ -677,7 +681,9 @@ ngx_http_file_cache_aio_read(ngx_http_request_t *r, =
ngx_http_cache_t *c)
> +
> + #if (NGX_HAVE_FILE_AIO)
> +
> +-    if (clcf->aio =3D=3D NGX_HTTP_AIO_ON && ngx_file_aio) {
> ++    if (clcf->aio =3D=3D NGX_HTTP_AIO_ON && ngx_file_aio
> ++        && r->main->blocked < NGX_HTTP_MAX_BLOCKED)
> ++    {
> +         n =3D ngx_file_aio_read(&c->file, c->buf->pos, c->body_start, 0=
, r->pool);
> +
> +         if (n !=3D NGX_AGAIN) {
> +@@ -700,7 +706,9 @@ ngx_http_file_cache_aio_read(ngx_http_request_t *r, =
ngx_http_cache_t *c)
> +
> + #if (NGX_THREADS)
> +
> +-    if (clcf->aio =3D=3D NGX_HTTP_AIO_THREADS) {
> ++    if (clcf->aio =3D=3D NGX_HTTP_AIO_THREADS
> ++        && r->main->blocked < NGX_HTTP_MAX_BLOCKED)
> ++    {
> +         c->file.thread_task =3D c->thread_task;
> +         c->file.thread_handler =3D ngx_http_cache_thread_handler;
> +         c->file.thread_ctx =3D r;
> +diff --git a/src/http/ngx_http_request.h b/src/http/ngx_http_request.h
> +index 8c9eed249..019166cf3 100644
> +--- a/src/http/ngx_http_request.h
> ++++ b/src/http/ngx_http_request.h
> +@@ -11,6 +11,7 @@
> +
> + #define NGX_HTTP_MAX_URI_CHANGES           10
> + #define NGX_HTTP_MAX_SUBREQUESTS           50
> ++#define NGX_HTTP_MAX_BLOCKED               250
> +
> + /* must be 2^n */
> + #define NGX_HTTP_LC_HEADER_LEN             32
> +diff --git a/src/http/ngx_http_upstream.c b/src/http/ngx_http_upstream.c
> +index 6c310d8ce..9b9906830 100644
> +--- a/src/http/ngx_http_upstream.c
> ++++ b/src/http/ngx_http_upstream.c
> +@@ -3930,6 +3930,12 @@ ngx_http_upstream_thread_handler(ngx_thread_task_=
t *task, ngx_file_t *file)
> +     task->event.data =3D r;
> +     task->event.handler =3D ngx_http_upstream_thread_event_handler;
> +
> ++    if (r->main->blocked >=3D NGX_HTTP_MAX_BLOCKED) {
> ++        ngx_log_error(NGX_LOG_ERR, r->connection->log, 0,
> ++                      "too many operations pending");
> ++        return NGX_ERROR;
> ++    }
> ++
> +     if (ngx_thread_task_post(tp, task) !=3D NGX_OK) {
> +         return NGX_ERROR;
> +     }
> diff --git a/meta-webserver/recipes-httpd/nginx/nginx.inc b/meta-webserve=
r/recipes-httpd/nginx/nginx.inc
> index 401a207103..5c2ae64e2f 100644
> --- a/meta-webserver/recipes-httpd/nginx/nginx.inc
> +++ b/meta-webserver/recipes-httpd/nginx/nginx.inc
> @@ -26,6 +26,7 @@ SRC_URI =3D " \
>      file://CVE-2025-53859.patch \
>      file://CVE-2026-1642.patch \
>      file://CVE-2026-27784.patch \
> +    file://CVE-2026-97205.patch \
>  "
>
>  inherit siteinfo update-rc.d useradd systemd
> --
> 2.55.0
>
