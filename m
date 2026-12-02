Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232152;
	b=lKhMJzGt/cFy4dcEaJ5yNq4HWRTz/0bWdzjofmnxoEl2fnEoRrspU9FrOR4veF7UOppL
	 +AY1I/GKbzi++bdVskMNlQYvKinpbjmVPM4s3QyYTjtf7L9+ixwe8MZOaip58Kr0kgMV7
	 2p4k7ZkjZ0No9/YjH0L0l4FBTbDwDFFURwlsEKhNkv/UxUxI1DsZpLvO4WQEUDoKK1HM8
	 mnSrpF144WpDPsmj8aGe/L1SCtut7u5jlHkGvq0SCCGzTZMQ21zYHNBucoGbt1PFFRLEO
	 cml9Uy+U/M3Nckj7X4jrSrN5BX6P7TUDa1ujqU3Q0vMDKQnVmDqLsV4Q0e9HA1D2dzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232152;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ULPSdRfGpzrEr7DhS6oirnTufL4BtoG/mSc5gLvvFsQ=;
	b=yFvC5HcRYNqeh3ep7TD+dWlv66B4j8t/UQyVCq5vAYWlOVBJSjVNm3e0vJYaZnWZ3ign
	 dyk//U2fVJf+E0RtguAe3KOdCjnJdGnKhk7i3YSrkh2ns1oz1WWcKcDiU/EEOR61h7Fgk
	 sCqPmEDY1pv2p6yMFZO1BsecWduUwJxHPmHX2NYj0Q764Jkun/0YDO/RtbYB2tDQz21BG
	 pJAmjHFfLAS1ARujzAsElLyujz49d31hnKhr2DNZKj2SYuJp//Zhr8YZn5E8wPU1adNyD
	 gjaznkHkp73XK5tYlR5rSnssA8SR32kzC9w4ee1dtMkwNxloKMm3oya8FVCQFOqN6zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="b/uxgSFe";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.52
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011052.outbound.protection.outlook.com [40.107.130.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64BA606A322;
	Wed,  2 Dec 2026 17:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b/uxgSFe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SNlq83Evc2EgM+6yrnUWuKVYO79O5VPRJtNMfSh8dET3ieSL2qb3Hj3zvtd1xWMuBAHukvswhInwMZcrhOx5zVWcKLmoZ8LuXcXxMYknTE9p8ti8rS5zMkLu0XYXpsvPzb4U+KF3H7o1LijRduyxrpC9OcFNcwR5UUWcFY9QyCeUSTjEEi14rU/VxJYpNU1I73AgPVYPHIDRkh9Ew1YEBkW7R+GIAB4FULxlJUolCeyr6Lnu/3EP2ljJr+mLYV0oMtqztTWOkI3NdiTl9PoigodugFHgj5expbK9K8MPYY7XokmLidl4e6wfJRajtphYyBRJ8ddRk1UpOIrRMx30Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ULPSdRfGpzrEr7DhS6oirnTufL4BtoG/mSc5gLvvFsQ=;
 b=NFXpFX90gMJ2HiF2LSFyHh0aBPhNmnHNw+BfRavMCkWOOMXlkIwNf7joVo+3bRLv56e7OAgUbdMPi9PTgWtCWz2RaJadInXy6H9TwZDFHFQV96J20BGpMec6LyGEhABFE4rjdntT3EZKu7BKK/kM4mPn6hnobr8P6G7OMPW0gLpAPyPmneWRZUwO5I33NUIToXF3UtNc2Z9Y6rKRQUPNk9juA5Q0sLfXGH216VDaoBg9PtjF/XqVKhzAsN2Ms4iqA5crXh/IGWJBUGYImxhVl2OURuJvvwN/vVQyL9NfJyR3OYXzIXTd2evtOwTR37PTkouStH77l06kV9QJ79AW2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ULPSdRfGpzrEr7DhS6oirnTufL4BtoG/mSc5gLvvFsQ=;
 b=b/uxgSFeOczHPCBaQ6HB6J+7825O/WZYLrgbQ7rP57cerwDhTlb2uQaii+0uok4rQwdYtOWAtWxkKDgBZfBboUvkIFIqKUWUqEc1zRr99I/ry5I4U7veITZKHD7j9T/wZZjISZCjLXiKPhdQgMgILQqVyTiL2PKh5kCodvl115UjjxXZZMVHqUmTRxMQzYder91eDZ4qKeJkWerax71vWOJon87BDZxsfmSq9CQQsZBUwI5DOSpJEJY7AhCf7sY6yBL+qBSnxSfYEiOgJMX9BW6M/uFoJDe9sFoNFnt3AdpUq7NooMNnCrQra+oO3Jlf+OnEjQjYlfThm2CjBvJn8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB009179.eurprd04.prod.outlook.com (2603:10a6:150:3b7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:22:28 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:22:28 +0000
Date: Wed, 2 Dec 2026 11:22:19 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Danilo Krummrich <dakr@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Shawn Guo <shawn.guo@linaro.org>, linux-gpio@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 06/12] pinctrl: imx: Serialise MMIO register updates with
 a spinlock
Message-ID: <axBTywUUsbwbDrem@SMW015318>
References: <cover.1796203691.git.lee@kernel.org>
 <a73c02be436c1c088b4bf24ee6f9aa15f9ddd55b.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a73c02be436c1c088b4bf24ee6f9aa15f9ddd55b.1796203691.git.lee@kernel.org>
X-ClientProxiedBy: CPBP307CA0017.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB009179:EE_
X-MS-Office365-Filtering-Correlation-Id: 676b26a1-05dd-4dbd-3041-08df5098d6e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|261022075727099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|10067099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	6FLhirDUYlm65175Ov6WBXGA1fHMSfx7nBGhNtNCuuyJu05MHbm25guQBX++kjgpUUNU++yFXB//VzdXMnSMxLYqyW/Sh5zenO7Nfvj2vpSCWgxBif6pfqezr6IEL6ugGPsgl08mAu9ixmUeK22QwoUaLDQlthJTuWF1yjXZpXapQLJC4n4NigdMSQtkolhMAggJieLH6b+G9jhRHacdlqejRoHnhLvn4nRaK2GvHCsFuHROJoulqDGKcNOO+MwBxSLTRYYH5VmHJ7BIrrtgr5EKr7td0eA6rx0MDSTsWZPgDZKoqWApuFo5aaAfdCBUs9u634hGorc3e1waNBaquNeiUEJZXhGCpQyGuYJ1x3Pj1u+CZjRXsarKLmSQL3jDK2jeliqGHcBkdZk1KBXpvC6ClfZ5ZAKav1Rp1V1wptIbFMsPUIWqA27ODA31j4b3iS9BU4hMN0wf5J4SGcqtlEaXAjinpJC3BG5RvTxkhazpUNJ2Z3Nf4YUoLXE6SENwxttGdpvf57YvhAUzd6tdlfRAuhTyOFP2NZBbzoz+YE7UpEFM8cfEnKSds+2aY6i+JR8mGmKtmuLo/wYpHrb7RfZYlMPWO0rRoBEK6+C5G5b7hz+wCzxU4TX3Q4u1u4n1+8n/2+Bjv7aWNHjANvxccbE1qreTAwZjUfLBA+Ef5rY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DVtTbG/DdJjWEjfjDUQBUXK2CoArop9NFl+q+rXev3u2ldm1GoKKS1ca8htm?=
 =?us-ascii?Q?NeAGgjqffthcBylhSoqOE5OhdiBm1Snvk1UHPYmso5iXtd0qNhofKWtJp4ub?=
 =?us-ascii?Q?QOiu4ozpk9o/jYDAKmG3Z2at1L46nGQAs7h72001xCT6hMhnt8xskFvboWXu?=
 =?us-ascii?Q?hl8YM/mAN53/lM3j9/BMjvh1lU8S4kj/RkLeljaGX+djRNiZNxnz2EECEiE4?=
 =?us-ascii?Q?TdT1xAuJwe2WTO8X9jh+2NfYvRQsBICoT38ahu2MmQxLeV6HOBSBDbDzAMxb?=
 =?us-ascii?Q?ZaUqdnnQCZpD0fc7i24Qn6FZxIdSbFfkOIeHwLa9Dk18LuJHKVQiTbgerINP?=
 =?us-ascii?Q?tPJkza+6U++F8o2CXNuZQAE+Oar+jEIXmgt6gVxgkzMPFzQ40EmtnTK8ggeE?=
 =?us-ascii?Q?u/tt3LlK2bN0v+19QnmjpZgZP/4/NL804voemD9Zop68BnSjOwZE80cmT5PJ?=
 =?us-ascii?Q?z+ynK/YYAJaTXu8irpvCkAgOTLHq8jtPCPc3IUOlxg9YUGCb1ZypJ+Sacvqm?=
 =?us-ascii?Q?RUtOogXJ8FhDRanqs1rBHXJTyrap9spudIqE92hnZgPOx8Q1Ockk+NvF8His?=
 =?us-ascii?Q?7cYH/JOYrcO8sJzeobEpas6nx8ipdbBTdy4FBRVTOZm+0+Ia8NJAAwVCBvXu?=
 =?us-ascii?Q?dhcZh0F7U1gVQw8sbbOmLKRxc19RLjpW3SXkvyxv4zE499Uv7HjhHJlWgqrV?=
 =?us-ascii?Q?hDUDfOSTblYm4eVTVfTs6ddDesVs02tn22ox0oZFn7P6nXtiBhEKDFGv0EdD?=
 =?us-ascii?Q?DY4hDfYwcJ6/javWWBCCaO/UJ2dv+3JBMR97I0vUwkH1NuPOuBkvJkK5/XQs?=
 =?us-ascii?Q?a+bzeSt8DABFgFzTw0a0EQL1mHwoi0l6frcKRat3hkEvZxDeVx7d8HM6n53i?=
 =?us-ascii?Q?XuOsO50QHNbMd/caUrNhJCkZET6IQaXUPkzs0gPZh/9UdM+GThKTDZdT4Fn3?=
 =?us-ascii?Q?Kjt+CaL7CCTC+Qfae5aeZTxiurUSruAfdiBNB46KamUUmyNWCky4RCASRugd?=
 =?us-ascii?Q?zkGUF2jPt7wqRPPiq0rTrk87bc/3beXu7V25+ced+MybhnbP2YsPnpp0wcoQ?=
 =?us-ascii?Q?MM9hRjasST03vf4wyO3ugdCYm+T3BEW8sqwb/MwFyVUh8A1OkCrx6mMXq0qh?=
 =?us-ascii?Q?XALcHlW/gfvg422K3uURJvLv5QMXAOLkNCa65j6wOlqpUidFI2bbWM4dKGUV?=
 =?us-ascii?Q?xnDy4MH0z6OAh52BKDLl5CDVG5e9m4o/Y18ZXKfNGIPyiNppzPw14ThASFBA?=
 =?us-ascii?Q?VME9vHsjbP6HbgnD2GN+PC2Q9uus9oegepSXHmOJjZpNajzmDt7DlhDWvmR7?=
 =?us-ascii?Q?cTmCve4YEsFr2nWtBpD3w9opmA8+8OgWWjmCh/87tTvmls/L0FcCj4wPl1JA?=
 =?us-ascii?Q?h+qH5q4MrRwRGWaHccWQEbEbLihDuxsfmvkjSnC8hfoTkOmgpvLBW8sFsHpY?=
 =?us-ascii?Q?gKZnAVoOabvU3fCg/SycGPUUGvgwdRAwu7Hihu7Sh1fyAwvFZILjzH06AjDk?=
 =?us-ascii?Q?rsnYaapqQQLM5subzaj5gMbTc7imddIpmHxJgauZC1gt2w6xEcKvYR9uE4Zu?=
 =?us-ascii?Q?Q5Fh7+DYMXlgEPheg/NzM1pqTvJU4B4dzj9W9DAsxagh3Z00X72MbT7vQ4fI?=
 =?us-ascii?Q?w91oeWvDcbhet5EuErNufQF22Y8QhgzEqqVJ2+mD7XQYJGgTEZOP0T8N/P9L?=
 =?us-ascii?Q?fKGKNKbVKav0B6YhUca6twZga/5B59jxPlekmFZhEpnwut4KM8fEwjMrvhW/?=
 =?us-ascii?Q?fqyN7hDtht+GuKb2Oe9P60EAvt8YdgNldeUd7a4FDmUN74ZvJgYl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 676b26a1-05dd-4dbd-3041-08df5098d6e5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:22:28.2728
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e4U6jK35zqDYg1uuIzKNu55vnKIUJ099pn4gYN+GHKoMAYKjWETamRnq/CwIuKfKEJXhAaNQIy61g5zg6rzThiACdAO2/a2MtJFLF2J35zK2TD/IM57mF2n7854ZxHFq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB009179

On Wed, Dec 02, 2026 at 09:30:00AM +0000, Lee Jones wrote:
> The pinctrl core does not serialise .set_mux() and .pin_config_set()
> callbacks against one another or against concurrent .set_mux() calls.
> On i.MX platforms that share mux and configuration registers via
> SHARE_MUX_CONF_REG or share general-purpose select-input registers,
> concurrent read-modify-write sequences in imx_pmx_set_one_pin_mmio(),
> imx_pinconf_set_mmio(), and the GPIO direction callbacks can race and
> overwrite each other's updates.
>
> Add a raw_spinlock_t to struct imx_pinctrl and hold it across MMIO

why choose raw_spinlock_t instead of spinlock_t?

Frank
