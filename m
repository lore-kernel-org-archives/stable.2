Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797349884;
	b=yK5qQ8S3Il73JbRpGsLnRjBSLZoogR184mfRzzH6t6GhM5Smsf3CQvy++msoALEWYewA
	 VlegvVqtS7qwMm3XEHFYEA2GethdW7lsbYtKnXQg10tpD2UwCrBkDkX2SdDM6RScbSR5n
	 qOHwhD9jx7RLjVIkQ9ofvzASDlZl1HSaBV2N1zR1ymPdn4FfGQx9BtYOwbDgXso9JkF7R
	 lV9YNuFocHUrHM8GMRCzwiiWKjo3IJwWCqXks6aqgzCFyi7PvCIJft//EtZA8RCwYlcl/
	 KFehjuikBDdYH8V0hcQRYBjQ8ZtpElNYdYYSJSiSr/pETCDrxGQfHFdOYcsZ+PvT9sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349884;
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
	bh=kL5C012fSHBtpmpHqvoj0zNRVQJxP+QB0uQBG/EvFS4=;
	b=HNxDoaN73akucE3JIjC52Di5u91NqDzkEWKSlNSYfqxXbtu683KGTVBqsrVYQkcFmFGj
	 ziNPYDvJaUmznNr+7jeFQkdl4qTSrQ/Di7x9ATlUOvrRnHpoyiYzj67BteJUFmqf2k4V8
	 /w77cOsXU864fPJ/3LvkQKLrm/i2AoZNqjUceTHl0p/14nkjcToP6BnxygB2XuSf4msKt
	 pATXwM4AVwjE0njsRElpMQuMovgQiNqFbAPa8yd2YuXKpqUotV7ykHBNPZJjFm9isTneP
	 L6oaTKQhPBF6z8w9Fu8Wx60jgigs2ZofauvciQRxDr89iVIvDKaHdvgfUWbfciUNdfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="C7U/E6vA";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.9
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011009.outbound.protection.outlook.com [40.107.130.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5708B606A31D;
	Tue, 15 Dec 2026 15:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5708B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=C7U/E6vA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TthNt85zU67njBvtS/41Me03FruHVjGKSZgGvYw5AJjEBbkab4gSQhNZjkhK4B02Aw/YBONxwXAYqTpYcpOs8PGT1XPIIo90GKhhO/YVIy+6244uJ1MVJTFCcOLjTFDOmiivsZ3GYLSTN213GiVxCBa5osNyygtV3UWJtex0SRwT235FJb60e0ehUyLYAFrnd6oj9nGiwZS+Q1Xuv060KnXQe6nNKBGojrI+B8J+LUceLUnzucKOUYYt/GhatoQ6nwKmIUnFHCvwOsCzlmnyirVB4s4tcIV9XWWtMDtbVSj2XyfYwJB93uNyrlk+c30Aql6QTyfY2iz07b4xdaQ2Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kL5C012fSHBtpmpHqvoj0zNRVQJxP+QB0uQBG/EvFS4=;
 b=DLSSsS2HZRX/IYx3PvpplzP/4U47avf0B89qoJV+V0qxyJnO12DKXNoqGrQ4sIKacpeNMgCsymjEkPq9TxX1JMxyteIaCvLYzUIEQqpI5RMjVBp5Yb0IPEBdfoI3z6UE1hJgkXKkVIyW6Nzgk7ZP4X5cxP5mHLNK1WmZ3d5iGk/tTHnJQJcl63ITlGro6vO04Zz0G8+M/S+cMl+uABWzGefSVhryKk7WoafB3sqotWFwTO1E1BoegZNrPtn/ruvniuTzNkq5U92oexhfGCp4Mv1TsDNdC0DeRg9X+xImBXmIG0aJUd4kRYLQS4O0wZtncJXrzB6xlLs/BGSHrbJvpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kL5C012fSHBtpmpHqvoj0zNRVQJxP+QB0uQBG/EvFS4=;
 b=C7U/E6vALOlxUzE7FPbbX3YYrMUIZqWT5HSE0Hah4Psdbq3R7md3WcMSOomVMS2fpitj0hvvSlTIkMWZSadIpOsEHhSNlVMFiO9QBjOFDCH4YfoO17p6ND9eCBeH0CHONzg3GDYPKLZucO0Rs9zc+wGX962va4rzU1+pqoHAaKlP6lY7tRoYIjYYZScSVKvYdTHalbPOCH0FYgT2S20GKNjKUTQBE+/nuFD9Nq6jJDJmIeYbDOJz1HOxIQ/EbpSAr1dZnzcUlApG1udvPIAYOhdS9tTOpahhfPdCVphJCWEGWX8yjKB0UeVUptwX6TesfUsgEF9r0m2zgoqLBQBgxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB174932.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 15:51:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 15:51:17 +0000
Date: Tue, 15 Dec 2026 09:51:06 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Frank Li <Frank.Li@nxp.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Christian Hemp <c.hemp@phytec.de>,
	Guoniu Zhou <guoniu.zhou@nxp.com>, Jacopo Mondi <jacopo@jmondi.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Stefan Riedmueller <s.riedmueller@phytec.de>,
	linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: imx8-isi: Fix chroma DMA addresses for discard
 buffers
Message-ID: <ayFh6mBuZBf1KA-4@SMW015318>
References: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
X-ClientProxiedBy: PH8PR07CA0023.namprd07.prod.outlook.com
 (2603:10b6:510:2cd::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB174932:EE_
X-MS-PublicTrafficType: Email
client-request-id: cee86165-29e3-4503-9061-6de7a277c72a
request-id: d1b89a19-2704-4d07-dbad-08df5ac34187
X-MS-Office365-Filtering-Correlation-Id: d1b89a19-2704-4d07-dbad-08df5ac34187
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|376014|366016|19092799006|18002099003|22082099003|10067099003|261022105027099003|261022115727099003|261022075727099003|261021130227099003|261021133027099003|261021123027099003|261021121427099003|261021135927099003|261026135527099003|261028144727099003|261026140227099003|261026130827099003|261026121527099003|261022113327099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	vCqBggALeDR3QApWX+sgBkOiJNk/R5/1Ts06YnJIp6wsL30loIwETk//RuUXHl+HE0t1jdAURMZNkhbhB25aDHP4huc5KxIrHnkz7AgT0Qts1hjhZ5iV9/SEsMLR/Mij+7CHGkXWnDl24pDrIchUBEQcQ7Hvk6qNnkjgstcLqnfoUswtXgiHPEkSPbkl7nFN4YRss5NXDr5YlHmlWNqvk+7D4bRec6n9JYJu44r6VAQFwPZobZrO5zQWUS7JMhbch03Hb9LyHy16jZabwX6dNWT8ZAvmET97wLLQabtYYRAIqkuq2xWfRjSGwuiL1kV0I1kYzJyQJBfaEVJdQQfIa5ijzSiniZh++AEJ5upVhI1uwd7uoYJ1vhdich5WRDISq3jJ80OXzWlmQd3ikqIeaI2wIFNCbGtzJfZNTfFeYumX2GnvCDfiQdIn+1zpqRWJJ2fNQmKRKY3QO6bT+ZZktpAQIQ6fwBVW8Og4ehKznOdsjR56ZOI9OYmH4kjykvX+NUFUcgFBTdR8umgkeprJNAJD+dZJkNorLsKjlWdECZQnMd3uv1KqFW4JnEJ8669jSPMPSazL5+Z9jxPYIkPHOyp2uQlqWHfevKToRZwcCRRWWfc09y5j6lxvdLruok3mSxYVZBHjv1p8G//uvCxFpzwDHh/bQUbii2fL1LXk1lA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021130227099003)(261021133027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026135527099003)(261028144727099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022113327099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P73F2bQQH8WaQCPOqdsLGlkyUAh29hP57uKTw2HleQUkq5gy5QiMHgII2zzb?=
 =?us-ascii?Q?fZPwU+eEzZyOCU1cgNOTzVv6lH/uioZoWrv/YPnGlGCpwqoL62hUY4esG9BR?=
 =?us-ascii?Q?RW6oC1D68WaN3L8UFL/9T5uf6lUOY6myLvd12sLYqh3Ppzc/vXpbAfJ2/KbI?=
 =?us-ascii?Q?LS9/965SBKHb7Rp5P71MIKTPAikX9+kL+rmlbqKzv1dQoX7Ocp8TnYSlVPvV?=
 =?us-ascii?Q?782fT3TWtlI6ez9QPXPsxi383/Vzr1z6MA2G9ik/J0k1DyjSVe27B18nSDn6?=
 =?us-ascii?Q?vQ/XXkqhId7bxH+FagGEIib7YQSjI0l5c5Gviv/dubCqJmriZ2v6RAavaRFb?=
 =?us-ascii?Q?W4egix1tysahBRsT0l2u62ccRzM+G73DHzRtQc6brJAyuIcpW+0W6J7zF70V?=
 =?us-ascii?Q?03PVty/cbEoi7cgB40eb9mrSDbV4SmlXsEMrD+3WolPQRtZjEDPs/YQ37Vaq?=
 =?us-ascii?Q?Mib+LXRoZJTtRAAAXErkgwcWeVKDpPImqDzJT56tRPDHLLdkgoZciArJTgyb?=
 =?us-ascii?Q?lyH3O2GpDCaodbNUlEhDBm+dc6j9UJo2bgXb8iMUDhdTZxKqdtbHil5J3mUK?=
 =?us-ascii?Q?F3SfkZzG3sbLieZBT/2ovj3BWGtREdcYtJjtAWlU7LwHuqZqk6vv4ZVlvOlS?=
 =?us-ascii?Q?Aj8HfMYwwl+4wd/2OVQJNpaND1YdL1fhOTStYDPx1Bgydtnb0R4zV7rVaMNO?=
 =?us-ascii?Q?VQ5Gk5bkmkLbhTsdMTzVeAPIndYjXUuodGJQhh5TYJFfrJ/ETSvecDNWwQh2?=
 =?us-ascii?Q?DkK+wvNzLXXWUbmF40gTs1t38fFiyPVYDhyRD51mfxYE0loRvsHEoH8y5dQn?=
 =?us-ascii?Q?jF25zy9ZJ0KYAfE5O9dQkOf+xpHZz6IyRcUercrKnXp4wG+4RXJnDxab99Jz?=
 =?us-ascii?Q?fXEHqrb/E3KjNmmb5X1gd/h9ouUiH7DWI0vJ55ehHUEF0dt3Tu2NcLQXxuF0?=
 =?us-ascii?Q?J7/D89IKZ8gFxMY2RGDzfbXETVObAtPldYZEGzgsS8rbstXi2p0RbQ6PPi7z?=
 =?us-ascii?Q?DLQpyCtAH2nARI0jxATWwBtSMfo+YeiSTGMvzjIjpLHU3whnoJxdzqd4oEqv?=
 =?us-ascii?Q?52BLyWbETXcE/hHjP36UxfztMtkwWIiKeeyGuBFVXTn98D6ZSxQDSXjz4yG3?=
 =?us-ascii?Q?eOqdeU71o0fGxZOtqziYe7pzjLowZXZpLehb893cWy1WjjfwFR1Pkk+Rx1IW?=
 =?us-ascii?Q?0eRMDiVcJDbQVZjjy0C1rY9HC+L2ysbYWVCTUebCmu57PpPAZtceDh34GzQX?=
 =?us-ascii?Q?H+VBE29Tw39G0IYwG9VdSmDUgWQVgxsQESMJEGBw8OYRfmSmtIzvy/a/+J1m?=
 =?us-ascii?Q?0iYCqfOJiHj9+E3SJO2M3IixmjLEDU16RVn1R1GUIu/QTG7gL9dWhzLGa4Ua?=
 =?us-ascii?Q?XrpTHqS/Zb9Z4sIwqGtLrJScICPB/H2ktAIX2cQeYN5Vkj0QXSDa9/MDz4nu?=
 =?us-ascii?Q?GsEhIodE8WQDuqTCnNd/p9+so1oH720/hlWyqBkJHQEAMJGu85UzKASXS334?=
 =?us-ascii?Q?qRUV0evwnxLc6zEQczuG5ijEHg5VqzzOzeGtuIBp7RF8O2j2AJFdFlE98EpI?=
 =?us-ascii?Q?TXe4QswcwSsNSnYH9JdcnurVztTYvkYi2oTsJA+M3wHHtogQOE084+xVAqvV?=
 =?us-ascii?Q?b5R+PQhyBbIOmIxuoPa5xbVjlGzRjwCgS16u9r2E7pbaAkccfVJtp2UPDK0h?=
 =?us-ascii?Q?jo7yZPenxJMepo93eXXe4uBgV6knuZNksqRCc6e+qx9hQ+w1SOVk0wsaHxRO?=
 =?us-ascii?Q?aFgEDNOOpyjL6/sD44155r/7AmohPKCF1658Gg9wQBTdHHj+oGsi?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1b89a19-2704-4d07-dbad-08df5ac34187
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:51:17.6563
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: huOHGtxNVFKOZr55ujNrzHoedmbsgsyl178DD9mAqHLzC2H3bYW3R41KZibus+5gPvJrug1sGAxLpy8cd0mFji2epv0lsJ/rDMGDLPmf6jwx092rjmotHqswd8WVGaFi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB174932

On Tue, Dec 15, 2026 at 03:42:12PM +0800, Guoniu Zhou wrote:
> The driver allocates and initializes discard buffers at stream-on
> for use when no vb2 buffer is available.
>
> For formats such as NV12, where multiple color planes share a single
> memory plane, the discard path initializes only the luma DMA address.
> This leaves the chroma DMA address unset, potentially causing the ISI
> to write chroma data outside the discard buffer and corrupt memory.
>
> Reuse the existing chroma DMA address calculation for both vb2 and
> discard buffers.
>
> Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 48 ++++++++++++++--------
>  1 file changed, 30 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> index af91bd65b2c1..439a16d9eaa7 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> @@ -767,9 +767,30 @@ static void mxc_isi_video_free_discard_buffers(struct mxc_isi_video *video)
>  	}
>  }
>
> +static void
> +mxc_isi_video_fill_contiguous_chroma_dma_addrs(const struct mxc_isi_format_info *info,
> +					       const struct v4l2_pix_format_mplane *pix,
> +					       dma_addr_t dma_addrs[3])
> +{
> +	unsigned int size;
> +	unsigned int i;
> +
> +	if (info->color_planes == info->mem_planes)
> +		return;
> +
> +	/* In a single memory plane, the chroma planes follow luma. */
> +	size = pix->plane_fmt[0].bytesperline * pix->height;
> +	for (i = 1; i < info->color_planes; ++i) {
> +		unsigned int vsub = i > 1 ? info->vsub : 1;
> +
> +		dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> +	}
> +}
> +
>  static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
>  {
> -	unsigned int i, j;
> +	dma_addr_t dma_addrs[3] = { 0 };
> +	unsigned int i;
>
>  	/* Allocate memory for each plane. */
>  	for (i = 0; i < video->pix.num_planes; i++) {
> @@ -783,19 +804,22 @@ static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
>  			return -ENOMEM;
>  		}
>
> +		dma_addrs[i] = buf->dma;
> +
>  		dev_dbg(video->pipe->isi->dev,
>  			"discard buffer plane %u: %zu bytes @%pad (CPU address %p)\n",
>  			i, buf->size, &buf->dma, buf->addr);
>  	}
>
> -	/* Fill the DMA addresses in the discard buffers. */
> +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(video->fmtinfo,
> +						       &video->pix, dma_addrs);
> +
> +	/* All discard buffers share the same memory. */
>  	for (i = 0; i < ARRAY_SIZE(video->buf_discard); ++i) {
>  		struct mxc_isi_buffer *buf = &video->buf_discard[i];
>
>  		buf->discard = true;
> -
> -		for (j = 0; j < video->pix.num_planes; ++j)
> -			buf->dma_addrs[j] = video->discard_buffer[j].dma;
> +		memcpy(buf->dma_addrs, dma_addrs, sizeof(dma_addrs));
>  	}
>
>  	return 0;
> @@ -946,19 +970,7 @@ void mxc_isi_video_buffer_init(struct vb2_buffer *vb2, dma_addr_t dma_addrs[3],
>  	for (i = 0; i < info->mem_planes; ++i)
>  		dma_addrs[i] = vb2_dma_contig_plane_dma_addr(vb2, i);
>
> -	/*
> -	 * For single-planar pixel formats with multiple color planes, split
> -	 * the buffer into color planes.
> -	 */
> -	if (info->color_planes != info->mem_planes) {
> -		unsigned int size = pix->plane_fmt[0].bytesperline * pix->height;
> -
> -		for (i = 1; i < info->color_planes; ++i) {
> -			unsigned int vsub = i > 1 ? info->vsub : 1;
> -
> -			dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> -		}
> -	}
> +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(info, pix, dma_addrs);
>  }
>
>  int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2,
>
> ---
> base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> change-id: 20261215-isi_discard_buffer-61ba310a3766
>
> Best regards,
> --
> Guoniu Zhou <guoniu.zhou@oss.nxp.com>
>
>
