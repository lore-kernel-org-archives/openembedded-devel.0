Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5150.1796802194686202630
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:43:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Oxsqc8YA;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=ZifaiQ3E;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: miaoqing.pan@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aI7a1467472
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 07:43:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JRig+OwQcmVsTqDESzSzNRrNnzv2NZmwo9n6n5s2KsY=; b=Oxsqc8YA2DoMoSpR
	MKFLNSV/BGJHAz59Kxq8OdGvhLy/BdUFcRzVLPL9Z8clRA8t8umOuwQW3HpkJPVw
	4ZqqFXkOvT+O9QBALm5JYaTXBQw6Ds18zzl1VM5sXnXg8zIQyXrekdRyhT4UH5fv
	r1PzeIZwaBksvZt8e1SgUYTAHCYpV+OF1zvrmR0919c5ff2us4SEcIMLe50ilNuw
	LQQaca3oa6LRnlIGE+74hxzfV9EztUUMLuHZdBh7/74t+DGQHwdgRHpJkD/xzYhY
	rQWE70GCRunNpMJ3/Wz3Zzu7cKr5JGECKrC5gpQGf1Vc9sh4TNsHQL1xlKNZY9GL
	qrxYrw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerera9f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:43:13 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso5399215ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 23:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796802193; x=1797406993; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JRig+OwQcmVsTqDESzSzNRrNnzv2NZmwo9n6n5s2KsY=;
        b=ZifaiQ3E7RbvINFLfnHLpIypf6JsePf2I02pZyk/YzLNiQHv4z+m1rbalpO3yMyV6z
         HGQeeTgYKhWJfgqB3qu4eaCST63NijST0Ecqy26DJ4iS0UM/ZrVuQk2wX0W9XGGJcqfn
         ku3d9hGUkqdC4njidju/L/39ur4K7zkVdZ/PRbCCvD+jE8vHoJCjBm7+Pk6wdBHuu1Wm
         muT6qQiwzCLkWGkmZGdQgntcuJ/pe6u2bEv48AR4LMiSO20hqOcVO7OMWvNsidc/tSSF
         pR4clhzKJiVUCzrHbfUBwwyFIdKo3AfglICU5Qbw3L3D7RrXCPI2hwKZ22do8I/cDlao
         yyaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802193; x=1797406993;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRig+OwQcmVsTqDESzSzNRrNnzv2NZmwo9n6n5s2KsY=;
        b=C+qbQuHY936WirYqsYjrB2ukV5MA2YVKvJDLU74MQngfTscXO6oxc1V0jnyRysgiAO
         HzSxthB99WKzLswkTTg+P6b5HgBtTG+nMinkOr+cOdYRRJcVZorZT9OonaIqF1lU/Tb9
         Vb2PZKoZJDegmhxNb8FgebNoG6CmnNGO6fN0XxktVvj/1L21F9ndu/YtjegrsUkkrmAq
         0JMPhkD715qSopyjWVw3aimNmtXraJBukTgGZ4RTvBSitd0WBm2Kk6yaJ0RkQ+Cldt8N
         8PyMR7Rmevvj+fIC4vdMGOgURlBBB80k7Y4a8NIYOtygVs24IrMI4hIHGQzGvLnuXuan
         /BSw==
X-Forwarded-Encrypted: i=1; AL+hErEJle3fLj2Lb+MSHm+PMTv9noO8Dnl0qASf/2xdmOMbFrp+2oNqmGmYhQlSBlolzwe/yVa+r/216Mz5OytKOflayWc=@lists.openembedded.org
X-Gm-Message-State: AB4q+uHJBY0Nsd9NSSyCL2iRyzJwDApQobzIKml1qyLPYlfs1SXWPo7x
	wlt1LPR5QNawd19IjPxjx7sSglejmVRCnlnHehblubZ/y/IGeZFF5SwghBer2BzqYUZIlC1eTcJ
	/F3UTB1+mg07NyB0PouH029zjrp3XaGU/luHaSYhiCU/omIBC+RUl68koKIIj7I1SOOxzpGl5+u
	vI9POC3Msu
X-Gm-Gg: AZFdTZcYm7u4NKUNu5jxeQdEfvw1Gjk9b/A2Kjwsbc0euBclHcFB/jqyVWk7laD5qdj
	8G1ZTONKivS8rSuwajqxneokX0U+C87WvKdTpmzoEBInvuMiXIdbnvKigjrh401UDttD+tDHUH0
	ch8l16ujSPZ/nw9hs7m03nO+vHt7sD1ra5/zN47BMXdB14f1GI1AelcdX0/UhhsRlY7vYgm6vfY
	SWqlvxliwWKwZ8u+Mp0kUGF3QNUkmHCejgNzbZrjB1WHGX1nSD+KpRhsqqjrKSF4fa/FdHuVXjM
	AXZrnfpVZPZ8zK3HnEx5PIg6JAXw1Y/f7/iwLj5kLD8i8ncshp0Jn23ynedzhAXijdHLOiW68uv
	xn/ORYkSq5OQiW3g2H9nLQX70yVEVcy6Tmu+Iy1on+Z1O9cgMw2C+DStz5waZZzU2xhsfh9nHeC
	HI0dNX3bUI24GIjY3716Bh71bVYhoUBGNCZzwK3Hzpxg==
X-Received: by 2002:a17:90b:4f91:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b86f367018mr2401081a91.51.1796802192794;
        Tue, 08 Dec 2026 23:43:12 -0800 (PST)
X-Received: by 2002:a17:90b:4f91:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b86f367018mr2401048a91.51.1796802192064;
        Tue, 08 Dec 2026 23:43:12 -0800 (PST)
Received: from [10.133.33.45] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc76ef70sm1139275b3a.46.2026.12.08.23.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:43:11 -0800 (PST)
Message-ID: <5863747c-ce27-444f-8d49-c7938c006e6e@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:43:09 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-oe] hostapd: enable OCV, 802.11r, 802.11ax, and 802.11u support
To: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>,
        openembedded-devel@lists.openembedded.org
Cc: qli_sdc_iot_wlan_host_oss.external@qti.qualcomm.com
References: <20261209073136.3957223-1-pengfei.zhang@oss.qualcomm.com>
From: "Miaoqing Pan" <miaoqing.pan@oss.qualcomm.com>
In-Reply-To: <20261209073136.3957223-1-pengfei.zhang@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX0Ng+kQw9jmKj
 1KwyCtMxQ/n7Ifqtb2P5BTpiXs9k338rWiLHpbSuUBPOC22pNmzP4HmL3NF9Uwx2WeuSJtRY1Nd
 WDuoJQPT8JVdR/6dgQdbD23DnYeM0WyKJjqVepH1ZPNMH71WC7atK1jA8lQN+lPmwdy7nQBDTCs
 SoiUgUeO8TwI5Ckhr39dYEVtM9om8MPzy9f50+PnMalobWl3itRLLDWrZ12h3M9Y0AL+tj3ZDyI
 NL6oAB/vpJ9nnAJ6LPnZ5m17eJGa4o9QDz+995OARIpDH1iShvBUWHMB0b0FdAt2CnUA/V/Q/7i
 ypltVgYT28072B3Uacn2NCSQ1waj1l9s7qDba99CLWXO3+LGHAvxoeuIFJSZZiSMDqHwxSF0DGM
 BfidunOHyumnLuefCcnrdZln6e5OTCcwglzR44lrRFjv892i1zMAUcw4fgJoDT8JLNv1JfuQH6o
 VJSGA9nrE4kcsKidoHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfXyPVHFCmz+Cd9
 2gLxe4M2hJP8sUFy0dYk0C+be4dySrcFePGBznLWiZ8sI8Y0OmesAbJNqVtDJwByiWvhTPPxSiE
 Hx5FI9+2hmNcb97+JwdHdjjhG90dFE0=
X-Proofpoint-ORIG-GUID: u_pqaw2IZuSPc5DerZpZPooZoSmJY-7e
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b190691 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=mtLeTWuCrD1OCrOLklEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: u_pqaw2IZuSPc5DerZpZPooZoSmJY-7e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1011 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090027
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:49:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134253



On 12/9/2026 3:31 PM, Pengfei Zhang wrote:
> This patch enables the following build-time options in defconfig, all
> of which have no runtime impact unless configured:
> Operating Channel Validation (OCV)
> Fast BSS Transition (IEEE 802.11r)
> High Efficiency support (IEEE 802.11ax)
> Interworking support (IEEE 802.11u)
> 
> AI-Generated: Uses Codex
> Signed-off-by: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
> ---
>   .../recipes-connectivity/hostapd/hostapd/defconfig  | 13 ++++++++++++-
>   1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
> index b8745024d9..c9dfc38488 100644
> --- a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
> +++ b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
> @@ -46,6 +46,9 @@ CONFIG_IAPP=y
>   # WPA2/IEEE 802.11i RSN pre-authentication
>   CONFIG_RSN_PREAUTH=y
>   
> +# Support Operating Channel Validation
> +CONFIG_OCV=y
> +
>   # PeerKey handshake for Station to Station Link (IEEE 802.11e DLS)
>   CONFIG_PEERKEY=y
>   
> @@ -130,7 +133,7 @@ CONFIG_RADIUS_SERVER=y
>   CONFIG_IPV6=y
>   
>   # IEEE Std 802.11r-2008 (Fast BSS Transition)
> -#CONFIG_IEEE80211R=y
> +CONFIG_IEEE80211R=y
>   
>   # Use the hostapd's IEEE 802.11 authentication (ACL), but without
>   # the IEEE 802.11 Management capability (e.g., madwifi or FreeBSD/net80211)
> @@ -142,6 +145,9 @@ CONFIG_IEEE80211N=y
>   # IEEE 802.11ac (Very High Throughput) support
>   CONFIG_IEEE80211AC=y
>   
> +# IEEE 802.11ax HE support
> +CONFIG_IEEE80211AX=y
> +
Since CONFIG_IEEE80211AX is automatically enabled by 
CONFIG_IEEE80211BE=y, there is no need to set it explicitly.
>   # IEEE 802.11be EHT support
>   # CONFIG_IEEE80211AX is mandatory for setting CONFIG_IEEE80211BE.
>   CONFIG_IEEE80211BE=y
> @@ -157,6 +163,11 @@ CONFIG_SAE_PK=y
>   # code is not needed.
>   #CONFIG_NO_STDOUT_DEBUG=y
>   
> +# Interworking (IEEE 802.11u)
> +# This can be used to enable functionality to improve interworking with
> +# external networks.
> +CONFIG_INTERWORKING=y
> +
>   # Automatic Channel Selection
>   # This will allow hostapd to pick the channel automatically when channel is set
>   # to "acs_survey" or "0". Eventually, other ACS algorithms can be added in

