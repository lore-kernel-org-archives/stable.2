Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365183;
	b=L79QD3RULFCKJt5OGWGqgHBYfhPBmZ1PJRGLAWRLM5oWC7al6XFQBCwhQGv8XbKbLlKj
	 i89QwMtHZzWnaFQo8cRDDFwKQweiiFodH5nFbtZNdNPVpI1IsYM49snKTw7Zxsg+GfKYc
	 nT9x+taHigp5Er/CvHhfg5ZnN4srpqNy7aF9HKxQOyTbz7gA1l99fKsqSd5yMLhgcHGPn
	 F/g09Ec/wSZ6C/JE6h5JGBL2U1Ll8oR/SxkNWs0md8X/dm9lWe/UNa4H49X1qkpuIDjRt
	 lAF6wPrIto/JcKbu3Gu2b8eJaVqC/aZPEz2ePiEeZ/sWBOaL65cTY941zXmqLx1jIPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365183;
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
	bh=qMyng/wU1c4tUPjjYPxzUIv5rhU7h12n9GTz1dHr8EQ=;
	b=rw4YGFqqbzXWkzh26mjkQnj7hSm0Qae+sL6Id7lvgrwsIi0p7t2TeC3p0qlgUANC28Os
	 2aNxxqNSe8ygSxAJZjE2o2EwIlvTVa7IYF2r7YfmUJ1kp3L5uT1lxK0/4T5P5s0pH/HAn
	 gE9cdiLO0xnewjOpchNPhz76DEn7VJ1RrgFTCrB1gLUWzDok4jbtacfFkgI4n9ni0+002
	 Dt4ZPV2Pc23wQMulg2In7Wg0XTZJoN2MUDpSP8UMiXKD2CpfEQii+RMV81G25C3/Qc4qV
	 kWfRPsy/1MOdl1nlAYju710+7Z1tVsqFw0CVRcVBhjqSfSESnad0BDsKX+TmXH6xvpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jELW5FuO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.60
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013060.outbound.protection.outlook.com [40.107.159.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5AB606A31D;
	Tue, 15 Dec 2026 20:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jELW5FuO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zF+9qg8NrR0JgKBLLWyDcBwWvGHrRUMAerhPziLHKjCwnTJZqN0IKs/hxH5aYWsHjmMH8rVBbl+cAfMD4sZLudAkSl4I7mLg8aW43rnXYIGjdDm84J2gqZUbaqeanwDSyMomGUz5ITBuV12o4zRbrlFXrHYkyHIO4uHsHyxlvlsrPC9GuUSOQfo7Ecb2UdUsnY2YL23Uwz6GT1Ahs15FXJt7KXyIobyxGqv+nzaCVox1VIPhV4CmkKmA1ze6PI51Yd2/z568SCl0JubzU6sw0ulMY4FLvXzzy1aYD8cq2IuMLG6JCDoRJNATumfsBCAm4b0YAZZrEPK9ZYvpPVpqHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qMyng/wU1c4tUPjjYPxzUIv5rhU7h12n9GTz1dHr8EQ=;
 b=xqsJkxFcpXaiG11MztMjpw1NIOOUYAkQaieEh1b90aNAfiTKIy3wlytD0a6lnrp+LLNI8JpkqynYk0iOl4Ne0BAAWIRqmgigUj1DVSxNE+Tw2NoWu1pBjF9owdtk27n20Z5B10k7d6a4oohjadQv5vMCDnXAfsaMSUs79+CgDtn3L6lXhcrnpW8CeOv2whWXk+WO1DbBnBMz89PykasjzAPfLY3XFPqeojWPoigbvVtb0VKQtZrWxLsgpG6Ck+230aG/FD2vr8K+arcnSGufFDEo/hDnNH4ik0uRsRqUl7VYZPt0m+z0x+tyqiak4MMq6wrI1pUhzg/x3PK0XIbmQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qMyng/wU1c4tUPjjYPxzUIv5rhU7h12n9GTz1dHr8EQ=;
 b=jELW5FuO0XY0JZmfACCs0EqM1DgsSd4kLRiM2OS41HyPjwYxLrKKy3G4PPQvqk3I3AE8Ko1WLATUoyBOdoSdjTSMmN5PpaZq6P0K2YWN6po//ZvWkCNSxMLhPtg0f73qKyePfrxCSBZvVUIvF73agnoSGGFayhWR5GJaDbtHbIggFtEOBtlSANUqV8FhKVr1E+TriA93wFZKchTPYAHBMHFPR3Qy2ES11AZRggqXJhflIMZQDK1S/dtZ4nMOCLp+6o8nhWevbxRcv9KKADnaW1CXlpPW2jAGR/ZK3qh0llzH+0PeiTEe5C4eG3CB6LFJoYQAkaQB1vY/KeyW38b8VQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB10011.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:06:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:06:19 +0000
Date: Tue, 15 Dec 2026 15:06:14 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Andy Gross <andy.gross@linaro.org>,
	Sricharan Ramabadhran <quic_srichara@quicinc.com>,
	linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: qcom: bam_dma: fix the descriptor FIFO free
 space calculation
Message-ID: <ayGdtil-U5kqRLF3@lizhi-Precision-Tower-5810>
References: <20261209-bam-fifo-space-v1-1-e1824b94424c@oss.qualcomm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-bam-fifo-space-v1-1-e1824b94424c@oss.qualcomm.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB10011:EE_
X-MS-PublicTrafficType: Email
client-request-id: eec94d3a-f7f1-4e56-99a5-bcb0a5059bc8
request-id: e4772aac-a30c-484d-7c84-08df5ae6e23d
X-MS-Office365-Filtering-Correlation-Id: e4772aac-a30c-484d-7c84-08df5ae6e23d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|19092799006|22082099003|18002099003|10067099003|260925021911599003|261028144727099003|260925021311599003|260925022911599003|56012099006|261022105027099003|261021121427099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	veUE4VDskhSxW3piMYDJ9CO/lkvAgrweBgSU9jl3kFhwFMo+AqL+wQg2XLs9b66XcCTtm55TZQJBfWsjIKXYKaP29O0g+3a3cMJBKO5TvZ2sjAuSEN0elHCqpxfINbBFu/LJ9PqF6wfU0oj07zJqCQvljEv7yNdN9mjoVENbhuvuNvyGNNOBLWMwxXyfUYl7CUPBdMCe5ufleKIyxUYxMjVNXo1JEZ1Q03qJQej5BEwJxkAPfe7lQWojwNMuu0Atn8qP8EDrGnEpKBizcrr/ooLCCPVEEMhwmm6UJFkYrtYHwb4WoufwmmSM69mL8aormKX8q4n63zmuDWkZnOWmHGtwpgG8i69XJFzuC4kQRK3+Rs/9yj2bnBpwT6+j6z2wYb5ro5Iv0EssMIQ15HgRYJ6wEy5S3fJ13zIEglUBg8p8PNe7rJBCDXA8fEdGXo2FWllqwot1tLlfPHwO4Dld9vjMlZIZG1tMv0JEB/UF6Hlf+q2kiirNArZyXIdXunh3JZ36cQax8QM5D5iTILoFP4RnmR2wY78Yi/yhUUAt7OXkx9jhCLCoPwlTUs/7qL75itpdXqhbEJHgPBP+ZT3aw9Zp4PZRShC9tjpx9rc3Mg5647PWj7x/2tJscRA7qtLmyOwk+ZaIi8vKA76SSDnvIxUJlCdHS7RAwJpS+YbGAsw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(260925021911599003)(261028144727099003)(260925021311599003)(260925022911599003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qbD+YjfbCEZ7KcTgjxmIiDW6tWqY2YMN0NqrQENPeFAh9ElbRIXQeFdOhBXw?=
 =?us-ascii?Q?Ej0xKzIPlL6iQdGNd1Bz0pS3rV1j8h26rNAJ1rwq1hMLqeZpq+phxZmttKQw?=
 =?us-ascii?Q?BibxOcOKsr49LWX5oWKkdSHOCw77+nFXPQewggmbDc0/mlU8HsbOiKuMIGfd?=
 =?us-ascii?Q?vymKJd49gyDvc0M68ZzvR4LXofPZ2DV7fEO+90/RZ486cQcCZCi1FJCP49Tn?=
 =?us-ascii?Q?yD0Kv+g3+xflqCUM3dV7G9LfoAXN8wVzLUt+nzfC7bFZbfKFHnFUsobUHFln?=
 =?us-ascii?Q?w4E5qrVCblD6jAXlWfONlOt0fDWoSw5bmgqtSqV4RKXx8d513ELRBqzogExn?=
 =?us-ascii?Q?dwU5H7qstvx8lqr0RCz2ZEJ5JSVwAjlSfuuXSbGaZA1A3W/08B6V0+4r9XVb?=
 =?us-ascii?Q?6HWRjrAbFHv1f2rr7w47QFBs6lHojunb7gZ8hO26JsJBJclg/9Wz+7/Kl3mF?=
 =?us-ascii?Q?GuoC1sidzdVwkPSzucfIndRFESFmi/L7GNVg7HqYUs/3RNGmnGYVAoBypsuF?=
 =?us-ascii?Q?jjus1mOn6sHrZB/uQVJmtbETMDFt+csnVt41d/Ek3kSXxvMbNbFJmQb3Eejh?=
 =?us-ascii?Q?l8wmiiTjOexiVjpyo5NqXGfRig/QCRpGfficbxxenOQW9aDbck7808maw5FU?=
 =?us-ascii?Q?GzeuIysUUT6onnvFZQcSPUCr+TUIKHyxyjPRVnhnUhzm9j32Xdbntj3Ohcag?=
 =?us-ascii?Q?Wo3u/48q5sHl1uQ7E/ntDXssZ4Lb1Em6dbR9XYA/5Oqfj8yFsekYZWJ7Woxb?=
 =?us-ascii?Q?PB7x+1TfRwWYflqV6hZx5fZcdxjGhwvJf9pzt4Wsrcp3QkymooCb4CWNbIvs?=
 =?us-ascii?Q?z0UzJ3bpNEeCCsg2kuHHNSgkSFrQv6Fe9ttz53TUcgHY+i8VLqJhbEDKQaJK?=
 =?us-ascii?Q?o3URbGrimCQA6gbvj0ATI4Es/bP/rDN1CRc7xyqDVA+tYsyCBnVFzG/F+3AR?=
 =?us-ascii?Q?8I3WHKxHQ2fOol30Ppdrgv0CvKc3B9Ib+P2eYBEi+QT/PLQu5c8wEx+f18WI?=
 =?us-ascii?Q?oPoAsp83NfYqId5ynjG+eY21iANdrJiamIEB2yAeNqyL9ZrA5OiZlbjjqBBM?=
 =?us-ascii?Q?1RLtcb0bW33dsv+qHZXcwgYu/9gKOeWzaL1wTiVBnSJjNNKNrgfIAQtH+CmW?=
 =?us-ascii?Q?eN/DjpBdrXzrNSvYX9A3r9VS6taoVG8zVEXZF3xZIBQaBPq0uGhTM9q/G6yt?=
 =?us-ascii?Q?+PP2rYmlEUuZXZ74FqdEPsJVFYkGtSSV+E/zUJmBKMDghttCPejcX/gFyn0q?=
 =?us-ascii?Q?7D7BX1y/L85ykLK4cVWTACzsdDApArIvXiZ1i0dqpGWQ1sPuGT9UqRdvOztn?=
 =?us-ascii?Q?kNi/xfE5oX1caCZX2KfXc39fT2bmnGuTXA+CA+qVIffp1rflGNk5ZNBD415G?=
 =?us-ascii?Q?cFl88sGpmmju1saQua1C3E6G31FInlsdlTNu2J7wpFpvRPMFFfQRe9FZ27kS?=
 =?us-ascii?Q?lMHNU4Kzv6iW7j0xuFKAokOy7aRtIeHbKbcbgv/oseiWiYxv6Pr7SWJZ5/0h?=
 =?us-ascii?Q?0GR6NgfXSAkddtx1sVLW7pGfO9Qruh9fpGCLU/1/0ANeVCqHnAgsUGtaMXub?=
 =?us-ascii?Q?3Zj7nbozJQi1XRE5T4rpMVp6kjrSJniCCQCxrubIDc7Y7urDJxeV7jdjTWq4?=
 =?us-ascii?Q?P9et1S94QkbfBtF67T/bhI2wWP0L2xx2ieqs14oB4xlFVGg9gx5SW7Fsa0MR?=
 =?us-ascii?Q?HVJpuGTTIpVaJgIyAY9UmUPKh9IqXW2nXhFe9LbNT5RxIcmHZH7j+TVQEpyn?=
 =?us-ascii?Q?Ho+CYqHrmZ1ofpVnkuj5t/woLOsw905vdoGd2c+Ej9MNf0oJn2bb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4772aac-a30c-484d-7c84-08df5ae6e23d
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:06:19.5486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JGajFDJLMH4dHus0AvnEBhTDaHEYmHmR+v2XHDiPPfLFEGQmcGpL+Bz7P/4buuwrbmnzHKhH6xx6YTHSJK+UbTkF3kXg0+0kTbzcNOQ0Q/y15KOLRXJetHttmeZExpoj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB10011

On Wed, Dec 09, 2026 at 02:04:33PM +0100, Bartosz Golaszewski wrote:
> The descriptor FIFO has MAX_DESCRIPTORS (4095) entries and the head and
> tail indices wrap modulo MAX_DESCRIPTORS, but the free space is computed
> with CIRC_SPACE() over a ring of MAX_DESCRIPTORS + 1 entries.
>
> Whenever tail >= head this reports one free entry too many. With a full
> FIFO the driver queues one more descriptor, the tail catches up with the
> head and the hardware sees an empty FIFO, losing all pending descriptors.
>
> The completion count had the same problem and was patched up by commit
> f6034225442c ("dmaengine: qcom: bam_dma: Fix completed descriptors count").
>
> Add helpers computing the count and the free space modulo MAX_DESCRIPTORS
> and use them everywhere instead of the CIRC_*() macros.
>
> Cc: stable@vger.kernel.org
> Fixes: 6b4faeac05bc ("dmaengine: qcom-bam: Process multiple pending descriptors")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/qcom/bam_dma.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..528616689ad47743438b93401c8616387d9cc194 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -23,7 +23,6 @@
>   * indication of where the hardware is currently working.
>   */
>
> -#include <linux/circ_buf.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/device.h>
> @@ -371,8 +370,7 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
>  #define BAM_DESC_FIFO_SIZE	SZ_32K
>  #define MAX_DESCRIPTORS (BAM_DESC_FIFO_SIZE / sizeof(struct bam_desc_hw) - 1)
>  #define BAM_FIFO_SIZE	(SZ_32K - 8)
> -#define IS_BUSY(chan)	(CIRC_SPACE(bchan->tail, bchan->head,\
> -			 MAX_DESCRIPTORS + 1) == 0)
> +#define IS_BUSY(chan)	(bam_fifo_space(chan) == 0)
>
>  struct bam_chan {
>  	struct virt_dma_chan vc;
> @@ -407,6 +405,16 @@ static inline struct bam_chan *to_bam_chan(struct dma_chan *common)
>  	return container_of(common, struct bam_chan, vc.chan);
>  }
>
> +static inline u32 bam_fifo_cnt(u32 head, u32 tail)
> +{
> +	return (tail + MAX_DESCRIPTORS - head) % MAX_DESCRIPTORS;
> +}
> +
> +static inline u32 bam_fifo_space(struct bam_chan *bchan)
> +{
> +	return MAX_DESCRIPTORS - 1 - bam_fifo_cnt(bchan->head, bchan->tail);
> +}
> +
>  struct bam_device {
>  	void __iomem *regs;
>  	struct device *dev;
> @@ -869,11 +877,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
>  				       P_SW_OFSTS_MASK;
>  		offset /= sizeof(struct bam_desc_hw);
>
> -		/* Number of bytes available to read */
> -		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
> -
> -		if (offset < bchan->head)
> -			avail--;
> +		/* Number of descriptors processed by the hardware */
> +		avail = bam_fifo_cnt(bchan->head, offset);
>
>  		list_for_each_entry_safe(async_desc, tmp,
>  					 &bchan->desc_list, desc_node) {
> @@ -1060,8 +1065,7 @@ static void bam_start_dma(struct bam_chan *bchan)
>  			bam_apply_new_config(bchan, async_desc->dir);
>
>  		desc = async_desc->curr_desc;
> -		avail = CIRC_SPACE(bchan->tail, bchan->head,
> -				   MAX_DESCRIPTORS + 1);
> +		avail = bam_fifo_space(bchan);
>
>  		if (async_desc->num_desc > avail)
>  			async_desc->xfer_len = avail;
>
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261209-bam-fifo-space-f348081428a1
>
> Best regards,
> --
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>
