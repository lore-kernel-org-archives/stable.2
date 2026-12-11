Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961495;
	b=MUa2n4kWx/Gf8wT/EUsOXRnbubnuN1PFbK9+03TKsUkdkmTfywWgBzd7iRRFR8v0cvGA
	 7jspAelOzm780APkGcpULxGlXvto1XIayIKHhtAYTCyncdcdbK5oODGFToSteL7hXKRTR
	 +WMHqLpsWNNDFLJkkb93Tz+co4982xhHMO8Xsz1rRe1DSIocEtGpXg5k9Fkq2WYf4ypnd
	 DYR0VTCguNBfwsLkVZr1HYh2CqiCyXr/j7nLtmo3BOwMknouBwvMXMaaeAKJ7gA0xf0jB
	 iU/GDicGM2NaSyHwUBppk6O6G5c3V2fwfrIc8sRceI1Z2i53/VBAh9PUsGAdQKiljjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=SQv2LJSMIYhYLGLYKB7CHFsH4JyVHf4nN/+SnjKin+U=;
	b=n0uMuWoIUhNYSRQLWtXn1/QRkrAq/KCBW7LJdfQjlDOPswhKKkWtVkHyjIKtx0/zT9lU
	 zi2snFdcbgSgO/rT/gzoLWs8RE/RAI1MTFA5QquwFpxfRPSKeiUI9KI+JovnlSog1w7+H
	 lX0GVKQOPM3XHOTbfuEbJ5kLk2j4Ng1ZDNpJbOSsPM9fNcxqJz/ShcHV3wrThXJMC5wTv
	 iWtspgmgVhbpnZfIPiO/YZLHI7S4ufB+vTjD2TzSGJvoHa57wkOu9sqDWAnhQJqflvE/b
	 PeNSs38SJFk404lSohdx6embFI3Dx8chEtU1TKXlZV7pdpYqCgF/OLiEJZn7s+d0wCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MUcgdrvg;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB23606A31A;
	Fri, 11 Dec 2026 03:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MUcgdrvg
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB30Rjf2067997;
	Thu, 10 Dec 2026 19:58:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pfpt0220; bh=SQv2LJSMIYhYLGLYKB7CHFsH4
	JyVHf4nN/+SnjKin+U=; b=MUcgdrvg424VhO5sYMgDvwoIk+12xCBDdzSQxOEyN
	ehJXMAPNLPJchKZe99quywtiurI1jSR/iDQp88oTxG6kQwNZaAVS86DMP2NtsoQq
	oR8UdZPzg1c+x+rmDD77ndYRmNk4Ozs29lL5h9P03S3XAYoQZ6LDc8DXVUr3Qldv
	SKDAhQ53+XDlmaFtCrMKfzqcxxsWyFy1aq6k42vzyQyO81ZfBmFoVDDZrPypOWz5
	L+H+e4u74EUB7kt33Ew0QLqB7QfJrCWJtPY4WWPHS90PL4FPSPbrQjm/HY1aUzJ6
	CKxOfrIf69qD/lEBBco5j7mtx6qiIoH0OqcW0lvfbFQtg==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jfs6c5755-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 19:58:00 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 19:57:59 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 19:57:59 -0800
Received: from rkannoth-OptiPlex-7090 (unknown [10.28.36.165])
	by maili.marvell.com (Postfix) with SMTP id 40B0D3F7080;
	Thu, 10 Dec 2026 19:57:54 -0800 (PST)
Date: Fri, 11 Dec 2026 09:27:54 +0530
From: Ratheesh Kannoth <rkannoth@marvell.com>
To: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
CC: Sunil Goutham <sgoutham@marvell.com>,
        Geetha sowjanya
	<gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan
	<bbhushan2@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S.
 Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>,
        "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        <netdev@vger.kernel.org>, Suman Ghosh <sumang@marvell.com>,
        <stable@vger.kernel.org>
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
Message-ID: <axt0wpoYojbHFuS1@rkannoth-OptiPlex-7090>
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNSBTYWx0ZWRfX2yJuUNa21P1v
 KinUA8LNDGGzUq6WsGW3g8qHdF73fHNcBz5EQ/JA1pHWVpH0ARaZMlGw4oW1fmSCM1BAJpLEHML
 cQA7phEaoF3wU1gIPf4hJzAR7L0J92k=
X-Authority-Analysis: v=2.4 cv=WdOZ+EhX c=1 sm=1 tr=0 ts=6b1b74c8 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=QXcCYyLzdtTjyudCfB6f:22 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=M5GUcnROAAAA:8 a=Vudaku_2C8T0F7af610A:9 a=CjuIK1q_8ugA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: 1OhkPp-aDGX7CsrVnKwbAyw8ozHdn6z-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNSBTYWx0ZWRfX9jz6brOsj2uC
 4wtd4ZSOOa9b0Yx8I6am36fEAw3dOk2Pg3ALfV3u4bQ2YJVga7AgDgzSzkBxjcj8ZFQvlC/hdQ5
 6/95NSzL4jQmsJ9/hWVfWcYntPbKBibLS/R9GEl14CjntdYHt/CyPvJI/gT+Yn9gUDSuQY/6Yxw
 DAB+AWMAjrfkLNpBKvBYi592H+TZuDKHYndgBZGZUbLPSqEEYxpxEajl2tGwhU8WQYyk28Zd2Br
 QGl1TIUpOIy3c6AITES8Y8smHODCsADLPGjKG91+TUkI5WPREu+bymyBXwte+DMcO1GQ4k01MLk
 3DiPzWwzfYYmGmlmp4WRY5MRyZIDV6wxsHrE9oZvymDu9lN186iCtq3Y4XNVJiMJTAFhAg85PKe
 no+P32goid1TZkXDBiFrcp4GS17x3+gVQZ0xkQqTzFZ3c6mcUYh3+c+JTqW9jaZ//VEC5utfH5A
 yxQAUWO1Wsopz+UFb+Q==
X-Proofpoint-ORIG-GUID: 1OhkPp-aDGX7CsrVnKwbAyw8ozHdn6z-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01

On 2026-12-10 at 21:25:01, Pierpaolo Iannelli (pierpaoloiannelli18@gmail.com) wrote:
> otx2_refill_pool_ptrs() pushes every buffer into the aura as
> bufptr + OTX2_HEAD_ROOM, but for an xsk pool bufptr is the aligned chunk
> address returned by otx2_xsk_pool_alloc_buf(), which is also xdp->data.
> The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data as
> the start of the packet, so on CN9K every packet received after the first
> refill is read 128 bytes before the address the hardware wrote to: the
> program sees stale UMEM content at the front of the packet and data_end
> cuts off the tail.
>
> cn10k_refill_pool_ptrs() and otx2_rq_aura_pool_init() already skip the
> headroom for xsk pools; do the same in otx2_refill_pool_ptrs().
>
> Not tested on OcteonTX2 hardware: the offset was reproduced with a
> userspace harness that runs the real refill functions from the tree
> against a model of the NPA aura, 8/8 packets read at the wrong address on
> CN9K before the fix and 0/8 after. The CN10K path is unchanged.
>
> Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
> ---
>  drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> index 90af9b9..e0eca3e 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> @@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq_queue *cq)
>  	while (cq->pool_ptrs) {
>  		if (otx2_alloc_buffer(pfvf, cq, &bufptr))
>  			break;
> -		otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_ROOM);
> +		otx2_aura_freeptr(pfvf, cq->cq_idx,
> +				  cq->rbpool->xsk_pool ? bufptr :
> +				  bufptr + OTX2_HEAD_ROOM);
Thanks,

Reviewed-by: Ratheesh Kannoth <rkannoth@marvell.com>

>  		cq->pool_ptrs--;
>  	}
>
> --
> 2.34.1
>
