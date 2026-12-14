Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275520;
	b=Bjz+8IzCjc/IWPZevWey/MkFVl/0EIC8/0pDXAVdzgq8qLtznSvFRivXCsCpjudbbRJ2
	 um3Pnyv0bYVOSYCYJ9w2YZ38gEnMe0GhUfuVpsecSZHp6Cno/cAK2+KYOBxpOq7eW+sQw
	 U2dKFSEf6Wzm53C8xbkhFEMvKukmANXgiUSqwu0hHLb5sSaKxIws/SUHR80fDc8u/zfc2
	 6ca85HTi/ZWok/aOG0L7d+Rr45LHyOag5b1TByB9ot+jloqtAcwuKIFTwKHb9WA9D7ZaM
	 CnzrK33sw0qLBRR+9CHepuW6+sA8EBRJ9yXXHh3SAo1eDSs2Yl6s+eoHYPJ3auxnV0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275520;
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
	bh=OCJC/5r29mkWIGiNFN4GEMGAhGXWl5rDPDrDlf1gx4I=;
	b=NCI/WbrVP4J+bW2loe6mUMxTDNsL7MKw24KSTdeHmopfqoz8FS3RYz9WNSI+yqbh668I
	 7UP0Szq7npB0X1dpGIMQvi5n0q59zyvfI4rGCPsw5Eog9yzrHfDHHas7YJpIJejJstHGs
	 mBW7yZw6RIXLa3DKW1dY3S7A3MkkKap15khP8pEeN3sspzN6JKvBQhrXLXnzOY4sziCxP
	 jYUoDRTgJbbIRXGQehUGqg5AXWbz7KE2qhapWH2nbzgMqGwD/cFioQM19LRAVEVCBkSPa
	 ppubyaV+/91Ft7eC6lstj+PNYXwiBri2ek75tyVVM/tQljSs/s8rrk1gteavAw2VCQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hSHXmTsc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.5
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010005.outbound.protection.outlook.com [52.101.84.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795C6606A31D;
	Mon, 14 Dec 2026 19:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hSHXmTsc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pn7Ov1Lid8bNfyfYI9Ib8cMLWu6qteEd16nuRVqrIvXlKleeVoRL0eKdoeM1NsgxadBe2kcn8qg9Fsoei3sYRbfiWvciZ0aHdLYN1pTY/qD1dCPPpCzr2H7y5rgY3hDhHQgV/EwnnuchBzvCtf3N8JRoAY1oXzoVSy/mKzgjgJJogmSzf58nqpAegcPF+ZSmThcDQL9CDnVME+pA+BfwVNeVUfKfj5TDB1oP8SbUUYITo3AKLfmS7xgRGppgGSeAyuup+/8+AzsUH+jZfzoIestNuLopbwyDwcKLyL9nb+tegpL/zIgW9fbao1GL5BtEH3ASBHCGQUgVEwP/zJQe6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OCJC/5r29mkWIGiNFN4GEMGAhGXWl5rDPDrDlf1gx4I=;
 b=jdFHy35DPuc5mdkYuM7Z6cD2scAeC1DFJE/y2crqz70l2r3Wa7Eo+JHbShk/iEQGojD6tYUOSzD9nMoqUSwejAxI4W4nQKxVuoaAqtZtflWlPlSGTLl2etQ1KCPZ+W8KufaToCcLb+VUgq2shEEsGepScZg5UsSxbz/vBj4JvHayZSaY0lDImLfkdF+e2h1N+qQtnOqlcY9B9E+DMe4URXx23gkPrf5bn3cVRwwLePc+bc+ZBadd8ZY2XLSzgZ8GKRDtUBdHO0sDJ2fAAEPkCZxjQC9sIjOjS7LIc8fVwkkaXlqwnPLvmKJ5iORWVWBxkNvf2tS/99qDv2ktRBSvaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OCJC/5r29mkWIGiNFN4GEMGAhGXWl5rDPDrDlf1gx4I=;
 b=hSHXmTscS37VYxbCC6g8Xl35iEk6JG/7rZzpnikyHuFF2dYDovRsEkdlb1lPLLPItFvOsjVaaA1ujByYo5LpPl43a+cY0TNSg4ytv6dZbSZhXH5VjBY0ADeGPc3Co319whg1bkXJONApvZydDeIU1mCqQg4hDzRVTMpYiyHLy66j03FMQDHWPkR51b9jrfxyTtgmiIQhmHnn5FXty1//N2fhAvDnD8sQonFQERGFGZdfsKpKKL09Leh1/qTwXep8Tl91/9njGlZhq8QPTw1zHGi4IwxOdPw3DsexONbz7Y7oztXjoyBof7bgwS809r59Hzj5YvUMCKUN3vOfiqrHTg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB10942.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 19:11:56 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:11:56 +0000
Date: Mon, 14 Dec 2026 13:11:47 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Daniel Byrne <daniel1.byrne@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 09/10] dmaengine: idxd: free the queue interrupt when
 the percpu_ref setup fails
Message-ID: <ayA_cw69upasYn2z@SMW015318>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-10-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211152113.597556-10-daniel1.byrne@intel.com>
X-ClientProxiedBy: PH8PR02CA0043.namprd02.prod.outlook.com
 (2603:10b6:510:2da::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB10942:EE_
X-MS-PublicTrafficType: Email
client-request-id: e8daaf20-bba3-4c09-9019-b0dae6e1da41
request-id: e587bbc6-805f-42ff-4cbb-08df5a161ebe
X-MS-Office365-Filtering-Correlation-Id: e587bbc6-805f-42ff-4cbb-08df5a161ebe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261026140227099003|56012099006|5023799004|4143699003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	zpHyZOvaEaIDfNvujdR7bFzYskJf3mVgXVQ3bZxKoKLs2T6tC7zmCOR5pB93iJYjVgloHCJVbFrSwkaQ67u/YUPZf/OP8OwoGLYy8rXu2Z3xyNglNXnz/4QLqQR2v7rS/EeUXgSBrw8vnyGWdfDdovrpkzu602TnzG4n/rmA8YhVsEZ+J5WpLo0U61xYFqzZG26aDtWQ8ektILpRiTtqvZjjw+DXEAUPSwcKqaSGbXfbWvpJrGZggrb3Z1TB5mA19ZiEw5ySOvh4u9S9xlEXMKqeD5hKyE5FskSFwZ4c2Vqq4bKfx7d3jrM99b0NeJqPbwUFzYhDN7zN0SQqNHYCwKYgW0P3fxnmsclr2lhoq652jbscJx1u2sSRJ+OfU/nP26XWu+pPM+vDpv7cYH9x6sxD6pzj/yUvbfAVdu7idl01YklcfA2gm9OFNACFHn6FrB1s2GjG/u/T5f0z5peIOddnIt1nHA61PtXwGPssfV4+U6PuryAVA4ZelBvolAeo2DctngwgAfgttMtn2XEYAu65e43Y3COrpeOxVDw9BQe3eOt6Zroti4qwuLMzYWo0yDkB7mZidcBe8fmtA7HLcOzS2GUd5+XVunJp7V7oJw1Oa4tDomwDtc0UyrXtuW85orhjGYyim94YpdQmY8kY8WJ4MqvM9nMpF9r7fb9wdAY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261026140227099003)(56012099006)(5023799004)(4143699003)(11063799006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rFmeHOtarUr6rmNz8+M/8jabLsTSln8Ck1K7pC6UgqlFOSFu0krFdmi/jGpj?=
 =?us-ascii?Q?6Jl+UshEGipvemxwF8aRHsJEmxEISeZuF7unyNF2IQ2Tmpa7XZ6bThS32Fzh?=
 =?us-ascii?Q?GwTO+S2scXFWNTJU9ZjQ9d+amKv7PJiZQ7PMlKYDkfQb94fhGIa8ST0azBU1?=
 =?us-ascii?Q?LkvZ/wjS9crZZYahgEc95nGpQWSIf/vaOSO7i2lK9zgw2v+axxFzMpzdQlgs?=
 =?us-ascii?Q?q6vnvszH8FSlQYJ3wE/2Ij/n/LTtz8t7TRU43HKQ4YqORpItXgJ0neiZOGen?=
 =?us-ascii?Q?hQ+1YEgnoiGWALw+nUOdMNtlCIw59Ib6SaLD+ZPBYjz5oGSEYgeY6k7sOvlf?=
 =?us-ascii?Q?Nq2mEICT9fs8Vh/gAcjGD7F7rwcLRUOf/x8AiFKShQYjgKp4L62Yjg3DXBe4?=
 =?us-ascii?Q?OEQxm+is/+3QVp9lLGgcig9OXnNzHpTVmyu04bqRWlxWqz9ylI/63hKhHCxI?=
 =?us-ascii?Q?aO52H2FKyvbHKWD6rkHiQGCSND66s1aB6k5Uhi99+IUjrGOoLZe5Q5oeP7Cg?=
 =?us-ascii?Q?Vm1c74VnAkD4gIp7cLaeco2M9YdHrwNYI6Ift6fv7gPv8BPUNQ7xyA7X6Vh3?=
 =?us-ascii?Q?Bef26xVitHdn5xI+YvHAuYhIGf0Wug3XmaIDRl7KKORkiAculF8yvl15O2NQ?=
 =?us-ascii?Q?rwyWbH2FkTwZV6Qiyw1tFQcJ/jvnLuy7OTCZGkVFrPW6yVkW7ALQg9jN++iP?=
 =?us-ascii?Q?xiJd2V4IxWLNWo7je1xgCLn1klUei6c2+HGCkS7W1F9uSNsVX7JQOr0ygeHr?=
 =?us-ascii?Q?Zn9YBb+Kkc7tD7pvtKpYVjZeP0PN3fVhYBgrZvIqc21Nc6I0cSeEmqBC5oo0?=
 =?us-ascii?Q?lCFsHeD+/IOC8W13gJPiXdeaMZn8NjzQy3k4fkuKl9SctVMTZKEAfdUe6JtX?=
 =?us-ascii?Q?8U8UeD4RSLHI4f3eAAYDXcFb9y0xKeu5ViUhtaoK6Hj3Kszc0GWOlbHVjXdH?=
 =?us-ascii?Q?B1rxfH3stFC1OT2icibTIrrQalz3VDcqSrz2+GYZUkbmb8D6zgaTfq00WUk9?=
 =?us-ascii?Q?fvUfH5HTqR+R695DpnjhAvQq29ZczjULMC1wsjjkBxffPdm2XNiGPOiY5Ziw?=
 =?us-ascii?Q?QnH7Xr0tEufikhtzB0dvXxrZcgeambgm0XtCMP+viQaELVrHUofMu/u0U5i8?=
 =?us-ascii?Q?iGH/Vc4ceWP4a8ikv4rhFYUAf8jc0qcbQOVHbIZJeDGSfOulf+slw4RrvhLm?=
 =?us-ascii?Q?5yn0jBCOvnSIPv99aCl+DC55fIw8CSkcJuPvtSsAk9xB2HGqHwc99414gAQd?=
 =?us-ascii?Q?j9Q3HSTOAgnH22i2vTQ+TefC7ajVqdcq900AnCbaZdSMNAwFXD/JPrLZDzKi?=
 =?us-ascii?Q?c6KBAGJRshkxll9y/+dYY+IT3Y6KJivsCrAOHBPkfMJAgy0MzX19fAm/UxCC?=
 =?us-ascii?Q?kTfbVEFEImzWJ9HwMPV4mwpfQhUdnLaSUFqXAisABY33SzAFeb1/uqEK8n+X?=
 =?us-ascii?Q?ZgRWTZwKYe/43ph2qfFbrp6NCn1q18XJJuFGEUxN7ol3l92QZXmgmbLQLtFF?=
 =?us-ascii?Q?uOJz7FXWKiG5q5vIhIZ3GRHw7JF3q8Z5wSIJc7jKMtZcyP2YDx39UW7Sb/OE?=
 =?us-ascii?Q?KEPl4edANrqNR6N7WO8O4LcgCJnSYX9J36XsoZr3ScGj9Rb1kUEwJKru5UJY?=
 =?us-ascii?Q?30RMEve6rdGn2WM92HgCq2asPVtDxEVox+0IkLiVnqoK4EJkFf69EEwon1r+?=
 =?us-ascii?Q?LunSWFX45EHVkPBPUMG6xUgGiGafOZ9CYlN2+EOCwGGS4yfdAuQe8enAFGWR?=
 =?us-ascii?Q?gyzB0fhGkS3fOaIXloJdmY+mG7GGzPlM6QzSk6DJJF/NmaXZaVzm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e587bbc6-805f-42ff-4cbb-08df5a161ebe
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:11:56.3455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 079mUj2IkjFAcy6LROSpXWRx6ZLJ5ceV0kMtkfC4ktxl1+Y0WfUGlygDjy2csgSJ46T6W9Q4LIu0sfHDDi/EuxFbJky39dPzDY1AzfijJZaKc9Elt7I0UYaz5oZ1qnPf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10942

On Fri, Dec 11, 2026 at 07:21:12AM -0800, Daniel Byrne wrote:
> When idxd_wq_init_percpu_ref() fails, idxd_drv_enable_wq() unwinds
> through idxd_wq_free_resources() and then idxd_wq_free_irq(). Since
> commit d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is
> reset") the first clears the queue's type, and the second returns at
> once for a queue whose type is not kernel. The interrupt stays
> requested with the queue's interrupt entry as its cookie, and on a
> device that uses interrupt handles the handle is not released. The next
> enable of the queue fails to request the vector.
>
> Allocate the resources before the interrupt is requested. The unwind
> then frees the interrupt first and the resources after it, in the order
> of idxd_drv_disable_wq(), and runs straight through its labels. The two
> steps do not depend on each other. A failed interrupt request now goes
> through idxd_wq_free_resources() as well, which clears the queue's
> type. The dmaengine and iaa_crypto probes clear it themselves after
> any failed enable, so nothing changes for them.
>
> Fixes: d9cfb5193a04 ("dmaengine: idxd: Fix memory leak when a wq is reset")
> Cc: stable@vger.kernel.org # 7.0+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v3: no goto between the error labels (Frank Li). The resources are
> allocated before the interrupt is requested, and the unwind runs
> straight through. The error path was run with fail_function at each of
> its three steps, see the cover letter.
>
> New in v2.
>
>  drivers/dma/idxd/device.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index c187ef12a5e9..d56a4671635b 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1508,13 +1508,6 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>
>  	wq->client_count = 0;
>
> -	rc = idxd_wq_request_irq(wq);
> -	if (rc < 0) {
> -		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> -		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> -		goto err_irq;
> -	}
> -
>  	rc = idxd_wq_alloc_resources(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_WQ_RES_ALLOC_ERR;
> @@ -1522,6 +1515,13 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  		goto err_res_alloc;
>  	}
>
> +	rc = idxd_wq_request_irq(wq);
> +	if (rc < 0) {
> +		idxd->cmd_status = IDXD_SCMD_WQ_IRQ_ERR;
> +		dev_dbg(dev, "WQ %d irq setup failed: %d\n", wq->id, rc);
> +		goto err_irq;
> +	}
> +
>  	rc = idxd_wq_init_percpu_ref(wq);
>  	if (rc < 0) {
>  		idxd->cmd_status = IDXD_SCMD_PERCPU_ERR;
> @@ -1532,10 +1532,14 @@ int idxd_drv_enable_wq(struct idxd_wq *wq)
>  	return 0;
>
>  err_ref:
> -	idxd_wq_free_resources(wq);
> -err_res_alloc:
> +	/*
> +	 * Free the interrupt before the resources. idxd_wq_free_irq() returns
> +	 * at once for a queue whose type idxd_wq_free_resources() has cleared.
> +	 */
>  	idxd_wq_free_irq(wq);
>  err_irq:
> +	idxd_wq_free_resources(wq);
> +err_res_alloc:
>  	idxd_wq_unmap_portal(wq);
>  err_map_portal:
>  	if (idxd_wq_disable(wq, false))
> --
> 2.43.0
>
