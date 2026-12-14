Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270904;
	b=EWygdFVmxO3COmnEKqebZdK/hc3bP+7KcqE+UB/hRJW+inXyL4lXhJGe67p/hw1fmNNy
	 T8lqUAFg7eR/nVwZF12CUle4iBaHnqOhDBYo7D3sra50lzWaTH2u+hxZApddobWJC2p1B
	 tW+KH5U939QECCWLVOggf3SJovrKCAlsi4sXMHcAZiJ4xH9ftxhH5e94xlduVQU3t+Xcu
	 rdGPCIpWBm5yHlYgbKZePvI9x7oSUwat4koVIP8rjoTccMxgEzhfTEUu9zW70fq89fKGa
	 GBQwC+oRDwOQTzi9JSFto31MVa5v09vXO+K89HTXGDkE/PpXWLwTjWWKu727Vg7jT9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270904;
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
	bh=AEq2kYDVf9xIac3hlMlas7x1Lfz+4vQhkwTF19RtmGU=;
	b=GQhfkAtYsLglldGzYgbtnU++P6eXWRp4tt1+9smbpBsHZxn5r1U202JG0RaqZX6o60Qs
	 M6OHsCkgRB7ygYfYBC+txXqdw4XghJYkj/SRDtCb/v5UXodxBbsynqLb6VCWsTldkazeF
	 SIVQG1jQ0cgG7m0/5v6A4jusOrH81b40vrpr9bKBy9FPZuQ3WtpCcEi5pCSd2Hepy7TH1
	 6ZfyiQ/K6/B1VAnNoXh6bBTOqPmZykB1HghqkuddgMHm3JBzcHwd7sVK4DspTrxGY3aRP
	 EI2Y5ns3h9lTzvtUn13T/w691AQORfivpkHrG+RQ8kTzRC/XnTlcN/66CSw4Btxg34Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bUY8ONdq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013048.outbound.protection.outlook.com [52.101.72.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3286F606A31F;
	Mon, 14 Dec 2026 17:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3286F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bUY8ONdq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S7i6JcJQB/EaB5VeaETDMVEU+gFjee4jDfpKG0JGCX6Sj7rit7N4viyUg06VTIuU15WcTXg6DPVgu0I8YpkVEn5/4UE1aQ2n6EnTfqjqOYqtMj2wO/hGUu0wPlWRsHrEbgtU3Tq0hKN59Q1yo2zbVXMksQvczvnu2xyah7gLILpGgQqXgIvKicShPWbzN9Ve+yy5a0lWspvppwcZv1P7xDsKqvw6phs8IcWS5AKWoB+cmotG3F8hwSj5qjQSWYUTY3cFylGNhWSJQhxS0E+td/XZ0/FIjhW0DPI+DA5LpIhT/yTd0Zo3RCxkiVikuUs9rnKMYN3yN8j7sChFxbnNDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AEq2kYDVf9xIac3hlMlas7x1Lfz+4vQhkwTF19RtmGU=;
 b=JrPWjxnWHda0e9QETz+BWdkepSHXTAqGI/V2VmV0O4RDRifIZ4nzDqzg246XrfdFebSOkrp0y8XM7//GimAerRk6kDGlI4Kr35JRxQax2vdWtuOF+Bo+FkndYbuVr1VWf/eWf+gKg9V/GXK+dHvFqmmWHlzL5YjHxl8I8xUerZcViMRos9fZEF1Cbb6Zons6v10W4MBjcdbsT/LxE/1zKIDmy7aaTThqnW+pku2ECqZJxNGy1zzAqQe2iez8Y7HyxIUgIzd6nApkurRLW0XgW4/wn+LNZtPlznR0YejCXyxdxIXubtqS4Z/z2Coapz6EkVXboJ27IXtYgosqkCTPLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AEq2kYDVf9xIac3hlMlas7x1Lfz+4vQhkwTF19RtmGU=;
 b=bUY8ONdqRY8DZVahz4nO9zEUGMhdJGMPeJHg4qPIfZRcOBElSYH3jToQ2lidnwtc+eZ5HGeGpeqL2njFBVx22u+VtvrDNDgN9FmWZ66sbo8zXs1PNljaXhLG5Da11Aq71mdP7jiVvQbdgB8JiBRONE0Ypf8Pr6dbaM8syBSU2WC9MtwwHNVk6dqmckshr6MXjZ8sktJGHhGeEcj6nb2KZ7j6ne2zIo66BWRYlElbR7pAYrVnV0Rvx3WEPz9jmIDGUPRoJ3pgoDgz7zJkPCpYUpvkTnKHQsmragtnQTfPlrb822/qJt67lJlRJ2+jEZ1+Mtbly8ZcYNwR0WAZcQ5ybA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB9906.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:54:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:54:53 +0000
Date: Mon, 14 Dec 2026 11:54:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Akinobu Mita <akinobu.mita@gmail.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 9/9] dmaengine: dmatest: Avoid unsigned underflow in
 min_odd()
Message-ID: <ayAtZ9Xgx--uMQEr@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-10-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-10-lee@kernel.org>
X-ClientProxiedBy: CPBP307CA0013.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB9906:EE_
X-MS-PublicTrafficType: Email
client-request-id: e2cd0923-b0d2-4f17-97f8-4bf71a075ee9
request-id: d19da11c-87ac-4e9c-4178-08df5a0b5b78
X-MS-Office365-Filtering-Correlation-Id: d19da11c-87ac-4e9c-4178-08df5a0b5b78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|3023799007|22082099003|18002099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+fvhLwaBm+Y1N9092iA4XDCN0I/Cjftpc91TIASQrVmzDCdRPPMApYUXsmIKdw/GYKC8RhL933zSiFEzHF8Ft50pmkZyBz2mgKtskRxaCUjuou+ONA2fzHnYgr9vVmnNW3maBwoUkhM4kSW3RWgyAzXCr/AwddrHM29ca/J0VQv+nSLoGOtctuvGSfnzb5U8L/YtXX1TveaJkfCAc51HQcXs6AENrcKbZS7VKDcjGTW/Wdmt6L7a8w9u6fIB2No345NHdYED5y6+1NEZGBMkLZH4DwwkH2nxVL6yogaAcG8SgFRuJ14GqltEZvtoQ+rAH/ZynajbnCsAEqJNPgovln8cTXK18FX/p2L7SIczusEBMglVQ9nemNlPYeTc1yHVmlql48K1B4f4IqZqSvOZtu725LC95LAAAdK57hC87QjgNAoVNxepSUF7wWoBQEVJvfZLcjCRutVtBbMVLqoY4CPpKjbqxxy7PHc0yRKBlwoJzOwi8x6Xs48QcxlJ9dULLIun/G0dvUvyKJK8rPU9Y34Qr89UVWKnMQQ5cxP4sBJkvdbI7Jl47XpncdmrkyDaTaxeWI9cWcY+imG9AiW5b/9fdba+PSpPZHP4uh0gBR8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R0NZJR0Q8LmcQ4WReWkDTyIcZzlILM/AYWZoEcJaZXZDdLmSDlMp49NEOMMC?=
 =?us-ascii?Q?606TK+vIO/OlP2OIefnp++UoIBGXc4Tc+Z5H74G67JqaMN8gMfmhWKUZOQ4d?=
 =?us-ascii?Q?znHt8QTNejfF0WIShHi7fEsWC0hnJ/35xucv2FdOn961NKidagSyrMHZ86tx?=
 =?us-ascii?Q?mA5F1g7AV07l00FwILZDdM7IlwaJJ5yRmP+CvQBWx+WS2h+OwBF6DqBeAazu?=
 =?us-ascii?Q?F4kdp/Z636fg17gf/eXSoPY2knlPGiLgD/9qF9oydYzx8UpIiDaYkxu21Pof?=
 =?us-ascii?Q?4zsLzXdrXsZHCUfR7J9aTdrj05FetmEvaPSEEyyyN2wsw/yV8dVf/ySQr10f?=
 =?us-ascii?Q?4naHeIs3RTdy0JSRHaj4cc/ADmyityp5qiZeu9gPvcNj4UM/gcuYlC5uaVaf?=
 =?us-ascii?Q?vBaG4vtcNUi4HZRTIVP6v+hbSuu0cfkjqZXP7Z2RuzspoaNviuq4OQk57M6t?=
 =?us-ascii?Q?cVR+LS1GLI8Qlp8rAPy2WKvcsl0Ss2zbDTcdgKL9t7dSmeam80BX7tnl6mBg?=
 =?us-ascii?Q?QZYHXzf+lnWrNuEXZz4ucuw2CYetlzYnhB4B9QKwQcdAkAMww/W3Kt7rHwsX?=
 =?us-ascii?Q?D64lrdp4LjxRjxZU9P/c0x0wrqGf/V+orXi1ExEo2WE3oKfeKHh1i37OKoBz?=
 =?us-ascii?Q?pxHiXej/2c8mZ1ojO5tbAv1RcVRtPZv5s4H86MsnLaes6OPllZsm51+a8veX?=
 =?us-ascii?Q?jbpp0TGZW0CUMpXmVi/8+a1P7CVswxfLSb0MRfoBsY1e8HERtXYSkJU0pDA3?=
 =?us-ascii?Q?hQEUjob2oL2wmupZuOguPJgJjS5AHQPRIAL2HbwC58Bp/1YMMm2s+klSUDcp?=
 =?us-ascii?Q?+mrc4PcJABMO6av2mFgewy45UQkfghdLPLmw56TSgg4oYeP970LrxaQp2ngG?=
 =?us-ascii?Q?PUhoD0kThwFwC0zhgC2XE34x3GxkvFlPzA65cYZwQ3LzD7FKQIaGrn+OHJGU?=
 =?us-ascii?Q?lsuhNfyshX6DDKTvrss/S7W/YnTYbmYW5GNzOm4Hwyr66ukYbrKRr7hmz1ng?=
 =?us-ascii?Q?Vcqq6dHC1ZaFfEoCJoLLmsOXhtwRrV80mE/13gaBL4p5Uef6KT9jbrK527A6?=
 =?us-ascii?Q?/N5LmyOXJ2uGuY7gXciYct1iuc+7kpxX/C48kSCBMn269KvEVqQkYfsMrTlU?=
 =?us-ascii?Q?NeOKlIxk0OK20+gpKtxB99MFwQlSuuZ61PrhRWyHWi1AOViQPAnzdClXNRwb?=
 =?us-ascii?Q?uJ20dMHaUsaYRFxDyWM9CBsUGR/4gOykF0OSLsovlKRdEk5Slbp4VwuG2phm?=
 =?us-ascii?Q?tIaz8PpPGtjD+pjnTT+hkLktjWW0nlPxq7An3qXzH6jQ8snTCl1dPtZVdlft?=
 =?us-ascii?Q?/NhAEVbEmH5XVrqL9yvDPRE7lFRrTLHfUgXatsJYMLlqzKkFotTtgdHmazOx?=
 =?us-ascii?Q?BFyzxQqwmLVmVJlyxZgLF1LuNU6W1U8kgRFHonXlWnN7zrcN6RH90heAC/HW?=
 =?us-ascii?Q?3DXF3F2DZuc0NAAF0/pPFgEii+NiNVHu+47lMGN2UFEks2J0L0S4Sg2QdHJL?=
 =?us-ascii?Q?FNfagNIOhqQgBJA9s1tdfuMy5DOwgZHEpmfwH3/mwpRqn+kZC2H9Mbsu7Fbd?=
 =?us-ascii?Q?xlPSRuATflxEp/Nip9R/9PndHjYu/T5L9OpBzkzZwbGtkb0cPwwl2V6hTkfV?=
 =?us-ascii?Q?b7msp4VCQkRfb18+HLZSZi344+LT9F5hKWbszbC/X7xqalN+w5mIuiM8RvsC?=
 =?us-ascii?Q?dAGfAQVDWiUm1ByD16aqRpuOL4xQsaD0pJuwP8U7Dic9P21zhPVNhnCl3Jdt?=
 =?us-ascii?Q?3nkEVUWzL9Lr6vWzkDWM1i99A7j9TmIO7Meb5RJ/WviT9cqybHC7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d19da11c-87ac-4e9c-4178-08df5a0b5b78
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:54:53.6465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B6Hz1T9xUoP6IcJaIP+i/5KLNDLt8JTl9nOxgFBZSU5ghrzio3cYwHhzLpixNrxVeZz0pqr9ecjR9cSb/bGupD94X0YyV7ymVyAjV7pQN5908KzbM77Te+lewWoZzALY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9906

On Sun, Dec 13, 2026 at 04:54:49PM +0000, Lee Jones wrote:
> When either argument to min_odd() is zero (for example when a DMA device
> reports max_xor or max_pq as 0), val evaluates to 0 and val - 1
> underflows to UINT_MAX.  In dmatest_func(), this sets src->cnt to
> UINT_MAX, which wraps around the (src->cnt + dst->cnt) >= 255 check and
> causes dmatest_alloc_test_data() to pass 0 to kcalloc() and dereference
> ZERO_SIZE_PTR.
>
> Return 0 from min_odd() when the minimum value is 0, and abort
> dmatest_func() if src->cnt is 0.
>
> Fixes: 8be9e32b310c ("dmatest: adjust invalid module parameters for number of source buffers")
> Closes: https://sashiko.dev/#/bug/linux-ca967586-4fc1-47a3-8616-4a9d21fe7455
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/dma/dmatest.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
> index 2ae3469397f3..5f768bb9a29f 100644
> --- a/drivers/dma/dmatest.c
> +++ b/drivers/dma/dmatest.c
> @@ -457,6 +457,9 @@ static unsigned int min_odd(unsigned int x, unsigned int y)
>  {
>  	unsigned int val = min(x, y);
>
> +	if (!val)
> +		return 0;
> +
>  	return val % 2 ? val : val - 1;
>  }
>
> @@ -650,6 +653,9 @@ static int dmatest_func(void *data)
>  	} else
>  		goto err_thread_type;
>
> +	if (!src->cnt)
> +		goto err_free_coefs;
> +
>  	/* Check if buffer count fits into map count variable (u8) */
>  	if ((src->cnt + dst->cnt) >= 255) {
>  		pr_err("too many buffers (%d of 255 supported)\n",
> --
> 2.56.1.987.g2ec0ab4260-goog
>
