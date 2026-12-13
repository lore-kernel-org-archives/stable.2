Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153882;
	b=Dl8MjO3KPrCXlVI21btNIEtQfTORgEBRALGcZmYV4/C3D1llSskjoiZhqT4rqSGpDZUw
	 wT33v2kAlZnlDf+oyyvX7IG33+DZ86nz1Q6LmoPrX/sKHZbBA6hyVvpZmqutzZESNBro2
	 W/RHHD1sQvejbqxiJhdE7H9LmS7eE4qsLTng6AQ1A7u+cDhkdEOjqD1ftb2wYCy09nN9N
	 dwbedJEwEP3tAd1dhqyC7PWfGmmRj9jZxbSzpSAZPqaxG1Mlpea+x6/OKsmILYgVRYo3I
	 vFoEAjUk5P2HlxU0zqBCdbvjHri6jqLmAhJawQIuhy2XOFxjgbwiPPSauSfDeDWcbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153882;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jLYsGwTKfgMPGrbZ+HjQvzy0VPqfzwsPPDFIht6NkQM=;
	b=TEfalPIPvhgg8hX8xdd4nBWnhAhwpPo0Om3znnl4wVPQPbRDZ2iQUE5uknqdgjIsqSxg
	 m+pYEzgwBVSG0ZyJWFUm1CC6gASpKDPg7bUw4Jp1gYwCrv1aVd7FQmuCU61pNqPQGoQL2
	 bBVEKcGi+7KrJ4qnoVi6puRiVN2MtDBl6Is6dsSG7oeAObzj9FJzrnM/VlG79TFDhOQbC
	 txWv0EOBGFbvwM64vXCcSCLusBUk0vmuqqO7EMwdVLPtNIM4INIgcUaHyO3QPnItzUwXU
	 KH4jUIVf8cXANRGjTelN1rmbQbLguG34rGKjIsi1L+D/gUCsHGi5uac8WslpEVkcniw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=PVN00wmL;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22012606A31D;
	Sun, 13 Dec 2026 09:24:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22012606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=PVN00wmL
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 88E51229;
	Sun, 13 Dec 2026 10:21:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797153712;
	bh=A+cABdL5aPalx10OPzxBxBxKo4waWTjUSufb9YMnlO4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PVN00wmLwjjDfCkyJHjEVXmARc8v3unYgrfZsbMkvdVGj/P3ZkMLO16pzpEepnRhX
	 iRuIK7CyzXKCWBPAuoUsuCBYpoeYSwYvwoXITLo0DXiJOeDfclLLF4eXj2fktHD02w
	 U06g/PUb3YMPg5bt51ttgQkyFve7SZYlYhokyQIE=
Date: Sun, 13 Dec 2026 18:24:34 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Allan Siriani <allan@fatecpompeia.edu.br>,
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	David Heidelberg <david@ixit.cz>, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
Message-ID: <20261213092434.GF2111496@killaraus.ideasonboard.com>
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>

Hello,

On Sun, Dec 13, 2026 at 09:56:30AM +0100, Loic Poulain wrote:
> HI Bryan,
> 
> Adding a few more people from the libcamera/framework teams, as I
> think their input and guidance would be valuable.
> 
> On Sun, Dec 13, 2026 at 2:35 AM <bod@kernel.org> wrote:
> >
> > From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >
> > A previous commit moved all of CAMSS buffers to use contiguous buffers.
> > This was done because on systems without IOMMU we need to guarantee that
> > addresses supplied to the upstream writing bus-master are physically
> > contiguous.
> >
> > The problem is contiguous buffers derived from vb2_dma_contig will also be
> > uncached. This causes a massive performance collapse on some older
> > platforms which wasn't immediately apparent on newer systems.
> >
> > Revert to the previous method where IOMMU is available. We want to retain
> > the fix for non-IOMMU systems as the over-run is definitely a bug, but for
> > systems with an IOMMU which is literally every system since aarch64 we want
> > to keep the existing cached buffers since the IOMMU handles physically
> > discontiguous buffers.
> 
> That's not quite accurate. vb2_dma_contig_memops does not imply
> physically contiguous memory, it implies DMA-contiguous memory,
> physically contiguous without an IOMMU, IOVA-contiguous with one.
> 
> vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> at all, it is up to the device to handle the individual segments.
> Our hardware can't, which is also why this patch only programs
> sg_dma_address(sgt->sgl) and hopes the rest follows.
> 
> For MMAP buffers iommu_dma_map_sg() happens to produce a
> single IOVA range, but nothing enforces it, and for imported DMABUF
> there is no contiguity check at all... So a write engine may write in
> unassigned memory past the first segment, which I agree is not fatal
> for the host in IOMMU case (still a bug from sw perspective).
> 
> So there is a subject here,  rather than switching allocators, we should
> keep dma-contig as expected by our hardware, and allow caching.

I agree. Reading the code change before this text I wondered if the
hardware supported SG at all. This makes it clear it doesn't, so
dma-contig is the only correct option.

> My understanding is that we should set q->allow_cache_hints = 1.
> This lets userspace request non-coherent (cached) memory at
> buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> then let it handle the cache maintenance operations.
> 
> From a userspace perspective this makes sense, it's up to e.g.
> libcamera to know when cache maintenance is needed. For instance,
> if the CPU never touches the frame (passed straight to an offline
> engine or to the display), there is no point invalidating or
> cleaning the cache.
> 
> So I think the proper fix is not entirely Qualcomm specific, the driver
> should enable allow_cache_hints, and userspace (libcamera) should
> request non-coherent memory when it actually accesses frames with
> the CPU, e.g for softisp. The same issue applies to any vb2-dma-contig
> driver on a non-coherent platform.
> 
> That said, given we lived with the previous approach (incorrect
> use of the SG list, but nicely cached buffers) for a long time, I
> don't want to block this fix. It would be good though to mention
> this limitation in the commit message, and to add an inline comment
> saying we rely on the SG table being a single DMA segment, or/and
> even enforce a single segment test from the code?

I'd really like to avoid that, and try to implement the right solution
instead.

> > Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> > Cc: stable@vger.kernel.org
> > Reported-by: David Heidelberg <david@ixit.cz>
> > Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz
> > Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > ---
> >  drivers/media/platform/qcom/camss/Kconfig       |  1 +
> >  drivers/media/platform/qcom/camss/camss-video.c | 20 +++++++++++++++++---
> >  drivers/media/platform/qcom/camss/camss.c       |  1 +
> >  drivers/media/platform/qcom/camss/camss.h       |  1 +
> >  4 files changed, 20 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/platform/qcom/camss/Kconfig
> > index 0ba39ec7fac76..1a879c65ca70a 100644
> > --- a/drivers/media/platform/qcom/camss/Kconfig
> > +++ b/drivers/media/platform/qcom/camss/Kconfig
> > @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
> >         select MEDIA_CONTROLLER
> >         select VIDEO_V4L2_SUBDEV_API
> >         select VIDEOBUF2_DMA_CONTIG
> > +       select VIDEOBUF2_DMA_SG
> >         select V4L2_FWNODE
> >         select GENERIC_PHY_MIPI_DPHY
> >         imply PHY_QCOM_MIPI_CSI2
> > diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> > index 678d1cae8daec..8b0c20e4f8f82 100644
> > --- a/drivers/media/platform/qcom/camss/camss-video.c
> > +++ b/drivers/media/platform/qcom/camss/camss-video.c
> > @@ -14,6 +14,7 @@
> >  #include <media/v4l2-ioctl.h>
> >  #include <media/v4l2-mc.h>
> >  #include <media/videobuf2-dma-contig.h>
> > +#include <media/videobuf2-dma-sg.h>
> >
> >  #include "camss-video.h"
> >  #include "camss.h"
> > @@ -154,10 +155,20 @@ static int video_buf_init(struct vb2_buffer *vb)
> >                                                    vb);
> >         const struct v4l2_pix_format_mplane *format =
> >                                                 &video->active_fmt.fmt.pix_mp;
> > +       struct sg_table *sgt;
> >         unsigned int i;
> >
> > -       for (i = 0; i < format->num_planes; i++)
> > -               buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
> > +       for (i = 0; i < format->num_planes; i++) {
> > +               if (video->camss->has_iommu) {
> > +                       sgt = vb2_dma_sg_plane_desc(vb, i);
> > +                       if (!sgt)
> > +                               return -EFAULT;
> > +
> > +                       buffer->addr[i] = sg_dma_address(sgt->sgl);
> > +               } else {
> > +                       buffer->addr[i] = vb2_dma_contig_plane_dma_addr(vb, i);
> > +               }
> > +       }
> >
> >         if (format->pixelformat == V4L2_PIX_FMT_NV12 ||
> >                         format->pixelformat == V4L2_PIX_FMT_NV21 ||
> > @@ -712,7 +723,10 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
> >
> >         q = &video->vb2_q;
> >         q->drv_priv = video;
> > -       q->mem_ops = &vb2_dma_contig_memops;
> > +       if (video->camss->has_iommu)
> > +               q->mem_ops = &vb2_dma_sg_memops;
> > +       else
> > +               q->mem_ops = &vb2_dma_contig_memops;
> >         q->ops = &msm_video_vb2_q_ops;
> >         q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> >         q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
> > diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
> > index ddf85e1b8ceac..3c47136da246e 100644
> > --- a/drivers/media/platform/qcom/camss/camss.c
> > +++ b/drivers/media/platform/qcom/camss/camss.c
> > @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev)
> >
> >         atomic_set(&camss->ref_count, 0);
> >         camss->dev = dev;
> > +       camss->has_iommu = of_property_present(dev->of_node, "iommus");
> >         platform_set_drvdata(pdev, camss);
> >
> >         camss->csiphy = devm_kcalloc(dev, camss->res->csiphy_num,
> > diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> > index 734023839abe9..bf823b2bbd8a8 100644
> > --- a/drivers/media/platform/qcom/camss/camss.h
> > +++ b/drivers/media/platform/qcom/camss/camss.h
> > @@ -145,6 +145,7 @@ struct camss {
> >         const struct camss_resources *res;
> >         bool legacy_phy;
> >         struct pm_qos_request cpu_latency;
> > +       bool has_iommu;
> >  };
> >
> >  struct camss_camera_interface {
> >
> > ---
> > base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> > change-id: 20261213-contig-buf-fix-cced00135b79

-- 
Regards,

Laurent Pinchart
