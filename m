Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43402.1797825067347400219
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 20 Dec 2026 19:51:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nfIVKxH2;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=KqcbS1Am;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0utSU1833330
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 03:51:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVavXjluD9Uxq7H+eRZyhtbZg16b0lXEFKA9Bs1BrxE=; b=nfIVKxH2Zfkv3VL1
	Xml30qosg9BduVqBUJuv3GiD0AZvGkqDuthovOsv3bhHJ1SbQ2ZXeooRGgQAJb3N
	O/JuOG5ClBN4yjw4JYguHlTF256vgBye++5f5pN3xSnZasE3bVzCOTE5BZnfzp0A
	vzm3CnYbsP3uvCeWryCV6kXG4GSm+Z+hxTmUjVEbIBzIyy7Adey7OtxWXVqRsZaS
	Ps4zZcpAoGZJg/3V/N89YlMN6J3MqccD525+ZKO6B6YNGt8j45QyAUtFdut7EXyX
	SUT0Szh+aSVosVhmjBxWC/cxYlb2jQh7H28VnW8Zv1xihChittz4JO551UT1GvYz
	fDoXaQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmevx6p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 03:51:06 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7ed723a6eso50002367b3.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 20 Dec 2026 19:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825065; cv=none;
        d=google.com; s=arc-20260327;
        b=cHHhx9+7m7rZdUaXYAIZPZECTbUqXshSkAo2Iso8swADbXoqHXJBUsuoq98U0z7esu
         9jUJREW2NJilDIcF5r01JILnvvoSfe1eiU18a1bppqSgRY4oGEuRWZV1JVnF8LifRWf4
         ErhHOQsjvDElcSFPE6ii3GlX1zc9LZN39yM8HAatSUJE51oXmnFp7hQxxWLlUW6k9owI
         TySer7dI129+8UnFklLkPAodq/2EUADBin/FRX9UxSvlRWgyTdYLGiiYKHbARvsL21N7
         KIXesfCCfofSB61anTyufpCidYT4lvxEh/PuZSVtekUH5Q9UkNKhlj2QNh31BoOrsJzp
         XRcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TVavXjluD9Uxq7H+eRZyhtbZg16b0lXEFKA9Bs1BrxE=;
        fh=qwwDonjnKFlPVUFhx8uEFVcoh9RplhJOoVSXSZcX40U=;
        b=AZffqwBZiFuMRKp48nun/tf7aq8gM2VwmoPI8cOA/gx8lEv79JgMLO7qCEYguTFm9P
         DFOR7BZag6OfbCN0i+WLTZT/JhHnEvaBQ9PWXOASzV97PpaNwcJTwTlpvW9b/McmYV4p
         V7soEIcDlGTFV5rdrRNTNCN7BW413Cqf7iiPh77xM6uDkNddE6Q7kByp4/DlefEp8i+N
         EZljQoj1rjvpUnvyXq1mrk4dsoG10DMvSXnD/tclLep3kVC3goDJSVcR0Q/UlAgs/E1E
         LK27T7JwVaSLUhe0BoDDCldXRXeoT+ypHQOmJjo0LiJ9v2r+rTFqL7S08FgO5t9UZ7Vx
         jJkw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825065; x=1798429865; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVavXjluD9Uxq7H+eRZyhtbZg16b0lXEFKA9Bs1BrxE=;
        b=KqcbS1AmB2KCPZTDLoS6o5lPXaz5Q+7fi2LQ4wRxL1RPppvcbrwT84VDIlNhzItm1B
         0zMo7+llwE/5jKLb37F2HVvJKv2fCNxdSWZQg87XMmOhzfGQQITA7ro/hHgU4brLBmmO
         0lII/Ry19qpfxhhERgueiDLpKMZRIMfH7arlFrDFau7EnoXE/HksvZ2Fq0xm+akplBDI
         kSiMp/rZR3YpXqKbMx8onZaFp5Jdq9sR9Di81+O4rFG0ENvQ6KTMR2C5Y/n7LOqMp0E8
         lnXc1fktQzzEMd4oD6jZsG8mFmC3ZfLxcPg/8b0yX6eC6PmzWnB8sppIONWyByRKGvLg
         1jVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825065; x=1798429865;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVavXjluD9Uxq7H+eRZyhtbZg16b0lXEFKA9Bs1BrxE=;
        b=yvsuvjUK/mkX3AmxzQYxMlGzZEN10sXKedvkrVZ2ceyuF6qx4ARWiqV5A31cFYEQbP
         bDwjM+J/eWO1EM2g3byBa9LRp6hHSVIllDcpX0n/ASirqSTNkdIsdJQtc7qBIEuZk5g0
         l+uxvDDTPU0XXOUkihuoLEO1xTnV3iQ7TY7MZILquR+M018PNxLo2PvvOKYpLZ8QmC1l
         Uan8QGPg3LNjXABVOnl5b28JQrYiMjgIABYRW4UXw2tcgdtMYhdm2nV+Ou6b++CDSWCW
         amf4ZOAOiRyFcM8H6sY7DQr7hoqkO4P3Awjg4Eiu29IW3tCJlhBXyZPrCNmQSPuMc6qo
         tyug==
X-Gm-Message-State: AB4q+uH2mARXYSESEVVeWVnfSLNZ44fER0r9XebOQDFIZqTKSzyatgeJ
	cxC50pKfQ6Id9eabWGuPRpRGVUOu2Kdfi2yMO0xcKD5gUzvNIsUxGHB5NYYt4BQcI98ZXtQXE9i
	nNyCKwd34I3mF1iaCdQ/GNgkubzo8SyZZE2cc9AR3JzpGZqJ4ylS07cBK26Gne91FEnwqj9ThaM
	1joZaMyti1zTU7HveP3ChH5ZD8DiVehKFtSKPU4rm53d1ykPYxzycRIN9k2vY=
X-Gm-Gg: AZFdTZe6wONw1sm2U2Vj+rWl8QUL9yYqnUTmvm01eKI/BA9lZlUibUwJK4Qg0wzqXcZ
	WlA2ut4C5SQ8/b3EOflNFNDsnr+XN51NXkswkRRTjEAp6vR4zqQy0OE4HOI9PulEarBG19ILYSG
	sewM6p8ExD3DFinPnrNksQ/z5Ua6/21TAWtLTBK+Vh/BiR6MtD0wqrO3hFeP3PaFrQP6Y=
X-Received: by 2002:a05:690c:58e:b0:8b3:527b:d18f with SMTP id 00721157ae682-8b8e3341643mr19706787b3.11.1797825065066;
        Sun, 20 Dec 2026 19:51:05 -0800 (PST)
X-Received: by 2002:a05:690c:58e:b0:8b3:527b:d18f with SMTP id
 00721157ae682-8b8e3341643mr19706697b3.11.1797825064289; Sun, 20 Dec 2026
 19:51:04 -0800 (PST)
MIME-Version: 1.0
References: <20261218120557.1882232-1-harsh.rai@oss.qualcomm.com>
In-Reply-To: <20261218120557.1882232-1-harsh.rai@oss.qualcomm.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:50:50 +0800
X-Gm-Features: Aa3M54qVpZIBXZEgPr1Uptmkj9hlupNjXG3eZ-TE4W4vCw3PRBJeKxv85nQm-6M
Message-ID: <CA+s=J=yjJ3AXN=CL8d52pkwhaCv59e7dierOH0QR6+MhT2beVQ@mail.gmail.com>
Subject: Re: [oe] [meta-multimedia][wrynose][pipewire][PATCH] pipewire: align
 wrynose with master
To: harsh.rai@oss.qualcomm.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: nw6zYL0Bc8JBZhJbeISrt0AV1dm3Iub4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX4nbAb6l5/tKu
 wBH2tn/lNymlrYM8omuWbIx9feJRn56xMM6K/+UIGg/u3+zzPZpy44fUPAWX768UG6nUOo35YvD
 pTK/gHShbtgGTfOadzqtz7tnrFxcVExHYfR1iScssRd6BwMZ2Op5pRYuFH8DNdmyK6udjDdM+OB
 m9hHUcdkmWXqbpohDDf3hZDUncfVYT4odUcWh33yiK0T94kKTjEkWaRDPX03YtbC6+3eb1/ne2b
 wO9bcbn68pl0CHGvBT5YMuFg3PiHyzIha1lQn3EiSG1HfwzBiQjVAtBZODpAeNn4CkfIVJMuq1F
 zeu9Z1HrRUfM8sRTLQctRcCZz897e18l4PLMle3W1UXC0kK3C6IGXoBnKID/KExLPiA+yvA/EfE
 2xErzJdufkuNCpxI/QdalLyKJDtonKsf/bl0GX7QVj42SK02XVrqbws+FRTOsaZfjtYb6zPEkz1
 F5nBLbsaNunx2L81pBg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28a22a cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8 a=Q4-j1AaZAAAA:8 a=EUspDBNiAAAA:8
 a=DY1cDc-hHA7yKssQtJkA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=Vxmtnl_E_bksehYqCbjh:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: nw6zYL0Bc8JBZhJbeISrt0AV1dm3Iub4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfXxVJMFlMdfnET
 CNLwThXGvJPRKCvSQTI+WlRXWyxatMrTJRspJvr4y58rpL96WYZXCWCMG2p46iZ8gaokCUVpiBo
 kluoz1qKHyZNZhoEdA3Kd0/tcUnNg6g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 03:51:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134731

On Fri, Dec 18, 2026 at 9:07=E2=80=AFPM Harsh Rai via openembedded-devel
<harsh.rai=3Doss.qualcomm.com@lists.openembedded.org> wrote:
>
> Add pipewire compress offload patch present in master branch to
> wrynose branch to maintain consistency.

Please explain why it's suitable for wrynose branch instead. Not every
change that is in master needs to be in wrynose.

This looks like a new feature so is not suitable.

>
> Signed-off-by: Harsh Rai <harsh.rai@oss.qualcomm.com>
> ---
>  .../0001-pipewire-compress-offload.patch      | 1343 +++++++++++++++++
>  .../pipewire/pipewire_1.6.8.bb                |    1 +
>  2 files changed, 1344 insertions(+)
>  create mode 100644 meta-multimedia/recipes-multimedia/pipewire/pipewire/=
0001-pipewire-compress-offload.patch
>
> diff --git a/meta-multimedia/recipes-multimedia/pipewire/pipewire/0001-pi=
pewire-compress-offload.patch b/meta-multimedia/recipes-multimedia/pipewire=
/pipewire/0001-pipewire-compress-offload.patch
> new file mode 100644
> index 0000000000..8a884d64cd
> --- /dev/null
> +++ b/meta-multimedia/recipes-multimedia/pipewire/pipewire/0001-pipewire-=
compress-offload.patch
> @@ -0,0 +1,1343 @@
> +From 345e4b033c2ff69ab7aa02a123f6041b878f7fb9 Mon Sep 17 00:00:00 2001
> +From: Harsh Rai <harsh.rai@oss.qualcomm.com>
> +Date: Tue, 16 Jun 2026 19:21:37 +0530
> +Subject: [PATCH] pulse: enable MP3 compressed offload via Pulse
> +
> +Add PipeWire Pulse virtual sink and forwarder for offload.
> +Route compressed Pulse streams to PAL compressed sink.
> +
> +Upstream-Status: Submitted [https://gitlab.freedesktop.org/pipewire/pipe=
wire/-/merge_requests/2878]
> +
> +Signed-off-by: Harsh Rai <harsh.rai@oss.qualcomm.com>
> +---
> + src/modules/meson.build                       |   2 +
> + .../module-compress-offload-forwarder.c       | 649 ++++++++++++++++++
> + .../modules/module-compress-offload-sink.c    | 293 ++++++++
> + .../module-protocol-pulse/pulse-server.c      | 254 ++++++-
> + 4 files changed, 1187 insertions(+), 11 deletions(-)
> + create mode 100644 src/modules/module-protocol-pulse/modules/module-com=
press-offload-forwarder.c
> + create mode 100644 src/modules/module-protocol-pulse/modules/module-com=
press-offload-sink.c
> +
> +diff --git a/src/modules/meson.build b/src/modules/meson.build
> +index 59f46ae..900871d 100644
> +--- a/src/modules/meson.build
> ++++ b/src/modules/meson.build
> +@@ -324,6 +324,8 @@ pipewire_module_protocol_pulse_sources =3D [
> +   'module-protocol-pulse/modules/module-alsa-source.c',
> +   'module-protocol-pulse/modules/module-always-sink.c',
> +   'module-protocol-pulse/modules/module-combine-sink.c',
> ++  'module-protocol-pulse/modules/module-compress-offload-sink.c',
> ++  'module-protocol-pulse/modules/module-compress-offload-forwarder.c',
> +   'module-protocol-pulse/modules/module-device-manager.c',
> +   'module-protocol-pulse/modules/module-device-restore.c',
> +   'module-protocol-pulse/modules/module-echo-cancel.c',
> +diff --git a/src/modules/module-protocol-pulse/modules/module-compress-o=
ffload-forwarder.c b/src/modules/module-protocol-pulse/modules/module-compr=
ess-offload-forwarder.c
> +new file mode 100644
> +index 0000000..33054e4
> +--- /dev/null
> ++++ b/src/modules/module-protocol-pulse/modules/module-compress-offload-=
forwarder.c
> +@@ -0,0 +1,649 @@
> ++/* PipeWire */
> ++/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. *=
/
> ++/* SPDX-License-Identifier: BSD-3-Clause-Clear */
> ++
> ++#include <errno.h>
> ++#include <limits.h>
> ++#include <stdint.h>
> ++#include <stdlib.h>
> ++#include <string.h>
> ++
> ++#include <spa/param/audio/compressed.h>
> ++#include <spa/param/audio/format-utils.h>
> ++#include <spa/param/audio/raw.h>
> ++#include <spa/utils/result.h>
> ++#include <spa/utils/string.h>
> ++#include <pipewire/pipewire.h>
> ++
> ++#include "../module.h"
> ++
> ++#define NAME "compress-offload-forwarder"
> ++
> ++#define DEFAULT_CODEC "mp3"
> ++#define DEFAULT_RATE 48000u
> ++#define DEFAULT_CHANNELS 2u
> ++#define DEFAULT_BITRATE 128000u
> ++#define DEFAULT_BLOCK_SIZE (16u * 1024u)
> ++
> ++static const char *const forwarder_options =3D
> ++      "source_sink=3D<Pulse-visible compress sink node.name> "
> ++      "target_sink=3D<PAL compress sink node.name> "
> ++      "codec=3D<codec name, default mp3> "
> ++      "rate=3D<sample rate, default 48000> "
> ++      "channels=3D<number of channels, default 2> "
> ++      "bitrate=3D<bit rate, default 128000> "
> ++      "block_size=3D<buffer size in bytes, default 16384>";
> ++
> ++PW_LOG_TOPIC_STATIC(mod_topic, "mod." NAME);
> ++#define PW_LOG_TOPIC_DEFAULT mod_topic
> ++
> ++struct forwarder_data {
> ++      struct pw_core *core;
> ++      struct pw_loop *loop;
> ++      struct spa_source *activate_event;
> ++      struct spa_hook core_listener;
> ++      struct pw_registry *registry;
> ++      struct spa_hook registry_listener;
> ++
> ++      struct pw_stream *capture;
> ++      struct spa_hook capture_listener;
> ++      struct pw_stream *playback;
> ++      struct spa_hook playback_listener;
> ++
> ++      char source_name[256];
> ++      char monitor_name[280];
> ++      char target_name[256];
> ++      char codec[32];
> ++      uint32_t rate;
> ++      uint32_t channels;
> ++      uint32_t bitrate;
> ++      uint32_t block_size;
> ++      uint32_t target_id;
> ++      uint8_t *pending_data;
> ++      uint32_t pending_size;
> ++      uint32_t pending_offset;
> ++      uint8_t capture_streaming:1;
> ++      uint8_t logged_first_buffer:1;
> ++      uint8_t logged_first_output_buffer:1;
> ++      uint8_t logged_silence_buffer:1;
> ++      uint8_t activate_pending:1;
> ++      uint8_t playback_active:1;
> ++      uint8_t playback_failed:1;
> ++};
> ++
> ++static int create_playback_stream(struct forwarder_data *d);
> ++static void set_playback_active(struct forwarder_data *d, bool active);
> ++static void maybe_create_playback_stream(struct forwarder_data *d, cons=
t char *reason);
> ++
> ++static void request_playback_activation(struct forwarder_data *d)
> ++{
> ++      if (d->activate_event =3D=3D NULL || d->activate_pending)
> ++              return;
> ++      d->activate_pending =3D true;
> ++      pw_loop_signal_event(d->loop, d->activate_event);
> ++}
> ++
> ++static void playback_activate_event(void *data, uint64_t count)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++
> ++      d->activate_pending =3D false;
> ++      maybe_create_playback_stream(d, "first-audio-buffer");
> ++}
> ++
> ++static bool buffer_is_zeroed(const void *data, uint32_t size)
> ++{
> ++      const uint8_t *bytes =3D data;
> ++      uint32_t index;
> ++
> ++      for (index =3D 0; index < size; index++) {
> ++              if (bytes[index] !=3D 0)
> ++                      return false;
> ++      }
> ++      return true;
> ++}
> ++
> ++static void clear_pending_data(struct forwarder_data *d)
> ++{
> ++      free(d->pending_data);
> ++      d->pending_data =3D NULL;
> ++      d->pending_size =3D 0;
> ++      d->pending_offset =3D 0;
> ++}
> ++
> ++static void compact_pending_data(struct forwarder_data *d)
> ++{
> ++      uint32_t remaining;
> ++
> ++      if (d->pending_offset =3D=3D 0)
> ++              return;
> ++      if (d->pending_offset >=3D d->pending_size) {
> ++              clear_pending_data(d);
> ++              return;
> ++      }
> ++      remaining =3D d->pending_size - d->pending_offset;
> ++      memmove(d->pending_data, d->pending_data + d->pending_offset, rem=
aining);
> ++      d->pending_size =3D remaining;
> ++      d->pending_offset =3D 0;
> ++}
> ++
> ++static int append_pending_data(struct forwarder_data *d, const void *da=
ta, uint32_t size)
> ++{
> ++      uint8_t *pending_data;
> ++
> ++      if (size =3D=3D 0)
> ++              return 0;
> ++      compact_pending_data(d);
> ++      if (d->pending_size > UINT32_MAX - size)
> ++              return -EOVERFLOW;
> ++      pending_data =3D realloc(d->pending_data, d->pending_size + size)=
;
> ++      if (pending_data =3D=3D NULL)
> ++              return -errno;
> ++      d->pending_data =3D pending_data;
> ++      memcpy(d->pending_data + d->pending_size, data, size);
> ++      d->pending_size +=3D size;
> ++      return 0;
> ++}
> ++
> ++static void maybe_create_playback_stream(struct forwarder_data *d, cons=
t char *reason)
> ++{
> ++      int res;
> ++
> ++      if (!d->capture_streaming)
> ++              return;
> ++      if (d->playback !=3D NULL) {
> ++              set_playback_active(d, true);
> ++              return;
> ++      }
> ++      if (d->target_id =3D=3D PW_ID_ANY) {
> ++              pw_log_debug("compress-forwarder target:%s not resolved y=
et, defer output create (%s)",
> ++                              d->target_name, reason);
> ++              return;
> ++      }
> ++      res =3D create_playback_stream(d);
> ++      if (res < 0)
> ++              pw_log_error("compress-forwarder target:%s create failed =
(%s): %s",
> ++                              d->target_name, reason, spa_strerror(res)=
);
> ++      else
> ++              set_playback_active(d, true);
> ++}
> ++
> ++static void destroy_playback_stream(struct forwarder_data *d)
> ++{
> ++      clear_pending_data(d);
> ++      if (d->playback =3D=3D NULL)
> ++              return;
> ++      spa_hook_remove(&d->playback_listener);
> ++      pw_stream_destroy(d->playback);
> ++      d->playback =3D NULL;
> ++      d->playback_active =3D false;
> ++      d->playback_failed =3D false;
> ++}
> ++
> ++static const struct spa_pod *build_raw_format(struct forwarder_data *d,
> ++              struct spa_pod_builder *builder, uint32_t id)
> ++{
> ++      struct spa_audio_info_raw info;
> ++
> ++      spa_zero(info);
> ++      info.format =3D SPA_AUDIO_FORMAT_S16_LE;
> ++      info.rate =3D d->rate;
> ++      info.channels =3D d->channels;
> ++      if (info.channels =3D=3D 1) {
> ++              info.position[0] =3D SPA_AUDIO_CHANNEL_MONO;
> ++      } else {
> ++              info.channels =3D 2;
> ++              info.position[0] =3D SPA_AUDIO_CHANNEL_FL;
> ++              info.position[1] =3D SPA_AUDIO_CHANNEL_FR;
> ++      }
> ++      return spa_format_audio_raw_build(builder, id, &info);
> ++}
> ++
> ++static const struct spa_pod *build_encoded_format(struct forwarder_data=
 *d,
> ++              struct spa_pod_builder *builder, uint32_t id)
> ++{
> ++      struct spa_audio_info info;
> ++
> ++      spa_zero(info);
> ++      info.media_type =3D SPA_MEDIA_TYPE_audio;
> ++      info.media_subtype =3D SPA_MEDIA_SUBTYPE_mp3;
> ++      info.info.mp3.rate =3D d->rate;
> ++      info.info.mp3.channels =3D d->channels;
> ++      info.info.mp3.channel_mode =3D d->channels =3D=3D 1 ?
> ++              SPA_AUDIO_MP3_CHANNEL_MODE_MONO : SPA_AUDIO_MP3_CHANNEL_M=
ODE_STEREO;
> ++
> ++      return spa_format_audio_build(builder, id, &info);
> ++}
> ++
> ++static void playback_state_changed(void *data, enum pw_stream_state old=
,
> ++              enum pw_stream_state state, const char *error)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++
> ++      pw_log_debug("compress-forwarder target:%s state %d -> %d%s%s",
> ++                      d->target_name, old, state, error ? ": " : "", er=
ror ? error : "");
> ++      if (state =3D=3D PW_STREAM_STATE_ERROR)
> ++              d->playback_failed =3D true;
> ++}
> ++
> ++static void set_playback_active(struct forwarder_data *d, bool active)
> ++{
> ++      if (d->playback =3D=3D NULL || d->playback_active =3D=3D active)
> ++              return;
> ++      pw_log_debug("compress-forwarder target:%s active=3D%d", d->targe=
t_name, active);
> ++      pw_stream_set_active(d->playback, active);
> ++      d->playback_active =3D active;
> ++}
> ++
> ++static void capture_state_changed(void *data, enum pw_stream_state old,
> ++              enum pw_stream_state state, const char *error)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++
> ++      pw_log_debug("compress-forwarder source:%s state %d -> %d%s%s",
> ++                      d->monitor_name, old, state, error ? ": " : "", e=
rror ? error : "");
> ++      if (d->playback_failed)
> ++              destroy_playback_stream(d);
> ++      d->capture_streaming =3D state =3D=3D PW_STREAM_STATE_STREAMING;
> ++      if (state =3D=3D PW_STREAM_STATE_PAUSED || state =3D=3D PW_STREAM=
_STATE_ERROR)
> ++              set_playback_active(d, false);
> ++}
> ++
> ++static void capture_process(void *data)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++      struct pw_buffer *in_buf, *out_buf;
> ++      struct spa_data *in_data, *out_data;
> ++      uint32_t in_offset, in_size, out_size, copy_size;
> ++      const void *input_data;
> ++      const void *copy_data;
> ++      uint32_t copy_available;
> ++      int res;
> ++
> ++      in_buf =3D pw_stream_dequeue_buffer(d->capture);
> ++      if (in_buf =3D=3D NULL)
> ++              return;
> ++
> ++      in_data =3D &in_buf->buffer->datas[0];
> ++      if (in_data->data =3D=3D NULL || in_data->chunk =3D=3D NULL) {
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++      in_offset =3D SPA_MIN(in_data->chunk->offset, in_data->maxsize);
> ++      in_size =3D SPA_MIN(in_data->chunk->size, in_data->maxsize - in_o=
ffset);
> ++      input_data =3D SPA_PTROFF(in_data->data, in_offset, void);
> ++      if (in_size =3D=3D 0) {
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++      if (buffer_is_zeroed(input_data, in_size)) {
> ++              if (!d->logged_silence_buffer) {
> ++                      pw_log_debug("compress-forwarder source:%s ignori=
ng zeroed startup buffer size=3D%u flags=3D0x%x",
> ++                                      d->monitor_name, in_size, in_data=
->chunk->flags);
> ++                      d->logged_silence_buffer =3D true;
> ++              }
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++      if (!d->logged_first_buffer) {
> ++              const uint8_t *bytes =3D SPA_PTROFF(in_data->data, in_off=
set, const uint8_t);
> ++              pw_log_debug("compress-forwarder source:%s first non-sile=
nce buffer size=3D%u offset=3D%u flags=3D0x%x",
> ++                              d->monitor_name, in_size, in_offset, in_d=
ata->chunk->flags);
> ++              pw_log_debug("compress-forwarder source:%s first non-sile=
nce bytes=3D%02x %02x %02x %02x %02x %02x %02x %02x",
> ++                              d->monitor_name,
> ++                              in_size > 0 ? bytes[0] : 0,
> ++                              in_size > 1 ? bytes[1] : 0,
> ++                              in_size > 2 ? bytes[2] : 0,
> ++                              in_size > 3 ? bytes[3] : 0,
> ++                              in_size > 4 ? bytes[4] : 0,
> ++                              in_size > 5 ? bytes[5] : 0,
> ++                              in_size > 6 ? bytes[6] : 0,
> ++                              in_size > 7 ? bytes[7] : 0);
> ++              d->logged_first_buffer =3D true;
> ++      }
> ++
> ++      if (d->playback_failed)
> ++              destroy_playback_stream(d);
> ++
> ++      res =3D append_pending_data(d, input_data, in_size);
> ++      if (res < 0) {
> ++              pw_log_error("compress-forwarder source:%s failed to pres=
erve input before target write: %s",
> ++                              d->monitor_name, spa_strerror(res));
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++
> ++      if (d->playback =3D=3D NULL) {
> ++              request_playback_activation(d);
> ++              if (d->playback =3D=3D NULL) {
> ++                      pw_log_debug("compress-forwarder source:%s preser=
ved %u bytes pending target create total=3D%u",
> ++                                      d->monitor_name, in_size, d->pend=
ing_size - d->pending_offset);
> ++                      pw_stream_queue_buffer(d->capture, in_buf);
> ++                      return;
> ++              }
> ++      }
> ++      if (!d->playback_active)
> ++              set_playback_active(d, true);
> ++      if (d->playback_failed || !d->playback_active) {
> ++              pw_log_debug("compress-forwarder source:%s preserved %u b=
ytes pending inactive target total=3D%u",
> ++                              d->monitor_name, in_size, d->pending_size=
 - d->pending_offset);
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++
> ++      out_buf =3D pw_stream_dequeue_buffer(d->playback);
> ++      if (out_buf =3D=3D NULL) {
> ++              pw_log_debug("compress-forwarder source:%s preserved %u b=
ytes pending output buffer total=3D%u",
> ++                              d->monitor_name, in_size, d->pending_size=
 - d->pending_offset);
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++
> ++      out_data =3D &out_buf->buffer->datas[0];
> ++      if (out_data->data =3D=3D NULL || out_data->chunk =3D=3D NULL) {
> ++              pw_stream_queue_buffer(d->playback, out_buf);
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++
> ++      out_size =3D out_data->maxsize;
> ++      if (out_size =3D=3D 0) {
> ++              pw_stream_queue_buffer(d->playback, out_buf);
> ++              pw_stream_queue_buffer(d->capture, in_buf);
> ++              return;
> ++      }
> ++      copy_data =3D d->pending_data + d->pending_offset;
> ++      copy_available =3D d->pending_size - d->pending_offset;
> ++      copy_size =3D SPA_MIN(copy_available, out_size);
> ++      memcpy(out_data->data, copy_data, copy_size);
> ++      d->pending_offset +=3D copy_size;
> ++      if (d->pending_offset >=3D d->pending_size)
> ++              clear_pending_data(d);
> ++
> ++      out_data->chunk->offset =3D 0;
> ++      out_data->chunk->size =3D copy_size;
> ++      out_data->chunk->stride =3D 1;
> ++      out_buf->size =3D copy_size;
> ++
> ++      if (!d->logged_first_output_buffer) {
> ++              const uint8_t *out_bytes =3D out_data->data;
> ++              pw_log_debug("compress-forwarder target:%s queue buffer c=
opy_size=3D%u out_max=3D%u chunk=3D%u/%u/%d bytes=3D%02x %02x %02x %02x %02=
x %02x %02x %02x",
> ++                              d->target_name, copy_size, out_data->maxs=
ize,
> ++                              out_data->chunk->offset, out_data->chunk-=
>size,
> ++                              out_data->chunk->stride,
> ++                              copy_size > 0 ? out_bytes[0] : 0,
> ++                              copy_size > 1 ? out_bytes[1] : 0,
> ++                              copy_size > 2 ? out_bytes[2] : 0,
> ++                              copy_size > 3 ? out_bytes[3] : 0,
> ++                              copy_size > 4 ? out_bytes[4] : 0,
> ++                              copy_size > 5 ? out_bytes[5] : 0,
> ++                              copy_size > 6 ? out_bytes[6] : 0,
> ++                              copy_size > 7 ? out_bytes[7] : 0);
> ++              d->logged_first_output_buffer =3D true;
> ++      }
> ++
> ++      pw_stream_queue_buffer(d->playback, out_buf);
> ++      pw_stream_queue_buffer(d->capture, in_buf);
> ++}
> ++
> ++static const struct pw_stream_events capture_events =3D {
> ++      PW_VERSION_STREAM_EVENTS,
> ++      .state_changed =3D capture_state_changed,
> ++      .process =3D capture_process,
> ++};
> ++
> ++static const struct pw_stream_events playback_events =3D {
> ++      PW_VERSION_STREAM_EVENTS,
> ++      .state_changed =3D playback_state_changed,
> ++};
> ++
> ++static void registry_global(void *data, uint32_t id, uint32_t permissio=
ns,
> ++              const char *type, uint32_t version, const struct spa_dict=
 *props)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++      const char *name;
> ++
> ++      if (!spa_streq(type, PW_TYPE_INTERFACE_Node) || props =3D=3D NULL=
)
> ++              return;
> ++      name =3D spa_dict_lookup(props, PW_KEY_NODE_NAME);
> ++      if (!spa_streq(name, d->target_name))
> ++              return;
> ++      d->target_id =3D id;
> ++      pw_log_info("compress-forwarder target:%s resolved id=3D%u", d->t=
arget_name, id);
> ++}
> ++
> ++static void registry_global_remove(void *data, uint32_t id)
> ++{
> ++      struct forwarder_data *d =3D data;
> ++
> ++      if (id !=3D d->target_id)
> ++              return;
> ++      pw_log_info("compress-forwarder target:%s removed id=3D%u", d->ta=
rget_name, id);
> ++      d->target_id =3D PW_ID_ANY;
> ++      destroy_playback_stream(d);
> ++}
> ++
> ++static const struct pw_registry_events registry_events =3D {
> ++      PW_VERSION_REGISTRY_EVENTS,
> ++      .global =3D registry_global,
> ++      .global_remove =3D registry_global_remove,
> ++};
> ++
> ++static int create_playback_stream(struct forwarder_data *d)
> ++{
> ++      struct pw_properties *props;
> ++      const struct spa_pod *params[2];
> ++      uint8_t buffer[1024];
> ++      struct spa_pod_builder builder;
> ++      uint32_t n_params =3D 0;
> ++      int res;
> ++
> ++      props =3D pw_properties_new(PW_KEY_MEDIA_CLASS, "Stream/Output/Au=
dio",
> ++                      PW_KEY_NODE_NAME, "compress-offload-forwarder-out=
put",
> ++                      PW_KEY_MEDIA_TYPE, "Audio",
> ++                      PW_KEY_MEDIA_CATEGORY, "Playback",
> ++                      PW_KEY_MEDIA_ROLE, "Music",
> ++                      PW_KEY_TARGET_OBJECT, d->target_name,
> ++                      PW_KEY_NODE_AUTOCONNECT, "true",
> ++                      PW_KEY_STREAM_DONT_REMIX, "true",
> ++                      "node.dont-reconnect", "true",
> ++                      PW_KEY_NODE_RATE, "1/48000",
> ++                      "compress.offload", "true",
> ++                      "codec.type", d->codec,
> ++                      NULL);
> ++      if (props =3D=3D NULL)
> ++              return -errno;
> ++      pw_properties_setf(props, "codec.sample_rate", "%u", d->rate);
> ++      pw_properties_setf(props, "codec.channels", "%u", d->channels);
> ++      pw_properties_setf(props, "codec.bit_rate", "%u", d->bitrate);
> ++      pw_properties_setf(props, PW_KEY_NODE_RATE, "1/%u", d->rate);
> ++
> ++      d->playback =3D pw_stream_new(d->core, "compress offload forwarde=
r output", props);
> ++      if (d->playback =3D=3D NULL)
> ++              return -errno;
> ++      pw_stream_add_listener(d->playback, &d->playback_listener, &playb=
ack_events, d);
> ++
> ++      spa_pod_builder_init(&builder, buffer, sizeof(buffer));
> ++      params[n_params++] =3D build_encoded_format(d, &builder, SPA_PARA=
M_EnumFormat);
> ++      pw_log_debug("compress-forwarder target:%s connect target-id=3D%u=
", d->target_name, d->target_id);
> ++      res =3D pw_stream_connect(d->playback, PW_DIRECTION_OUTPUT, d->ta=
rget_id,
> ++                      PW_STREAM_FLAG_AUTOCONNECT |
> ++                      PW_STREAM_FLAG_NO_CONVERT |
> ++                      PW_STREAM_FLAG_MAP_BUFFERS |
> ++                      PW_STREAM_FLAG_RT_PROCESS,
> ++                      params, n_params);
> ++      if (res < 0) {
> ++              destroy_playback_stream(d);
> ++              return res;
> ++      }
> ++      pw_stream_set_active(d->playback, false);
> ++      d->playback_active =3D false;
> ++      d->playback_failed =3D false;
> ++      return 0;
> ++}
> ++
> ++static int create_capture_stream(struct forwarder_data *d)
> ++{
> ++      struct pw_properties *props;
> ++      const struct spa_pod *params[2];
> ++      uint8_t buffer[1024];
> ++      struct spa_pod_builder builder;
> ++      uint32_t n_params =3D 0;
> ++      int res;
> ++
> ++      props =3D pw_properties_new(PW_KEY_MEDIA_CLASS, "Stream/Input/Aud=
io",
> ++                      PW_KEY_NODE_NAME, "compress-offload-forwarder-cap=
ture",
> ++                      PW_KEY_TARGET_OBJECT, d->source_name,
> ++                      PW_KEY_NODE_AUTOCONNECT, "true",
> ++                      PW_KEY_STREAM_CAPTURE_SINK, "true",
> ++                      PW_KEY_STREAM_DONT_REMIX, "true",
> ++                      "node.dont-reconnect", "true",
> ++                      NULL);
> ++      if (props =3D=3D NULL)
> ++              return -errno;
> ++      pw_properties_setf(props, PW_KEY_NODE_RATE, "1/%u", d->rate);
> ++
> ++      d->capture =3D pw_stream_new(d->core, "compress offload forwarder=
 capture", props);
> ++      if (d->capture =3D=3D NULL)
> ++              return -errno;
> ++      pw_stream_add_listener(d->capture, &d->capture_listener, &capture=
_events, d);
> ++
> ++      spa_pod_builder_init(&builder, buffer, sizeof(buffer));
> ++      params[n_params++] =3D build_raw_format(d, &builder, SPA_PARAM_En=
umFormat);
> ++      res =3D pw_stream_connect(d->capture, PW_DIRECTION_INPUT, PW_ID_A=
NY,
> ++                      PW_STREAM_FLAG_AUTOCONNECT |
> ++                      PW_STREAM_FLAG_MAP_BUFFERS |
> ++                      PW_STREAM_FLAG_RT_PROCESS,
> ++                      params, n_params);
> ++      if (res < 0)
> ++              return res;
> ++      pw_stream_set_active(d->capture, true);
> ++      return 0;
> ++}
> ++
> ++static void core_error(void *data, uint32_t id, int seq, int res, const=
 char *message)
> ++{
> ++      struct module *module =3D data;
> ++
> ++      pw_log_error("compress-forwarder error id:%u seq:%d res:%d (%s): =
%s",
> ++                      id, seq, res, spa_strerror(res), message);
> ++      if (id =3D=3D PW_ID_CORE && res =3D=3D -EPIPE)
> ++              module_schedule_unload(module);
> ++}
> ++
> ++static const struct pw_core_events core_events =3D {
> ++      PW_VERSION_CORE_EVENTS,
> ++      .error =3D core_error,
> ++};
> ++
> ++static int module_compress_offload_forwarder_load(struct module *module=
)
> ++{
> ++      struct forwarder_data *d =3D module->user_data;
> ++      int res;
> ++
> ++      PW_LOG_TOPIC_INIT(mod_topic);
> ++      d->loop =3D pw_context_get_main_loop(module->impl->context);
> ++      if (d->loop =3D=3D NULL)
> ++              return -EINVAL;
> ++      d->activate_event =3D pw_loop_add_event(d->loop, playback_activat=
e_event, d);
> ++      if (d->activate_event =3D=3D NULL)
> ++              return -errno;
> ++      d->core =3D pw_context_connect(module->impl->context, NULL, 0);
> ++      if (d->core =3D=3D NULL)
> ++              return -errno;
> ++      pw_core_add_listener(d->core, &d->core_listener, &core_events, mo=
dule);
> ++      d->target_id =3D PW_ID_ANY;
> ++      d->registry =3D pw_core_get_registry(d->core, PW_VERSION_REGISTRY=
, 0);
> ++      if (d->registry =3D=3D NULL)
> ++              return -errno;
> ++      pw_registry_add_listener(d->registry, &d->registry_listener, &reg=
istry_events, d);
> ++
> ++      res =3D create_capture_stream(d);
> ++      if (res < 0)
> ++              return res;
> ++
> ++      pw_log_info("compress-forwarder loaded: source=3D%s monitor=3D%s =
target=3D%s codec=3D%s rate=3D%u channels=3D%u",
> ++                      d->source_name, d->monitor_name, d->target_name,
> ++                      d->codec, d->rate, d->channels);
> ++      module_emit_loaded(module, 0);
> ++      return 0;
> ++}
> ++
> ++static int module_compress_offload_forwarder_unload(struct module *modu=
le)
> ++{
> ++      struct forwarder_data *d =3D module->user_data;
> ++
> ++      if (d->capture !=3D NULL) {
> ++              spa_hook_remove(&d->capture_listener);
> ++              pw_stream_destroy(d->capture);
> ++              d->capture =3D NULL;
> ++      }
> ++      destroy_playback_stream(d);
> ++      if (d->registry !=3D NULL) {
> ++              spa_hook_remove(&d->registry_listener);
> ++              pw_proxy_destroy((struct pw_proxy*)d->registry);
> ++              d->registry =3D NULL;
> ++      }
> ++      if (d->core !=3D NULL) {
> ++              spa_hook_remove(&d->core_listener);
> ++              pw_core_disconnect(d->core);
> ++              d->core =3D NULL;
> ++      }
> ++      if (d->activate_event !=3D NULL) {
> ++              pw_loop_destroy_source(d->loop, d->activate_event);
> ++              d->activate_event =3D NULL;
> ++      }
> ++      d->loop =3D NULL;
> ++      return 0;
> ++}
> ++
> ++static int module_compress_offload_forwarder_prepare(struct module *mod=
ule)
> ++{
> ++      struct forwarder_data *d =3D module->user_data;
> ++      struct pw_properties *props =3D module->props;
> ++      const char *str;
> ++
> ++      PW_LOG_TOPIC_INIT(mod_topic);
> ++      str =3D pw_properties_get(props, "source_sink");
> ++      spa_scnprintf(d->source_name, sizeof(d->source_name), "%s",
> ++                      str ? str : "pal_speaker_compress");
> ++      str =3D pw_properties_get(props, "target_sink");
> ++      spa_scnprintf(d->target_name, sizeof(d->target_name), "%s",
> ++                      str ? str : "pal_sink_speaker_compress");
> ++      str =3D pw_properties_get(props, "codec");
> ++      spa_scnprintf(d->codec, sizeof(d->codec), "%s", str ? str : DEFAU=
LT_CODEC);
> ++      d->rate =3D pw_properties_get_uint32(props, "rate", DEFAULT_RATE)=
;
> ++      d->channels =3D pw_properties_get_uint32(props, "channels", DEFAU=
LT_CHANNELS);
> ++      d->bitrate =3D pw_properties_get_uint32(props, "bitrate", DEFAULT=
_BITRATE);
> ++      d->block_size =3D pw_properties_get_uint32(props, "block_size", D=
EFAULT_BLOCK_SIZE);
> ++      spa_scnprintf(d->monitor_name, sizeof(d->monitor_name), "%s.monit=
or", d->source_name);
> ++
> ++      if (!spa_streq(d->codec, "mp3")) {
> ++              pw_log_warn("compress-forwarder only supports mp3 right n=
ow, requested codec=3D%s", d->codec);
> ++              return -ENOTSUP;
> ++      }
> ++      if (d->channels =3D=3D 0)
> ++              d->channels =3D DEFAULT_CHANNELS;
> ++      if (d->rate =3D=3D 0)
> ++              d->rate =3D DEFAULT_RATE;
> ++      if (d->block_size =3D=3D 0)
> ++              d->block_size =3D DEFAULT_BLOCK_SIZE;
> ++
> ++      return 0;
> ++}
> ++
> ++static const struct spa_dict_item module_compress_offload_forwarder_inf=
o[] =3D {
> ++      { PW_KEY_MODULE_AUTHOR,      "Qualcomm Technologies, Inc." },
> ++      { PW_KEY_MODULE_DESCRIPTION, "Forward Pulse compress-offload sink=
 data to PAL compress sink" },
> ++      { PW_KEY_MODULE_USAGE,       forwarder_options },
> ++      { PW_KEY_MODULE_VERSION,     PACKAGE_VERSION },
> ++};
> ++
> ++DEFINE_MODULE_INFO(module_compress_offload_forwarder) =3D {
> ++      .name       =3D "module-compress-offload-forwarder",
> ++      .prepare    =3D module_compress_offload_forwarder_prepare,
> ++      .load       =3D module_compress_offload_forwarder_load,
> ++      .unload     =3D module_compress_offload_forwarder_unload,
> ++      .properties =3D &SPA_DICT_INIT_ARRAY(module_compress_offload_forw=
arder_info),
> ++      .data_size  =3D sizeof(struct forwarder_data),
> ++};
> +diff --git a/src/modules/module-protocol-pulse/modules/module-compress-o=
ffload-sink.c b/src/modules/module-protocol-pulse/modules/module-compress-o=
ffload-sink.c
> +new file mode 100644
> +index 0000000..243cc8e
> +--- /dev/null
> ++++ b/src/modules/module-protocol-pulse/modules/module-compress-offload-=
sink.c
> +@@ -0,0 +1,293 @@
> ++/* PipeWire */
> ++/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. *=
/
> ++/* SPDX-License-Identifier: BSD-3-Clause-Clear */
> ++
> ++#include <errno.h>
> ++#include <stdlib.h>
> ++
> ++#include <spa/utils/result.h>
> ++#include <pipewire/pipewire.h>
> ++
> ++#include "../module.h"
> ++
> ++static const char *const pulse_module_options =3D
> ++      "sink_name=3D<name of sink> "
> ++      "sink_properties=3D<properties for the sink> "
> ++      "target_sink=3D<node.name of the downstream compress-offload sink=
> "
> ++      "codec=3D<codec name, default mp3> "
> ++      "rate=3D<sample rate, default 44100> "
> ++      "channels=3D<number of channels, default 2> "
> ++      "bitrate=3D<bit rate, default 128000>";
> ++
> ++#define NAME "compress-offload-sink"
> ++
> ++PW_LOG_TOPIC_STATIC(mod_topic, "mod." NAME);
> ++#define PW_LOG_TOPIC_DEFAULT mod_topic
> ++
> ++struct module_compress_offload_sink_data {
> ++      struct pw_core *core;
> ++      struct spa_hook core_listener;
> ++
> ++      struct pw_proxy *proxy;
> ++      struct spa_hook proxy_listener;
> ++};
> ++
> ++static void module_proxy_removed(void *data)
> ++{
> ++      struct module *module =3D data;
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_debug("compress-forwarder proxy removed: proxy=3D%p", d->p=
roxy);
> ++      pw_proxy_destroy(d->proxy);
> ++}
> ++
> ++static void module_proxy_destroy(void *data)
> ++{
> ++      struct module *module =3D data;
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_debug("compress-forwarder proxy destroy: proxy=3D%p - sche=
duling module unload", d->proxy);
> ++      spa_hook_remove(&d->proxy_listener);
> ++      d->proxy =3D NULL;
> ++      module_schedule_unload(module);
> ++}
> ++
> ++static void module_proxy_bound_props(void *data, uint32_t global_id, co=
nst struct spa_dict *props)
> ++{
> ++      struct module *module =3D data;
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_debug("proxy %p bound id:%u module_index=3D%u", d->proxy, =
global_id, module->index);
> ++      pw_log_debug("compress-forwarder node successfully created and bo=
und, emitting loaded");
> ++      module_emit_loaded(module, 0);
> ++}
> ++
> ++static void module_proxy_error(void *data, int seq, int res, const char=
 *message)
> ++{
> ++      struct module *module =3D data;
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_error("proxy %p error %d: %s", d->proxy, res, message);
> ++      pw_proxy_destroy(d->proxy);
> ++}
> ++
> ++static const struct pw_proxy_events proxy_events =3D {
> ++      PW_VERSION_PROXY_EVENTS,
> ++      .removed      =3D module_proxy_removed,
> ++      .bound_props  =3D module_proxy_bound_props,
> ++      .error        =3D module_proxy_error,
> ++      .destroy      =3D module_proxy_destroy,
> ++};
> ++
> ++static void module_core_error(void *data, uint32_t id, int seq, int res=
, const char *message)
> ++{
> ++      struct module *module =3D data;
> ++
> ++      pw_log_error("error id:%u seq:%d res:%d (%s): %s",
> ++                      id, seq, res, spa_strerror(res), message);
> ++
> ++      if (id =3D=3D PW_ID_CORE && res =3D=3D -EPIPE)
> ++              module_schedule_unload(module);
> ++}
> ++
> ++static const struct pw_core_events core_events =3D {
> ++      PW_VERSION_CORE_EVENTS,
> ++      .error =3D module_core_error,
> ++};
> ++
> ++static int module_compress_offload_sink_load(struct module *module)
> ++{
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_info("compress-forwarder load: node=3D%s target=3D%s codec=
=3D%s rate=3D%s channels=3D%s bitrate=3D%s",
> ++                      pw_properties_get(module->props, PW_KEY_NODE_NAME=
),
> ++                      pw_properties_get(module->props, "compress.target=
.object"),
> ++                      pw_properties_get(module->props, "codec.type"),
> ++                      pw_properties_get(module->props, "codec.sample_ra=
te"),
> ++                      pw_properties_get(module->props, "codec.channels"=
),
> ++                      pw_properties_get(module->props, "codec.bit_rate"=
));
> ++
> ++      d->core =3D pw_context_connect(module->impl->context, NULL, 0);
> ++      if (d->core =3D=3D NULL) {
> ++              pw_log_error("compress-forwarder core connect failed: err=
no=3D%d (%s)",
> ++                              errno, spa_strerror(-errno));
> ++              return -errno;
> ++      }
> ++
> ++      pw_log_debug("compress-forwarder core connected: core=3D%p", d->c=
ore);
> ++      pw_core_add_listener(d->core, &d->core_listener, &core_events, mo=
dule);
> ++      pw_properties_setf(module->props, "pulse.module.id", "%u", module=
->index);
> ++
> ++      d->proxy =3D pw_core_create_object(d->core,
> ++                                       "adapter", PW_TYPE_INTERFACE_Nod=
e, PW_VERSION_NODE,
> ++                                       module->props ? &module->props->=
dict : NULL, 0);
> ++      if (d->proxy =3D=3D NULL) {
> ++              pw_log_error("compress-forwarder adapter create failed: e=
rrno=3D%d (%s)",
> ++                              errno, spa_strerror(-errno));
> ++              return -errno;
> ++      }
> ++
> ++      pw_log_debug("compress-forwarder adapter create requested: proxy=
=3D%p - waiting for bound_props", d->proxy);
> ++      pw_proxy_add_listener(d->proxy, &d->proxy_listener, &proxy_events=
, module);
> ++      return SPA_RESULT_RETURN_ASYNC(0);
> ++}
> ++
> ++static int module_compress_offload_sink_unload(struct module *module)
> ++{
> ++      struct module_compress_offload_sink_data *d =3D module->user_data=
;
> ++
> ++      pw_log_debug("compress-forwarder unload: proxy=3D%p core=3D%p - c=
leaning up", d->proxy, d->core);
> ++      if (d->proxy !=3D NULL) {
> ++              spa_hook_remove(&d->proxy_listener);
> ++              pw_proxy_destroy(d->proxy);
> ++              d->proxy =3D NULL;
> ++      }
> ++      if (d->core !=3D NULL) {
> ++              spa_hook_remove(&d->core_listener);
> ++              pw_core_disconnect(d->core);
> ++              d->core =3D NULL;
> ++      }
> ++      return 0;
> ++}
> ++
> ++static int module_compress_offload_sink_prepare(struct module * const m=
odule)
> ++{
> ++      struct pw_properties * const props =3D module->props;
> ++      const char *str;
> ++      uint32_t rate =3D 44100;
> ++      uint32_t channels =3D 2;
> ++      uint32_t bitrate =3D 128000;
> ++
> ++      PW_LOG_TOPIC_INIT(mod_topic);
> ++
> ++      if ((str =3D pw_properties_get(props, "sink_name")) !=3D NULL) {
> ++              pw_log_debug("compress-forwarder option: sink_name=3D%s",=
 str);
> ++              pw_properties_set(props, PW_KEY_NODE_NAME, str);
> ++              pw_properties_set(props, "sink_name", NULL);
> ++      } else {
> ++              pw_log_debug("compress-forwarder option: sink_name missin=
g, using default");
> ++              pw_properties_set(props, PW_KEY_NODE_NAME, "compress-offl=
oad-sink");
> ++      }
> ++
> ++      if ((str =3D pw_properties_get(props, "sink_properties")) !=3D NU=
LL) {
> ++              pw_log_debug("compress-forwarder option: sink_properties=
=3D%s", str);
> ++              module_args_add_props(props, str);
> ++              pw_properties_set(props, "sink_properties", NULL);
> ++      }
> ++
> ++      if ((str =3D pw_properties_get(props, "target_sink")) !=3D NULL) =
{
> ++              pw_log_debug("compress-forwarder option: target_sink=3D%s=
", str);
> ++              pw_properties_set(props, "compress.target.object", str);
> ++              pw_properties_set(props, "target_sink", NULL);
> ++      } else {
> ++              pw_log_warn("compress-forwarder option: target_sink missi=
ng; stream will not have explicit compress target");
> ++      }
> ++
> ++      if ((str =3D pw_properties_get(props, "rate")) !=3D NULL) {
> ++              uint32_t v =3D (uint32_t)atoi(str);
> ++              if (v > 0)
> ++                      rate =3D v;
> ++              pw_properties_set(props, "rate", NULL);
> ++      }
> ++      if ((str =3D pw_properties_get(props, "channels")) !=3D NULL) {
> ++              uint32_t v =3D (uint32_t)atoi(str);
> ++              if (v > 0)
> ++                      channels =3D v;
> ++              pw_properties_set(props, "channels", NULL);
> ++      }
> ++      if ((str =3D pw_properties_get(props, "bitrate")) !=3D NULL) {
> ++              uint32_t v =3D (uint32_t)atoi(str);
> ++              if (v > 0)
> ++                      bitrate =3D v;
> ++              pw_properties_set(props, "bitrate", NULL);
> ++      }
> ++      if ((str =3D pw_properties_get(props, "channel_map")) !=3D NULL) =
{
> ++              pw_properties_set(props, "audio.position", str);
> ++              pw_properties_set(props, "channel_map", NULL);
> ++      } else {
> ++              switch (channels) {
> ++              case 1:
> ++                      pw_properties_set(props, "audio.position", "[ MON=
O ]");
> ++                      break;
> ++              case 2:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR ]");
> ++                      break;
> ++              case 3:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR LFE ]");
> ++                      break;
> ++              case 4:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR RL RR ]");
> ++                      break;
> ++              case 5:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR FC RL RR ]");
> ++                      break;
> ++              case 6:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR FC LFE RL RR ]");
> ++                      break;
> ++              case 8:
> ++                      pw_properties_set(props, "audio.position", "[ FL =
FR FC LFE RL RR SL SR ]");
> ++                      break;
> ++              default:
> ++                      break;
> ++              }
> ++      }
> ++
> ++      str =3D pw_properties_get(props, "codec");
> ++      pw_properties_set(props, "codec.type", str ? str : "mp3");
> ++      pw_properties_setf(props, "codec.sample_rate", "%u", rate);
> ++      pw_properties_setf(props, "codec.channels",    "%u", channels);
> ++      pw_properties_setf(props, "codec.bit_rate",    "%u", bitrate);
> ++      pw_properties_set(props, "codec", NULL);
> ++
> ++      if (pw_properties_get(props, PW_KEY_MEDIA_CLASS) =3D=3D NULL)
> ++              pw_properties_set(props, PW_KEY_MEDIA_CLASS, "Audio/Sink"=
);
> ++      if (pw_properties_get(props, PW_KEY_NODE_DESCRIPTION) =3D=3D NULL=
)
> ++              pw_properties_setf(props, PW_KEY_NODE_DESCRIPTION, "%s (c=
ompress offload)",
> ++                              pw_properties_get(props, PW_KEY_NODE_NAME=
));
> ++
> ++      /*
> ++       * Advertise this node as an encoded-only sink so WirePlumber's
> ++       * canPassthrough() allows linking compress streams to it.
> ++       * audio.format=3DS16LE is kept as the synthetic PCM sample_spec =
that
> ++       * Pulse clients see in pactl; no PCM conversion ever occurs.
> ++       */
> ++      pw_properties_set(props, PW_KEY_AUDIO_FORMAT,                "S16=
LE");
> ++      pw_properties_setf(props, PW_KEY_AUDIO_RATE,                 "%u"=
, rate);
> ++      pw_properties_setf(props, PW_KEY_AUDIO_CHANNELS,             "%u"=
, channels);
> ++      pw_properties_set(props, "item.node.supports-encoded-fmts",  "tru=
e");
> ++      pw_properties_set(props, PW_KEY_NODE_VIRTUAL,                "tru=
e");
> ++      pw_properties_set(props, PW_KEY_PRIORITY_SESSION,            "1")=
;
> ++      pw_properties_set(props, PW_KEY_PRIORITY_DRIVER,             "1")=
;
> ++      pw_properties_set(props, "monitor.channel-volumes",          "tru=
e");
> ++      pw_properties_set(props, "monitor.passthrough",              "tru=
e");
> ++      pw_properties_set(props, "compress.offload",                 "tru=
e");
> ++      pw_properties_set(props, PW_KEY_FACTORY_NAME,                "sup=
port.null-audio-sink");
> ++
> ++      pw_log_info("prepared compress-forwarder alias: name=3D%s target=
=3D%s codec=3D%s rate=3D%u channels=3D%u bitrate=3D%u media.class=3D%s audi=
o.format=3D%s virtual=3D%s factory=3D%s",
> ++                      pw_properties_get(props, PW_KEY_NODE_NAME),
> ++                      pw_properties_get(props, "compress.target.object"=
),
> ++                      pw_properties_get(props, "codec.type"),
> ++                      rate, channels, bitrate,
> ++                      pw_properties_get(props, PW_KEY_MEDIA_CLASS),
> ++                      pw_properties_get(props, PW_KEY_AUDIO_FORMAT),
> ++                      pw_properties_get(props, PW_KEY_NODE_VIRTUAL),
> ++                      pw_properties_get(props, PW_KEY_FACTORY_NAME));
> ++
> ++      return 0;
> ++}
> ++
> ++static const struct spa_dict_item module_compress_offload_sink_info[] =
=3D {
> ++      { PW_KEY_MODULE_AUTHOR,      "Qualcomm Technologies, Inc." },
> ++      { PW_KEY_MODULE_DESCRIPTION, "Pulse-visible alias sink for compre=
ssed offload playback" },
> ++      { PW_KEY_MODULE_USAGE,       pulse_module_options },
> ++      { PW_KEY_MODULE_VERSION,     PACKAGE_VERSION },
> ++};
> ++
> ++DEFINE_MODULE_INFO(module_compress_offload_sink) =3D {
> ++      .name       =3D "module-compress-offload-sink",
> ++      .prepare    =3D module_compress_offload_sink_prepare,
> ++      .load       =3D module_compress_offload_sink_load,
> ++      .unload     =3D module_compress_offload_sink_unload,
> ++      .properties =3D &SPA_DICT_INIT_ARRAY(module_compress_offload_sink=
_info),
> ++      .data_size  =3D sizeof(struct module_compress_offload_sink_data),
> ++};
> +diff --git a/src/modules/module-protocol-pulse/pulse-server.c b/src/modu=
les/module-protocol-pulse/pulse-server.c
> +index eb3233b..61f0dfb 100644
> +--- a/src/modules/module-protocol-pulse/pulse-server.c
> ++++ b/src/modules/module-protocol-pulse/pulse-server.c
> +@@ -84,6 +84,9 @@ struct temporary_move_data {
> +       uint8_t used:1;
> + };
> +
> ++/* Buffer size used for compress-offload streams (frame_size =3D=3D 1).=
 */
> ++#define COMPRESS_OFFLOAD_BUF_SIZE  16484u
> ++
> + static struct sample *find_sample(struct impl *impl, uint32_t index, co=
nst char *name)
> + {
> +       union pw_map_item *item;
> +@@ -1199,10 +1202,18 @@ static const struct spa_pod *get_buffers_param(s=
truct stream *s,
> +       blocks =3D 1;
> +       stride =3D s->frame_size;
> +
> ++      /* compressed offload uses byte granularity */
> ++      if (s->frame_size =3D=3D 1) {
> ++              size =3D COMPRESS_OFFLOAD_BUF_SIZE;
> ++              pw_log_debug("[%s] get_buffers_param: compress offload pa=
th size=3D%u", s->client->name, size);
> ++              goto build_buffers_param;
> ++      }
> ++
> +       size =3D defs->quantum_limit * s->frame_size;
> +
> +       pw_log_info("[%s] stride %d size %u", s->client->name, stride, si=
ze);
> +
> ++build_buffers_param:
> +       param =3D spa_pod_builder_add_object(b,
> +                       SPA_TYPE_OBJECT_ParamBuffers, SPA_PARAM_Buffers,
> +                       SPA_PARAM_BUFFERS_buffers, SPA_POD_CHOICE_RANGE_I=
nt(MIN_BUFFERS,
> +@@ -1228,6 +1239,23 @@ static void stream_param_changed(void *data, uint=
32_t id, const struct spa_pod *
> +       if (id !=3D SPA_PARAM_Format || param =3D=3D NULL)
> +               return;
> +
> ++      /* For compress-offload streams, force byte-granularity regardles=
s
> ++       * of negotiated format (we connect with S16LE but data is compre=
ssed). */
> ++      {
> ++              const char *co =3D stream->props ?
> ++                      pw_properties_get(stream->props, "compress.offloa=
d") : NULL;
> ++              if (co && pw_properties_parse_bool(co)) {
> ++                      uint32_t media_type =3D 0, media_subtype =3D 0;
> ++                      spa_format_parse(param, &media_type, &media_subty=
pe);
> ++                      stream->frame_size =3D 1;
> ++                      stream->rate =3D stream->ss.rate ? stream->ss.rat=
e :
> ++                              pw_properties_get_uint32(stream->props, "=
codec.sample_rate", 44100);
> ++                      pw_log_debug("[%s] compress-offload stream_param_=
changed: forcing frame_size=3D1 rate=3D%u subtype=3D%u",
> ++                              stream->client->name, stream->rate, media=
_subtype);
> ++                      goto stream_param_format_done;
> ++              }
> ++      }
> ++
> +       if ((res =3D format_parse_param(param, false, &stream->ss, &strea=
m->map, NULL, NULL)) < 0) {
> +               pw_stream_set_error(stream->stream, res, "format not supp=
orted");
> +               return;
> +@@ -1243,6 +1271,9 @@ static void stream_param_changed(void *data, uint3=
2_t id, const struct spa_pod *
> +               return;
> +       }
> +       stream->rate =3D stream->ss.rate;
> ++stream_param_format_done:
> ++      pw_log_debug("[%s] stream param done: frame_size=3D%u rate=3D%u s=
s.format=3D%u",
> ++                      stream->client->name, stream->frame_size, stream-=
>rate, stream->ss.format);
> +
> +       if (stream->create_tag !=3D SPA_ID_INVALID) {
> +               struct pw_manager_object *peer;
> +@@ -1583,6 +1614,98 @@ static void log_format_info(struct impl *impl, en=
um spa_log_level level, struct
> +                               impl, it->key, it->value);
> + }
> +
> ++static const struct spa_pod *build_compress_offload_format(struct spa_p=
od_builder *b,
> ++              uint32_t id, const struct pw_properties *props, uint32_t =
*rate)
> ++{
> ++      const char *codec;
> ++      struct spa_audio_info info;
> ++      uint32_t sample_rate, channels, bitrate;
> ++
> ++      spa_zero(info);
> ++      info.media_type =3D SPA_MEDIA_TYPE_audio;
> ++      codec =3D pw_properties_get(props, "codec.type");
> ++      sample_rate =3D pw_properties_get_uint32(props, "codec.sample_rat=
e", 44100);
> ++      channels =3D pw_properties_get_uint32(props, "codec.channels", 2)=
;
> ++      bitrate =3D pw_properties_get_uint32(props, "codec.bit_rate", 128=
000);
> ++
> ++      if (codec =3D=3D NULL || spa_streq(codec, "mp3")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_mp3;
> ++              info.info.mp3.rate =3D sample_rate;
> ++              info.info.mp3.channels =3D channels;
> ++              info.info.mp3.channel_mode =3D channels =3D=3D 1 ?
> ++                      SPA_AUDIO_MP3_CHANNEL_MODE_MONO : SPA_AUDIO_MP3_C=
HANNEL_MODE_STEREO;
> ++      } else if (spa_streq(codec, "aac") || spa_streq(codec, "aac_adts"=
)) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_aac;
> ++              info.info.aac.rate =3D sample_rate;
> ++              info.info.aac.channels =3D channels;
> ++              info.info.aac.bitrate =3D bitrate;
> ++              info.info.aac.stream_format =3D SPA_AUDIO_AAC_STREAM_FORM=
AT_MP4ADTS;
> ++      } else if (spa_streq(codec, "aac_adif")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_aac;
> ++              info.info.aac.rate =3D sample_rate;
> ++              info.info.aac.channels =3D channels;
> ++              info.info.aac.bitrate =3D bitrate;
> ++              info.info.aac.stream_format =3D SPA_AUDIO_AAC_STREAM_FORM=
AT_ADIF;
> ++      } else if (spa_streq(codec, "aac_latm")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_aac;
> ++              info.info.aac.rate =3D sample_rate;
> ++              info.info.aac.channels =3D channels;
> ++              info.info.aac.bitrate =3D bitrate;
> ++              info.info.aac.stream_format =3D SPA_AUDIO_AAC_STREAM_FORM=
AT_MP4LATM;
> ++      } else if (spa_streq(codec, "flac")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_flac;
> ++              info.info.flac.rate =3D sample_rate;
> ++              info.info.flac.channels =3D channels;
> ++      } else if (spa_streq(codec, "vorbis")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_vorbis;
> ++              info.info.vorbis.rate =3D sample_rate;
> ++              info.info.vorbis.channels =3D channels;
> ++      } else if (spa_streq(codec, "opus")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_opus;
> ++              info.info.opus.rate =3D sample_rate;
> ++              info.info.opus.channels =3D channels;
> ++      } else if (spa_streq(codec, "wma") || spa_streq(codec, "wma_std")=
) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_wma;
> ++              info.info.wma.rate =3D sample_rate;
> ++              info.info.wma.channels =3D channels;
> ++              info.info.wma.bitrate =3D bitrate;
> ++              info.info.wma.profile =3D SPA_AUDIO_WMA_PROFILE_WMA9;
> ++      } else if (spa_streq(codec, "wma_pro")) {
> ++              info.media_subtype =3D SPA_MEDIA_SUBTYPE_wma;
> ++              info.info.wma.rate =3D sample_rate;
> ++              info.info.wma.channels =3D channels;
> ++              info.info.wma.bitrate =3D bitrate;
> ++              info.info.wma.profile =3D SPA_AUDIO_WMA_PROFILE_WMA9_PRO;
> ++      } else {
> ++              errno =3D ENOTSUP;
> ++              return NULL;
> ++      }
> ++      if (rate !=3D NULL)
> ++              *rate =3D sample_rate;
> ++      return spa_format_audio_build(b, id, &info);
> ++}
> ++
> ++static void synthesize_compress_offload_spec(struct sample_spec *ss,
> ++              struct channel_map *map, const struct pw_properties *prop=
s)
> ++{
> ++      uint32_t channels;
> ++      ss->format =3D SPA_AUDIO_FORMAT_S16_LE;
> ++      ss->rate =3D pw_properties_get_uint32(props, "codec.sample_rate",=
 44100);
> ++      channels =3D pw_properties_get_uint32(props, "codec.channels", 2)=
;
> ++      ss->channels =3D (uint8_t)(channels > 0 ? channels : 2);
> ++      spa_zero(*map);
> ++      switch (ss->channels) {
> ++      case 1: channel_map_parse("mono", map); break;
> ++      case 2: channel_map_parse("stereo", map); break;
> ++      case 3: channel_map_parse("surround-21", map); break;
> ++      case 4: channel_map_parse("surround-40", map); break;
> ++      case 5: channel_map_parse("surround-50", map); break;
> ++      case 6: channel_map_parse("surround-51", map); break;
> ++      case 8: channel_map_parse("surround-71", map); break;
> ++      default: channel_map_parse("stereo", map); ss->channels =3D 2; br=
eak;
> ++      }
> ++}
> ++
> + static int do_create_playback_stream(struct client *client, uint32_t co=
mmand, uint32_t tag, struct message *m)
> + {
> +       struct impl *impl =3D client->impl;
> +@@ -1609,7 +1732,8 @@ static int do_create_playback_stream(struct client=
 *client, uint32_t command, ui
> +               muted_set =3D false,
> +               fail_on_suspend =3D false,
> +               relative_volume =3D false,
> +-              passthrough =3D false;
> ++              passthrough =3D false,
> ++              compress_offload =3D false;
> +       struct volume volume;
> +       struct pw_properties *props =3D NULL;
> +       uint8_t n_formats =3D 0;
> +@@ -1668,6 +1792,68 @@ static int do_create_playback_stream(struct clien=
t *client, uint32_t command, ui
> +       }
> +       o =3D find_device(client, sink_index, sink_name, true, &is_monito=
r);
> +
> ++      if (o !=3D NULL) {
> ++              const struct pw_node_info *ninfo =3D o->info;
> ++              const struct spa_dict *sp =3D (ninfo && ninfo->props) ? n=
info->props : NULL;
> ++              char node_name_buf[256] =3D {0};
> ++              const char *node_name;
> ++              const char *co;
> ++              const char *_nn =3D pw_properties_get(o->props, PW_KEY_NO=
DE_NAME);
> ++
> ++              if (_nn)
> ++                      snprintf(node_name_buf, sizeof(node_name_buf), "%=
s", _nn);
> ++              node_name =3D node_name_buf[0] ? node_name_buf : NULL;
> ++              co =3D sp ? spa_dict_lookup(sp, "compress.offload") : NUL=
L;
> ++              pw_log_debug("[%s] compress-offload check: node=3D%s ninf=
o=3D%p co=3D%s",
> ++                              client->name, node_name ? node_name : "(n=
ull)", ninfo, co ? co : "(null)");
> ++              if (co && spa_atob(co)) {
> ++                      char target_buf[256] =3D {0};
> ++                      char codec_buf[64] =3D {0};
> ++                      char rate_buf[32] =3D {0};
> ++                      char channels_buf[16] =3D {0};
> ++                      char bitrate_buf[32] =3D {0};
> ++                      const char *target;
> ++                      const char *codec;
> ++                      const char *rate_s;
> ++                      const char *channels;
> ++                      const char *bitrate;
> ++                      const char *_s;
> ++
> ++                      if ((_s =3D spa_dict_lookup(sp, "compress.target.=
object")) !=3D NULL)
> ++                              snprintf(target_buf, sizeof(target_buf), =
"%s", _s);
> ++                      if ((_s =3D spa_dict_lookup(sp, "codec.type")) !=
=3D NULL)
> ++                              snprintf(codec_buf, sizeof(codec_buf), "%=
s", _s);
> ++                      if ((_s =3D spa_dict_lookup(sp, "codec.sample_rat=
e")) !=3D NULL)
> ++                              snprintf(rate_buf, sizeof(rate_buf), "%s"=
, _s);
> ++                      if ((_s =3D spa_dict_lookup(sp, "codec.channels")=
) !=3D NULL)
> ++                              snprintf(channels_buf, sizeof(channels_bu=
f), "%s", _s);
> ++                      if ((_s =3D spa_dict_lookup(sp, "codec.bit_rate")=
) !=3D NULL)
> ++                              snprintf(bitrate_buf, sizeof(bitrate_buf)=
, "%s", _s);
> ++
> ++                      target =3D target_buf[0] ? target_buf : NULL;
> ++                      codec =3D codec_buf[0] ? codec_buf : NULL;
> ++                      rate_s =3D rate_buf[0] ? rate_buf : NULL;
> ++                      channels =3D channels_buf[0] ? channels_buf : NUL=
L;
> ++                      bitrate =3D bitrate_buf[0] ? bitrate_buf : NULL;
> ++
> ++                      pw_properties_set(props, "compress.offload", "tru=
e");
> ++                      pw_properties_set(props, "item.node.supports-enco=
ded-fmts", "true");
> ++                      pw_properties_set(props, PW_KEY_MEDIA_TYPE, "Audi=
o");
> ++                      pw_properties_set(props, PW_KEY_MEDIA_CATEGORY, "=
Playback");
> ++                      pw_properties_set(props, PW_KEY_MEDIA_ROLE, "Musi=
c");
> ++                      if (codec) pw_properties_set(props, "codec.type",=
 codec);
> ++                      if (rate_s) pw_properties_set(props, "codec.sampl=
e_rate", rate_s);
> ++                      if (channels) pw_properties_set(props, "codec.cha=
nnels", channels);
> ++                      if (bitrate) pw_properties_set(props, "codec.bit_=
rate", bitrate);
> ++
> ++                      pw_log_info("[%s] detected compress-offload sink=
=3D%s target=3D%s codec=3D%s",
> ++                                      client->name, node_name ? node_na=
me : "(null)",
> ++                                      target ? target : "(null)", codec=
 ? codec : "(null)");
> ++                      pw_log_debug("[%s] compress target=3D%s - leaving=
 sink_name=3D%s for virtual sink routing",
> ++                                      client->name, target ? target : "=
(null)", sink_name ? sink_name : "(null)");
> ++              }
> ++      }
> ++
> +       spa_zero(fix_ss);
> +       spa_zero(fix_map);
> +       if ((fix_format || fix_rate || fix_channels) && o !=3D NULL) {
> +@@ -1715,6 +1901,9 @@ static int do_create_playback_stream(struct client=
 *client, uint32_t command, ui
> +                       goto error_protocol;
> +       }
> +
> ++      compress_offload =3D pw_properties_parse_bool(
> ++                      pw_properties_get(props, "compress.offload"));
> ++
> +       if (client->version >=3D 21) {
> +               if (message_get(m,
> +                               TAG_U8, &n_formats,
> +@@ -1732,7 +1921,9 @@ static int do_create_playback_stream(struct client=
 *client, uint32_t command, ui
> +                                               TAG_INVALID) < 0)
> +                                       goto error_protocol;
> +
> +-                              if (n_params < MAX_FORMATS &&
> ++                              if (compress_offload) {
> ++                                      log_format_info(impl, SPA_LOG_LEV=
EL_DEBUG, &format);
> ++                              } else if (n_params < MAX_FORMATS &&
> +                                   (params[n_params] =3D format_info_bui=
ld_param(&b,
> +                                               SPA_PARAM_EnumFormat, &fo=
rmat, &r)) !=3D NULL) {
> +                                       n_params++;
> +@@ -1746,7 +1937,23 @@ static int do_create_playback_stream(struct clien=
t *client, uint32_t command, ui
> +                       }
> +               }
> +       }
> +-      if (sample_spec_valid(&ss)) {
> ++      if (compress_offload) {
> ++              uint32_t compress_rate =3D 0;
> ++              if (n_params < MAX_FORMATS &&
> ++                  (params[n_params] =3D build_compress_offload_format(&=
b,
> ++                                      SPA_PARAM_EnumFormat, props, &com=
press_rate)) !=3D NULL) {
> ++                      n_params++;
> ++                      n_valid_formats++;
> ++                      ss_rate =3D rate =3D compress_rate;
> ++                      synthesize_compress_offload_spec(&ss, &map, props=
);
> ++                      pw_log_debug("[%s] synthesized compress-offload f=
ormat codec=3D%s rate=3D%u channels=3D%u",
> ++                                      client->name, pw_properties_get(p=
rops, "codec.type"), compress_rate,
> ++                                      pw_properties_get_uint32(props, "=
codec.channels", 2));
> ++              } else {
> ++                      pw_log_warn("%p: unsupported compress codec:%s",
> ++                                      impl, pw_properties_get(props, "c=
odec.type"));
> ++              }
> ++      } else if (sample_spec_valid(&ss)) {
> +               struct sample_spec sfix =3D ss;
> +               struct channel_map mfix =3D map;
> +
> +@@ -1770,6 +1977,8 @@ static int do_create_playback_stream(struct client=
 *client, uint32_t command, ui
> +       if (m->offset !=3D m->length)
> +               goto error_protocol;
> +
> ++      pw_log_debug("[%s] format check: n_valid=3D%u n_params=3D%u compr=
ess=3D%d passthrough=3D%d",
> ++                      client->name, n_valid_formats, n_params, compress=
_offload, passthrough);
> +       if (n_valid_formats =3D=3D 0)
> +               goto error_no_formats;
> +
> +@@ -1806,6 +2015,8 @@ static int do_create_playback_stream(struct client=
 *client, uint32_t command, ui
> +       flags =3D 0;
> +       if (no_move)
> +               flags |=3D PW_STREAM_FLAG_DONT_RECONNECT;
> ++      if (compress_offload)
> ++              flags |=3D PW_STREAM_FLAG_NO_CONVERT;
> +
> +       if (sink_name !=3D NULL) {
> +               if (o !=3D NULL)
> +@@ -1833,14 +2044,35 @@ static int do_create_playback_stream(struct clie=
nt *client, uint32_t command, ui
> +                       &stream->stream_listener,
> +                       &stream_events, stream);
> +
> +-      pw_stream_connect(stream->stream,
> +-                      PW_DIRECTION_OUTPUT,
> +-                      SPA_ID_INVALID,
> +-                      flags |
> +-                      PW_STREAM_FLAG_AUTOCONNECT |
> +-                      PW_STREAM_FLAG_RT_PROCESS |
> +-                      PW_STREAM_FLAG_MAP_BUFFERS,
> +-                      params, n_params);
> ++      if (compress_offload) {
> ++              uint8_t raw_buf[256];
> ++              struct spa_pod_builder rb =3D SPA_POD_BUILDER_INIT(raw_bu=
f, sizeof(raw_buf));
> ++              struct spa_audio_info_raw raw_info =3D {
> ++                      .format =3D SPA_AUDIO_FORMAT_S16_LE,
> ++                      .rate =3D ss.rate ? ss.rate : 44100,
> ++                      .channels =3D ss.channels ? ss.channels : 2,
> ++              };
> ++              const struct spa_pod *raw_params[1];
> ++              raw_params[0] =3D spa_format_audio_raw_build(&rb, SPA_PAR=
AM_EnumFormat, &raw_info);
> ++              pw_log_debug("[%s] pw_stream_connect: using raw S16LE par=
am for compress sink", client->name);
> ++              pw_stream_connect(stream->stream,
> ++                              PW_DIRECTION_OUTPUT,
> ++                              SPA_ID_INVALID,
> ++                              flags |
> ++                              PW_STREAM_FLAG_AUTOCONNECT |
> ++                              PW_STREAM_FLAG_RT_PROCESS |
> ++                              PW_STREAM_FLAG_MAP_BUFFERS,
> ++                              raw_params, 1);
> ++      } else {
> ++              pw_stream_connect(stream->stream,
> ++                              PW_DIRECTION_OUTPUT,
> ++                              SPA_ID_INVALID,
> ++                              flags |
> ++                              PW_STREAM_FLAG_AUTOCONNECT |
> ++                              PW_STREAM_FLAG_RT_PROCESS |
> ++                              PW_STREAM_FLAG_MAP_BUFFERS,
> ++                              params, n_params);
> ++      }
> +
> +       stream_update_tag_param(stream);
> +
> +--
> +2.43.0
> +
> diff --git a/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.8.b=
b b/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.8.bb
> index d46b3cb1af..7d1e801548 100644
> --- a/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.8.bb
> +++ b/meta-multimedia/recipes-multimedia/pipewire/pipewire_1.6.8.bb
> @@ -15,6 +15,7 @@ DEPENDS =3D "dbus"
>  SRCREV =3D "b741e0c74f5436f0c925f7741140db0efd32cf4e"
>  BRANCH =3D "${@oe.utils.trim_version('${PV}', 2)}"
>  SRC_URI =3D "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=
=3D${BRANCH};protocol=3Dhttps;tag=3D${PV}"
> +SRC_URI +=3D "file://0001-pipewire-compress-offload.patch"
>  SRC_URI +=3D "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-con=
st-do-.patch"
>
>  inherit meson pkgconfig systemd gettext useradd
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134640): https://lists.openembedded.org/g/openembedde=
d-devel/message/134640
> Mute This Topic: https://lists.openembedded.org/mt/122823540/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
