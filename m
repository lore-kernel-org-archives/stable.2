Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660694;
	b=DHyFcKspfon0go4jqVt3tF1eFdiQFPnZUistaMAz7gSX0VSZBoQ//Yqkgry48u8+ekY0
	 FKAhwH5Ehn84wsVGWrP60WtwF0rn8yY2v4822zzvR3ii8TuHCqppOZ3FIQmJA0QQmN503
	 kMKoqTGYCvLWdLv8yG2eAN4nLlXxBMoGFLjMxmoS6+TOnnrcpo4R4zETzCwFYBhnW9oTZ
	 jxcesA1h0Wfo4P8JME6BmLOYQ2e1KbN909MNuO8Xi9pt6/40i0SkDZjcfISTAdPhaWzqE
	 0XOARggATjHluwC9aYufGl24+JQIZ1j19GMmaZtUCdBMfRv2KAiWk8NwpHXpPAP3uUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660694;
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
	bh=xy8M4nF3FzeQmjqAxEHmsKZW8KcR7jMPwUoUUinVCmg=;
	b=G693pH67NB5ROZWq2gQfsvGKgzoV11md4FZBYPoe3tIZwTGfjMWZSbNQnYNpQmUEX+34
	 korQG96QNFcTkT9R4N1J/q++Gg59gZqWUZqD5ezNN+BxaCVOSWkWB0H6HcFb5xYIdT7o4
	 a7dbL0xzTzD3k/Q5QF2UMx6HFhpHmgZRcdZqv5JPkHvAqLrNvaSj7MmeDIbGtGtgsc5tk
	 IpBpA6+rHFfZJNy35qtQWJpXcNFwYErhC0SYPiCe1Vcwg3CI3jIye9UAeUFNDoqOvUq46
	 C/Q9rz8TGU6Ii/PIP604PLpAACDEdBaA9vizEEjnfzqBRFtNefaRfPcfl4l+eUlNE1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WcUmuN73;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.27
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010027.outbound.protection.outlook.com [52.101.69.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEBE606A31D;
	Mon,  7 Dec 2026 16:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDEBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=WcUmuN73
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Le/VjVSlb0lY7FWuEbt98tjGnXsHZKMjlSU4O6yjH4Nw221ZYYPp1p07qsrzTNilXYSFljH9LE/Bm4nKn4foPr+2khgsEBQor/i0wbvYXDQLAlu9T6dejG68CRdQhUX87zkv+oZ7L+nHi3Vtkcwq0GkSbJsEucONoJB1IgHhyb+jC4ZUkn4tVIJT5Epx+wKdz2AMh1Z3LmpfCCOB6vGzryzd8ykCpPTCIB+XyFpH6rJ3A2wqKhnWS9oie92xU5kGOCNw6W+/1oEdb+3gozPJlugR4lToFwwyXc8BWgHsyNA1rNx3py2OpilE6FcGhfOe5u5kzDSJWwiqy7xV8R42/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xy8M4nF3FzeQmjqAxEHmsKZW8KcR7jMPwUoUUinVCmg=;
 b=ok74DT2nwOfWJ/AG+HhucsHwiH3lGtnyuwcmTQfaGZB2bu/cKaBHXhLTZ67mWliRUnKd8PItLBFvx4nhF5kWqPKSpv775TvXlJSnqw7pidn2VsS8LnlGGTS++hwhNK+dZNBdGiOK2blOUgZgihxgmD4uNeFpAdH+2hUfUVgSzXHuJnnn1GZG6jADZS796+BVpKOKpx1qRy/SxDWpVEVEKmz7DA0LXK65Qphwk3UnSigzIm84Ujk6BBZLcDdVzSDRPK0+IEQqGJDA4v56V9lzhU4xE3wvu43GV8Lc1chOmEP9BSfGMjPZ9PMdAboSfOoMzMmA2+POBAQNct0OD3CMkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xy8M4nF3FzeQmjqAxEHmsKZW8KcR7jMPwUoUUinVCmg=;
 b=WcUmuN73msM3WWNtHXH3gz/JpWxDcNnev8RUOk3CfXAtcaTiOP19BpPFzHSWt93kNwKXc2KrY7hYSxzEKSTVudwS+T9e25xaod/DodTGrAuFuYGfaL9dWpNMsnlI6LY4Lyqic4eOjCk/MlgwuyTCyKBr+VFgNzsMwk/AV4xzAsZ2opkilFUJna/1+7wVBnMOeGOH3simkyiimJxtqwi0+zyMmSjJBpSpTtuxaTHbHVFQK11eV/q1rggTbgcozssuyh3cHSB/oTYgRmzLf5CGiEAvnbiBpuJ8b6Ap5EDej9TaisRb9ekbq+MpVfcsz0khhdxPsszL/zwdypl5D7y/Vw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB6828.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:24:50 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:24:50 +0000
Date: Mon, 7 Dec 2026 10:24:41 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, stable@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ioatdma: fix the source count check for XOR
 validate via PQ
Message-ID: <axbdyd0vikUvzQfw@SMW015318>
References: <20261205064137.2527034-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205064137.2527034-1-praneethb2002@gmail.com>
X-ClientProxiedBy: PH0P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::31) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB6828:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6547c3e-6a76-4f1a-8ee2-720b455bb2f5
request-id: d2816369-59f7-4bfd-b66f-08df547e9dcd
X-MS-Office365-Filtering-Correlation-Id: d2816369-59f7-4bfd-b66f-08df547e9dcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|19092799006|23010399003|22082099003|56012099006|261022075727099003|10067099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	RgkmivHvoG8DQi9bTNIlgjNEKBTORLApMbxMLMsNfc6p4LX5DDZuKiJU2VtB/ItoHmamFszaqbJIhPCVF2VlzIsKBDu4evLaHTe+NQh3VFvwowvdV7n8pJp+m5HlGtgZeBRWWap6SNpEu7bGJZ2LTn2BhrIrnyLO9Xi9hP8Xv4/F5ChzJv5mZr3JPqQMXGFYITl2V5hbDIyJetrMAM6k+uDoJwFQbkTXpV9Ja7t9kGRuDI7kcoqU7+su1rvNcAoXFfnZ6d3VHQ2CKWdEkfQq5DoeSSR6f07EyM+5qtq9WL3CKPMdGzZy28M2LrM7dmlnAa1fAIInoL+kc5IAZGVXVoIF6HUHhnSJghV+AAnLr7Vp6g/Q69QU/x4KcVijGludlB6WdyAjkDDkdnQPYWVp2xpVPLsYu1q1y99vfZEbrDDiQKk+qax1hb9LzlRabU6GfBmIaJoSRCpe9U0NCcYY7X5de65GNKD97IrCMAsk3fxrKCqSSDglGuTWXTt7bn/2Fj3NsUporTvWLssdt5duzkwovEuLhOyDzkCMyuUL5zptgdzHw+Qp0lv9jlWBB1DBkSnpAhIMT8uRD/2ymhkuFroZguHCrmuH8UsvY2B/ixE+QcAMS1QWdZ8wIwgg4uDv
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(19092799006)(23010399003)(22082099003)(56012099006)(261022075727099003)(10067099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FP5AYyv8auJxOlON9Z/jg3Beyz5FF11k95z9bJJzrC8u8iCKky5BC+KDzz4P?=
 =?us-ascii?Q?l60Mj1nt8uOUlQ4S4ceyVOSvKdKMCRGWwEj4vWeRsjMtd3/zMM5HFz1fSsHn?=
 =?us-ascii?Q?yQrxcZos7PX9/P13lvdadwa9vGLP9qhX8uHJbhvfJFOnb9uubfO3Ha6cFfHr?=
 =?us-ascii?Q?rIfPLgQsHO+ZmcbCfmjExSBj9Lwu0zT0IkwVJ+08ko/ByG0Me9W6hNg9IZq8?=
 =?us-ascii?Q?1RDUkZxOJufayi3Tw2nhNirdEmGGFlE6W93QOTiUYHg9YusiJ48WTKhp2Ajw?=
 =?us-ascii?Q?/q+r4vJu3PVadE1SoiKjMTVV2+F8z13RDtu53eGJa5LMwjnCD5zt1u1qQthp?=
 =?us-ascii?Q?lDDPFldGrtZroWXPnUdYcMi+pLGEXk33kPyGtsNItytLMrQSAdfh7XQh51Ds?=
 =?us-ascii?Q?PrQcpd1CsLJnc9My4u92V1SXIUcFnguna6N2QM+1ChHr44u4AwwxP/e+8rJV?=
 =?us-ascii?Q?txCYHPZ0WDsqzUYDb5rBwMU4/TfcgYgdtRkAqq8Q9X3gEw+assUJKm3hxz+u?=
 =?us-ascii?Q?g4vli3+HBDTCiYTD6ACeSTlT2ekVLO2ZEeg/IIvUBT+pG9b//Dr1bw4h23Gw?=
 =?us-ascii?Q?9C6ZkIbkkZw0VggVzjSRPhpvnODKr35FDcTon2HdzxmM68dXaF3Ia/GGcAMu?=
 =?us-ascii?Q?vKAUSLQhatcdc958etrxc3L5OHdPiB2Ayg3YzTb3b4iw2Z7yWMISe8RUHGsg?=
 =?us-ascii?Q?NJ5XPWzhOELuEvMmGWcpuAAqg06sQBwAvz8wXStE5qDiiqBWDjiIDQqJIudQ?=
 =?us-ascii?Q?Tdg6lICjA1N1E5r2DpE3G+e4SQo95716uxkZm/PCMqhqEIBwv/uuW8jT96Ri?=
 =?us-ascii?Q?ACVqhMiHsyU3owFGzhbAmlTO9m9YJFOINH1uxgKeXDtXXsQO26F0qwdWXS3/?=
 =?us-ascii?Q?S3Owu/yGmYrPtXaiAxCSxDMNiVO+fbPl3jMDswrsrfbNTauvFq9xPnK78gWO?=
 =?us-ascii?Q?AkTiEmNkrsFcQm6GvGXlsAc5H48b1ZZ/5D+0jeU5WuOYJrUzAcEWufgZGDS8?=
 =?us-ascii?Q?RpBSv+EsV7w7yHBVJdt76pLrx5o8eFCFC3FhypSUYI5sF4sHRcWCtphPkqAl?=
 =?us-ascii?Q?v5RKIQYi2YhKVKkMdQ5HTjwKW7tS2AS0KtOAzpnm7e8SP0Y8ssttxW9yOQ7e?=
 =?us-ascii?Q?qJqfCvJSixSmthh6kQwdtvbQv/POaeZ9KeePcxUTWVNntHWsll5OoQfVC20J?=
 =?us-ascii?Q?hLtJuVJ6TqpGT6Ebv7n9YfxbL2ZOJ+5ClzRJX6uzFmCeSY9KRfE1W9qqWFa4?=
 =?us-ascii?Q?rUTQ1IEboCD3PGf2NZJIdSK6wXxfaL3hKCVGDIm+Z3d74xFl7biAjosoA3vz?=
 =?us-ascii?Q?9zLCntepy6xa1JG4YBmPrdKZ4hodwjwaiId/af15hmCEsfxdxbXdCR7kJRW1?=
 =?us-ascii?Q?CiIiGUp8LGz8p45dchv+J20I6FxokPdRP/OQsLnSevp/gBkeV22cOtfzmueC?=
 =?us-ascii?Q?OJo/RjyZFZdD015u52Ygk/sA1Yp88YUh7E5RJpPoPuZLJDLhx7gldwmWYI7f?=
 =?us-ascii?Q?CiFFUgH3rdvmlaRZMCGuD94Xy+VthKlTFSLQs9r6TYJTIz2Xf/GRvQB+8vrz?=
 =?us-ascii?Q?2XExKaXGX0UiNF4SxZQ7zhL9v20Jft+eFHCe8aN5gbVQyYIP3dBVTAf+YYfC?=
 =?us-ascii?Q?moq1oxkef9+cj/tO8ulz+P2Fw0kOKadNL6mo7Q8fL339WHDbguOsiDsKVzFT?=
 =?us-ascii?Q?ujaiwZFp/fMN8b6lAZ1NFhfC7I0XAyFX4ayW3lj4lHpVYqDCyy6qX5iFfhhF?=
 =?us-ascii?Q?yrVM1bMSegSjZoBCqXt9vJee/Y3vzm8BId1LVDL+mGVR1nOLbOgm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d2816369-59f7-4bfd-b66f-08df547e9dcd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:24:50.2194
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EAmDRTYXPHhxfd8UIIhR3Q/46QEgtCJrdiw/wM2QjqjUrGC66S+uCq5mpKtl5UfyXx3WtoUmizPyGotj2KDhmhab3ClrMsjv46alQwCa32SUAruOJH/M2EwlODDKzFB6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6828

On Fri, Dec 04, 2026 at 10:41:37PM -0800, Praneeth Balasubramanian wrote:
> [You don't often get email from praneethb2002@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> When the channel has PQ but no XOR, XOR validation is done with a PQ
> validate descriptor. ioat_prep_pqxor_val() passes src[0] as the P
> result and the other src_cnt - 1 buffers as sources. But it picks
> the 16-source helper by looking at src_cnt, not src_cnt - 1.
>
> So a 9-source XOR validation reaches __ioat_prep_pq16_lock() with 8
> sources. That function only handles 9 to 16 sources. It allocates the
> smallest super extended descriptor for 8 sources, and
> src16_cnt_to_hw(8) wraps to 7 in the 3-bit field, which means 16
> sources to the hardware. The engine then reads source entries from
> memory past the allocated descriptor.
>
> Choose the helper by the number of sources that are passed on, as
> ioat_prep_pqxor() and ioat_prep_pq() do. An 8-source validation then
> uses __ioat_prep_pq_lock(), which handles up to 8.
>
> Only hardware with RAID16SS and PQ but without XOR uses this path.
>
> This was found by an LLM-based audit that checks code against the rules
> stated in kernel comments.
>
> Fixes: 7727eaa4490b ("ioatdma: Adding support for 16 src PQ ops and super extended descriptors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
>
> Notes:
>     This was found by an LLM-based audit, part of research at UCSB SecLab.
>     An LLM turned a kernel comment into a rule, and three LLM votes checked
>     the code against it. The fix and changelog were drafted with GLM-5.3,
>     then checked against the source and partly rewritten with Claude Opus
>     5.5. I reviewed the patch and take responsibility for it.
>
>     Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
>     clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
>     reproducer. I do not have this hardware.
>
>  drivers/dma/ioat/prep.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/ioat/prep.c b/drivers/dma/ioat/prep.c
> index 033d9f2b3e2a..0a255f28d903 100644
> --- a/drivers/dma/ioat/prep.c
> +++ b/drivers/dma/ioat/prep.c
> @@ -694,7 +694,8 @@ ioat_prep_pqxor_val(struct dma_chan *chan, dma_addr_t *src,


Supposed no one use that, async_tx already depericated. If someone really
use it, let me know.

https://lore.kernel.org/all/20261015-asycn_tx_remove-v1-0-056a7085e0a1@nxp.com/

Frank

>         flags |= DMA_PREP_PQ_DISABLE_Q;
>         pq[1] = pq[0]; /* specify valid address for disabled result */
>
> -       return src_cnt_flags(src_cnt, flags) > 8 ?
> +       /* src[0] is the destination, so src_cnt - 1 sources are passed on */
> +       return src_cnt_flags(src_cnt - 1, flags) > 8 ?
>                 __ioat_prep_pq16_lock(chan, result, pq, &src[1], src_cnt - 1,
>                                        scf, len, flags) :
>                 __ioat_prep_pq_lock(chan, result, pq, &src[1], src_cnt - 1,
>
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> --
> 2.25.1
>
