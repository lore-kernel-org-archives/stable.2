Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652930;
	b=SUhBoeRWPuEPm7kBebWzoVak7pFKJ5FuCO53ikmYOdDdD+ma5LiMCqMJgwVteDJUj9KI
	 HcC6jy/25LMbPNTWuEGQjMDhQOzoNF8BrwM0DiYRum462Os49ZTyuBaI8UscKoNxcXNYB
	 tYIbjVFzNpIBerT7LKwZMmPgpJx3yUMMkXxCuPpylN7e06LyJVJUPTAWWvYjw3LsdxskM
	 mAL3XNzYRBhjmNHb+2voZQi/TvxM4TYRx/LmitWvmxufDc5+9e+pWeLYkyuqtULQMgFJ4
	 fJdWbcLIrrZmGyHw0Vx+Mpk7H465m1TWcHhwaSE8imm8NvwzL7AVh3jGUNZs7Z/nB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652930;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YfxySuiSIisd8lGQfLNf1WPHCd29ZXx9Lf4Qzx1zPHo=;
	b=AafCHqiEeePxMwTEOi15fgyD4jYxDP1j+eByjWbrQv1eavgVCxFPaEpe0/KIDE7mgDt+
	 KnhZ9igL10SOxEUhpx0wltHLn7t6tMGajb63IyNwNW4axkU6+6KvyLw+KcBn0taGda/fl
	 /yhKC6ANrmh0mbGLYh9goD55Z2hZzL/zcMwDqN/q/ucQZhWCAI7rmn0gBOpEcfG6u4YZz
	 biO1XFtw2KTvJjo/c/dwhdUeK+1rPNcFH7yU431g/0V9ZnelcYNWf+2EKgkHNZiICEie8
	 lSkmZ3Qyuyo7j91jZTcVPV1JTIMEVDyB7cjedmzzsza/OC37sYbbLhdIJf9kwOSlWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=j7W3TDWe;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (unknown [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AFC606A697;
	Wed, 30 Dec 2026 17:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41AFC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=j7W3TDWe
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 260ADFBE;
	Wed, 30 Dec 2026 18:45:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798652739;
	bh=Oj7k2FdqI1RD3i0tS1ncF0OOxI6L3faM25E8IfOn5iA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=j7W3TDWeYguNY/diOZy9anMypB7ZTsbDvGp09LvN27681XOPHYIQrbjfClCw4Plf5
	 +iAFmvTyno6uj6SqwV0E6Lf2vTBc0eXhmR/0pnFr0E6p9TYFkpaI1pG3IMQ1ic+WVf
	 eg4mm3hmaxYqOzg4pdiWsUsNX3IQ/3KUW8HZSTXI=
Date: Wed, 30 Dec 2026 19:48:37 +0200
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
Message-ID: <20261230174837.GB274457@killaraus.ideasonboard.com>
References: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
 <20261230164710.GA274457@killaraus.ideasonboard.com>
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
In-Reply-To: <20261230164710.GA274457@killaraus.ideasonboard.com>

On Wed, Dec 30, 2026 at 06:47:11PM +0200, Laurent Pinchart wrote:
> Hello Zhou,
> 
> On Tue, Dec 15, 2026 at 03:42:12PM +0800, Guoniu Zhou wrote:
> > The driver allocates and initializes discard buffers at stream-on
> > for use when no vb2 buffer is available.
> > 
> > For formats such as NV12, where multiple color planes share a single
> > memory plane, the discard path initializes only the luma DMA address.
> > This leaves the chroma DMA address unset, potentially causing the ISI
> > to write chroma data outside the discard buffer and corrupt memory.
> > 
> > Reuse the existing chroma DMA address calculation for both vb2 and
> > discard buffers.
> > 
> > Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> > ---
> >  .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 48 ++++++++++++++--------
> >  1 file changed, 30 insertions(+), 18 deletions(-)
> > 
> > diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> > index af91bd65b2c1..439a16d9eaa7 100644
> > --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> > +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> > @@ -767,9 +767,30 @@ static void mxc_isi_video_free_discard_buffers(struct mxc_isi_video *video)
> >  	}
> >  }
> >  
> > +static void
> > +mxc_isi_video_fill_contiguous_chroma_dma_addrs(const struct mxc_isi_format_info *info,
> 
> That's a very long function name.
> 
> > +					       const struct v4l2_pix_format_mplane *pix,
> > +					       dma_addr_t dma_addrs[3])
> > +{
> > +	unsigned int size;
> > +	unsigned int i;
> > +
> > +	if (info->color_planes == info->mem_planes)
> > +		return;
> > +
> > +	/* In a single memory plane, the chroma planes follow luma. */
> > +	size = pix->plane_fmt[0].bytesperline * pix->height;
> > +	for (i = 1; i < info->color_planes; ++i) {
> > +		unsigned int vsub = i > 1 ? info->vsub : 1;
> > +
> > +		dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> > +	}
> > +}
> > +
> >  static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
> >  {
> > -	unsigned int i, j;
> > +	dma_addr_t dma_addrs[3] = { 0 };
> > +	unsigned int i;
> >  
> >  	/* Allocate memory for each plane. */
> >  	for (i = 0; i < video->pix.num_planes; i++) {
> > @@ -783,19 +804,22 @@ static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
> >  			return -ENOMEM;
> >  		}
> >  
> > +		dma_addrs[i] = buf->dma;
> > +
> >  		dev_dbg(video->pipe->isi->dev,
> >  			"discard buffer plane %u: %zu bytes @%pad (CPU address %p)\n",
> >  			i, buf->size, &buf->dma, buf->addr);
> >  	}
> >  
> > -	/* Fill the DMA addresses in the discard buffers. */
> > +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(video->fmtinfo,
> > +						       &video->pix, dma_addrs);
> > +
> > +	/* All discard buffers share the same memory. */
> >  	for (i = 0; i < ARRAY_SIZE(video->buf_discard); ++i) {
> >  		struct mxc_isi_buffer *buf = &video->buf_discard[i];
> >  
> >  		buf->discard = true;
> > -
> > -		for (j = 0; j < video->pix.num_planes; ++j)
> > -			buf->dma_addrs[j] = video->discard_buffer[j].dma;
> > +		memcpy(buf->dma_addrs, dma_addrs, sizeof(dma_addrs));
> 
> As the data will be discarded, we could set all dma_addrs to point to
> the beginning of the buffer. That would allow decreasing the amount of
> memory we allocate for discard buffers. The only thing I'm not sure
> about is how the hardware will deal with concurrent DMA transactions
> targetting the same addresses. Can that cause a significant slow down or
> any other bad side effects ?

As that can be handled in a separate patch (it's an optimization
compared to the existing code, not a regression introduced in this
patch), I'll rename the mxc_isi_video_fill_contiguous_chroma_dma_addrs()
function to mxc_isi_video_compute_chroma_addrs() and merge this.

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

Note that I haven't been able to test this change as it requires a
non-raw sensor, and I'm currently lacking one I can easily connect to my
i.MX8 development boards. I hope to fix that at some point in the not
too distant future.

> >  	}
> >  
> >  	return 0;
> > @@ -946,19 +970,7 @@ void mxc_isi_video_buffer_init(struct vb2_buffer *vb2, dma_addr_t dma_addrs[3],
> >  	for (i = 0; i < info->mem_planes; ++i)
> >  		dma_addrs[i] = vb2_dma_contig_plane_dma_addr(vb2, i);
> >  
> > -	/*
> > -	 * For single-planar pixel formats with multiple color planes, split
> > -	 * the buffer into color planes.
> > -	 */
> > -	if (info->color_planes != info->mem_planes) {
> > -		unsigned int size = pix->plane_fmt[0].bytesperline * pix->height;
> > -
> > -		for (i = 1; i < info->color_planes; ++i) {
> > -			unsigned int vsub = i > 1 ? info->vsub : 1;
> > -
> > -			dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> > -		}
> > -	}
> > +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(info, pix, dma_addrs);
> >  }
> >  
> >  int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2,
> > 
> > ---
> > base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> > change-id: 20261215-isi_discard_buffer-61ba310a3766

-- 
Regards,

Laurent Pinchart
