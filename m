Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288768;
	b=cUXiGg/3f5wIGfjG+TcmiHXcydSrH11GngMg0AvUsWM79IroV1+RXvzyNzH5jtYbEbrU
	 Y3SpWm4QurcPv5qzs2yKj6diW4bR7mPHnVCGeS15WfWa8png7bryo1eG3J6S9uJ2fwB6O
	 ujV3t9SAqhs1JpJNmOPunos7q69Ot9ilkTYtZ0yNdOKjx/tSdVJtl5gI5p1XLSN0wRI5e
	 SxSJRd0ZvSSCUNLZII0dwwHtM9LrhLgyGASJqUQXE1NHABNJq48ux34ujTZjst9Q+s1FC
	 YjAZ1XG9G0ECx3mMPDlT+7P5FSgqPuIQWyiOB77k/OwC0czUtWJGIP8m/cytAaUy4BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288768;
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
	bh=X0PXD3vZANHUiyh3xiwhnxej4SmNv1JV26lvt78yJ3Q=;
	b=WSweNZwcOZgU8DIdO0J+Fnd30MTBDLbqsdkHDNF4x/YTFKeUxJxkRLJ2XjrXSIx907xX
	 JmiGZFXb+O8ahUAwyQavrBgQS20fMsNkud8UvmtigMWbTestjFSw/M+xA3+HgoumDvhf+
	 j/YibDeRHn8ZCsxehMCLHu0PTtpjV46IxnNfmF0yX9QtK+gKMDNlbPbVWtGtZMS14WFfH
	 IqzHVajIibmLKBDcUX5eindatk4iStm9jABzTY4jbsN3fuT5HU82L67++HT09s9bTPAHp
	 4/XVCBb/LAC8yr2nhVhS3K5PHn6BhTAA736rn+WKSb3ePuT8RCxa1kegMW732LAPlog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pMO2LPYX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.33
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011033.outbound.protection.outlook.com [52.101.70.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DED3606A327;
	Mon, 14 Dec 2026 22:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DED3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pMO2LPYX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOhU9IDSVeJc6vXHtuUTRx3Jrc6AsvgJ8V0qvRlY725oKxnSfNi4cfpDc7+UTcrWXJt2oeeLBoqyY/5EjKkbA5+VG6rB4x6YfljqJkcdkkmmDljDRPfNbbQd+rhrHl0SFX9wzVa5ExarWkdXjFDBXlP232h7dcVQT9eKeBLBkjggAiJ49KN43Ic7sr/hel2vPjZRBAyrMoJJL3nPAPq+Z1TaEqVp9oVZOvR+mLNLcgD4zbmihGGO5H2lo5zD6XTR6ZtWl3BGDR8kh62PuJzj+xTiiLZeiUP5mkRoeKakw+LLxdlTL7LyIj8b2u4Bsyj6kPaWHyWl5v3kpLRSzFKX4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X0PXD3vZANHUiyh3xiwhnxej4SmNv1JV26lvt78yJ3Q=;
 b=HZqhqFikJ8gMOJiiUBsXZCMycw09I6GbOarSQRc1YBLZigeJkFeJvzaCjuWnjfmvXj0nb08Id75QxErX9kRdiiE88Jn/5E4D2CFua9jQiLB6J4gG+VsM2ex67D72VC6C6Phg6K/Yfp7savm+2KXJmD40j6wIr4dqZaG0Y0LiF36u0vKMi42PgobUTuzKvPlzhTSnzC+EEuESMYBcreMnKCz5IzeQXOtA/1pOtzy2SFoPkesFPkdMaNfhDCvmezvqOBc+J6fhPTR+igG/Raeyuk0OKWtyxgiujqjz7zYLaiLQkML9zgpiN9RJnFX0vD8gYh+rlOUA5mB10td0OGXQ1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X0PXD3vZANHUiyh3xiwhnxej4SmNv1JV26lvt78yJ3Q=;
 b=pMO2LPYXdEh4UhS1H1oXOi/aGqh+YE/S8Ynsyyb5w3aSmzjAMipueEA1xqhiA4p/FZukLcjIqWum8p9ArvRqtVeX6jgBj9CXVrsG0mXyyZdkKDJQi1La93fYmbc66FkPiJi0XEnu/ZC8WC8bRSE91PrRV/a1TxN8qAyfZ1sagOfdv4ZYV3JzRSQ21Q0QU4vxBYF/Sbfw4nyAoIQiG8K/3RcSSvM1wIPRckRU4Cj6Br/dtpTgiulyO/Jgh+9MQr22p8xSgxBdCJQpfRWKgJpru3k4HqlzYbz0xJBEVMgmec1euuKhPxViKGqwbq1hoGn+9UClDFysVrZdVU1RtJYqMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB7550.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 22:52:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 22:52:44 +0000
Date: Mon, 14 Dec 2026 17:52:39 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Hiroki Nakajima <3na7nanana@gmail.com>
Cc: Binbin Zhou <zhoubinbin@loongson.cn>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Huacai Chen <chenhuacai@kernel.org>,
	dmaengine@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: loongson2-apb-cmc: Set num_sgs before
 populating sg_req[]
Message-ID: <ayBzNyoPERfIjoGV@lizhi-Precision-Tower-5810>
References: <20261210050938.252491-1-3na7nanana@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210050938.252491-1-3na7nanana@gmail.com>
X-ClientProxiedBy: CPH0EPF000005E4.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::63a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB7550:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3ecf12bf-9191-469c-9860-fe420f7d7578
request-id: 9ed67152-4e81-4035-5250-08df5a34f72b
X-MS-Office365-Filtering-Correlation-Id: 9ed67152-4e81-4035-5250-08df5a34f72b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|10067099003|6133799003|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261009223027099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	tXnEHjignwUQOyZDOJWKoUrBr3KekRNQAaY6tmzyWyf1hnaX+GhSLkmj2NJy1WH52L3FNlzMJQcJnbT9Y292OB5kF+w6freZP0ZtHG0pq1GPf/Sq/XVRfVHGgW+p1rrgyGHQTU1dFF17P/z33nN19vTKOl6QU1Xy+Qh6vvKlb9IbrAjg71UyygVEWozlJ3yZAMZ3ZuZTL9YJB739h83zYdSFAjlMsHlflIhM5j4W2AQ6hkhc+yVFMEN2frdLVrbZLXZTmwmGGman+C4TITrsjzhVNlpEDgJE4cQcuPLqTfkD/YxdyYh+F6QkQNaGl2Ljg2Fs5waQiz6H3Sthc7lItbMRq4gcNUrzF7mWcknp2AmOJ+LIjCAkQO4HaDGRgEEcw38soXJb1azjJA/l2V+qk/sJ3nWWtfD6PrINSZkqrLlox/7gxx5ANoX5MLeuzjk2sY85dFnG7Jvk4F19+X3mEzNMtPa21vsU9CaxfbL+Gldl0fVv0LEuNGguU+FregrCXO9bsOLIX6caPUHu3Jqy5hS1b0abOX4MuX/V3VbUYjrPdFAaMlQOB9rMsZ9/tN9wSXaJ9sLtXrvuUOcRnq4yVjep96grwcFIV9Hre8IlxT8BAWvBW4hw2/3Yb/tVnah/Vf/nKG2Eyxn57M9GDw5+AtgA4EgEQPNPVayVUb753U8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(10067099003)(6133799003)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wmNzfjcUrz+KdEzTHfkkkK3UJ1CLuxPbLrx4nS7rfVcmJx8JoCKeomG6fdkV?=
 =?us-ascii?Q?vy/YjgCdFEZMFifjBWn5MkQRZk+hKIXTSnxwRj3nh5yQSlHR/UW5JvxcUdKV?=
 =?us-ascii?Q?r6cmA1DRm2KOVZQMOXX+eSU22yH1xh/dpDhcCWoi2MEPVZZB0goOOhZ6xoVX?=
 =?us-ascii?Q?emVtZMhb/c3ufpvLhn3m2U95c1pOCCJmeH8nDepX7xti6eMqmgp5b0Kouops?=
 =?us-ascii?Q?3OrTnq/UoTyk7ScfSGhuzNKhFm49XN+nHO7JFVkMa6ofBi4IWvfbhTna8dkN?=
 =?us-ascii?Q?Sig/JcFXUBQSloiA66Lsgy5+KMBvb1DnfNDS5agTMnf5m4VhmWayIvkPJmIV?=
 =?us-ascii?Q?VxePSbu90H4Ly8eCln0q5bo7aGenVEil5r2aJXN3TEr1i3FGGJoJuk9GrkXO?=
 =?us-ascii?Q?ei01WDCycb0uch7XmpliyYl8SvPhzqP2X0EHpRAr0rz2PUeZWnLo0ZlAM/ZI?=
 =?us-ascii?Q?qH9oWBQmSBRaUZ4bGJT53wqWfJYBFigdpZkvUGivPj1gzCvuri+Y1fwc4Mnz?=
 =?us-ascii?Q?UKN23u1J2yf7rkZb8FNqjGQm2fBOh84rlZ4aYQRNO2+bTwqd71NUfGEHc9Bg?=
 =?us-ascii?Q?EH+0Ao3pvuaqYCFd4FG4LnFsE+sgv6WknCRKldopLKIRESV6qdXk4JzAMW/T?=
 =?us-ascii?Q?aiqR6EUHj8VyXE29YfIffkAq83+2wfAoFS3ZzXtQ/eBj50Jq0MulRZo9hhPj?=
 =?us-ascii?Q?nqe1bwYXZa9xsStGOUI++Z4inBEQVRISSQ9Jv1jsWADnbpqD6qfksTRF4XqU?=
 =?us-ascii?Q?bnNf2g9RNjksZZmth732R+seHFyRU9tHiWPLKZ7dkZB/WnNnEDnWzSSpnWHO?=
 =?us-ascii?Q?OhUeT+1IUXQF0neWZhl3z9DdyjNP/1vB+7LZTMv4/c8Y7e82lUlYm2qsg9Je?=
 =?us-ascii?Q?djaFfWFQZkDzdD7MceBWxlO8sOlKC2gWF13iLjdT3NJLUILS208cPea1+mEO?=
 =?us-ascii?Q?z0Pu2m2AeWyQcL18nrIwoTKkn2JK7MQt0tchgH9aIBj4ovWGoyEwoIh178zb?=
 =?us-ascii?Q?F+qhq/x6wmdrhsB5f7eQHiBDJ8eyQjXJJQIehe1kWdSAACmYIC8wiF4NWfn3?=
 =?us-ascii?Q?RitPFkYR95mDOSpzR7R5H5C4lHsoNvWdQyssa15aOS3jB28jezYUqks7vKfT?=
 =?us-ascii?Q?IdCjo/QZ8scMqs7z5vjsqlj22vjAgEWLLTvNNNAlPt3H0d8gdRgVXupnInW9?=
 =?us-ascii?Q?IuuXJqAGxETsxTpOqtWyW6DK2GtiQAANndlh+LtamwQ0H+j7EK7i/xhN5TT8?=
 =?us-ascii?Q?FbQy6JibB2qs7i4QyZxaECNhhl/6oP33wUwB1yobo9lc6jgZarZKVMU8hZXk?=
 =?us-ascii?Q?lQkMClpyJMAlDGGbZPAmuFxTvAwGrJ4PgotTP01aTOobFS1ddDjSRTT2saIB?=
 =?us-ascii?Q?EdhzMK/wCBHeUDvpLDwCVV+/YZZTyqYIHsd8QK9RA78jSdC+U4tBnz8MXK5f?=
 =?us-ascii?Q?LM7DLw5fQMaQYX2/fQkUqN5cUgYsJLEUllTkCU2Z/QDEkUNssu95YkTL0PKY?=
 =?us-ascii?Q?jEwX2tzxJlZwcbc2Xq/24zgBclZdizBcTFL/S3SueQ/bCa/C+BeVy6gj6/ff?=
 =?us-ascii?Q?V4lCP8A7IIX5jJABVkOXe0Wd/b6Vz3bXVJ3LcmVVo2XRe2M7BiB6Qq8GugJH?=
 =?us-ascii?Q?kCxsLoN5y/fd/2vmK9/ibZYlUGW+igmpdEiJowLuRsEw69hPW7U5eTnhjZxl?=
 =?us-ascii?Q?EkxMjqxyBrJQg+iU6XDxIYRirg5WfwfNHF+JD8Uc+r+FZjjFdm8CjuNqHHDn?=
 =?us-ascii?Q?ZnOayx2eA+iF5ndnPJNg2wb8ewgunVCoh8Q/+bumofHGY3yDTlNH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ed67152-4e81-4035-5250-08df5a34f72b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:52:44.2318
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V7dmK7RSrdo3Fw/699gOYU2cLUcTj+72iCn1UVhTrUYaxiPk+PuHMshCkqaq650daSdPa3yhNpxMFV6LwyjQ4W37o+SKU+EThW9bw3h6vFCrjXKGh5Hm4Vd/+V0MI0Ee
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7550

On Thu, Dec 10, 2026 at 02:09:38PM +0900, Hiroki Nakajima wrote:
> sg_req[] is annotated with __counted_by(num_sgs), so num_sgs must be set
> before the array is accessed. kzalloc_flex() only sets the __counted_by()
> counter when the compiler provides working __builtin_counted_by_ref()
> support (GCC 15.1+ or Clang 22.1+). On Clang 20 and 21 (20.1.0 <=
> version < 22.1.0), CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF disables that
> automatic store while __counted_by() remains active, so num_sgs stays
> zero while loongson2_cmc_dma_prep_slave_sg() and
> loongson2_cmc_dma_prep_dma_cyclic() populate sg_req[]. With
> CONFIG_UBSAN_BOUNDS, this triggers an array-index-out-of-bounds report,
> and with CONFIG_UBSAN_TRAP, the first store to sg_req[] traps.
>
> Move the desc->num_sgs assignment right after kzalloc_flex() so the
> counter is set before populating sg_req[].
>
> Fixes: 1c0028e725f1 ("dmaengine: loongson: New driver for the Loongson Multi-Channel DMA controller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Compile-tested drivers/dma/loongson/loongson2-apb-cmc-dma.o on x86_64
> (W=1, CONFIG_COMPILE_TEST=y, CONFIG_LOONGSON2_APB_CMC_DMA=m) with
> GCC 13.2.0, GCC 15.3.0, and Clang 20.1.7 (CONFIG_UBSAN_BOUNDS=y,
> CONFIG_UBSAN_TRAP=n). Clang 20 disassembly confirms the num_sgs store
> precedes every bounds load in both functions. Not runtime-tested.
>
> Found by static analysis; drafted with LLM assistance and reviewed by
> the author.
>
>  drivers/dma/loongson/loongson2-apb-cmc-dma.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/loongson/loongson2-apb-cmc-dma.c b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
> index ae5f2afee54c..6b8f4e53a02e 100644
> --- a/drivers/dma/loongson/loongson2-apb-cmc-dma.c
> +++ b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
> @@ -396,6 +396,7 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
>  	desc = kzalloc_flex(*desc, sg_req, sg_len, GFP_NOWAIT);
>  	if (!desc)
>  		return ERR_PTR(-ENOMEM);
> +	desc->num_sgs = sg_len;
>
>  	for_each_sg(sgl, sg, sg_len, i) {
>  		ret = loongson2_cmc_dma_set_xfer_param(lchan, direction, &buswidth, sg_dma_len(sg));
> @@ -418,7 +419,6 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
>  		desc->sg_req[i].chan_reg.cndtr = num_items;
>  	}
>
> -	desc->num_sgs = sg_len;
>  	desc->cyclic = false;
>
>  	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);
> @@ -456,6 +456,7 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
>  	desc = kzalloc_flex(*desc, sg_req, num_periods, GFP_NOWAIT);
>  	if (!desc)
>  		return ERR_PTR(-ENOMEM);
> +	desc->num_sgs = num_periods;
>
>  	for (i = 0; i < num_periods; i++) {
>  		desc->sg_req[i].len = period_len;
> @@ -466,7 +467,6 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
>  		buf_addr += period_len;
>  	}
>
> -	desc->num_sgs = num_periods;
>  	desc->cyclic = true;
>
>  	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);
>
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> --
> 2.43.0
>
