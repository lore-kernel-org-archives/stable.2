Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801946;
	b=jshAZPnokGU7zqwcBX6bw/7KDgUHwxQuyBb4JMVCIFX+4sXribYmel5EPdKQGNt9UWZR
	 XBzxZAqAl0OyEhVvH1ogSp9Id2XG0CzEawHQFqj2jbGQr6EVkhjdCZI9LGTXHUUob+rlI
	 aE+nmX0jiyvZvURgp1X/sgQdQNOIpubDRHqksqIg3fUUP+dTgMpTQ/07EL5SPGoK8qewR
	 EN36pUcgL8byeksoMwuUEkPC9vN9kESTW+YHTnzX/cCJZ1PRrWJIh17zocZDBRmFqfK3+
	 XmIU64tH8r730Ie0MtJaDxO8lVdzpwevQWfBN0JlnIIyusRyRvpINVu8wlWS6WP9r3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801946;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=25SxD+avPd/JHxOuK6ML/WD8sZkGDULbBRL0hLjRq14=;
	b=oUO9+GTUeRwQqJeKz8HJuuuv8tuRbZMX3YsTQAPZBfYarHJnBi8lYS4QV6pnmnbDuOpi
	 csdTXKUlN4nGLD5BcDTCdh++b4E+sax+dGvBCFOe9WdDnloeS1ivRc983Bl1MFKOEnYSr
	 OGe0lcoXLePvoTxaxCUB+WM4TqX5urSCN3j2UahacIKaflsj6JlIF1zJF9i5zDC+ahevi
	 DV47a3yniXQnt0pNA4L7ojeMQ4UFILT3FacdDYdeiQSiap0347Mp6M4j2Xdt/iW0Uspqr
	 NOwlTuceSaJtmZIJyQTfiNEMFXWWOV+P2CXn/4xiIAqvkJrgYbf9vCT7X+3ZhP6wCdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XdUn+wvG;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A104606A33A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A104606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XdUn+wvG
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209073857euoutp012bd4f8c1a21a3904e6180a83f83af547~vhdeJybfF2608426084euoutp01w
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:38:57 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209073857euoutp012bd4f8c1a21a3904e6180a83f83af547~vhdeJybfF2608426084euoutp01w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796801937;
	bh=25SxD+avPd/JHxOuK6ML/WD8sZkGDULbBRL0hLjRq14=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=XdUn+wvGHwQyF92RDJPlS3ibDXOijmuNKKoSJsqLHdWf5FkDi/hbpXfle1rfu97jv
	 4SiIU3KLvqkUr8Dnt6MPmCJzaiUqKp+/JKfgfiCVuUcyO8IfIfqOhyi3cRudojwtY6
	 pEt1nc/GsPK6p00yUwMtXRT+a3Z03kaQcPS+dv7w=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209073856eucas1p2805a070a4beef12648233f4fa50788d7~vhdeAguDd1999219992eucas1p2G;
	Wed,  9 Dec 2026 07:38:56 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209073856eusmtip2920a8a4a8132b7a23d53f5f41a119a84~vhddb__SQ2086420864eusmtip2V;
	Wed,  9 Dec 2026 07:38:56 +0000 (GMT)
Message-ID: <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
Date: Wed, 9 Dec 2026 08:38:55 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] media: videobuf2-core: fix dma-buf leak on
 __prepare_dmabuf() failure
To: Yige Jiang <yigejiang86@gmail.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
	Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org, Hans Verkuil
	<hverkuil+cisco@kernel.org>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261208051046.18219-1-yigejiang86@gmail.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261209073856eucas1p2805a070a4beef12648233f4fa50788d7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3
X-EPHeader: CA
X-CMS-RootMailID: 20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3
References: <CGME20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3@eucas1p1.samsung.com>
	<20261208051046.18219-1-yigejiang86@gmail.com>

On 08.12.2026 06:10, Yige Jiang wrote:
> __prepare_dmabuf() takes a reference on the dma-buf of each plane with
> dma_buf_get() and keeps it in the local planes[] array until the plane
> is attached and stored in vb->planes[].
>
> Commit 95af7c00f35b ("media: videobuf2-core: release all planes first in
> __prepare_dmabuf()") made a failure of attach_dmabuf or map_dmabuf jump
> to err_put_vb2_buf, which only releases the planes already stored in
> vb->planes[]. The references still held in planes[] (for the plane whose
> attach failed and the planes after it, or for the planes after the one
> whose map failed) are never dropped, so those dma-bufs, and the memory
> behind them, can no longer be freed.
>
> attach_dmabuf can fail for arguments under userspace control, so a
> process with access to a video device can repeat this at will.
>
> Clear the local pointer once a plane's reference has been handed over to
> vb->planes[] (including the dbuf_duplicated case, where only the
> attachment is shared), and go through err_put_planes on these failures,
> so that the remaining references are dropped before the acquired planes
> are released.
>
> This was found by an LLM-assisted static analysis tool under
> development. A reproducer using the vim2m test driver under QEMU, with
> no kernel change, confirmed that each failed VIDIOC_QBUF left a dma-buf
> alive after all file descriptors were closed, and that none is left with
> this patch.
>
> Fixes: 95af7c00f35b ("media: videobuf2-core: release all planes first in __prepare_dmabuf()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>

Reviewed-by: Marek Szyprowski <m.szyprowski@samsung.com>


> ---
>
> Notes:
>     How this was made: the bug was found by an LLM-assisted static analysis
>     tool under development; the patch and changelog were drafted with an AI
>     coding assistant, and I have reviewed and tested them.
>     
>     A reproducer is available and will be sent to the maintainers
>     privately, per Documentation/process/security-bugs.rst; it is not
>     posted here.
>     
>     Testing (arm64, QEMU virt, v7.4-rc6 292ac9b693fa, vim2m, 256 failing
>     VIDIOC_QBUF calls from an unprivileged process):
>       without this patch: 256 dma-bufs still alive after every fd is
>         closed, VmallocUsed +153616 kB
>       with this patch: no dma-buf left, VmallocUsed +16 kB
>       control run (same buffers exported and freed, no failing QBUF): no
>         dma-buf left on either kernel
>     W=1 build of videobuf2-core.c: no new warnings.
>
>  drivers/media/common/videobuf2/videobuf2-core.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
> index 66d5cf1e1aea..40a23b70f090 100644
> --- a/drivers/media/common/videobuf2/videobuf2-core.c
> +++ b/drivers/media/common/videobuf2/videobuf2-core.c
> @@ -1487,6 +1487,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
>  					vb->planes[plane].dbuf_duplicated = true;
>  					vb->planes[plane].dbuf = vb->planes[i].dbuf;
>  					vb->planes[plane].mem_priv = vb->planes[i].mem_priv;
> +					planes[plane].dbuf = NULL;
>  					break;
>  				}
>  			}
> @@ -1503,11 +1504,12 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
>  			if (IS_ERR(mem_priv)) {
>  				dprintk(q, 1, "failed to attach dmabuf\n");
>  				ret = PTR_ERR(mem_priv);
> -				goto err_put_vb2_buf;
> +				goto err_put_planes;
>  			}
>  
>  			vb->planes[plane].dbuf = planes[plane].dbuf;
>  			vb->planes[plane].mem_priv = mem_priv;
> +			planes[plane].dbuf = NULL;
>  
>  			/*
>  			 * This pins the buffer(s) with dma_buf_map_attachment()). It's done
> @@ -1518,7 +1520,7 @@ static int __prepare_dmabuf(struct vb2_buffer *vb)
>  			if (ret) {
>  				dprintk(q, 1, "failed to map dmabuf for plane %d\n",
>  					plane);
> -				goto err_put_vb2_buf;
> +				goto err_put_planes;
>  			}
>  			vb->planes[plane].dbuf_mapped = 1;
>  		}
>
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

