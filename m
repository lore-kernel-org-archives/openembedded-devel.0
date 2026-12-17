Received: from cetc.com.cn (cetc.com.cn [220.181.39.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14549.1797485193888695679
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:26:34 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: cetc.com.cn, ip: 220.181.39.39, mailfrom: chenqi_hycx@cetc.com.cn)
Received: from mail.cetc.com.cn (unknown [123.125.172.206])
	by mtasvr (Coremail) with SMTP id _____wAn1LnecSNr9NkAAA--.3379S3;
	Thu, 17 Dec 2026 13:23:42 +0800 (CST)
Received: from [192.168.31.243] (unknown [123.125.172.206])
	by front01 (Coremail) with SMTP id C6CowADXC9d8ciNrbqUAAA--.936S2;
	Thu, 17 Dec 2026 13:26:20 +0800 (CST)
Message-ID: <add65e3d-87b6-43fa-8273-9ac9c00c7665@cetc.com.cn>
Date: Thu, 17 Dec 2026 13:26:12 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [oe] [meta-oe][PATCH 08/13] audit: Upgrade 4.2.1 -> 4.2.2
To: raj.khem@gmail.com, openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
References: <20261204183211.546018-1-khem.raj@oss.qualcomm.com>
 <20261204183211.546018-9-khem.raj@oss.qualcomm.com>
Content-Language: en-US
From: Chen Qi <chenqi_hycx@cetc.com.cn>
In-Reply-To: <20261204183211.546018-9-khem.raj@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: C6CowADXC9d8ciNrbqUAAA--.936S2
X-CM-SenderInfo: xfkh015lbk5un06fv33fof0zgofq/1tbiAQYECmsikFARtgAAsn
X-CM-DELIVERINFO: =?B?JLD7rKc9tbm9bwt5VqgwP2Pu2dSP9LtrOQxHOAXUJl/eWtrOBydmTZkAAV6p44o2Ir
	PoODkXvEA96EkWVMgXpQVgXWZJCm556k3Z3FFCxc4IDbvNAi00Rk2RGGcwUmeWFC5QoZ35
	7NIx5+ffN0h4BZrcx2B2I+anNDsKz31YLIfVD6m7bK+L467DHaANk47ixL8NZA==
X-Coremail-Antispam: 1Uk129KBj93XoWxuF45AF1kCr18WF1xWF4xXwc_yoW5WF18pr
	saqFWUtr4Yy3WxZwn7CFyUWr42grZ0kF15Crs8Ar10vFWkuF18Gr45ZFW5W3yag3s0yw4x
	Jr4qqrW3Ja4kuwbCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_GrJv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYr7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2
	z280aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0c
	Ia020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_
	JF1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67
	AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUzXo2UUUUU
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 05:26:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134532

Hi Khem,

4.2.2, compared to 4.2.1, introduced an incompatible change for Yocto:

https://github.com/linux-audit/audit-userspace/commit/3a0f32a827d9bbec0561851fea935b60e8de3ab1

It requires:
1) All parent directories must have no group/other write permission
2) No symlink in the path

The second one looks easy to fix, we conditionally use 
/var/volatile/log/audit or /var/log/audit according to 
FILESYSTEM_PERMS_TABLES setting.

The first one is the concerning one. Our /var/volatile mounts as 1777 
which is tmpfs default.
Do you think we should change in oe-core to make /var/volatile mount as 
0755 by default?
Any other idea?

Regards,
Qi

On 12/5/26 02:32, Khem Raj via openembedded-devel wrote:
> Remote TLS connections now reject peers that do not select the
> configured PSK. libauplugin uses a new saved-queue format and migrates
> old queues automatically (records may be replayed once). Fixes
> dispatcher and listener startup, V0 dispatch truncating events, and
> rejects malformed GSS and remote V2 frames. Adds Landlock audit types
> and fchroot to the syscall table.
>
> Add UPSTREAM_CHECK_GITTAGREGEX to skip the beta and old audit-* tags.
>
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> ---
>   .../recipes-security/audit/{audit_4.2.1.bb => audit_4.2.2.bb}  | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>   rename meta-oe/recipes-security/audit/{audit_4.2.1.bb => audit_4.2.2.bb} (97%)
>
> diff --git a/meta-oe/recipes-security/audit/audit_4.2.1.bb b/meta-oe/recipes-security/audit/audit_4.2.2.bb
> similarity index 97%
> rename from meta-oe/recipes-security/audit/audit_4.2.1.bb
> rename to meta-oe/recipes-security/audit/audit_4.2.2.bb
> index 4a764a1257..c7bf65ddd5 100644
> --- a/meta-oe/recipes-security/audit/audit_4.2.1.bb
> +++ b/meta-oe/recipes-security/audit/audit_4.2.2.bb
> @@ -12,7 +12,8 @@ SRC_URI = "git://github.com/linux-audit/${BPN}-userspace.git;branch=master;proto
>              file://auditd \
>             "
>   
> -SRCREV = "00659601cc23dc243bb0f451977636ff77fcf80f"
> +SRCREV = "6926b5ae987e6d2c8873b3e0fe55496db3eea98c"
> +UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
>   
>   inherit autotools python3targetconfig update-rc.d systemd bash-completion
>   
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#134046): https://lists.openembedded.org/g/openembedded-devel/message/134046
> Mute This Topic: https://lists.openembedded.org/mt/122596216/10573603
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [chenqi_hycx@cetc.com.cn]
> -=-=-=-=-=-=-=-=-=-=-=-

