Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232067;
	b=E0krXBnYtdpwqSnhEWXIU0qipAwSjbOevVjVFiNmV5yLlGo7mQZGp7k73Ok65MeJAF/i
	 rbZ29Hbw6VOSMrrmcdXIv5IUIPvTx+E7GWT1SEOaEXAaO4lQMLeT/mmaKck33KlQUK7yC
	 fvGXLleN9XevkRFgVU9Ia1FfMKaZ1ZOeSg0GklCaPHCevjsDr26IXdj1N5ro8MukmqWnH
	 tCTGa0aeYsALk3nxTAev+dHv1gMBuVn8+9618UMpXnsC9DafAXCrllrFrDjJ1vUqEkV84
	 XAE/ls3id7Vfnwhq2unVB+a7WeQUUV+fx9gAuhBgD5WLBu1K/Bl14y44GpVLTXapkfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232067;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Spm2dwAHT5V1AIIyxi5jMOEkWppZtSuNWRQZkICivlE=;
	b=P7/Jfz1PLtek9SIlf/SoCQtjrtfAdcCafgWh9JZPEDW7ucKEZ9dAEMUSSGBMTSHW+ul9
	 lFy0UjUqJ3r3JgRihjcaNvksbWG203sFDa9UYXqY/ljY9gxxXKcNRUHNY8V4buUUQK4PU
	 b+WHMDnPAj9a49tLsPFh6bIEQACfuTrUZbqtWfwKSXb9DvXNmf2cL4Jma5MEgq54nG8If
	 ZeivpfTtOo18rNleQi8e432sck2NoSjXQxySWM1Gp2Skk6c7flKMR4ZQfEKsp/kHjSuRC
	 qBnnQPvMDyv5VPDAIJYuNOqY7uGIFU7crqjiEiM4HF5s6193Ti3cR36q13SJuWfpXwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TiNllCY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.44
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011044.outbound.protection.outlook.com [52.101.70.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1718E606A31A;
	Wed,  2 Dec 2026 17:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1718E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=TiNllCY7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kWo0uc9Bn8B7qZ6LhOR+8kFQXviMx0+dY8A9RMelKmN/3fTrREl9SDlE/6m3L1IemAGNJtjWCOd0Z3vvqZBLt4jtBZvqMr9Cc+l7Sjjcq4H6g8AEW87h9aCbK5eC4Lcbxbq/SM5qx/pv2qPBEGyUYsQ7hvDh/HagE1YiveE/7M3HLksNKX70EEHNqlvnjcjSg52ORM9Q1afFdENwkAYmnXe6mmJD9klUhVeuxnsqWJcyqhKGMigvz/shcs9nZ/0cB844Pw8z/VXCJpfDMg+WAQbYo5yE1BqhN2sVuHwJk9jfHDd5wN9GgDmM5dU3w4ieonEan+wr6TYKd3iLACYVJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Spm2dwAHT5V1AIIyxi5jMOEkWppZtSuNWRQZkICivlE=;
 b=MmRvb0OspopdAyHJfDnx0x5ok2xEItHb/kjT8asKXTn18a9s0dHdhLCABhgAv5UNSFAmZvh3frj1JGOezD5NRvZ8tPnndxH3iRinZhgOwMhOPPSz/9r2rAQveS6/kcQxiBSOEl+4vVPzo5qtvFse0yTHdGqka86kvUFXEcVgkhIyKh7vmBSIVRSneni2RWZ5G2tdaBjXK1aPihtpF1fO9rWr4nVh7NmpAWByuGIcryp03LdOeOrW30I5XRf/oSvMvJbnqlRBLTuPyG6mY1FkALCjrEB0RXyKS+XxS4PIT0H2DGEFaWcN3ul1cyZEsIVcOaqHJr9fuHT/ngXyAvEToA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Spm2dwAHT5V1AIIyxi5jMOEkWppZtSuNWRQZkICivlE=;
 b=TiNllCY7JzDzab3hPGT5KnzajiLWjnmE6XelJwbw7h8FqVHpwnp9r7BJn5jwfKViYciCJSPxz9aavThYLAzjVOfn1O8LOo56bzIOi7fMbOC3/EdNjy+afpqdKL9cT4JpTb6iNgZgi6DMSo++u6dH86mPoC9DJkaYCeYizUw+XLfLKjxwiGc5mA9oVj08slIoHhCwBWIXVe9Ame3J9ftPkdF7zKkOV8nqkJNmOW/PpF3tnyRUsRdhC+C3EQQn4G9Q+lbIa7AOh9Xr8jFRGC+346nUpe9aqiiKJBO4xbamfm0x6EMWevts/6s5dam+qqjcwMNPtmK2Sy6jqW7w0niRLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB009179.eurprd04.prod.outlook.com (2603:10a6:150:3b7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:21:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:21:02 +0000
Date: Wed, 2 Dec 2026 11:20:51 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>, Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>, Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	linux-gpio@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 04/12] pinctrl: imx: Propagate DT parsing errors in
 imx_pinctrl_probe_dt()
Message-ID: <axBTc8gxNjfjytW-@SMW015318>
References: <cover.1796203691.git.lee@kernel.org>
 <de2872a5a06de4bb480cbbc0b284f7327844f397.1796203691.git.lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de2872a5a06de4bb480cbbc0b284f7327844f397.1796203691.git.lee@kernel.org>
X-ClientProxiedBy: PH8P221CA0019.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:2d8::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: c3d4235f-f49d-4e7e-8e82-08df5098a39a
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|261021121427099003|261102123227099003|261021123027099003|261026140227099003|261022105027099003|261028144727099003|10067099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ejf6ot95GO43FSOxMT+TnlrmtzWpzy2i3XX3Cf9av8NRJKxocAZZJDj71ItWqSufusHOs0tg/l7xBq8RN77ZvrhjU20SGfe8NixS9bROVGwPcf4vEeYwnt2NEzxasGhxotfEQnUbtFmjAn1HAbfgrNSScnUAVJ03NtM3TtUcehZHcVoYsaoKl6tKNAdH4BnwzJLHhYKGMd3XrFVzq4tOdTU6z1FMh5TD95E2M9gbDh3CyZMXw0rMsvF+gruc3jAkM0bcEIpflE7+Pl4VNGxazMeE9RejU/vhO1cUMEfc0x84SxmrZEofMX313FXvvoKwGof6uSKlkPtSrPj73QK6aNgNGQWHxPSrZzQSDIXd0eNd2XTYV+qsucJ3GsjMv19PU9rs//YAntCMSV4mqdYIoc0F2ACXMxFPCcAdN4ht/L0Dm7e4Z82coSLDvPvAcGD87q4rVu6VxBVWBmCiBo2loAK/cQvcd3jWk/No68a2LJVdtN+DWGUNbvJecJeA+/QIh9fx3Mzuv4XEFY/fh2fd5cOZ11XqF/Wa+ou1wkjhw354FqhrJ8tjmJJ3Fbn7StHaMgO36bN3QtcTJnatMbuYsQ9pbDzBmqV04x14J/YicXE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+sfABvNBIDm12pKVePfgJ7d9ybmSvTcUs0RUYXREdgt2btq2tUkkr+EkwPAO?=
 =?us-ascii?Q?99RcsUt7p0ogqggN/R9Nxx/eI0mxXz77qBgTP2WHeBR6c7A8y8Z+W7Rrp8lE?=
 =?us-ascii?Q?Fh5Nb4fWlc0VulvvGtID9/59F1NphjwF6PoN2K3TuLYk7doPHI5hmHQ0I6Tn?=
 =?us-ascii?Q?AcF9gCsqll/rvg07aQUY4Lx2hR6NR49NOmn98lJDGOyZyX69a3H3ZDKIuRDQ?=
 =?us-ascii?Q?Bxwg+6PQlLdhqTbSxyKUoxx+cmmDQ5QY+F9HIxUTP8Ux3XaDCfZN6TqGu6Xl?=
 =?us-ascii?Q?j2j4p37Opw4jMy7KzcNUcbfIe3e+GkFA0Ocdi2Nodlnd+mQ0wlAOHzl9qAhf?=
 =?us-ascii?Q?myHw+kDrf5vdqsMUnBUQxZukpDHvHnNVckQw0oNhjQSNwiKWv0Uq/M4ZLwZz?=
 =?us-ascii?Q?4K8NcbHyUu49KhylOkidtLHj0tpaogRbJSDJprHsKSy5tBVh2DY9iStB4UvW?=
 =?us-ascii?Q?jo+w7/3suNHMGh/73iWIkKyvrX9G7ScmTffIdETzG79QdD0LExpdiMGd4yVn?=
 =?us-ascii?Q?vP0Gzm/FSwKsRiiZVpdWP2vGhCcmBYzvnoKbC3feAN5lX3uko7JuAhDQOWpY?=
 =?us-ascii?Q?VnuJ6EhQyy7y6ZwfL7TX0v+XqhNrklvLLvQYW5DOMYigrjugg6q99w7qX4U7?=
 =?us-ascii?Q?+XGgki7YMpJVfRNcVpRaTl3OxvmNtaif+nKtlIZBHp1O8H643p7piVDffIhc?=
 =?us-ascii?Q?MIXf/NgmFgoX/ugooC9mVCGW059q7zqNhFHc4f4JXcX8dWuRtBUSb6Ccld3W?=
 =?us-ascii?Q?qftXbl4vqLkQ4G3xC+1nUazjsC553dYs4N6n4XCpWI8UDYQnBBQIp5zzpHei?=
 =?us-ascii?Q?ZgcU8E1MPKFQmvfwpZMVnZPRxjpLnRpJCW28qqHs0lJDoQoLx45sIFRLEgi/?=
 =?us-ascii?Q?InPjhKrZop1X5yrpb4F39+H2Xygu9WhQT0kSQ/8dV0P81uziXV+vj41qO9pd?=
 =?us-ascii?Q?XPgkoKd1SrmTBaeC4KFA3AdVq1zB4bXTiEbbHPTEbOGbmb4lSj00Igg2Giky?=
 =?us-ascii?Q?Hy5fr/o/Xltnr9mCzWko6ULvOSgZ0orolhlLWoamH0xTtZxDcF/Rv0qp+mQn?=
 =?us-ascii?Q?Bkud1u4wz8h5tNfd7LY6GQDmWjM/pEzvrIT8WTSSCcPlqFL5Exyf4eHy3JCN?=
 =?us-ascii?Q?ORShZ93oEgOdWYCNNLmGVfcraWU7PPmbqCQAjXSt12w7XoWv+kjrgfl+1WQH?=
 =?us-ascii?Q?jqpWgwLeucGiklIo2QsFr12O1+JlfvJM4UspB8CAwx7xuy7SxNuraEWbiWLD?=
 =?us-ascii?Q?4Fr3lyj584hT5juGS9ZOH7pfMn6SNkeI9VVowXmaKlFCGAflU7cKm2TpYf0l?=
 =?us-ascii?Q?DXUSw1JcHTTWxg053H4IPJLqjuYCEOnikcuWDPjnD1XbkPu5T4rQ1zWPhiXG?=
 =?us-ascii?Q?vcYCygiAd5QLMFvwN98rYQO5eMvl0lhTzQ6BeR4yYA9reWDZIyYnBN/kFexv?=
 =?us-ascii?Q?qz3doDmPfVmVe66HlCx1RWPi3+xP+cXGEqtz0RkQ/qAAmLu1ysBIPZIcU/Rb?=
 =?us-ascii?Q?d8NbkZkd1oDY2rfm3ssgnQy2aEbs4basr6aaMYFvqTJrZNSXheagUJ5kjqaC?=
 =?us-ascii?Q?33KAUjTTBhMPalcRH90hRjOvMcgfdpdopwGG8zoF4nwL2wk0l/QF3iEwaDb6?=
 =?us-ascii?Q?cfIClESNmZmDDDOOpASjEtr3WMsba5hn12N/2H64g1eFRA6P+Vdnp64pKBGC?=
 =?us-ascii?Q?hWcja5uVHxHgLXtI0iD7q3prOvFXfvk3v4rWQdBuhKzjFAKm1qvBvGg97B9H?=
 =?us-ascii?Q?FKI5BfKf+1nqzHwZXacBIkmgvtEcTbBiBsYAxi3zUx+2yx5q013/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3d4235f-f49d-4e7e-8e82-08df5098a39a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:21:02.2109
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k6jrefdXDNfwoLRzLsGvNndcqFPrpVUUNWqi0g8CADshrPXBkiJ1oQ3D2hWc0VvhLkh8VTAQ2oT+aOx8f6DIlL/tYjIIuWv7OOUmlHvgKtGHfVBBvfb0hqCHx1iIHMZ2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB009179

On Wed, Dec 02, 2026 at 09:29:58AM +0000, Lee Jones wrote:
> imx_pinctrl_parse_functions() inserts each group descriptor into
> pctl->pin_group_tree before calling imx_pinctrl_parse_groups() and
> ignores the return value of imx_pinctrl_parse_groups().  Likewise,
> imx_pinctrl_probe_dt() ignores the return value of
> imx_pinctrl_parse_functions().  If a device tree group node is malformed
> or a memory allocation fails, partially initialised group descriptors
> with NULL data pointers remain registered in the radix tree and cause a
> NULL pointer dereference when the pinctrl core or debugfs accesses the
> group.
>
> Parse each group before inserting it into pctl->pin_group_tree and
> propagate errors from imx_pinctrl_parse_groups() and
> imx_pinctrl_parse_functions().  Return 0 when a function node has no
> groups so boards with empty controller nodes continue to probe as
> before.
>
> Fixes: e566fc11ea76 ("pinctrl: imx: use generic pinctrl helpers for managing groups")
> Closes: https://sashiko.dev/#/bug/linux-70c60bc4-5868-4c94-b1bb-7073f7a3316c
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/pinctrl/freescale/pinctrl-imx.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
> index 0a825f58448f..b1114dce3485 100644
> --- a/drivers/pinctrl/freescale/pinctrl-imx.c
> +++ b/drivers/pinctrl/freescale/pinctrl-imx.c
> @@ -658,7 +658,7 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
>  	func->ngroups = of_get_child_count(np);
>  	if (func->ngroups == 0) {
>  		dev_info(ipctl->dev, "no groups defined in %pOF\n", np);
> -		return -EINVAL;
> +		return 0;

I think it is correct to allow empty groups, but need seperate patch for
it.

>  	}
>
>  	group_names = devm_kzalloc_objs(ipctl->dev, *group_names, func->ngroups);
> @@ -679,6 +679,10 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
>  		if (!grp)
>  			return -ENOMEM;
>
> +		ret = imx_pinctrl_parse_groups(child, grp, ipctl, i++);
> +		if (ret)
> +			return ret;
> +
>  		mutex_lock(&ipctl->mutex);
>  		/*
>  		 * FIXME: This should use pinctrl_generic_add_group() and not
> @@ -687,8 +691,6 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
>  		radix_tree_insert(&pctl->pin_group_tree,
>  				  ipctl->group_index++, grp);
>  		mutex_unlock(&ipctl->mutex);
> -
> -		imx_pinctrl_parse_groups(child, grp, ipctl, i++);
>  	}
>
>  	return 0;
> @@ -718,7 +720,6 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
>  				struct imx_pinctrl *ipctl)
>  {
>  	struct device_node *np = pdev->dev.of_node;
> -	struct device_node *child;
>  	struct pinctrl_dev *pctl = ipctl->pctl;
>  	u32 nfuncs = 0;
>  	u32 i = 0;
> @@ -743,16 +744,21 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
>  		pctl->num_groups = of_get_child_count(np);
>  	} else {
>  		pctl->num_groups = 0;
> -		for_each_child_of_node(np, child)
> +		for_each_child_of_node_scoped(np, child)

This one fix difference problem, need seperate patch to fix it

Frank

>  			pctl->num_groups += of_get_child_count(child);
>  	}
>
>  	if (flat_funcs) {
> -		imx_pinctrl_parse_functions(np, ipctl, 0);
> +		return imx_pinctrl_parse_functions(np, ipctl, 0);
>  	} else {
> +		int ret;
> +
>  		i = 0;
> -		for_each_child_of_node(np, child)
> -			imx_pinctrl_parse_functions(child, ipctl, i++);
> +		for_each_child_of_node_scoped(np, child) {
> +			ret = imx_pinctrl_parse_functions(child, ipctl, i++);
> +			if (ret)
> +				return ret;
> +		}
>  	}
>
>  	return 0;
> --
> 2.56.1.911.g883d8bcb20-goog
>
>
