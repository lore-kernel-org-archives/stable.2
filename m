Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796196264;
	b=ecOq+S/PbJebVeQTEqZ9OMGUrqfZIFdpibqKIExRbtPtNRu5FuGBR7Fq4QUPUwRpuiEZ
	 anN72jdG+Ci3RlPxtNoVK3EcIrmWuPdG1mcYGFcnzuNYOeo8gvbi9TAwx1U7IWqia/61p
	 fE3IgRcXUysIo6z5G6yzEuRLU5Vibhufz9eixET72bzG4PxfTaIS+fnCqRfQtcbXHQixT
	 Cs+NcQspDR176/kLiICRVpAJykYvxNKaTuqA4r6Gyxmj0APRmRtdxHBiVKdLsn7Ower8O
	 ZvVDhk6EIhxzXVrpt3H1LcqGuy4+B7gFUo9viVGNLW6zBP/xAR7GTLVTZUcjwaJMzjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196264;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=lpRjngXqkAmuyOfQKvkrT2gZRYpDf5rZXiuSAFOiI+M=;
	b=MWoWwkOaPsp22J+EFjQ6cZuEtTLq0+vHIpcS33xKhkh06mEUwn4vw58sXwQ/TI4Vezo/
	 aKC14sc3PMbzyvIFNbqDglItXbhyq9Fo376yXF3YjLSo1pEkmcUkWtW88ettGdY4TA0uD
	 oDESRCXvt9KDN9z7yD4mxB5YVNdjP9MNBwGN4AOin6ZhsmBpnCYeOQDPH+/oUkn+hgxrT
	 rytL1WbJ/JaQ5z/fvESSUZ9Yqn3cnmfd7SmLWGHM46O95PIC537sDVu4MEa07Qx3tJNxu
	 ufZkSp7WafP42Ln43m/n6P1tZB3oBF6leAGgNccb+9Sy7Y0L6992VCHQZaYR9abzd8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tiYZgPSy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.52
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011052.outbound.protection.outlook.com [52.101.65.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5552A606A333;
	Wed,  2 Dec 2026 07:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5552A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tiYZgPSy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JFFqdTJZasyFPQqnV3aLIHrJOrdjs0rMvml6jFTNVSM8QbZbODyNviQXOhvPok3w46QzWVnxsDwxTZlPIAyFU7qwhAJS5i+6NblOFQfoRhISYxuZrZVZK4Rmh19Zr1r1anxCwSO/IHqSADYramu+sOGHsMSuKyTExGHmu/HbyCREfBmZn74NV0UmBhVEIwODyVKczWS8ReGuAcyF3LEzEaY/0Sv0i5MoU+l0wZHDIf1+DT02FykRDxGE0ihpZ3KMEmhjj75k2Xkp65F438hvuByREZWqxYIQshNKUyiHMFA4PuVq2sIDLuqluiJo92G2AWQA+jVztAH0AazsZWY7tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lpRjngXqkAmuyOfQKvkrT2gZRYpDf5rZXiuSAFOiI+M=;
 b=VaxZISXIluzdA9PP6YTQCPjxBSjwI/T607ESynh0rvbr+hWHAYwEneuJPzldxQiw12JGqFAxk0aldWP4eUhdE43ibajskblwRCkixHqJCbh+5QYsolXjcHMq2XiPRmXl1FYn1BrxXpL2aoUfPBv5ykuBSt5Moc15iO9oTl6hDqcCCQuIv3tKZxyUPZryRgQzJn9NgjuUpOep+c3NMIYTWEGjj9XogSv7NWbX2dPLzDnxwk6Vu7TWucHOtpqMSUKs9dVrfd7n/U7F80p0PoBbKKWDojnzAjXHVAosXKKInf4s/PpUBXljQj+0aWvMYTs+wegxs1HvaHMe5XwiYfpXQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lpRjngXqkAmuyOfQKvkrT2gZRYpDf5rZXiuSAFOiI+M=;
 b=tiYZgPSyKSBfRMSCfqnfEegPvh1gi+MxlVVpNQ7LXVnzCbtgYp0mCDeD06PWi8IUwZSj0cPuPKtqa/rH7mFbnDZwXWh6c+KjnaaYpCNxGCEdc+qDprzDyhx1WQQXW5cxxmRnl+Qa8C/PhOwQScE1dnnX+ZjR9VVPVhB4F0WIdv7OVH/ibKNv+0hgjg6pBsjJUa8rrKMQ6u6pA2yGBsYjhvZ8PyGcilUIGfiZhD1OL8A+SaH9aepMXcD1cu3oBHGur+WxurGh02RSPtXBJ2Cklzi0pvDm+U60fmTF6CYca0YNarulszx5+GQjgpneYY4IR1ivjitE41SqhBqgRq3yTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by GV2PR04MB11737.eurprd04.prod.outlook.com (2603:10a6:150:2d5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:24:19 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:24:19 +0000
From: jeff.chen_1@oss.nxp.com
To: Tristan Madani <tristmd@gmail.com>
Cc: Jeff Chen <jeff.chen_1@oss.nxp.com>,
	Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>,
	Jeff Chen <jeff.chen_1@nxp.com>,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2 wireless 3/3] wifi: mwifiex: cap TLV length in IBSS connected event handler
Date: Wed,  2 Dec 2026 15:22:50 +0800
Message-Id: <20261202072250.3592205-1-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261124174620.1572200-4-tristmd@gmail.com>
References: <20261124174620.1572200-1-tristmd@gmail.com> <20261124174620.1572200-4-tristmd@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM0P309CA0010.EURP309.PROD.OUTLOOK.COM
 (2603:10a6:20b:28f::17) To VE1PR04MB7280.eurprd04.prod.outlook.com
 (2603:10a6:800:1af::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|GV2PR04MB11737:EE_
X-MS-Office365-Filtering-Correlation-Id: c7fa9235-d7f0-47dd-61d1-08df50454782
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|22082099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|10067099003|261009223027099003|4143699003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	sZPsRXtO876o3NJPNj3shHlnCF+oukHVqSeC9A9XbJK1HuDSlDyLmZ6xfjXXOpHeye3LAJ4hJmhEjEG1b/SauuobAMVKJoOdbnjnBwf+nskWKi1QDpsKMcSeP0vzW0rPAQfbxAbMbTYXv7CgzCcN+UTtm41IsJKGsx6+B2QRAEnq32plUKvyUFgVhimv65YemxEjbynzZLsJ+20SQtp2r5bHZew0JoS65i82PsKsmDbXJcMXKhYSTj8YYs8vaVtNdRucks7EAaaaxnt7EtU+ufYq5eiYshMV6ci1AeAr+NGy0wsZn5xconejcdaGrXCRLJEzuI4EqtzOkW789iD1Ew8VS+OePuTn9P2EbA3OsgBGf/0GzqmXRqbv5yKcoYIOtQMR5YnjI39oDkc13/U0IsjazHZoyoXnZEtc64kYEfQ/UGzom3RgpFvH7Uip3SYpAiUIg9YTs5wz+C/cNN0CQZz2QgA/nMocbMPOIJNAGTY4mZ9F2BEpi57wFgkbPtLx606Lcc87/rIt0Q9ZCE/KV3OXaZlMsHnwUqCmASMgBlk8ioMIBUIBeQUDquVQwRgmbqIAR2U4Z777UabAVWos7yUyxpIUGQDNR2IFJ7REsn5CVG1Wid7VIV2vRnyX5JdoW+af3h+HirfgmIKthud/iHsTbBWLZQPqgrQ6rmL9zFA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7280.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mEKTbXY5wlMIPeio0wHD1SLv7KLb7fVIJYpr7CjmGiW+ZnNX71Q+uGPHF1F+?=
 =?us-ascii?Q?L8RyU/nc7NcDIV/In1i0RuUxU6dOTfl5k5hVzT3d/1wzm3AxZfXLjuYCuSir?=
 =?us-ascii?Q?902BmSLL6GikgcyDmVqIUkVuZlAXiV+AE3gjkfsfOibGj0AXlfpAny3tez9z?=
 =?us-ascii?Q?pZJk7ZiWTM1TLPyFesmhoAJ7NvIdptjZtXO2d0Q35Wt+usBUSQ1lv7FUXQKn?=
 =?us-ascii?Q?SL8mFgM9n72Av8Ys95vTb2bQ8c5J5rX+356sOd8sgzWqvcI90Yc2lLNcxojO?=
 =?us-ascii?Q?fu8carrsPhrli3V5RAJKwy/nkZ54jO/SR0suuvmSH3CvB4n86wyxaU5vK4MW?=
 =?us-ascii?Q?bsCVNSngrm6+qwP4SZFIgpnm+j4GIxR8alCn6cev6gy3kche1eSkOazGOH61?=
 =?us-ascii?Q?T12JqJqY8QF7Z8Xw8DBUBCoDZjSNtJk3mS432j3Cxd+kYJmp8KmwshGIFhBB?=
 =?us-ascii?Q?GszxKiMfkB4INwvJdNUgQgJLr7f5WlUHM/37IlTglEJYqeNBrqtkiKpDuHiU?=
 =?us-ascii?Q?sUJJ20idd/d2QNLqtcaKzrn+pBQWArE50+sIOmwaJS5JITP3+WP+Qtx9RKbd?=
 =?us-ascii?Q?7lV4l4etoXp52LxcCPEb3rI//YXx04RwH2SK6KYiOMWzykxbs0LrmUnTUnLy?=
 =?us-ascii?Q?w+z6T0YTlGggBfYmwe+eTR76dXudOJmg+Y+1C8o2az7ItHlGOnVD1GdzmwEQ?=
 =?us-ascii?Q?at8dJ+bMVHxt0QoYO5CxjWArZYJAmmz7v4t0xgXWzj8+1rPCN6VuhcHXcEZW?=
 =?us-ascii?Q?/nWuufHxZ8o5qo/Rc1y+4SwOgYQLxLGCrRGfv5kYtah1gLYHxC22ybvIW3zY?=
 =?us-ascii?Q?XbNuZmG0pHEPSlfVQaO0tb7rlbV3bHLttDxfE7Ol5e9OdzgC3z7ZFsFqA9WI?=
 =?us-ascii?Q?9tjhA9M8zmxtUJpeetYr6Ef/zJzrRoQdmd5KBERs/8BsgZlKhhER132ETtvJ?=
 =?us-ascii?Q?7acDrsAKn5kofPFhVJ8KzKRcDw/j+gEx2xmLxl+hYcDXVyxrUqcneuX0/8pa?=
 =?us-ascii?Q?9kbW+c4ntiWEayYXmy2iWYqUWVrRYTJwqlfwsKTlwst6geMIBkyMX35L7IkH?=
 =?us-ascii?Q?xIuLXgCb52FNGgze7EC0qSYAHZDBVJjcJO0hbKGBl64b+PaJKjsy3xOI///o?=
 =?us-ascii?Q?1WqRtDQlxpiLtpqzKw0pDC5BIA45dMM6dsn74AFebtPnLlyTt6F+V0ltPT9H?=
 =?us-ascii?Q?AYmdBgEB8aMq5DZ8jXFDKILb29fKTH8cxNCFff0M6/aWPYblrCSFq1b0mbxu?=
 =?us-ascii?Q?zOeZhxVHQ77udHFr5o+bxg12NMxHZ2lwcYavGX0ok1Oz8xYFpwmXsxzkEzQ9?=
 =?us-ascii?Q?3lx8BqzGTXl4FS8Po8CYFhiKD9sZTVaIJGjomU+vZnNr5+P5q2j1lRWXguoQ?=
 =?us-ascii?Q?twnuQprDdb7kBvzlQHcKDD+OV6an4QcN0l97cdeT+sI1Ei4gDFrQW5wQWGwV?=
 =?us-ascii?Q?Bkrinax3DgLpeVMmS4rNXPHSCl69/Z3f3qg6pswHqbcxPZcwrhAjUXICDUtX?=
 =?us-ascii?Q?JJoXL4lyd7RHqlTrqE2TuAfenr448spHgxE7kloeX1Cs08AgpokcfzqqcFME?=
 =?us-ascii?Q?civUyLUV7ILilWxPvuRoTRiOuKGAdfCFblmRvLFAAEzANfWBQf7Rb4dWPxGm?=
 =?us-ascii?Q?X+3NCZ9sA72q3JiDEF5EEFG1k2SSroAPN7ZBu3WoNopcibr8YUpypipL9sby?=
 =?us-ascii?Q?IkBd63U4BnYVeiviMMNhHJ84NRjeP5JAGNidCdkWputzSoX8u43iGfzoOTMN?=
 =?us-ascii?Q?20KF0W66V0R8n3ShVqC3ihrgKxm6S0uTD6NLY/hqyEm60EToW9vP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7fa9235-d7f0-47dd-61d1-08df50454782
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:24:19.5352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xUZoURCoCqI3VLAJ+prJGIhhUQodQibeU4kJEJusjvPPJ2+ccu2cdNm6NpTJdOyx4/nTeNLERzxUTYwXca1TmFLkSshlAHG/GlKzwqYaI5vHmtzwXVVxLynsL/Rwjo8+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11737

From: Jeff Chen <jeff.chen_1@oss.nxp.com>

On Tue, Nov 24, 2026 at 05:46:20 PM +0000, Tristan Madani wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
> 
> In the IBSS connected event handler, the buffer-bounded evt_len is
> replaced with the TLV header length from the firmware. An inflated
> value drives the IE parsing loop past the event buffer.
> 
> After the fixed-size header advance, check that curr has not overshot
> the event data before computing the remaining length -- the
> subtraction wraps when curr is past the end because event->len is
> unsigned. Then cap the TLV-derived length at the remaining data size.
> 
> Fixes: 432da7d243da ("mwifiex: add HT aggregation support for adhoc mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  drivers/net/wireless/marvell/mwifiex/sta_event.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/wireless/marvell/mwifiex/sta_event.c b/drivers/net/wireless/marvell/mwifiex/sta_event.c
> index 1f746e8f6b3e1..98f33ec186e63 100644
> --- a/drivers/net/wireless/marvell/mwifiex/sta_event.c
> +++ b/drivers/net/wireless/marvell/mwifiex/sta_event.c
> @@ -45,6 +45,10 @@ static int mwifiex_check_ibss_peer_capabilities(struct mwifiex_private *priv,
>  		 */
>  		evt_len = le16_to_cpu(tlv_mgmt_frame->header.len);
>  		curr += (sizeof(*tlv_mgmt_frame) + 12);
> +		if (curr > event->data + event->len)
> +			return 0;
> +		if (evt_len > event->len - (curr - event->data))
> +			evt_len = event->len - (curr - event->data);
>  	} else {
>  		mwifiex_dbg(priv->adapter, MSG,
>  			    "management frame tlv not found!\n");
> -- 
> 2.47.3

Reviewed-by: Jeff Chen <jeff.chen_1@nxp.com>

