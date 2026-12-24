Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798085275;
	b=N79cAp6yaXImMRH+tFJ9sWfyuxn2C/Zs1M5kPcST5QJGSWh64MWeLi3QbCGOJ0Xr+b5W
	 Fnzxm6aQ8lPeoWzFubuShTyrWtY8gIiegvXior4B9P/rNWDO4lKYNTIvvOh2hCjd02GJu
	 ITe2/p8KujCg8b0fBGdLlrQVnbnb+q3dpbmyhgWcbMoJMyaSC7qrY3FNweXGydoLD5Hgz
	 ZmZRZNqZ7fLPE8rq3f7zbZu/AoiFH/KzOlCPHkydx8MjCGXYsN4z7a3eKsPMpzmDghXbw
	 oNNiE6vU2QNO8TH0OQmNaP85MxDpUnnqbzHTXJbFZYbalB4OT1VXOo3XMk9gaRNIBAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
	b=26KG2NkfeWH/2hXopmI9QlKJxD4pvr47DUq4PcTSCW1ZhcG+GqiZ4HXeaa4k76nnP1OB
	 sUXuRNjQeM6cSwPs3zbZ/XixJgjs9cxIeV+9MaGwRqIuea+8OccWL1hUn+ZSi6XoS3YFL
	 /fa6Ei4w9LJu7CoGzJYS9f392O8vk/ecbxCHSs1+USA3/3rD+fmusjM3x6//RbV/4OOnS
	 yWCRRV4wTUZXZJ5+Q2i2RSobCxs/4QKUlESuv9Bg3cdd/o+GbaCN9WDi7VrBnwnuEuMi9
	 TqI+yXWAw9td5ILo7F11mqKN4Jj80OsvZe+CtcnJ0F0NVMbyBNhGbTIihdtr+T/qdTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F3D606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F3D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyNUSUr0
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681edb86d64so1922828d50.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:07:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798085274; cv=none;
        d=google.com; s=arc-20260327;
        b=IyLfCJHFip7W3JOKWyV+paO6xb0+pIRTgY0DuLKmCnxFR3NjqsmyhLmRiYJV+3hmIX
         OhNIX4bFDKX9ojFeFPhti47RG2KtpVPwZOxp5oJqeStU58dNu2yYVlE6dzsWOx6Ir04g
         VQZ8nNFv8IAeqI3vqx7cmjn/msHQbqmMZGRDFWlIc/ByexBmLKq2zJbuU1ye42bKNkWO
         rIrzTM1LDmmmW5pvgVsp1fsS79UnG/gl1DYeVmdiTT4lSMLgG//d4dUb3Z+mcsq4T7yz
         san5zyWrMp4QCadAqCp4i0Rf85NkEl4KL9UDxjXIJI8zmiAcyULeN7ujDCI4yFQCthzr
         h/Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        fh=SXCj1SwHknHPnnyxjWtrG9NvQGzTManioAnTMe7SkNY=;
        b=IDevB7ssCdxFvWQhWr6wW+OkYYSsShY/cNiKx2cAGCT70Ugk1W83xUUJcmxThpCxEa
         sy51+5tEYyzYdrzqWQ7kKTRbbC/pFb0eAP0AFWwKrBCBks++yWg0qp38gpORzYcCcGnH
         SDJYPcY05glNSR+ppALpSPbtGIxdStbA0lv6OmCrPqwX7192gY1569UZ2P17bQ+RiIeZ
         an29FTyOijmytyGI3uUy9RC3FvdeyedOjdzuQB66nis4LwYmVZ2hHzpyUyLbESrcKPvC
         Hf6qnCNmtBJkDECaqiNkE4wh/dI/H2UQyOJ/r9uDUMv/aJRRXS4vwbsXm5Ztk1v4yAOS
         Cqpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798085274; x=1798690074; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=HyNUSUr0NUw3dpkMuFnezIg+TiBNmQGlA1X+o/X3WUe3Rc4fo703mMMBMmbRqaCIhO
         Edc3lOh0Hq3HGrRiy87XxDKFVsyQnOT5zBuAsEEHIDC+om9+34SnWs+kWDiEdeU8gIjs
         kzyn9p86jt9E9/6TVG47qUSl//ovlaIUjF1/ADgO48eccXbW3PlrRXCOcMfzBSMBDKIU
         K/93rKBw7mRo/rbvmwO8G3Sp0pa4GmZSw83mCmKGStybM81/4sfSn7/6sZXjV80Z5R+E
         VxnYdVuwdxjqaoJkG2BFynt+RqWVKzuKPGxSZFltwZZTe2kHBDO+E160S8ocMKcnRI95
         jzvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085274; x=1798690074;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=guKBq87eLveJu0/H5LisRmYVmkzljXskQzX4MWcif9s=;
        b=BnfyjpLavjFPPwnFUVvrApAl8PDPzqtRlxNkJ73CbgD3sCjdt/idGIGR/zCN1+iZPP
         D9EY4W8NhBOzcnY6jJjaKIjaG74jt08EMgM97C1qU1TLqGGmBuO55fcoZnlAWDcdTala
         Ra91ScZ362xE4ksshnbOTh5TuGGomGY5EM4T+km35SgHGvrsbUHarMnEemfH7c5KOrr8
         JhHhLlHyf/EBNfuGYfPiA17nC4QXITjABZ0PZsu7E1825TMLJG0ekUvfYBGdXCW4bs3Q
         qyXLGOCuUQuBg+f5ab9yesFS8ZABp5L7sPrwrWtC307YHN9GaCQk0wNPzT4nXscBCm2z
         x9VQ==
X-Forwarded-Encrypted: i=1; AL+hErESImB7QgoiBGxmwQnPKggchDZ+bpjHvdNjgexTnrXRB/J/i4vfGh6grCs27kBrOHd92FjgGUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5D+MR1f30hta9SDOUhPr6ajkY1tXFMS/mjiJ+LVtw6vfIZJ8D
	ZUDHnKJodI2317P9TCIqyFm/SJqVMfz9OMxK3P0TLMag+DtAZPr3FmpVtSRurBKI+YFu/iTv3lY
	a47/OC4VrIxVYevB0kdlbazGE/IXrxI0=
X-Gm-Gg: AZFdTZdNjtTn1F1wHw9bFyzaci4t7X/x9gUZz/ew485Np+5AiYW8IQhiVOrw9MzYHef
	tj0Hh7yBFqE7woqLrDMSiLk3QTPWXZx4B0seih+D5lSyjrCqoeQ1c+Jjc+aZFhJ9MN80qDngz4N
	gnfNnRjm6dWzQHuI2rWAxhbD8nNOwtTkw1/LK3pI64qayYGiw/L/5IY2lXPF75KoUdnV0A7fhQF
	AS4hGA+GxYTXDi/OP1d4TnPhRxM1XD0sk0OSjXOYuKU3LcQ9IoybRiu/GEaRHpX4my6BcoGLDEO
	Ygudtlh3em6K9T5x8zjtPZfLyCy0S5+erP7PHUYqNwEd17Wd8TNC9kmetOMJHeHb+R805M9WDV7
	f++bYg+pmyiA2hs+cYdDDjjNm8sbDg7vLUANVhEZ/0xLArWi5PLUTSnLJa1bFNmBY98UkxwYvmU
	ikKSZFxN5UNRqDiX4xQb7TC8fepixPPzgL0Cgp8Ka98CFAOlxHla2p9Io5Ap4X9GVY/2t7nBQWN
	VrjgoZgiu4I/Yqvrce1CW0WiD9ajkBcMYZVg/A0DyI=
X-Received: by 2002:a05:690e:4106:b0:682:15c7:8e4a with SMTP id
 956f58d0204a3-68215c79296mr2105883d50.100.1798085274049; Wed, 23 Dec 2026
 20:07:54 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 20:07:53 -0800
In-Reply-To: <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
References: <20261218062521.515-1-luob87709@gmail.com> <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 23 Dec 2026 20:07:53 -0800
X-Gm-Features: Aa3M54qg9rX5giehAas-pcM-tYF1Yq_CBpKf6aPhXFdShxS97xSqkYwJKXff-II
Message-ID: <CALa7h7F=PGcmfoPiKt7Ws7ER7Si5MU2rXxbkPL8cb35UizCUNg@mail.gmail.com>
Subject: RE: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map bidirectionally
To: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>, "luob87709@gmail.com" <luob87709@gmail.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, 
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Vivek,

On Thu, Dec 24, 2026 at 12:48:34AM +0000, Kasireddy, Vivek wrote:
> >  	if (!ubuf->sg) {
> > -		ubuf->sg = get_sg_table(dev, buf, direction);
> > -		if (IS_ERR(ubuf->sg)) {
> > -			int ret;
> > -
> > -			ret = PTR_ERR(ubuf->sg);
> > -			ubuf->sg = NULL;
> > -			return ret;
> > -		} else {
> > -			ubuf->sg_dir = direction;
> > +		struct sg_table *sg = get_sg_table(dev, buf, DMA_BIDIRECTIONAL);
> You are ignoring the direction and unconditionally mapping it DMA_BIDIRECTIONAL here.
> It is not clear to me if this is problematic given the mismatch between the direction in
> dma_map_sgtable() and dma_sync_sgtable_for_cpu() below. Can you check how
> other dmabuf exporters handle this situation?

I checked both DMA-API and other dma-buf exporters in the tree:

1. Mapping with DMA_BIDIRECTIONAL and syncing with a specific direction
   (DMA_FROM_DEVICE / DMA_TO_DEVICE / DMA_BIDIRECTIONAL) is valid under
   the DMA-API. In kernel/dma/debug.c:check_sync(), a DMA_BIDIRECTIONAL
   mapping explicitly permits any sync direction (`if (entry->direction
   == DMA_BIDIRECTIONAL) goto out;`), while a unidirectional mapping
   triggers a direction-mismatch warning if a later sync uses a
   different direction. On the execution side, dma_direct, dma-iommu,
   and swiotlb all apply the sync call's `direction` directly, and since
   get_sg_table()/put_sg_table() pass DMA_ATTR_SKIP_CPU_SYNC, mapping
   and unmapping with DMA_BIDIRECTIONAL does not perform extra cache
   maintenance.

2. Other dma-buf exporters that maintain a single cached exporter-side
   sg_table follow the same pattern:
   - drivers/gpu/drm/drm_gem_shmem_helper.c (drm_gem_shmem_get_pages_sgt_locked)
     maps shmem->sgt with DMA_BIDIRECTIONAL, and
     drivers/gpu/drm/panfrost/panfrost_gem.c
     (panfrost_gem_prime_{begin,end}_cpu_access) syncs that sg_table
     with the caller's `dir`.
   - drivers/gpu/drm/panthor/panthor_gem.c does the same:
     panthor_gem_dev_map_get_sgt_locked() maps bo->dmap.sgt with
     DMA_BIDIRECTIONAL, and panthor_gem_prime_{begin,end}_cpu_access()
     syncs it with the caller's `dir`.
   (By contrast, dma-buf heaps like system_heap and cma_heap don't keep
   a cached exporter sg_table; they only sync each importer's already
   mapped attachment.)

Because udmabuf caches a single buffer-wide ubuf->sg on
ubuf->device->this_device across arbitrary read/write DMA_BUF_IOCTL_SYNC
calls, mapping it with DMA_BIDIRECTIONAL avoids direction mismatches
when callers alternate between DMA_FROM_DEVICE, DMA_TO_DEVICE, and
DMA_BIDIRECTIONAL.

Thanks,
Bin
