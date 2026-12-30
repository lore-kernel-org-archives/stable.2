Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649244;
	b=qfviMUrCFpfj8cR/7R+00eCny687eCQoJmoEo2q4NHojZQ4QQ0kvCGC7mCYTC+Ybi1fL
	 vQy16B8t+cWDmpWgP/KrnMtJpFtLZRVP10Qxb57YF3ruUoSYi59sSNadZp7ZR4fgcUwbI
	 38iH9iMIzDD/2yPx0rsumIE7DjQge+CZxc2SV7xiu8+vMTxXHK9kTPOvGY7l/q9j3gEbe
	 fM278I0x/d116cpqHzU4/iVWq3PbWaJZwbPHkMZ3B3E9FJd0giAEWlN1cgFa2lIbingGL
	 sOcDmrFw4GbEhPaSlBw0zQJ6ss4OQKI4AVBFiAFmkedhgMWbjfKqZCjhORPcTLpqQcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649244;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=VruOI/ajVHHj9FYHzJvL8YDGj/cU5o6Qho2mjLNhKQc=;
	b=yhJu+BbBJ5opawK0f+nyB9uS9mZluE9TRqr9pwuymATc7mlRIYvnZnuVTB+eq/MOSPPB
	 TJQKYcF2TJHYUMyuDlxJhN0ODPw5y2tc7tdxPtVamk/pc34i78kKadfdoGnlLBtBT5H0a
	 d5tT8Zri2ij4+jeOetcv0lZDLrMHP8gg4rdhlIoSSXhDPTQfz2j5XBPio25fDXonAZAm0
	 N7fvirewQNwYNAXeR8RudIAGzbmGf56H3JKOm/QQ1ruQLJmDMgef9jrq3DGlPfetBhS2Z
	 /EWi5Cddl5ONziCBXZHusu4Z63b0KDlSaTsfHvb+WcI4GX1XM7veCB/F8z/ATp8KQfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Zw5Kw2IC;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C29606A31F;
	Wed, 30 Dec 2026 16:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Zw5Kw2IC
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0075FC25;
	Wed, 30 Dec 2026 17:44:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798649052;
	bh=B3To83khTLUIE0foSAoATvVAWP49biYksEv6OsXuXJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Zw5Kw2IC2F2m2Mf0yhlE8AvZ07F8gYamzxKCZkOkmbm9dbHEi/wmEfYhoxcgBJ2eQ
	 bNRHTykriblhvwm7D7gQPVtHhwGewdd1nVnwfcQR54TDsDKTMiZ5aAklhKFXbgQCZl
	 80UkVptO+wTHQZcF4LXUKwrDQ+gAk7GmoNtwHWT0=
Date: Wed, 30 Dec 2026 18:47:10 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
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
Message-ID: <20261230164710.GA274457@killaraus.ideasonboard.com>
References: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>

Hello Zhou,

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

That's a very long function name.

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

As the data will be discarded, we could set all dma_addrs to point to
the beginning of the buffer. That would allow decreasing the amount of
memory we allocate for discard buffers. The only thing I'm not sure
about is how the hardware will deal with concurrent DMA transactions
targetting the same addresses. Can that cause a significant slow down or
any other bad side effects ?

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

-- 
Regards,

Laurent Pinchart
