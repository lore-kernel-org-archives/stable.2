Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262562;
	b=1hRrXBr7kLSRAOHh5E9AqAohwDdbIotnMKFxGR1OcQu7iLLysWHoWZn9Gs0OXHPiRP1o
	 ld/XLFsktcri0PdyqAsfajZZDtgH8NCiubazmvG2T3hxvZm+8uiuUE+jtnfWXMnF+aiz4
	 4XxaFJFPdnjQuhDX/csYt3l/Rv8YnEd+MQZH7a5LLe6/HR3cfe6Y45ghEhvd6iuBoyfTu
	 fxotn55uICILLZQj3XiMA5AmlzNAA8U8L3MU1e9+EGVRwrir7OrkATc9Y9SVCb4sDHpah
	 iMG8zmLKhkCqmEnib06ihbTqMMkBwoQaqhYMnUDIqpE43f5KUxXLT+DcVxcPC0I+zWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
	b=BgT0Vhi6gJI7cmaOU1PjAcCM4zqNqPBkyCwb6grcz0SqkLSWulgbRdjgclB/Z+9vw9eZ
	 bC632t/Nvd0aJNkZ9nsd/q62zVTULdypEvAx+pr1gljvxGNhNdQ3L7+mpx79fVBdB2icg
	 dRxlCTad5NNUiliHG1XO3dchwrltp2arR/5vyEc5MzxgR//6o8a8E+wPHmPjjz9M8idar
	 LO/VD4YztGK+t68jEH8VBRdbx/2QAteIMgzqr+5LlcThCt2qIb4ruAwjiXIIIfznF2g7O
	 yGh6lSlMic6atcFY2ry106tJsPtp6sa5ddrpndrYVttRBr7b1U6SyZBCHSxKhM+/bmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgiPciFW;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E4A606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E4A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dgiPciFW
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so12237a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262560; x=1797867360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=dgiPciFW+tQm8Fq3ottxDHzoBVvd8HOeK7mquaKliDO3rXlRVOxB/oiPDJt0+b013Q
         WvYJDDeuPWJqSuwsi8TWI67K9MtTy8h392v6nPmnnG2/TPjZG4/rxUgAit73CmdioQb/
         qdFYdrgV//7Fna7M4SgihEwzmV2OBXofjziloIUNneeb1xtrx5+PbbWYsKqpILhgfyaL
         3DooZvAq2Se94YypzoKXakBjuKqBxZS/fK9nPF1/rnh1gs7BFoZ7V+4RyoqfY7SQ/LlP
         8XTvR5LHJs+4lOKO9TBWSpz1+Ld8A//sBU21d8UpZLVeAQ/1HbZ9j2aoYeHe+ULfzV+m
         VMVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262560; x=1797867360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=JLOxko1ughbKdUkOP1z6k2xyQpvbUgU52fbsOQyepIuDfS2CHPsBr205HBbitZb6TK
         vL71W0+eQEOVdXPZiJvlC+xWvjQWT/+JE0p5NCZHfIb8u4FVkVLlA77Tii5qSiztM3Y7
         VTYwJj0K5Sx2Lr06CqdZfjbV7/yhCyhYcnBGSpaBbJt4QO9EbBdtIY25BUMh9xrbCOIl
         SfcoRRneT72AvgsbcX1mHY+/WLShhPaHn1ggzfUQunFfDTsCq7NLqywoKjR3FylzEpnv
         6fJRifvGoqLpoIbKdIvtEtTcURU6ikOwAEYSe410MejF367D1/wLFJ6JTKYKGX7ViuvN
         5GXw==
X-Forwarded-Encrypted: i=1; AL+hErGjAQW5mUzKlYopyzuhaN3l98ZjvkTfB+x+at6jursTBziOuUYk7k6+uxEfN+2g2185zlFZKDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqCqYuX2zj/3FS+HXR0tVbZj5izOe8akIo6S4CmXspIR1to3s1
	WKBNfCPb2ALqjTNVMfsGKwJXCqV+VH/x9POqlkbjfifW8VvGztLchE1zG3JQbFt4jg==
X-Gm-Gg: AZFdTZeEDzsQWQ95CWBmc93KEF1L+iYxCmeGIqPs8kCXVbxtduZOUxoaRE2j3Ff4adq
	GkLCMX2rmHWov67MOxZt6zxQq7Kgc1iVjx0m9mdQclOSZxYnDxmso0Sg5iWCx53JCJ/bXvbw2DT
	8oiy1MqRO2wE2RF0PF7tOYzJkC9DeDIBXDJUNZHqrTRzuryqp8mSYTArMVCbfPUv1iHhIusUSGv
	vXKI7dfuphSywYEouovNGR8LiK28g5ndXqcyV1kSJ03CRgNnVk1Kkw0lHgvvBJJq6MFd7exjjNT
	RtBw3qwzK1uDEVZQleHBPlLcRCxjW7vRyXxvsv1WR1sb9+wz2CFauIJRH8qZzFxafnAOvtYx21b
	PVV5CEdM21tQnXiILZ99EBHjOJEIVia9h6OIFshOHM2igUgjweWkQUbUPL2MIuXZkhqgP0YFtQ/
	v+mhmd7PsP49i/pup44ln/mSWz8TeFcBaOPmienuifZR4TKyA699arTFPNYZx1I/Y1luq8S0eAe
	I3EqZ2q18RtH7SdYDD6NoLLOkCrGfz33WSo8PnNfjQ7JiyTHVfbtAGPRbS16rU4i1hx6yRNsTzp
	S8OCNndTR+8lm18s0TyvmShZJluL/1+3Lf1TrgreNTKsYjwoD3XFwzwGIewNifzSV+oNDQmRhAK
	GVI6q3j8p3aJ1sLOS
X-Received: by 2002:a05:6402:a594:20b0:6b1:aa31:a627 with SMTP id 4fb4d7f45d1cf-6c2e07ff70cmr94912a12.4.1797262559435;
        Mon, 14 Dec 2026 07:35:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10018156f8f.40.2026.12.14.07.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:35:54 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Seongjun Hong <hsj0512@snu.ac.kr>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] iommu/io-pgtable-arm: invalidate iotlb on dirty pte
 read_and_clear
Message-ID: <ayAM2onIBKwhqd5C@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:44PM +0000, Seongjun Hong wrote:
> Use io_pgtable_tlb_add_page() instead of iommu_iotlb_gather_add_range()
> to prevent the undesirable case where iotlb invalidation cannot be executed
> because gather->pgsize is not updated before arm_smmu_iotlb_sync().
> 
> io_pgtable_tlb_add_page() leads to iommu_iotlb_gather_add_page(), which
> updates gather->pgsize. It prevents missing iotlb invalidation because
> arm_smmu_iotlb_sync() invalidates iotlb only when gather->pgsize is not
> zero.
> 
> Update gather iova range only when IOMMU_DIRTY_NO_CLEAR flag is not set,
> as record_dirty() does.
> 
> Since iommu_dirty_bitmap_record() becomes stale, discard it.

That will create an implicit dependency between io-pgtable-arm and
IOMMU_API, I guess that can break compiling is other configs.

Thanks,
Mostafa

> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>
> ---
>  drivers/iommu/io-pgtable-arm.c | 11 +++++++++--
>  include/linux/iommu.h          | 17 -----------------
>  2 files changed, 9 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 01c3f9cd5d9c..6513dac26e79 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -870,9 +870,16 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  	if (iopte_writeable_dirty(*ptep)) {
>  		u64 iova = ALIGN_DOWN(walk_data->addr, size);
>  
> -		iommu_dirty_bitmap_record(dirty, iova, size);
> -		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
> +		if (dirty->bitmap)
> +			iova_bitmap_set(dirty->bitmap, iova, size);
> +
> +		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR)) {
>  			iopte_set_writeable_clean(ptep);
> +			if (dirty->gather)
> +				io_pgtable_tlb_add_page(walk_data->iop,
> +							dirty->gather, iova,
> +							size);
> +		}
>  	}
>  
>  	return 0;
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..df57ead2cc3c 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1106,17 +1106,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  	dirty->gather = gather;
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -	if (dirty->bitmap)
> -		iova_bitmap_set(dirty->bitmap, iova, length);
> -
> -	if (dirty->gather)
> -		iommu_iotlb_gather_add_range(dirty->gather, iova, length);
> -}
> -
>  /* PCI device grouping function */
>  extern struct iommu_group *pci_device_group(struct device *dev);
>  /* Generic device grouping function */
> @@ -1449,12 +1438,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  {
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -}
> -
>  static inline void iommu_device_unregister(struct iommu_device *iommu)
>  {
>  }
> 
> -- 
> 2.43.0
> 
