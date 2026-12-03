Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319865;
	b=MYUzboHi8a1N7zhaf/pYWHxEtgWEEokgViMGOCsLyNZp0kF3a5nBy+WzGlQoMQ6QuQUZ
	 PurBsWUehuqUnHtYhHfdJ8BJ4tv8CCUHwiOqi4hoNLPwRVUQXysU3CHQYvGjDVt1jW1aU
	 bjkQhuAMSzFbZ54ICCa9ltZDxo7VWx4CVI1xGgDLCZfh4hdbAuvNL0VA3SjbNQXzbjFek
	 ihe3l/IJuvFg7e4aFPuF+t1xkZNa/j8oKshzwj6+6NB7jwJjB6XEiC6F0TCQK525xxTve
	 9xfrWjPqDVTEFmlYB1IPzZpG+awOd9yzZf5xYguSH5oX8tu6xWuQIBrJE5NE9pzwMsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319865;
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
	bh=14yPMbxaknDV2WHE/lLKhWG9DGbmUUoJB3dUWqSN8o0=;
	b=lsOX+0iWMRw1ywPdQI1UKrjYbVcDqGEGHTgw38N9LBizgN/Df/9swGeWLsq04kr19S+6
	 NG5XggC06e+VT4+gls6YFWUe/YYCyMoCCgv+rbmfsnV9Qw1a+9VWbpy6FtJ+A830hBAlE
	 3Yb6KZSE4KCCXi/Yf+OOhz0Gp9+QoOp+GWh8O63kkViLPFMOUj5bCPFVIs3xw8GoNsMn/
	 NOQ3jOkiTtUXwUZgMYhTHf97Tupt2dXsEiaLeMuIhNTnsraShttxEKJHcn333f42gmmiy
	 +iqWwb8RBYp7lmCDbVV4oAeL/vr8k3ywusICeKZ5jaJUm53TWCahHz9M06QgN3nEDKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hKqlB2mF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.57
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011057.outbound.protection.outlook.com [40.107.130.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DF1606A32D;
	Thu,  3 Dec 2026 17:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hKqlB2mF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aaoZWToYuSoDo0zUAbCjaX84ACOa2OlFSqDpWGxQd7VXlM6rvsyag7eRJ8ue7ULR5ktcru/irnTraVlIwx+uxZSEioiMSF19PboNU/4xJnQ6EtnvTl0HjEjUh/Kyhitn1fKnay3HPsRXI4hZBfsSxt0IeAjQwjl560U2QvGAP1Ve1ag5X/zlinYPdaWiWzcqwXNtMUEG7H1OJFY+EUZfpq3exBRYeoScgPXAs5sVZX0PpgvKZwr0Z5XDMxQFuVJ8xo4N6rEed6f8ArFrcXg+pBHX4Xu0mMzXlIbzYO2u0KUZe4DlaNGC7ld2rN6snsbCRhlytFI+OGr6KuJrDwnWUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14yPMbxaknDV2WHE/lLKhWG9DGbmUUoJB3dUWqSN8o0=;
 b=cjR3v46ojxx0yfLIY1Zy8YH+bhG9+W4V+QfGAz1eFXcTCShyPBfngxVGAHNcyXqBWUFhSCi02+nt0iga96CcEkSQJbaCHTft9zyjBCeajjyGQkAhi4Bs/C/qUA/pHp+YpIzysTsB8846bcoHgO0NLUkGx0g1SB3Jp34qWmz9yLrueaIfD3e08Mm1LXRmEoGEeRPLiRLioB4jfFEtgChrdjejpMfUYGnzThAHmoq9YxAslJU2i3lTwSq5BmeGN2yWqG5/eVfigPJpGCm4gHxw9Ilj4SCOEPLZYLlvjXt8mP3XZ8GkM0Putt409cf4Kb4qjmfvpGMQAyThPPdL5byHOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=14yPMbxaknDV2WHE/lLKhWG9DGbmUUoJB3dUWqSN8o0=;
 b=hKqlB2mFAfWzQVljeyMkk9Up3gWK2QZvH3twfIqzjwru4AlS5gYCpG5cMg/iUksC14kiiPSmxgvXExQeYZmQ+HDFYOkeG4iruCT+QS+H+Ofu10EeOiH5EDmzPAzlf6wZDDlfK6hi3yDGeUJ69cMW+Yyi+oYT1xgItabvB8KR3h/3mH330GxDVu3aPHepAiyEcZiJh9DGTsTIJNY1t1lDFcRFCOfp4QykufNhStyepJWqxHzGusr/ENdPIB+yFv4eiJIsadp9pvWHcg75oNy3Aq8po6s6l1jZZlqUM5IlMXHxwebgmiHVSR9RCjNngulYxOhXafi4O+KwIMvtPRQqzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by FRWPR04MB11248.eurprd04.prod.outlook.com (2603:10a6:d10:172::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 17:44:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:44:11 +0000
Date: Thu, 3 Dec 2026 11:44:01 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 09/10] dmaengine: idxd: free the queue interrupt when
 the percpu_ref setup fails
Message-ID: <axGqYUCn5uH856aH@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-10-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-10-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH7PR10CA0017.namprd10.prod.outlook.com
 (2603:10b6:510:23d::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|FRWPR04MB11248:EE_
X-MS-Office365-Filtering-Correlation-Id: be3d26af-862a-4d64-1f83-08df51650a2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|7416014|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	fPOgN8RiraW3YXX81aigJUBInJjfibAe16SwHZkZK73oFzF2cRPNWwhwAVXm5xpXCaX0Is36nBGi1YVKxpjL4kU96NaLfvZrxs+Y5vF0DdSkvFRCQxkRmPozAAeHDgIqthQlyIJKn2/oOM58vTR39WqZ1U12sZWgF2KF95oW2gRY4ukpC6YMgzVj/GDGFUFlC4ZFEfmwyO3bAd2c7nuJuU2JxxX4T+w55k58p8woJV7Kc3fiUciYO0ZnKb+YQlACBt6o5dKimBmLsQkWHMJJI1fG3mI1LYRbzSqx3q5bk8SSk05pV2mAuNU8IbKch6KQN/P3B78oKCmbpTpxj3YWsAmdEWluFuRD+XxX+VtHM5MGdDGNz7XNW7fMldc5fIvV3NVHAjrxqoupIAV1IXXQq7Znq8TFAPnQ+xqMKgvhFivI5/jTwgWvVUDVXj/cR0L+SkGwaa+FiWexHdoW2B4O+38LgMAiRFJrI0GK7sbif55Pg/Ii7uIpLcH5zGgv0t0uC7pybqOFq+U1KrB/TXCp6FWh+UjOv1pGE69PrOhCJ+z8XYjoWMUG7GJnv3OMaXGYNb8jZn374mC7KDDZzxhXdaGts6n0DyWpUvPbRDMMhXMi4zlPA/X7RknvOQHEVwcZ5AKq8JVJ1LYZm8FrrUuOS6TFhPEkQuWGAu8/1kb/JyQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?E7eA1kU4rkYUhUMsfm99E6K/5t/zr2X3FpAsAa6+wT2ypJz4YqviTnYRAs5t?=
 =?us-ascii?Q?bqWRg+5MtRAc+kiPZJm85Rcn8TLFoq6Z9ITAMAHNRt+5c8xjY3nClcKjDjVd?=
 =?us-ascii?Q?lKoGJiRJYGFkzxlOnAa4jnEYdzngBYi0Frk1OviXFtE8hHpDxkKyOMSAB8Kg?=
 =?us-ascii?Q?zxrR+RR8IbEiheL4hUMpFxzSOyPwk/RnFc1SMYM6RYmVwVdSciokuqGz9rgO?=
 =?us-ascii?Q?6xJBla6QDaLNRuOP4PPK8F3y2gwI4m/pzBEjCmHLa8sTPoz8Zm0ZrG8dh2ID?=
 =?us-ascii?Q?OLH/PWbQmAW9di+djKLuueJtMM9AemNFKlHDBXF/ILL3ErHf7Vogtmipuv9H?=
 =?us-ascii?Q?aRcbUdI1vCDIcYLOyZ3Xw7iGXy/iYKb8HlgB0Z6yWYvHmxHRZQIhakwB2ezl?=
 =?us-ascii?Q?6vwjfIViPPvj2gsnkcfK/SH+CK+zPCL2Z+t6raNb+ipvIUaf4W2Nb3R6igaq?=
 =?us-ascii?Q?p6wooBBtzXuVnRZCnCn6x4WlYhpOARZ7tOtF4QL5zhLfnXl+9YJaSydimsb7?=
 =?us-ascii?Q?DSio4llic75dlHKqZiMfk+15sbnEog86f43mpIwpCP+qQ3cGIIEKGiTCVGrF?=
 =?us-ascii?Q?oDbQMVtSIWmbONyog3egtltdQXq5dir8gQm0XTnhjb6JP/YMqcDSjt6sXdSf?=
 =?us-ascii?Q?6+DSTZjJdfSVfhrFeweM4FXai/VbecX1zk4U6sxGU2kFagZo1lqM1uqjGs8p?=
 =?us-ascii?Q?k5t4Q32WuXgHC6/YKHbxNLMkNoQfrQ2oMm82RGPbXdWWFUtrOfpKdxxrSuHv?=
 =?us-ascii?Q?W3yiom2lKOauhNEQoh89CTiS9W8+tjZ4dV6iGiv8qiCqOMrJ/DRdhjOEWGnK?=
 =?us-ascii?Q?qTm930goEFO9z/u9ZORNeEaYaYK87ShmalCiA/jP3KPLGRDK323K60Q8xTVm?=
 =?us-ascii?Q?wBk32gj1giCJtruEu7Ur+6Po+ROV2KWzGOvPNFzaYVSVE1uHafyiKPMWSRNW?=
 =?us-ascii?Q?6mS+k+kLHqvf+Y/tEUIgHPeSSHAYRtSJxmcdM8AhNHcfQ5bClL9Oxuq5zTj/?=
 =?us-ascii?Q?UVTgC/KRF/ZBePANoqG08WlBGJ76v3mPsfY3bRZ2qqfjMbsmquW0fJwv+jvc?=
 =?us-ascii?Q?WiTIhUooufc93dduj952AxPSWzO+QLB8ADJ8zSOj350rOINFIRRVA0MhraR1?=
 =?us-ascii?Q?vK/MuYqHk98+7CvHx9w9TuKY9f9kIIZCLLiEnVgAgVnAg26B0ZIyOp2n5C+K?=
 =?us-ascii?Q?+6Z88J7vZlZOLrnSNv21sugzLqhZ6ZBA0ViYlGgwDEmCef4rHPjewwIQo72k?=
 =?us-ascii?Q?QRgWF4dTLQfQKWFW2EZTWj8DAEEDlctYfxxxWMtE+mwHKilCNUNWN/LrObDa?=
 =?us-ascii?Q?lDMUnKqnu+TCJGJcvdcoAyH+pPANjjB8UaphEDBkwY7TgT3VlodLyVxjOq9W?=
 =?us-ascii?Q?+YIWsImNKIk154WRyJY3h+XEhfDmEiSEBLmdGztKaqVN9SASHxrWzFCGRGxG?=
 =?us-ascii?Q?EZfdcMsekCBKC/+ZJqpl1PV3ooZGhffl9lzlk/iRpCTS8sTWGK9IkTeZGCvl?=
 =?us-ascii?Q?xRej+xgNzrOk0q4fyXUVduS3vtGOAyO0bufHxpJ9d0CloVlZ3zGiAcDcmxMj?=
 =?us-ascii?Q?psTTIKS4bWyvUXq8sWBUMOAHl6fSULvWMuuF6B/AFDphmsMhWGWnWSNl2Y7A?=
 =?us-ascii?Q?F5dqmrgBu7SnnY+RA09Ls1CJnO/Bgk36ZtLYruK79dJuqnVi5bJHINJT9+4u?=
 =?us-ascii?Q?3AlflcxPkXSEjUnqZgpWl2zsN0EuWhUf/8rTf/yeWpY96P3pH2tqLPCNyAKM?=
 =?us-ascii?Q?156JUqcwiKHIwxcrLf/muomHiLwLRj6Eoc5weBF0Wfs2YQ/jmTvk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be3d26af-862a-4d64-1f83-08df51650a2b
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:44:11.4924
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1w2UDpZHNSWOZFwID8UZeVhAW/moZE+Tf7W3y7EXZ4rfD0ENzCfpmjSHk7qg6f7uuoywipe6JLVuybfgLmWj+LtuBM9ZVzkiN6a7SUxG7SSAECmHgmsCiOxrsxumWTJO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR04MB11248

On Mon, Nov 30, 2026 at 11:47:20AM -0800, Daniel Byrne wrote:
> When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
> through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
> commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
> reset") the first clears the queue's type, and the second returns at
> once for a queue whose type is not kernel. The interrupt stays
> requested with the queue's interrupt entry as its cookie, and on a
> device that uses interrupt handles the handle is not released. The next
> enable of the queue fails to request the vector.
>
> Free the interrupt first on that path.
>
> Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
> Cc: stable@vger.kernel.org # 7.0+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> New in v2.
>
>  drivers/dma/idxd/device.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index d1a8ccc14bb4..c4959a653330 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1531,7 +1531,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  	return 0;
>
>  err_ref:
> +	/*
> +	 * idxd_wq_free_irq() goes first: it returns at once for a queue
> +	 * whose type idxd_wq_free_resources() has cleared.
> +	 */
> +	idxd_wq_free_irq(wq);
>  	idxd_wq_free_resources(wq);
> +	goto err_irq;

why need go to here. avoid goto again at error path.

Frank

>  err_res_alloc:
>  	idxd_wq_free_irq(wq);
>  err_irq:
> --
> 2.43.0
>
