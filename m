Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027453;
	b=n0yvDOLpamxFrF2uPXLZMmCi64It4BiQowW1eF/xbRI5i+PUiA3SQykrMCs0vmQgP87/
	 /UsMOsS19neL5dHCPmGH6AapogTCAIhvuV+uNP/0gLXVx606R1vc0pyn9RBVPZ0jyqlNP
	 R9PwXfIcSJtoL1/XvqwLpGKqCf5i20gJ1DAgGSp+J3gpxn5sPmuKbkUnh0HcqLwdBAaBK
	 HmuWkcZcIJWvSzRSuHLYhgXtUQ+WuOirvObJFEsxcfq2hphP9Aw+5FosdHX+d5nuT1l4B
	 /MA85TPD2/EBxgAOXHhAHKIJORjwTBRbt8dF7DMPEQUwiOPLKcFB6eyMbzlWloKfrTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=;
	b=t2AMG/8bq/TPTFYi6c6fwlSgtBp27H/xKGkv/LzhWtXcD9Wi1Yms06+OtLTFPRy8yDNu
	 rmLF+8yKUrlWcVRACEsCx02aL5yUZ6CBX7Yn2Qj4P2EE69JQxhqPmIlimkErxim8rTKjL
	 H83cEsVDEtKPxWgHsZKpGVOChc7HF/Bvj13a2NJtSe4UDcEhzXXyVE8n78S3CWKOAoxSY
	 bolDLo16yRcIbCei4AIpvoALFOkupgfaRR5zJKp16o7NQ8yr53rtaFA03DMTE4UC9RCLj
	 Llrnq3MSte/jxDKzE1DnkgW2Aenv5/OY7KkpsWsRUm0yoNDLjbWycCWmZ3TrETfGwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHYDqG60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TPTv/URr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A50606A331
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A50606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dHYDqG60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPTv/URr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8RmWP2138420
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=; b=dHYDqG60TvKuzC7b
	VsdDL1aA+CZh8mZdX+sI0yPzAiuqtcRhsgFOdlH6u5eczsJaVYxbpfWExGrUgG2j
	+JdKhMn6FGuzxmMrXpp9JBcuRKs5mW2+KuTSu1KzpgvdjyWEI+n8AJc9hYN4dcj1
	74ENqBW9jRj//RF6eaXuRFFPYY/OyLrzWCa2p1YP1bQAHZVKsO4ql1O15KPEgpq3
	421pdzXu8f3cNFOIL2UuoPS8zKZJA/QLCXv/yOuCKUHBR2Z8jRFRkx6XjgUq6hOP
	ARTFgxpd/HY2PEzvjiLKWoQUOln1fHMLCeQVyVcd6iMnz50CRafjOaOF4ut939S5
	n0VZKQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr0cw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:30:52 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3acc98e3b3cso7689055a91.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027451; x=1796632251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=;
        b=TPTv/URrNdHuw0Kj7G3trniep6lOLG0kORUA5zCedvXxEp8xv6WhTq5Us32yWMd2sP
         YxD+xVPi6AlmwAFxUP6ba44+ZSP6K3oUmwNzwK2PJO4Jv1qibHHqdU2kJxFYNFqCfW+H
         sC9VEik2K7EIRNB4Pln+0lSc1G014DQU4cWMj0IXCXvxpgCDoSFL/PB46oQ1ui3CMXi/
         PwplKnv2Z4mfL8Oh/+W7KXIcwYmSXllEo2nGZTuiuEAh2zg3IwEnaLnEtjW4aMo4mH3i
         /1nYlmtPCVHyABrO6Mt457WpSUzKF0Qjd1L0XlMpTLArc9+ubj2J1g3MfU01cQ/7R73v
         ICdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027451; x=1796632251;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cez4rn4/SgeUh4nkcUN+YC/OP7M2ZbZ/zMrB7hkwmDQ=;
        b=jqVSVkh9EV5DGcEL6e8Hh5J2N4fLMpfxJ51dYB7DohQLkUvYv2YcNiVYOW1sHB4Nsi
         1wtwrTxrHx02HnSeSuSSlRA6YIOU5XKlPh9RQJ26YkYtd+/760yLDuYfPUAx/iGK8/Xr
         ZEgSBst4kOSlzf/Po98tr0ptsYZMOJdrkDyThjyumDGbtvP5YBEutZd2dZtexA+uISIP
         rITdUrbzP2IgmhXVLTqIpBMegphTZHTOgh1OZGWQm4xIY6v/Rbc7xEjpvFp6vV+abGE2
         LSJWXEbNCuA9ryrqnT+v/Y0mG7uD+XMKFbwdNen2dAGk4FkP70Rbua1BoVa4kpQtvicJ
         M5fA==
X-Forwarded-Encrypted: i=1; AL+hErHQWpzXMaPSXsYemEmWxKUfLCbChHurwY5jYS4yqyzg7/OXJZGr3jWrFEOdBRdseU+k2HWeV6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+An5STfWJkitugTq/Zr/Joc1eV0DN2KF4gSFnI2OYlx0f+UGck
	MQrT8Nh6UySVQjFnjGA+JLCkQ/Gw+YToP/WuzsV6A9jW14Q6r6wNcCpXrCaOshDcbu/Oi+jlKLc
	V7felHG6Xx206D3kF7W8JUZtm5PIdUX6W2gqHvny6vEPoIp9Ji5f3YvgdF3g=
X-Gm-Gg: AZFdTZeop0c5c2a1Hv2aJxvWkKiaWvGm3D/KAyGXSAUyoLy39wrHFLdSz8Du1ncBtVM
	0NIBzVFeyuwN3aDV4YJ+yxDxw/ZLuuj0m3sKRHPVeGHtey0/9uDV1PwvOfv18ynJsmxTThj0AUq
	rPOZmLlSFb46yVuUF886Nzq6yX8F0POmoAFmtYAlJ5cWQdxmgacfzR7QmHEnf3G/dsntCnEw3LO
	NXEdZ0IMha1t0tmaeM5XypvddcL3jlXgRRS8MNqsIG1V1+GjJDsLn7dl0kHi7RYfVSHsp7zdTvw
	Bd6uSQwMrrxpeOmIeS3Kb5Dkicjm//cg0p86nZdsXuE0gC0zEyT8JZXx9IUeoVSFDtu2YirEbLW
	l7qI9mBnXGx9eo0gQNzdpkD+GRhVgkCO3Qpqwru8oish3sd/iQ6W0JkT0uCaJF9LYOVSBOBu/DW
	ov
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b41c97ca8fmr30051705a91.52.1796027451404;
        Mon, 30 Nov 2026 00:30:51 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b41c97ca8fmr30051684a91.52.1796027450842;
        Mon, 30 Nov 2026 00:30:50 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm38465780a91.0.2026.11.30.00.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:30:50 -0800 (PST)
Message-ID: <6f4a51b1-a9be-40a5-9961-da2a786656e4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:00:46 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma-buf ops
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d343c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iCSWBTg4hsONGXlMuvYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 0w5l_c9HzVmKW2nRAWcmQZDrY-dGdwjl
X-Proofpoint-ORIG-GUID: 0w5l_c9HzVmKW2nRAWcmQZDrY-dGdwjl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXyLypjIFoQARU
 pfuH5Ni6P4ANtxTMPTP9/AoFS55ryGN/WTV+vV1wIyZX2JyXyB5Y1ON88baSIpYzhPSXQKPp8AM
 8UbaC1mOAgP/p00e1KqAUqeo6VYUrkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX8YWlUqohQoII
 G+hGReADnT+tax9188+5z102iJH+vAlW0emP1MyLIoDQcHprnzzPdqML1AI73Tv3o6QsTA+Otsj
 JOI6nVG2j33up/rkZatVZjXjH6YnWXJxBLlPzt5XmDvcik/VFmd9vxlgP+TPffS8T6SNzQCJA68
 xYuOXmTFLyjEPnGUYK/0Ah5qR7N02vwhbMCgt06uJ8X/bMBEvu5dtvnq1fhfDpza/4PzlLeKMrK
 GhrwSwRivjkjes5VS+i12Me/dJDuyjN1TRMyb3b9tqgVrJQ8PDT6OYsffVFr719kf0+8svVnSmc
 oRCtHw4ppGK9n9ABEN+I0DOJU7i7TmLom1x+VPKHre2WiXr0lTUpbSnQe9s9iScpCEgm8/Lo8iU
 BHj0ydSGBqwp7DR37xmNO0OI/clxF2+MEEiurZyxfMV0rxlQzpcBVFPTnxXHdazGQ4jQ0gnhm1w
 ix8tYgrqLpZBN+dJYlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 30-11-2026 10:22, Shawn Guo wrote:
> A buffer allocated with FASTRPC_IOCTL_ALLOC_DMA_BUFF is exported as a
> dma-buf that can outlive the fastrpc file it was allocated from, but
> it holds no reference on that file's fastrpc_user. The dma-buf
> release, attach and mmap ops nevertheless dereference buf->fl->cctx
> to strip the SID bits from the DSP address. If the fastrpc fd is
> closed first, e.g. when the remoteproc is stopped, the dma-buf release
> reads freed memory:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 00000000000005e9
>   ...
>   Workqueue: events delayed_fput
>   pc : fastrpc_release+0x34/0x70 [fastrpc]
>   lr : dma_buf_release+0x40/0xa0
>   Call trace:
>    fastrpc_release+0x34/0x70 [fastrpc] (P)
>    dma_buf_release+0x40/0xa0
>    dentry_kill+0xec/0x2d4
>    finish_dput+0x1c/0x90
>    dput+0x3c/0x40
>    __fput+0x110/0x2f0
>    delayed_fput+0x4c/0x68
> 
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user. Remove
> fastrpc_ipa_to_dma_addr(), which has no users left.
> 
> The crash was seen once on Nord Ride when stopping the ADSP remoteproc,
> among many test cycles. Whether it happens depends on the dma-buf being
> released after the fastrpc fd and on the freed fastrpc_user having been
> reused.
> 
> Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
> Cc: stable@vger.kernel.org # v7.0+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  drivers/misc/fastrpc.c | 21 +++++++--------------
>  1 file changed, 7 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index be183e55faa1..67a16b2368ba 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -230,6 +230,8 @@ struct fastrpc_buf {
>  	struct device *dev;
>  	void *virt;
>  	dma_addr_t dma_addr;
> +	/* Handle from dma_alloc_coherent(), without the SID bits */
> +	dma_addr_t dma_handle;
Nit: can you add comment for dma_addr also? Something like:
/* DSP-visible IOVA, may include SID bits */

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

>  	u64 size;
>  	/* Lock for dma buf attachments */
>  	struct mutex lock;
> @@ -371,14 +373,6 @@ struct fastrpc_user {
>  	struct kref refcount;
>  };
>  
> -/* Extract SMMU PA from consolidated IOVA */
> -static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
> -{
> -	if (!cctx->soc_data->sid_pos)
> -		return 0;
> -	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
> -}
> -
>  /*
>   * Prepare the consolidated iova to send to DSP by prepending the SID
>   * to smmu PA at the appropriate position
> @@ -482,8 +476,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
>  	if (!buf)
>  		return;
>  
> -	dma_free_coherent(buf->dev, buf->size, buf->virt,
> -			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
> +	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
>  	kfree(buf);
>  }
>  
> @@ -515,6 +508,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
>  		return -ENOMEM;
>  	}
>  
> +	buf->dma_handle = buf->dma_addr;
>  	*obuf = buf;
>  
>  	return 0;
> @@ -896,8 +890,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
>  		return -ENOMEM;
>  
>  	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
> -			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
> -			      buffer->size);
> +			      buffer->dma_handle, buffer->size);
>  	if (ret < 0) {
>  		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
>  		kfree(a);
> @@ -945,8 +938,8 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
>  
>  	dma_resv_assert_held(dmabuf->resv);
>  
> -	return dma_mmap_coherent(buf->dev, vma, buf->virt,
> -				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
> +	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle,
> +				 size);
>  }
>  
>  static const struct dma_buf_ops fastrpc_dma_buf_ops = {

