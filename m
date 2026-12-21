Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832395;
	b=EU5OPHH8rLtAbiqQIij5F0w5ISa5ECtcEyDX9m6WSqkfxkZ3eX9asD30A5RM2mUqt3Z0
	 gY2x4NaWC2eUSmFSitiLqmDgSSRe+8wmVncdRfz2Eb6j8q+2G60V9Ar/Jv8cpf+aQxztY
	 x1Zh1WsNfSbuJ4fbRQNk6iXc1VZXJ88lfZvb2O8UTO3Z5jboFrxsFIJaX5QKVUW0eCtAW
	 Oj4qz2az962EbNY8MPdbRWH478QFJ2cbp6/2iVzTjqjcLRsZdup8YDZugNKcGqO0oL/ND
	 BjQOWoqadYSuMXNsW8vaPlzPtIfw/dxuZ2cLgW2jtT1T7drL5ojPiNGVByCQ+cn6XjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832395;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=TYTlKTiA9nEPsktKBcdjCR4xKLYKTVpqASkX8eBzBpM=;
	b=Jm2qoy3HMSHMBKZwqbdCIhTBXniBpz+iKg+dEqB9CxJ1tP5pwV9jvegNKQDVfEiFXWRa
	 EX1Xc2dJ/UG47zkQHhayZwTLk/P83oWCLYrqxD7Vapf09NuHRluHIOxZuKV9qABnM4dlY
	 sL9LvuNNG+/GK/xyQtVkGTeDUjTUsCo/7RA3UtFfgqktf5W+iZ/oBXgr5bWyEQakwdRfZ
	 Jgu++tvtlsNXvwW1ZcTL52YeLQXaPlaAo0i79y0ShIJgQWv+SOWYDuEUmlGULiELcanBR
	 kkSad/SFpcE5fuoSuNMoJw9hMaL1QBB1SRIO4bixxvAsVsBD12OCE0XNzJ+HQGwMYyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vhcQyQfK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.12
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011012.outbound.protection.outlook.com [40.107.130.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39677606A31A;
	Mon, 21 Dec 2026 05:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39677606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vhcQyQfK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ooZY2LT3egyQ1iTqSRl4a3x/1JDRk5Wz55bn3KIkjs/iO1X+IvYTpNLlj+A7/Kyw4x+60O7yEKpEgvbPjkiAvg2UcwtmIZSwbw+Dk7LeCfPv+T8C0VdWVBQQMhksMjlKpBJ7VPZEF0vELglH48DrmEvx0Su0YY5FQJOKzw8LcNZguSbt/Y2tE7P9Ib1USsZE/A7Nsh0thwrHLkZTSYXaSAVGT6H9JcWH1Rfic0mk0AnKpTeRDu2y/iARWEuOrYWioO5UyFkOd50HwTomhW1RO5BNw/6esRPN9zcZDuf00YmxFmpYyT8LwSqj0LVHfiFwhYddoHrobaWOFMBO2pWrLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TYTlKTiA9nEPsktKBcdjCR4xKLYKTVpqASkX8eBzBpM=;
 b=KDW7YjOW5LM0Ub6QE7BWLrvZyUJTG6Sa4XKB7La4HYrGnYGbXkz+vyZphMs2OGfOGbx7qh79kJn3ioIANkLP+txhMh5W5WBk/EKbp1Nh6G/SAFPBFv0c6fPSqFWUK7npB/GmrYFF/Ta/Cd9ep5ieppc/XngbzMS+z79DHAQkVxjqha5Frfw1SDHbXUfxlNS2PvRqOLtJXE3APINWboqZheJabjaGE/rfKyeUa/VxEtvUC/mJVfvGZZBnxBn5rhk5pn1u8Kr+8mg9Hk/JCGz6iUIuHKj+gObz/kDkfjIkoNmIYY7/Kn1iGBK6ISpC2blPFNB68/B4Za9O0u481H+2/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TYTlKTiA9nEPsktKBcdjCR4xKLYKTVpqASkX8eBzBpM=;
 b=vhcQyQfK/9f8dHPSMQ3Fa6LUZxV1u3k4dBzTmzlSOfbB4iWaZRPOkntIlYNVYFuIK799BQ2LArwoFO+cBQl5vFkuiSTkl2uIFBcpIx0S3ph9L9QuEyYqMpLYg0mjF/8LcPyCaZ436xdXLYBJKn1jEMgU1IoLT2z/CjR8WXT5mwHwNKr13YE0axg6wDdjcsca0vTEgeGC0zjjAPO3QcWGxpyrcU+rHqOpT1sT1RuzwYiTlF5PIAw2JoU/76ovDIOWBRdBdqF0TrxA0KBINUPerzXYNpIttO0+xR/DcqM260Ktw68g+5xrOirbNRxNXJK3z6IZv70eKfFhIO/5HTgzNw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by VI3PR04MB354279.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 05:53:11 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 05:53:11 +0000
Date: Mon, 21 Dec 2026 13:49:50 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Xu Yang <xu.yang_2@nxp.com>, Peter Chen <peter.chen@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Dmitry Osipenko <digetx@gmail.com>, 
	Thierry Reding <treding@nvidia.com>, Peter Geis <pgwipeout@gmail.com>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, linux-usb@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] usb: chipidea: host: Bounce pre-mapped URBs properly
Message-ID: <forbdcmbmhs53szno7x6wvn4sk5aqhaslvzepvjaom45enrmw6@5hnja7ghggye>
References: <20261219-chipidea-premapped-urb-v2-1-c7b1aff636d2@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219-chipidea-premapped-urb-v2-1-c7b1aff636d2@gmail.com>
X-ClientProxiedBy: SI2P153CA0011.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::14) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|VI3PR04MB354279:EE_
X-MS-PublicTrafficType: Email
client-request-id: d4575af7-0da8-4aee-8eca-67bc12f3bffa
request-id: f4a3e7f7-5a61-4f5a-613d-08df5f26b229
X-MS-Office365-Filtering-Correlation-Id: f4a3e7f7-5a61-4f5a-613d-08df5f26b229
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|5023799004|18002099003|22082099003|261022105027099003|261028144727099003|261022113327099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wF/tEu/PPfEh0LerYf6+hgiSYPkKECVgDUusDe9iKkGayJJC9kqzvNfSmr8Hk4Slwn0Wqg1HR/ySny27F4Cc6Wj5w8ZyWgTWtJMvm5ji83f/QWjQmFDAPNGpI+Zwoqfhgx4DqGyrbtbv7zuwocQ0Ms6RJVl434CFa8ZnfXyED5wq8Y10Lzl56N+ZrgvXNGGMwOpmEh1JCF+fYdyrAYJ7iDrK9TOLszDl56PX9/oFbeYdtpL5dFrFh9cPeZolfZw2+sYkATsnCKHG6XioRLhxxRm7eV3HLZ2939xsATNQXK9lKgHZXWggR5PybW2sNkOfB4K4JSKTwakzXq+REPNXnqFjXgsJadSMJJiyqGUGYTxOQ29MPiSP3oRHe0QnAyL+g/AhzYQIUNEarpqr4RnTpV51P8G/dCVX8dDjUOnVL6CMG0FxxnnvNAa4cylL8jT8Hab6iUYl/rKy4foqgWI4KGcfXqBPJsGC5dcAAwgcA6dxtk36DQh6KiY/+eycLRiZpgAg/FLQlxsVC3x5U8zcaO6LkTOuxl3EW8D+ITzmJnNkymLKDT6r5xyHeulJckSmhf7KcjX5R9PLmAJGxPhKVwfuXirTaf6dGPZmn07ks/hxJllgTI8GmGRdfsG8SM5i
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(5023799004)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SR1aMi4bqmQGWZubA/icxZ5cnDC8ao1HHpqNAxxgWuAXMRjQsbv90Tjpc7GZ?=
 =?us-ascii?Q?2vr7jQ3iOV7U0bGJqj7a3FhDSRyqU5Sv1Y+JI2I3Li5zoDB2XbVIykyQb6AI?=
 =?us-ascii?Q?XwqDw/DBOyWLVY/koWMUtPtXyne3I7/5KRqy6xq4rMW+ot8FoQiNqRZ8/Rpv?=
 =?us-ascii?Q?hGV8+54zk/tGPEbtzduZLVcv8dBGpGdFINgUS21/s8wRPElAIuyk8F4wfOTf?=
 =?us-ascii?Q?f4IEwEEyGiUDcgw+qYvcmeac4NjbCcxCRE+NI60fzs63UatgcNDtj8AdOSqK?=
 =?us-ascii?Q?E2znuGMtYzZGeZhouWj7ktQd4yreMIyeK5q5nOXxciE0MgEs8teuBW8tWqqe?=
 =?us-ascii?Q?xa6CjZLpS+sF3hwGh6vCxkFkI8/Xj3oe4aVcCYH3QD2sVgA1x6WCZwxCvlTO?=
 =?us-ascii?Q?M2m87VesrWSLJxQd3DY8F9F+s6sGgvUN+YxSS7oCDELanPoY9MHQw8iXR4fe?=
 =?us-ascii?Q?eKyUFWhU7Uuhqcvhep0s0tqHtB0fyIttXo6LccN1dav9ZpmSUMrZaW6VgCu+?=
 =?us-ascii?Q?GCgYMjdzhUYYDP1Q4zhfFTgPy5+fRXU/bnHJTNppr49U4+4KMOvZJCaksa2n?=
 =?us-ascii?Q?LS23q2c9PYZVaHoRBzR0ns+iUxTNl771kYSNxmR/E86EVsygVi3MYCSJfcxQ?=
 =?us-ascii?Q?7+dz/Xp1NcYIz1b+pAqPSZZRT45QD1+16BlN/9AbC78/IV7XDxHOXt7tv3YJ?=
 =?us-ascii?Q?dAzApX+JTWr249CSE0ZsWyiKjUkQ/Qxae6zPzTQHkv7RRKTWyCUtg2Oesfni?=
 =?us-ascii?Q?2NWNhTiZNT0td9/CWzrmW+uSHNNoYj0JEdIEVozoArCqpcaBbIx7MvwyVZce?=
 =?us-ascii?Q?1D7GhEpZxda/0u0g8bE/3FyMp2eT7wH/VnDLPOsIY6VfIru0deWawkOrMW7S?=
 =?us-ascii?Q?j2AfC8mFof9WJMMqt5ATJUVqlP03QYC7gApjv4x7zAfXXOH1NUS06smC+F26?=
 =?us-ascii?Q?cS5kYmnTiiayb4zTcw1REflUT4dtYdezgiAp0BwLnMWgy29aoXTPGlmVtBg+?=
 =?us-ascii?Q?K/g1FvcDM6damanM8W/QsteLPIwDvGPy6LruSlBwXOnktTHmcSfdxQGqoJ6T?=
 =?us-ascii?Q?8o81hScOHbVpz9zqvJCHRRqZL4Hh088ZkKCazyRDfyaTT19kO8UdtEEfNUef?=
 =?us-ascii?Q?Ju3fkyVHS83HWQ5PGs+dZXUtZhJ/6rLRHTOfADrcvm9iqIh2JV99xYfmjLc5?=
 =?us-ascii?Q?Ok8nmEB/d9v804HIVhl/Fr7cbSidahorT+2pWvXK1YS1IAJtbxf2pXTKGym4?=
 =?us-ascii?Q?fXLoQULR9mU1BT9n/8HNCPsy0SbdxvPdoGxTzicYq4416ZsRcrpKMTikWpxE?=
 =?us-ascii?Q?1lKvavEI6z0Be7FUqWxK2GYMaZw8ctxsoX0gChKYyVqieKPZA1EI77Hx3/ev?=
 =?us-ascii?Q?6VGlKeCPGObnQ7sb78n21f5bTdKLvPKA3xzYLjcQsTPRN45OGx08Rmy1c+Ah?=
 =?us-ascii?Q?AxBk4SyMM12u3RcZ8LVwkoYnzejXt5hc4wGqP3IdhkLrwNzkIjchwbbzxxjI?=
 =?us-ascii?Q?DAxA+2ppiMnWc3DI1UIgNiG1gdE8Io5eufrtKcF6AqKVGVREC+a+eb966woM?=
 =?us-ascii?Q?Ga4alqgxGtUtPTh5S3blSbFVIdRP2f4kdWI+Rd2qSA9mbNx8Kv648oc4HpS5?=
 =?us-ascii?Q?djbJVJ8JtGfYLJ27fYguqa5oN3+gjO9+9fMsmCxbZijPK4zI7E4F3ZcV2s3l?=
 =?us-ascii?Q?jpSrr6GfkdTIg/I+GDXvfr10/AdHmnV461+LjWApex8+RIwb0Z1exZSQspzl?=
 =?us-ascii?Q?upNBd39lxcZHoGkY8GufWKMkpoellRJg+r8YDa5jIiHxoUrI9sGj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4a3e7f7-5a61-4f5a-613d-08df5f26b229
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 05:53:11.6075
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5IPCZP3Jvwgg8MU8eV9TTZRgdYveUjZa64SjcEmFHs1pm22qkqkQfcDXBgHiZkEJ6tnd5zMunaN3cbPutwS1T6sf5KosOpww7ELMsf+G43Nm2XkkgPL9YtnWunmbaS+M
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR04MB354279

On Sat, Dec 19, 2026 at 01:18:38AM +0700, Alexandre Hamamdjian wrote:
> With URB_NO_TRANSFER_DMA_MAP the controller uses urb->transfer_dma, so
> replacing urb->transfer_buffer with a bounce buffer changes nothing: the
> transfer still goes to the original buffer, and for IN the untouched
> bounce buffer is then copied over the received data.
> 
> This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
> reports never change.
> 
> Check the alignment of transfer_dma for these URBs and drop the flag
> while the bounce buffer is in place, so the core maps it. transfer_dma
> and the flag are restored afterwards. Pre-mapped URBs without a CPU
> address or with an sg table are left alone.
> 
> Fixes: fc53d5279094 ("usb: chipidea: tegra: Support host mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> Tested on the NVIDIA SHIELD Portable (Tegra114, roth) on v7.4-rc7:
> the built-in gamepad reports stick and button state again.
> 
> I wrote v1. The v2 rework was written by the Claude AI assistant after
> the Sashiko review; I reviewed it and tested it on the device.
> ---
> Changes in v2:
> - Bounce unaligned pre-mapped URBs instead of skipping all of them
> - Fixes tag points at the commit that added the bounce code
> - New subject, was "Do not bounce pre-mapped URBs"
> - Link to v1: https://patch.msgid.link/20261218-chipidea-premapped-urb-v1-1-cfc615372085@gmail.com
> ---
>  drivers/usb/chipidea/host.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
> index 3862aebccb23..8c50c486b0e0 100644
> --- a/drivers/usb/chipidea/host.c
> +++ b/drivers/usb/chipidea/host.c
> @@ -32,6 +32,8 @@ struct ehci_ci_priv {
>  
>  struct ci_hdrc_dma_aligned_buffer {
>  	void *original_buffer;
> +	dma_addr_t original_dma;
> +	unsigned int original_flags;

No, the "original_" is misleading as you only save URB_NO_TRANSFER_DMA_MAP in it.

>  	u8 data[];
>  };
>  
> @@ -397,6 +399,10 @@ static void ci_hdrc_free_dma_aligned_buffer(struct urb *urb, bool copy_back)
>  	temp = container_of(urb->transfer_buffer,
>  			    struct ci_hdrc_dma_aligned_buffer, data);
>  	urb->transfer_buffer = temp->original_buffer;
> +	if (temp->original_flags) {
> +		urb->transfer_dma = temp->original_dma;
> +		urb->transfer_flags |= temp->original_flags;
> +	}

Is the if condition required?

>  
>  	if (copy_back && usb_urb_dir_in(urb)) {
>  		size_t length;
> @@ -415,11 +421,20 @@ static void ci_hdrc_free_dma_aligned_buffer(struct urb *urb, bool copy_back)
>  static int ci_hdrc_alloc_dma_aligned_buffer(struct urb *urb, gfp_t mem_flags)
>  {
>  	struct ci_hdrc_dma_aligned_buffer *temp;
> +	bool aligned;
>  
>  	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length == 0)
>  		return 0;
> -	if (IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4)
> -	    && IS_ALIGNED(urb->transfer_buffer_length, 4))
> +
> +	if (urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP) {
> +		if (!urb->transfer_buffer || urb->sgt)
> +			return 0;
> +		aligned = IS_ALIGNED(urb->transfer_dma, 4);
> +	} else {
> +		aligned = IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4);
> +	}
> +
> +	if (aligned && IS_ALIGNED(urb->transfer_buffer_length, 4))
>  		return 0;
>  
>  	temp = kmalloc(sizeof(*temp) + ALIGN(urb->transfer_buffer_length, 4), mem_flags);
> @@ -431,7 +446,10 @@ static int ci_hdrc_alloc_dma_aligned_buffer(struct urb *urb, gfp_t mem_flags)
>  		       urb->transfer_buffer_length);
>  
>  	temp->original_buffer = urb->transfer_buffer;
> +	temp->original_dma = urb->transfer_dma;
> +	temp->original_flags = urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP;
>  	urb->transfer_buffer = temp->data;
> +	urb->transfer_flags &= ~URB_NO_TRANSFER_DMA_MAP;
>  	urb->transfer_flags |= URB_ALIGNED_TEMP_BUFFER;
>  
>  	return 0;
> 
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261218-chipidea-premapped-urb-b6cca303d2fc
> 
> Best regards,
> --  
> Azkali Manad <azkali.limited@gmail.com>
> 
