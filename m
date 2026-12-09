Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5163.1796802245925257651
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:44:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@qualcomm.com header.s=qcppdkim1 header.b=MkMDFlf/;
 dkim=fail reason="dkim: body hash did not verify" header.i=@oss.qualcomm.com header.s=google header.b=BWJPVY3x;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: pengfei.zhang@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGoD1467410
	for <openembedded-devel@lists.openembedded.org>; Wed, 9 Dec 2026 07:44:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mG74drory/jFpPNLbXv8YOd3P6bKPrIDPpJ7z1RXiKQ=; b=MkMDFlf/R6X0nehe
	rpZ1XhR8B2Oorh72BOg7XxscVYszcHE/DULJsBiHXVdBMujWFg2Q74okLITnBdEQ
	xb7+0R3uOipa2c8RHIxvt9yURKLV9nrDPx7tE0YkuPwR/QkcVkeWBjxXhu0wG6k4
	L3f32ceEbnzzszQJSg0Ka8+UkD0G7KuHDN7Qod4yfv72d1qclwzFthAFGsKsb5e3
	zqMs60p8O5y541PRls9gsngdmp3hCoDCI0UwQhWnDAhDbbS0MbNV3agLonRyNTuG
	rDrqd/4KiOt6x+N1+EHhCMsCV0Po1+dZtWd678dCb8DADUkUa12DPesjinkGopw6
	neNX1Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerera9hq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 07:44:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso595547a91.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 08 Dec 2026 23:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796802245; x=1797407045; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mG74drory/jFpPNLbXv8YOd3P6bKPrIDPpJ7z1RXiKQ=;
        b=BWJPVY3xEBKPvP6L4KcPR9m6fs9Uvah/8U9mdQLdYowOzUih3bkF/zpMBYqoUA6SBA
         egeqotWTmv3+GbgrD9dMg+OxqrQ1urxZiYM7y7M/O+XpFCeLz+yBmnt8Nwty4/+86ObA
         UWr0oQwRDNK/M3mWkCrQQZ4oscQ8cE7eyDJU1+FfMBXcG+6SJ9XiguvXcUQHYRG+VoOr
         Zwm1CfzgPjBYNQaxf324JbZkqw6+arrjma87GtIL16GHd/rgJGH5iYlyNfZEg979V4NO
         Xazm3Pfn1gEVkrf3D22G8YFLF5QGxfphWt4YxhxbAyIj94UFrmeEojff23kayk/DeS57
         8XMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802245; x=1797407045;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mG74drory/jFpPNLbXv8YOd3P6bKPrIDPpJ7z1RXiKQ=;
        b=IS3zC1OUzNFj6HkXG8/5d/V1d83qPk+/9GN3pM8zDhw56ObuaMtNwU+Y+sMvHZJVzT
         6JqnMRLoJboybQz/lcv7JSjdZoOgUyG6VnKkFGM5H4izftAaJfbWs0cSW6+VX8Aa1vHT
         o/0rk3Wv6xKOBw6wvgfmpUWLrbIaKjPd7mjjsRLvsoDwtEKlty6m/ZQWrvNk4gFMVfof
         30W9HGftEqzVTedwqhn3C/ftXojDRjupFxmEPFd4bPSWtSxmgyjlGzm/FzLk4CTl4OhU
         R9hu/BiuXclEN3jYoQ2JH76Wet0Ohjm13fff5sNZVve4yXEskoqdOdT7aBHG1jHgGH97
         Zxag==
X-Forwarded-Encrypted: i=1; AL+hErEL+l6fJS49lNGouzC2paUO5dpRFCpJ9p918OlzQ4BFIPR7J6N6g1q2E3G53SPXIawi2knnqdeASRZ9MY1CHk5qVEA=@lists.openembedded.org
X-Gm-Message-State: AB4q+uHTK+d2pSo0u0j+nO9F0yIugKDKtz9wZmY14MPTrqHmDea1Jled
	3A0mbKrCFstVBmWnZPKnRjqx0/l9M9D46hH5k7+WHwJzo8+31h+SKnhidIGgBae+yw2FABvhzp4
	O7DWD4UZPFD2SaAgG4z0/JCApyZZTcADa6kf1r+N9SVNVj4J/nwginxk0ThgwAsbtJdMXoKPG7Z
	bhsTi7PHiv
X-Gm-Gg: AZFdTZfyA29pw+wIHgPkBmsA8qloNbOyPWz8yrUu3VdM3d+JkMU91R1LJNRnisNbuja
	HU1EP5+KMO9h8uWMz2nscv2a9oHTm3Pmp7GjiLGlRyrBK3YRECnzrIocsly7xt7LCotUL8TBskb
	JX5ILUYOVBJgugmiTSQNzAeGK+W/gy/xOEKf1WaXUuW2cq0rW45MtXwjPIlxglBkq1cbJ9YvDvy
	/giu9Vtd6AfCSGkfrlE8arltSWOWosPT0Bjt7+HfIZ5Vck/5SrfjYrJgHnviv4kkxwFAiRBTQXL
	5E7a9a4XIRErsTppSsctN8dmyCkWlIX0Si+ofpE75KHXH6yYd5hJF0gvTG62PMZnN7qkC1t39gO
	D0EnwpuKc5+cJVZLRVtOxuCu8Xu391vEmBfrkdPbfayyMEFs8IvzfeciXC+ju+wX4XEKyL0j/m0
	PR8Xb2exzrju1rWSHqUyV+gZvvg+aQiNU=
X-Received: by 2002:a17:90b:28c8:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b86f6ebdc0mr2349743a91.25.1796802244681;
        Tue, 08 Dec 2026 23:44:04 -0800 (PST)
X-Received: by 2002:a17:90b:28c8:b0:3a4:6f38:f2a2 with SMTP id 98e67ed59e1d1-3b86f6ebdc0mr2349725a91.25.1796802244222;
        Tue, 08 Dec 2026 23:44:04 -0800 (PST)
Received: from [10.110.124.17] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm914474a91.16.2026.12.08.23.44.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:44:03 -0800 (PST)
Message-ID: <f19620f3-ecde-4510-bfb6-30be5c786d69@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:44:00 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-oe] hostapd: enable OCV, 802.11r, 802.11ax, and 802.11u support
To: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        openembedded-devel@lists.openembedded.org
Cc: qli_sdc_iot_wlan_host_oss.external@qti.qualcomm.com
References: <20261209073136.3957223-1-pengfei.zhang@oss.qualcomm.com>
 <5863747c-ce27-444f-8d49-c7938c006e6e@oss.qualcomm.com>
From: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
In-Reply-To: <5863747c-ce27-444f-8d49-c7938c006e6e@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX4ZvK6qGYmNjl
 wF/46CEK+LVUdttGDyF//mYQNTcTqnYDHZacu0/WHXm80tAZ5MPLdv0mI/6DSRr9J0Mr5Mtk0RZ
 /VLzQCCGRXk4+cdZ0WjOB+Mi2hxZ+JBS80qevFg16vOH7BK6xkmAdAFDbW0JHNUkKZopHZz1UA0
 OLW2IMgyjbnvoNNEDmVkrOYu2V6wyA3FEPb+FgkADCDFMS3wbakA4fxprTBYQ2mp8xr9ESaNAEb
 9grTYCZrGA1T3q1kWf2RfZcDpk146wawsZG5nW57XI3BLJg6ICEimrci2V095jabXcjnvY66wmr
 cNkuKHUnOBOL3E1YX/Pk1bummozxohBU/+QHm7zbaB9u4Am79EZqoFqqJ3rb90jz0lFPUwIrn1P
 iBXMg2ZV5DE+S+88b9JBKLn0qLU8CBehqAdT071pxV9jC2idjEn0kYqCfOuxDJXuEzzZK6JVbZ5
 oIJJXyZZ/6EOMtPz7nQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNyBTYWx0ZWRfX+2nmU1f/nKJH
 R30MGW/RPdFaiOmbbr9lvJkfvQJTmpszco1JoKxWRxAUxvnFQ4QSGGFIz2Oz/qAvfwDZ5WHdhmT
 viImo0W6rADuLlOpUitqVzEcqCsOJ/g=
X-Proofpoint-ORIG-GUID: kbG5Js4sGk01mTIQZQkp0COaD1KeKQ2W
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1906c5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cHnA7wj4EQv19gOHD24A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: kbG5Js4sGk01mTIQZQkp0COaD1KeKQ2W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090027
X-MIME-Autoconverted: from 8bit to quoted-printable by mx0a-0031df01.pphosted.com id 6B97aGoD1467410
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 09 Dec 2026 08:49:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134254



On 12/9/2026 3:43 PM, Miaoqing Pan wrote:
>=20
>=20
> On 12/9/2026 3:31 PM, Pengfei Zhang wrote:
>> This patch enables the following build-time options in defconfig, all
>> of which have no runtime impact unless configured:
>> Operating Channel Validation (OCV)
>> Fast BSS Transition (IEEE 802.11r)
>> High Efficiency support (IEEE 802.11ax)
>> Interworking support (IEEE 802.11u)
>>
>> AI-Generated: Uses Codex
>> Signed-off-by: Pengfei Zhang <pengfei.zhang@oss.qualcomm.com>
>> ---
>> =C2=A0 .../recipes-connectivity/hostapd/hostapd/defconfig=C2=A0 | 13 +=
+++++++++++-
>> =C2=A0 1 file changed, 12 insertions(+), 1 deletion(-)
>>
>> diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig b/=
meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
>> index b8745024d9..c9dfc38488 100644
>> --- a/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
>> +++ b/meta-oe/recipes-connectivity/hostapd/hostapd/defconfig
>> @@ -46,6 +46,9 @@ CONFIG_IAPP=3Dy
>> =C2=A0 # WPA2/IEEE 802.11i RSN pre-authentication
>> =C2=A0 CONFIG_RSN_PREAUTH=3Dy
>> =C2=A0 +# Support Operating Channel Validation
>> +CONFIG_OCV=3Dy
>> +
>> =C2=A0 # PeerKey handshake for Station to Station Link (IEEE 802.11e D=
LS)
>> =C2=A0 CONFIG_PEERKEY=3Dy
>> =C2=A0 @@ -130,7 +133,7 @@ CONFIG_RADIUS_SERVER=3Dy
>> =C2=A0 CONFIG_IPV6=3Dy
>> =C2=A0 =C2=A0 # IEEE Std 802.11r-2008 (Fast BSS Transition)
>> -#CONFIG_IEEE80211R=3Dy
>> +CONFIG_IEEE80211R=3Dy
>> =C2=A0 =C2=A0 # Use the hostapd's IEEE 802.11 authentication (ACL), bu=
t without
>> =C2=A0 # the IEEE 802.11 Management capability (e.g., madwifi or FreeB=
SD/net80211)
>> @@ -142,6 +145,9 @@ CONFIG_IEEE80211N=3Dy
>> =C2=A0 # IEEE 802.11ac (Very High Throughput) support
>> =C2=A0 CONFIG_IEEE80211AC=3Dy
>> =C2=A0 +# IEEE 802.11ax HE support
>> +CONFIG_IEEE80211AX=3Dy
>> +
> Since CONFIG_IEEE80211AX is automatically enabled by CONFIG_IEEE80211BE=
=3Dy, there is no need to set it explicitly.

Thanks, will update in v2.

>> =C2=A0 # IEEE 802.11be EHT support
>> =C2=A0 # CONFIG_IEEE80211AX is mandatory for setting CONFIG_IEEE80211B=
E.
>> =C2=A0 CONFIG_IEEE80211BE=3Dy
>> @@ -157,6 +163,11 @@ CONFIG_SAE_PK=3Dy
>> =C2=A0 # code is not needed.
>> =C2=A0 #CONFIG_NO_STDOUT_DEBUG=3Dy
>> =C2=A0 +# Interworking (IEEE 802.11u)
>> +# This can be used to enable functionality to improve interworking wi=
th
>> +# external networks.
>> +CONFIG_INTERWORKING=3Dy
>> +
>> =C2=A0 # Automatic Channel Selection
>> =C2=A0 # This will allow hostapd to pick the channel automatically whe=
n channel is set
>> =C2=A0 # to "acs_survey" or "0". Eventually, other ACS algorithms can =
be added in
>=20

--=20
Pengfei

