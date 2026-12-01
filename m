Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7292.1796116957637936376
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 01:22:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=I+XIGd03;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: windriver.com, ip: 205.220.166.238, mailfrom: prvs=67958a462f=poornima.lokesh@windriver.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12JE7O1631717
	for <openembedded-devel@lists.openembedded.org>; Tue, 1 Dec 2026 01:22:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PPS06212021; bh=KUgxgh7MgXN05hg3ShbE
	CyhgC0rGbLdG5yTR4eGqdw8=; b=I+XIGd03ZMTXoFbCrTwkM/Smnv2L+BjCf6Fe
	aZwcSVc9pyWxTS/c81QPkLL8iFgH9JjbtMg5UmKUlJyCdYNRptPppqzJajJ2c/6E
	AyNKZyetQewgLpuBJqHCm86eugk2KtWpad8rGO14p6+ezk8V6AKFXsT90KsGo6Ng
	bVcRlevANQ7pumgB+bK6wr4xwLhLCowKydgi8J6V6FQs+hZH9ZNqGebkPqDEGG/4
	5TBmOB414dOJVumZExofni8h68CwRS2W9aOUdl6nYt0U+hzSO629VQqnkV6mxOaA
	yUlh7ysQaAiCbcrHIqGfTgxGNG6SlofA2GbTwNj3LJC7+kWnbQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11020093.outbound.protection.outlook.com [52.101.56.93])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhv184-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 01:22:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UD+qbOHDAIgrJd2k0WztM+5R2CCKmWgt4sdPlq0CvOdaT7UpspN9C4Ews+IL5qVe7vV+3N+QLUfZMg45+JzhpZb8ork1hZ9i5XUnMMwncy2tB9B7LVV6NZ8wBl2ftANLBfYg7JpncpiL9vUtdvJQw1pNQO/+H94UX8PeS+nbJ6Ufm1zlVrBwLt0HecV++9PsnyI6eijPCH81HtaOWdI4STml6TDvn4srXlbLqrJ8zu5NAjGkRy4t+ua4Ev0G/fpSr52//br0tpYRPZMvqC1nM/7ESzKLaZOrtRDXLiu6TgYXQXJBCbCTmFciKCJKuG2Z8MueYradxvKwWCZpInAuKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KUgxgh7MgXN05hg3ShbECyhgC0rGbLdG5yTR4eGqdw8=;
 b=pc1t/Vxu2VyZdBReRNHni0eZ8G+HuJNQU0kd6MlAw7EJ70cWaP37fB9zC2pxx9y9acn0XXxvreyPcMff3PzgJfQSxZYJJEZJihjsbv86dwghyj9pnDcPHMblnFm54KAyo1YdeVu8GpSpx+n2bgCnaIQWlW7ZhaGvxyfbEww9Z2vYUp2p48eqvGY42AOZm4r7+IKkvooJOCAz/3ZHxkMEvGoaRfaNXmYINmJVvaNZGL0Hya1CeA9nDplKHZ1LoU+KkMHp0hfRmBOJ7kdA8OBosT23amM3mGOSHScadvHkrgE4axtkxsOiGao/NIrLrpVHENbD1NOLukHQRsBfobEmkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::84d) by CH3PR11MB8361.namprd11.prod.outlook.com
 (2603:10b6:610:172::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:22:32 +0000
Received: from SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e]) by SJ5PPFBBB839A03.namprd11.prod.outlook.com
 ([fe80::a244:ba7:ecb2:ca7e%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:22:32 +0000
From: Poornima Lokesh <Poornima.Lokesh@windriver.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][wrynose][PATCH] python3-pillow: fix CVE-2026-112900
Date: Tue,  1 Dec 2026 14:51:49 +0530
Message-ID: <20261201092150.2476960-1-Poornima.Lokesh@windriver.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SE2P216CA0128.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c7::15) To IA4PR11MB9370.namprd11.prod.outlook.com
 (2603:10b6:208:55c::13)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PPFBBB839A03:EE_|CH3PR11MB8361:EE_
X-MS-Office365-Filtering-Correlation-Id: c0a35681-35bc-41da-7a88-08df4f8ca043
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|52116014|376014|11063799006|18002099003|6133799003|261009223027099003|3023799007|13003099007|38350700014|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261028144727099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: R8rSypqqwuck36i8FI0qvFyd7yIrrgr0mQWuXr9HVWnKQ5eriCs5nvkJnjf76J3zxHxyZApKVjkvpThL6DGAjXus/9lfcPmzXtfFKWiLAYYjxdUe6PLrcrdmYS81j9odUa+t/5rCX7ireLR83dBIS/ziCO70LXIwrprSvHIc2+poj8FqHcNRqTlKCr8ypJtg/1sejd4eLTjiBrPYZGp7/kOEIQy8XiakI3cz+qUxWP3FJGKrSDDBRo9Xo8aldqwa67ozUVqqA/gPy7XCrLyyD83ednUl9ucTlfTaXYqJWM7NAuEjyBoYBxdTjkp26oNOkxb9KEjBK8QBp2qH/dujTcVm5AjG+buGcqCiYNa0t9oiFiLHiEJXrCz8EgFDOCYR/pWxHo4h63VesCWvDB4P0hWEZaXEktcVvGug1DEYGLw64tTEz4aCdVBOHW7F3YKym+1oScKMsIeRCg6vE5R1oOyxG8mHVDb1IE9xp8JiSApL6fOUYguIsh9uaWAzGqAvFoaKTW7jIB5tp9paX1RHir8aqXjXDZUX4Dbe55vSy3epiSwei7scbgrhTZ3HteXm9MCsHu2nyThTSv4U1E6JwnZxq1V6AyWlCDPGijMyQ8xJNiu4PR+zlx1QaSVRAVTytbWSXXHfO/cs/vAttZ9D36tgYmZTeK8aFwI7mTV0BaY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPFBBB839A03.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(52116014)(376014)(11063799006)(18002099003)(6133799003)(261009223027099003)(3023799007)(13003099007)(38350700014)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9aw+hGkw6Jmb1Vf2KGejeyTQ9PNqIx3M+OWgMKdCYJioTTpLanSk7JBlGl5W?=
 =?us-ascii?Q?dm+eahXY85vFB6YH5f7gjWzaGRthkDNYO9HCx8BVsEq3K+lAT9gqSgCwrJmi?=
 =?us-ascii?Q?vkrrL5k4D+irjCSXuXfws9F6MtNIKVsNL3fuy4P2WmF/nfupGo3Blbf6P+Xt?=
 =?us-ascii?Q?3mQyuXA70j4KgPPbYYa9VJqg2v9ycD/jL9A0SoAFr4RVcN4aChyjFcwJRACJ?=
 =?us-ascii?Q?iEE/zEf4SquibwNXcx7uFfps6fbZ1ChRQ+/ni491yB6jSHmvRCd3c3K1xREx?=
 =?us-ascii?Q?NchHsShYdrD+mKM6vFt5k+buOahqNeHo1tXmkWZQGn+hrjtZERe41oPopwcc?=
 =?us-ascii?Q?r3ptUdvez7lolqkz9+u2lu5hHrbe4j5icAbqRvQRehkjnW0+GDOOyuBk8QvC?=
 =?us-ascii?Q?/ye1hCGJ4QtxmI7Q412iIhv2leXyWqoMno26zxmLD3fU6SCZW/CnaSdOPbk7?=
 =?us-ascii?Q?uUIWM1Z7LdrbG65Zlue/oFm1seT0uJPRnLtCwRPPER90ufFkoZyILACCyOeO?=
 =?us-ascii?Q?SoYEa8B+2BdvFbk9W9fcscsDMnUIvcUG+FxVftnNiAXGRlP7qTXamyHRJXN6?=
 =?us-ascii?Q?DeLBHoyEe6P1MUrY1YkliXlH7/H3msTLsIow9wPfbeljUS2+cpCbo8GvADkG?=
 =?us-ascii?Q?Gu/XjPZsSIpQXRdOxMWgnQRwjf/YAwDFV1AdYRIZTUSukSo8fq2YVpahAGAX?=
 =?us-ascii?Q?IgwrrWa6rf/+ILjkzk1oh1UHpRDInxQSohwfBhh8sZJTQcxvpP7Yfumb+JDm?=
 =?us-ascii?Q?z9bu+QkOFqTCW53N29j89EAPpA0e30pFz8WSc5DeAizm87tD9REoyYj48Luc?=
 =?us-ascii?Q?0QQc3y/tbNDFAX8RmOSuj0KN4r7eUwsuR0aAeY8knskrsygVcsqAneW0AEpv?=
 =?us-ascii?Q?VPeJULhWoKiwEZf+FdQ+rbWjqKeynehGLZAGR799bDqKGg0Ngj1rh0nfPlo+?=
 =?us-ascii?Q?b9w4WSPzq3BO66cByBZ+f2UApP/LDjTFksopfD9x3LLl33REXnK5AT3rUWaR?=
 =?us-ascii?Q?DJ1bvnVBGI9QzAt45J94R7NnPy8P5D8Qcql88vjKi3OePIXTYWNEuPMDYgrt?=
 =?us-ascii?Q?Fjn9jPyMjLla8Jhl/ISvKH/IV2d3gqSn8rYYDBfZ4lR+3v2QFaAkXhWHjxI+?=
 =?us-ascii?Q?CrvGF917dGwS5nNP42CilyE05Q3Xlk0jYKtyDhHSdMTSwGs7LitFF8GnGTPe?=
 =?us-ascii?Q?o4OlDl30VVkt7WGWu2+0mlS3B0GSdJtLd9tQTqc+c4qDmPTqNH2yDNwOVxXw?=
 =?us-ascii?Q?CVpHKLiDEd1oP93jC/3AguO2H4MALd0zWSxGRWTcQ5/Yc/KqKA4cVw+U7hFY?=
 =?us-ascii?Q?XfO67IIBZ5PI0Hg1pD8dSY3Qoaabt3Ifl4FtEPLdLW07BUqKRS3qDKrauQqU?=
 =?us-ascii?Q?u1YmhTymye4b1pZGUNtx2TJOKUqX95T6a3T20t+MAcCv+a3m+Xj/cyxnPUg2?=
 =?us-ascii?Q?PEykqbyj1KKsWiSANgz6bgqmSLA0hWIW0DMMj+BMyVXQtRNnUyw6M4Mfv0pN?=
 =?us-ascii?Q?ltdkyWkhhyxKB8q1hFJAGsNy/l6S30/CLV0rkvZqKqPbaMxeOYgceiJYs5LG?=
 =?us-ascii?Q?ouNh2Bl47x1BoRKLVSDzCXrECGN1wBjA55RWETGs/iZycyhytKQS2gw4kEfA?=
 =?us-ascii?Q?pWuYObPUoC1Vqer8y127ApIPZfv8k8tuKWI8ydTuFQNcnms/Ze/AyhWo5ZKH?=
 =?us-ascii?Q?jIDXK7/qmPqZZPYvUYprxEM8yN7KDklfJY3fhuwRufRsVQh1H9JsCtqfatMZ?=
 =?us-ascii?Q?IlnhYPha9znIXnkIQ62t5shkCQPL9G8=3D?=
X-Exchange-RoutingPolicyChecked: QfVa+CwuqjH4TJBiqrouLKwiytq4iy9se7BAerUuQiQfrNMrs/c0DfWeoBWq0ZzDlK0w+MBjguh9s4ThKlCdGEJgzgUqNJK+vkJQfDZN1iqbLjX4bHk3JV0ywT1CcKk8kGQux6i8+Z0Yvwpmns/FwyBFv6fGWPSfl1eJreiTNVkGLXPp8GZK72H9/qoKP6uQcn6gwGiJzreV0KSsjLqJtCyBb3V/5+L8bAVE/1Udt4ghPE4HqUsoj+yiamDqy7sixyHutVbatw79YkUl4mf6IjOJjbJFu82lvHVITGXKjSJMo3NfLdP1P0HJYwwfw9GD9Cj36F7QmhX4QCth1H7DGg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0a35681-35bc-41da-7a88-08df4f8ca043
X-MS-Exchange-CrossTenant-AuthSource: IA4PR11MB9370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:22:32.5106
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aaRcqF22UyIPwN4EcGW+F+GZCCWnJ5Kvo20F0haNsQzKbzlbhv/qnqSpnNV9oNOoJ0FQRLzW9cRsoDwZUrLoIXQlNsqXsHAXtdHmpHpiQXE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8361
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0e91dc cx=c_pps
 a=BVZXAR9urkJIT3zY0dPXyQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=PYnjg3YJAAAA:8
 a=xNf9USuDAAAA:8 a=NEAV23lmAAAA:8 a=t7CeM3EgAAAA:8 a=2W8tjsy35NdwGUd9hOwA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: tbAMDzxY9tY5LPMxySvV7ypmgPHs52eo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX1CAAtn6TPnCy
 8A7j827drsuO7sSKeeOo5MJcjBourZdXCnFJWpCHL/89ipcqGAWtpF/crwWTLIgXCn/an+jE5rD
 +FihkoVM6yU89sjGdqSpee15gEIMZnkCSeN2CwYuu6ejst7p9FYAnVmWwiLFVYt0zbDyhnzgSVb
 za0Zg1TO8HzTljq9cr4bbmczTnEibhsHA0+58MswXVqv37bYMV6OHl2nY5VeTWvMFAOwf1irTh7
 V27y7kPNVdbUE1yYsQuHuTtZQRLLKjsE1Y8i7Yit7q6Cs4vACwxm7BMQCp/fw5j1HrIY6dDecQA
 /OFR4wmr+LDGKeLJNPlY70a/SIY/lwC8XyjyF8jAsEkpl2OGE8rcVntmM/1fRA+rekRmfbF552C
 27kD/O92LNx/6t6AG5b4QVn7KA0oAQrUL9lahnZOyMrODhuZePQl4+na3EYd7joyEh+q0kCHxUZ
 iWFxTajdd4VgYFYos9w==
X-Proofpoint-GUID: tbAMDzxY9tY5LPMxySvV7ypmgPHs52eo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX9rmTm9TOEZu0
 u4Pdjsdm28RLTfPxTjZRYGbC7G7EJVkGCk89XEmz9PcWkPSkGRyBoNtuDTG3jyT81m6mAiOIyq0
 cRxcTK2VEIMANMk3UCBm5z9ni/eY3R8hkyoTuJdTzuLQTnJz726v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 09:22:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133747
Content-Type: text/plain; charset="utf-8"

Pillow is a Python imaging library. From 2.6.0 until 13.0.0, Pillow is
vulnerable to argument injection when invoking Ghostscript for EPS
input. EpsImagePlugin.Ghostscript passes a caller-controlled input
filename after -f without converting it to a safe absolute path, so a
name beginning with a hyphen can be interpreted as a Ghostscript option.
An attacker who controls the filename can inject Ghostscript arguments.
Arbitrary command execution specifically requires a leading @
argument-file filename and control of the referenced text file
containing additional Ghostscript arguments; the reported chain
reproduces with the default -dSAFER invocation. This issue is fixed in
version 13.0.0.

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2026-112900]
[https://security-tracker.debian.org/tracker/CVE-2026-112900]

Backport the patch to fix CVE-2026-112900
[https://github.com/python-pillow/Pillow/commit/a2c363141da31a265dd536c945677db4b64f3ec9]

Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
---
 .../python3-pillow/CVE-2026-112900.patch      | 59 +++++++++++++++++++
 .../python/python3-pillow_12.2.0.bb           |  1 +
 2 files changed, 60 insertions(+)
 create mode 100644 meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch

diff --git a/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch
new file mode 100644
index 0000000000..08ee228d5c
--- /dev/null
+++ b/meta-python/recipes-devtools/python/python3-pillow/CVE-2026-112900.patch
@@ -0,0 +1,59 @@
+From a2c363141da31a265dd536c945677db4b64f3ec9 Mon Sep 17 00:00:00 2001
+From: Andrew Murray <3112309+radarhere@users.noreply.github.com>
+Date: Thu, 1 Oct 2026 14:44:00 +1000
+Subject: [PATCH] Transform EPS file name to an absolute path before invoking
+ Ghostscript (#10090)
+
+CVE: CVE-2026-112900
+
+Upstream-Status: Backport [https://github.com/python-pillow/Pillow/commit/a2c363141da31a265dd536c945677db4b64f3ec9]
+
+Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
+---
+ Tests/test_file_eps.py    | 16 ++++++++++++++++
+ src/PIL/EpsImagePlugin.py |  5 ++++-
+ 2 files changed, 20 insertions(+), 1 deletion(-)
+
+diff --git a/Tests/test_file_eps.py b/Tests/test_file_eps.py
+index 70eced62ac9..035b2f73232 100644
+--- a/Tests/test_file_eps.py
++++ b/Tests/test_file_eps.py
+@@ -301,6 +301,22 @@ def test_image_mode_not_supported(tmp_path: Path) -> None:
+         im.save(tmpfile)
+ 
+ 
++@pytest.mark.skipif(not HAS_GHOSTSCRIPT, reason="Ghostscript not available")
++def test_filename_not_parsed_as_ghostscript_argument(
++    tmp_path: Path, monkeypatch: pytest.MonkeyPatch
++) -> None:
++    # Check that a filename starting with "-" is not passed to Ghostscript unmodified
++    # If it was, the help functionality would be triggered instead
++    monkeypatch.chdir(tmp_path)
++    name = "-h"
++    with open(name, "wb") as f:
++        f.write(b"\n".join(simple_eps_file))
++
++    with Image.open(name) as im:
++        im.load()
++        assert im.size == (100, 100)
++
++
+ @pytest.mark.skipif(not HAS_GHOSTSCRIPT, reason="Ghostscript not available")
+ @skip_unless_feature("zlib")
+ def test_render_scale1() -> None:
+diff --git a/src/PIL/EpsImagePlugin.py b/src/PIL/EpsImagePlugin.py
+index 5eaefe339a5..a3336894ada 100644
+--- a/src/PIL/EpsImagePlugin.py
++++ b/src/PIL/EpsImagePlugin.py
+@@ -103,7 +103,10 @@ def Ghostscript(
+ 
+     infile_temp = None
+     if hasattr(fp, "name") and os.path.exists(fp.name):
+-        infile = fp.name
++        # Make the path absolute so that a filename beginning with "-" or "@"
++        # can never be interpreted by Ghostscript's argument parser
++        # as an option or an @-file token
++        infile = os.path.abspath(fp.name)
+     else:
+         in_fd, infile_temp = tempfile.mkstemp()
+         os.close(in_fd)
diff --git a/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb b/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
index f1d5b66434..d30f8508d8 100644
--- a/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pillow_12.2.0.bb
@@ -18,6 +18,7 @@ SRC_URI = "git://github.com/python-pillow/Pillow.git;branch=main;protocol=https;
            file://CVE-2026-59203.patch \
            file://CVE-2026-59205.patch \
            file://CVE-2026-112393.patch \
+           file://CVE-2026-112900.patch \
            "
 SRCREV = "3c41c095064200a02672d89cc5ff629eaf4b0d4f"
 
-- 
2.53.0

