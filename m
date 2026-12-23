Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6610.1798015227316561279
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 00:40:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Ibg9FShY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=cg1FcHpu;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pPGG2805074
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:40:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uZKyUrdvWctIukfBOjn1NL22fMbnY6ZDnRuNvsR4gKk=; b=Ibg9FShYfQv4bu09
	woCNoOPCFuTrglQCdFiwVrd+AM/dQCOmzJwq5G3M8W2XCmqYxFyXkdUpSJimfFea
	oFTHkXCcLF2E8rBMqPdlMbBbqBuFEBXqu2svict/JGBr6qMJMdXJk2iKAttAStQh
	ajgmEJ7gjDWLfdUk7d6XsjbbVBkUb/o+4nMnvLhg7i/IUcFY279ptpQHFjtYQN6G
	5D1XnNaKwe4W7JL9KbyyAl/WuLWUhDPryrUBpQti0dfGZh1ZKYBRZQWPSBMO7fmO
	cedipdKtf+yeLPrZrpPO6rASX9kSUxXNDFuDFwCa3CXMCU/CzAzY0p3YviP+zVql
	/2de2w==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s0fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:40:26 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b8e33a8047so24829447b3.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 00:40:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798015225; cv=none;
        d=google.com; s=arc-20260327;
        b=p8dUujn6HJfTFyLL1xj7hTrRtpb+xxKG9P3C3OE0smk1DCIUtBvxw6et/4wDYHY1kj
         5QEBgyGbdlKBGStqUHRGYYYh7/upc05uqoOFP69YDWTa9k0TvkQzot+J+SNlctWc+GNK
         EbD0W0I6g1a5TbMLW54Wrc/3gil/H70NVc6K+EUxqcLWk5h67sW8Bi7NV3ZcZbfAHL+e
         STtZj3hUGJBZThWcHAnOH9V6fKNoS/7iLQn4W4LglYrwXxPhzBZPlUECyCI5GEdLwyLj
         u362D2I2DJ9za2XhgkLKZDH0TZpMtxaP7ASlUmHZsGE1VHCMr/AngbQRa9IN6yi8J1rm
         BFxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uZKyUrdvWctIukfBOjn1NL22fMbnY6ZDnRuNvsR4gKk=;
        fh=B8OgNrAPKFoGu3L+LqCtF7j7FRsB/5KMJT+2dv1jVR8=;
        b=pjGdLT5FGwTYWUI60lWNFMQbMCxBMFQyETKVXTS9uN8O/hq8yJayOc6tUWYKUW/UDK
         l3oOEuIurecTAJ4TZs5pjwjPbd9SPfX+wFp/mqH0FMXdjVJd3FPZM0gjwc6+IRQF12vI
         IX5JUtICuiJ+neZ1BcGM8E9afjqwosvRk9n1J8GVlgk0jXG8BCxazOiyVXVWo+nd90xl
         UnBBshOZiW5znSlv1A9d2AQox5KfN0pqbLaB0zvI22QNrQSlaLnkNZbY02upkF2ueoPY
         WLtlvbHJfCMPjx911RT269Nk3J9QwQeq205lnqV+EiazdKAjCgoeMm/oH+QBtfY9Dc2V
         O2oA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015225; x=1798620025; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZKyUrdvWctIukfBOjn1NL22fMbnY6ZDnRuNvsR4gKk=;
        b=cg1FcHpumNAloQORJrhhctN1HtJ2RomRsb2ExlYp4NtVRRw9a7636coVbsIV7E9Y0w
         8iXnb707c5h7KU9yweN5JhqVm/dWg14lXoJZgN0w2catRWmcGoKj+4fTrYDeHX9wOwGD
         tnafUT9voLG5sHVCzDIVsdwe6BLgrnWbdxorx9hrRxndDAt8N0Xdfp2DxWnj3N/fAvox
         rL5qAwNb9825fRWg0s9uRw715PtPTnIPnHfwzeMpDAAq3IlkwQGBHzLe+iFddSUKOv9a
         6CQfRm0kb67s2Hpns5vFHnnzIzYrbjeQOMns6cCf1lZHAMiQw42N0FYJRuHjuCV1eL+L
         7rjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015225; x=1798620025;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZKyUrdvWctIukfBOjn1NL22fMbnY6ZDnRuNvsR4gKk=;
        b=oL9ynJQaHSYqelhDV2JdmJtWyijbrTmhk2GHWOADr4vJXoFer9fcGEu1TONKuNzzlK
         N5guVRXd1SQb9NzP10P/36I+ley+sEds15POrqe4LKqqHw6RRhV60mS1+NymZOwpu/qf
         X1TAgwQFgKlHpP6hDNXfl1v2/oSvwycno8h8aWXgR1gXeROp3TVZem84o89d4PS8Wc1G
         e1remaRNjxlPLdJGd+hDck2H/AHI5zpy7LMY0QxCX8vy5jmkuaaMaMIFxGdkuMzI5o4r
         ruYut7uKfHfGMKvk9msfCviXWu3vMctZ5jdUfuanMA6ig3rapt2MMicpRkTQiwm9SqIg
         IjLQ==
X-Gm-Message-State: AB4q+uHHRG2RkkBwXLWl1kameC2QRM3twivl6lhFG88CzNtfgjl/j/Pp
	XRfw31RkUrXQP1lpM1acKg3AFOXVCiek35+CjY68gdth/WDAt6uziJ5NE6o8wd1fLHGoB06ttVk
	Wut6RMGdV+XZzPcx4jXXgXtS+cVb0y31+cltdpG7hOtwUX7fQVwExt2zoc1yT+nSQsllbi+tNnK
	XTyysWNv+TtLp+Vf/FprikefVobM+hcCJW2tDJ11DldR9frURFK/owVRizrgr5zTKMwH2uohdm
X-Gm-Gg: AZFdTZcb8MZr2ptIzyur6CODPmVzM1unqMWs4/fQnUS2fTzBlDgMpA0lQnIki0fW7x6
	g+ei33IS8d9o0Kbor1o3nmBxxbEsJwQ2jNn27FoAtKj/npJ1pRi8ew6tAclPOUNTjT0dQDLaLtn
	9KgqLi6FX4HBR1cT4TNOcmOt6aiNhzbTGTYxL6cE91CqANrXdL/H/7bPA3GsQNgiCC9RBY
X-Received: by 2002:a05:690c:c10e:b0:8b8:eff3:b3e3 with SMTP id 00721157ae682-8b91931428dmr18096047b3.50.1798015225566;
        Wed, 23 Dec 2026 00:40:25 -0800 (PST)
X-Received: by 2002:a05:690c:c10e:b0:8b8:eff3:b3e3 with SMTP id
 00721157ae682-8b91931428dmr18095947b3.50.1798015225141; Wed, 23 Dec 2026
 00:40:25 -0800 (PST)
MIME-Version: 1.0
References: <EA3PR07MB23181319575071969DA93C0C058158A@EA3PR07MB231813.namprd07.prod.outlook.com>
In-Reply-To: <EA3PR07MB23181319575071969DA93C0C058158A@EA3PR07MB231813.namprd07.prod.outlook.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:40:13 +0800
X-Gm-Features: Aa3M54rbi_Ov9MC695xXxB2IX8dXEhnRzbiXZiI5FM-zKACkjjviVlun3zkrwJU
Message-ID: <CA+s=J=y0a1E6J+bu0kxfNX+vM9bR6T-JA2X0EFOqLd_hEbzaCA@mail.gmail.com>
Subject: Re: [oe] [meta-xfce][wrynose] Please backport 175d2fca (xfce4-panel
 build race fix)
To: eric.schikschneit@novatechautomation.com
Cc: "openembedded-devel@lists.openembedded.org" <openembedded-devel@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX9JzQCaPlkYUN
 VBot8S3Zs6Sz7XVVC76Oeq68YPxAHS+9h5QsDl/HFZE89hNPscZEKv4bwY5mVsRPExAPYSr0nsn
 GW0Fd73W5poNDt8FgjrI6pG6Zi1jdWV6KlOwcKZdPS5OL6aqfETsEtsROoNA2JroDVC4XEVmsgH
 tYGEhhppR9Vct6KH+ACG5pF/qUr4uTUKWSQ4U74BpEiyp10LUAj7514tNCPzRrZeeVjL8LxPu8s
 fqB6BPimBbAt9EIPXrHW+hU+Zit4ANGKhQXs/K8TjBwI7jGaetb2g7ieFPJfwlogv3gubupHrRJ
 hcVgnRtDX9rIBcUkfJhrYkf9pdFRDEieBGmo41Qzam/sU4U3J10jjuASwq4mlAhKMBjHlnPIulm
 oVDT3DDjCQSGXwlp4irq1EQbpcktAdogyWdtY5oGKNcxoS+rAda9ceJMfJXOvodfblH/F9caLld
 1Mpk/Us1ztmtHjRC3DQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX6xjIuxLVTg3M
 uSNNuRFvywyBip8/Z8wHUAaeHYmDUNQZZRCwMBBZVRKR2U8+TfWCXIWxYp1AvMTB3/n6tkPlMKA
 gvOZOhIk+4Tfes3qjpWXwoLh9J0wpWo=
X-Proofpoint-GUID: 1khURLqpn2pdswyh2MtG1WjA_AXyFe-z
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b88fa cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Q4-j1AaZAAAA:8 a=HDmxMx0niRB1k1rzNw8A:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: 1khURLqpn2pdswyh2MtG1WjA_AXyFe-z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 08:40:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134953

On Wed, Dec 23, 2026 at 7:20=E2=80=AFAM Eric Schikschneit via
openembedded-devel
<eric.schikschneit=3Dnovatechautomation.com@lists.openembedded.org>
wrote:
>
> Hi,
>
> Could 175d2fca5e "xfce4-panel: backport patches to fix build failure" be
> cherry-picked from master to wrynose?
>
> wrynose is still on xfce4-panel 4.21.1, where parallel builds can fail
> intermittently with:
>
>   libxfce4panel/libxfce4panel-enum-types.h: No such file or directory
>
> This is xfce4-panel issue #969. master got the fix in 175d2fca5e and
> later moved to 4.21.2, which includes it. wrynose has neither.
>
> We hit the failure compiling common/panel-xfconf.c at -j 20. We were
> carrying a local patch at the time that ordered the header for some
> targets but not for libpanel_common. The upstream fix covers that
> target too, so we have replaced our patch with it.
>
> The commit cherry-picks cleanly onto wrynose. It adds two upstream
> backports (c259dfbb and 151fec5f), which change meson.build files and
> turn libxfce4panel.h into a generated header.
>
> With the same two patches applied on wrynose, five clean xfce4-panel
> rebuilds and a full XFCE image build passed at -j 20 (aarch64). The race
> is intermittent, so that is not proof, but we have not seen it since.
>
> I can send the cherry-pick as a patch if that is easier.

Yes, please send the cherry-pick so it's not missed.

Thanks,

Anuj
