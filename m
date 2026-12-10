Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937097;
	b=ZxVa1DDuajBuEwyh7eK0uiOS+dkmqUr0GDWVjJCauQpqWndpk08Rx3NZ6BiqOXSShyVy
	 vMer/7bGbzmrmHA28eQq5myjDnVBowXu8Zmao8pbRrUZzaxBDJZzGOzNhh8UxXiISQpid
	 nPwzGTwh358Ht/01X85XqDCvm0V8+rnrdgmkSCZrYOnoP0SljO06BsqYEllV2Z0qorhyf
	 P1a3gy21doMGtlLqhjUFUkJvfSrquTCLQYu2tusOxyvGGZsOt3uBTz2vCe4ANbH6ufF9A
	 lVIiHphNsVVvS/5yxlNSMqxDo2FqJydXVfyxVjcre1LJQR5StJaG/WseFKcylWPUOog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VBC1L8sfPWYoZscgkmBQt5XWG/e9Kupty6tJBf/0oJ8=;
	b=KdS7OxdLqEIWmkWMcUdqnfhppUALqG2L6l73FuLz8Rq4AIGDsilJpFHvr1Jc7gNlQP7F
	 eSJY+Us9aw7iWvT/BjbfGjk95zXD9kBsHG1zamZbEQEr0kC4oMStyCj2CeuefZgA45AHy
	 +om9lXYbKWGybW4Vg6JVhmy5qNImr+NiufZdGKYoyouaUZMjo/EAJFRCarB+jIjfcE7Fq
	 bfpWm05OolSg1f0JzgwrOzkGxTjqom12qv8v4Bu4yKWuEPrPVYqNJggaGysLIDHatY7Tn
	 zpgVMklXkxwJgLFrAyr67pjSoFYrUNFrs3NFqgVpKwffzLU8rox+GkORoC6MuJKhmEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bagus.my.id;
	spf=pass smtp.mailfrom=bagus.my.id;
	dkim=pass header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=kiy7naz+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A5F606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bagus.my.id
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bagus.my.id header.i=@bagus.my.id header.a=rsa-sha256 header.s=google header.b=kiy7naz+
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b049886bb1so2071401fa.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:11:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937095; cv=none;
        d=google.com; s=arc-20260327;
        b=ln3NWTa+1SWPI1P6yDhm8PQTPdfXxl+pgbZQov5+kxA+es8+5+d29+HkUoPgQeQ4an
         2xbbVtEHXFmEIC60CAXuww5jnXZ58OE5LST+GDR/U5a53otB0Y65w1mI1uFTLyQAe7X1
         igaKOm2zER/2cKOET421Kqc53wUCkAt78koJiJt0vL3yWFO/He5f03KdQzhOiE8ZQcwd
         pC8z0O4KACtpP/Y8pTlzK/zELRAsIJCyLbennY/yS7DArgJEzOMndyQQGym9WbVMOlh3
         X2zSA/kCA+jwLyw16A8i9pvJziqpZzUenMgeUIgG0vXggx34YEQ4NZFCwoNL1YyIPezG
         c96w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VBC1L8sfPWYoZscgkmBQt5XWG/e9Kupty6tJBf/0oJ8=;
        fh=w2pF0bbejoReZtq9Va4teNJD6s5e4wM3Y5KM9pMQxvA=;
        b=LYht1huBleKCOgHqAesa0OaGq/C6E0Rb1/AYbr3e4UOCmn4ZdFuvLqLi+U3c+kJCKI
         3Io4GaSVJqFVjn6HCkrZGOYa88WrBQggs19DDmv3ZpD+E35dkihksdvefqyNzRR6ZbTv
         7fw8SQlJOHARhR7+SYGgn244nir9oQcBW9F0j49YFUAdytMcyZPrpFXu+ES/PIrK4j4/
         C1Jwi8xIEBBc6c+yKhm8t9JSQg+NkR7d1O9ODhzmFUtAx7wi7crihrt1Of/VtAzcZMSa
         EmykhXDaYJI1BExsWb+Me1CBtoK0WGi2kskiZpZSNsCTEaImoQuvdlzHrWonclc2hriN
         KVVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bagus.my.id; s=google; t=1796937095; x=1797541895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VBC1L8sfPWYoZscgkmBQt5XWG/e9Kupty6tJBf/0oJ8=;
        b=kiy7naz+YhlRirbme1dUNqXHvdizpNG3g6gAW/B7DTI53SUwC7KV0VB01AEyMBzGO8
         P1lH36IN+Zbi+tZ8nmW4OGL8X/QQ4ogphNV7FT7sOO7L6P07vNI6qSXWto6sj9znTTlX
         DEXK/MLaKo82J3542/EgCKOUwPssHtvrKQ5Ek=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937095; x=1797541895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBC1L8sfPWYoZscgkmBQt5XWG/e9Kupty6tJBf/0oJ8=;
        b=GvRbftuO5wESR6n+7YDUds3utdqry88omVEyb8P7jwoQJQL8Bqzo9cq56durhjrLM5
         zkAqvfN3vCD+s6sixZGi4506rH+5/XynFJZquQbepw6XO2DSa7cAl3w8ECYgRq0BGKiO
         A02fT0Wmj6iKIUZxnRKSmm/EGmQq7Ebv3InWOdQJEjJkCWen6EOvoaTlZeP4fgfJi7zz
         ABTQWiB0+mi42H4eOa0DEQOn+IHHZUuRZFfzv2CTUNTW3gd8Jr3gLmSARq76tl3oGsEO
         6Eb6RN20XVr2Lby4aAkfTc6FPFaZZe/gOE4YIbefz6ey11Y2XusNqOI47e3s/Yl2srJN
         dNyw==
X-Forwarded-Encrypted: i=1; AL+hErGWb4tBxEaoFgiL7mlzhDVFLLVPbsU1+6D+A1y4uzXRd4gmADzg0k+Vw29hPj/mDljMpns4nXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvYS5PBnOuFngpB5Tp9RonF6D2xw5miZcm14LY2MYA3IQEIqdS
	+BZgJhbdEPvTEzquIUehSnuu+CpkHzssHyQ4wa8vQ1jOVAQ2XXwGVM6f02y7D/WXdmvNnEuG/0v
	OZaLZKwMa67vzQ05yQ+c/2LP/s/d3ypnFA7qdlZ7mmA==
X-Gm-Gg: AZFdTZdBphYq39L3qQtL3G9VIFo+AtK9Ezo0grYi6WWtKfNSJFdso3cMRRVUN3pEmRF
	K4i1+o0qqE3EC9aKdu4iLXBwH6pv5PSff+MZwvd+c7IeCDtBTN7tAf8gZXCj6OUMrRYfma/DyaI
	s6KKHeg0XuHo1PlmaA+30hSdv3/k25mjRS5zYAPJrXaRvjfuGyHijvdd1O1PUqIHcjK9lp6qfn4
	VJ3JK1lT6tzg8irAmgLI5YjvdjmgDj+EMlP0L38fAhTXsiueqWjhpQ8SHpB8e+35pcmDS9oLfFP
	0rmOWy9bCBxl8EWIgX+edoTYs6GmdamMqFeyUD1Dsk2vzmpPVHdKxoPS0h2M0fVKvQgKkKGlATE
	DE51ZrRScYVH/VMWVFjPxsjMMQvdfwSAYv2TRR22GU0jpHITeCnnHVabeS2d37XQ5fvhp5KU=
X-Received: by 2002:a05:651c:1614:b0:3ac:dd62:754d with SMTP id
 38308e7fff4ca-3b2ac9ce4cbmr1175291fa.17.1796937095069; Thu, 10 Dec 2026
 13:11:35 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id> <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
In-Reply-To: <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
From: Bagus Hanindhito <hanindhito@bagus.my.id>
Date: Thu, 10 Dec 2026 13:10:59 -0800
X-Gm-Features: Aa3M54pbJ4X1A-aZYcnezrDivjDuPrlFdaaRqVIhZ34m4sTF3iZo6-zGX51inGY
Message-ID: <CAPAXV5mC-mhYs2W-b_UZJgs5cEsXmoE3uEhxmQLfG_rhVdHgxQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf mappings
 of TT BOs
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

Thank you for the review, and for the Reviewed-by on patch 2.

On Wed, Dec 09, 2026 at 08:15:09PM -0800, Matthew Brost wrote:
> On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay w=
rote:

[commit message and diff trimmed]

> I'm little confused by the problem here.
>
> Xe set dma-segment size here:
>
>  677 static int xe_set_dma_info(struct xe_device *xe)
>  678 {
>  679         unsigned int mask_size =3D xe->info.dma_mask_size;
>  680         int err;
>  681
>  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm=
.dev));

Yes, and that part works: dma_set_max_seg_size() stores the value in
dev->dma_parms->max_segment_size, and dma_get_max_seg_size() reads it
back (include/linux/dma-mapping.h). On this machine it is 0x7ffff000
for both GPUs.

> And drm_prime_pages_to_sg should fish out this value, right?
>
[...]
>  861         if (dev)
>  862                 max_segment =3D dma_max_mapping_size(drm_dev_dma_dev=
(dev));
>  863         if (max_segment =3D=3D 0)
>  864                 max_segment =3D UINT_MAX;
>  865         err =3D sg_alloc_table_from_pages_segment(sg, pages, nr_page=
s, 0,
>  866                                                 (unsigned long)nr_pa=
ges << PAGE_SHIFT,
>  867                                                 max_segment, GFP_KER=
NEL);
[...]
>
> i.e., after Xe calls dma_set_max_seg_size, shouldn't
> dma_max_mapping_size return the same value as xe_sg_segment_size?

Good question. The short answer is no: they are two separate limits,
and drm_prime_pages_to_sg() only looks at the one that xe does not
set.

dma_max_mapping_size() never looks at dma_parms. It asks the DMA
backend instead (kernel/dma/mapping.c):

        if (dma_map_direct(dev, ops))
                size =3D dma_direct_max_mapping_size(dev);
        else if (use_dma_iommu(dev))
                size =3D iommu_dma_max_mapping_size(dev);

This is the largest single mapping the backend can handle. In the
direct and IOMMU backends it is only limited when swiotlb bounce
buffering is involved: iommu_dma_max_mapping_size() returns SIZE_MAX
unless the device is untrusted, and dma_direct_max_mapping_size()
returns SIZE_MAX unless swiotlb bounces for the device.

On this machine, the IOMMU is in DMA translation mode and both GPUs
are trusted, so dma_max_mapping_size() returns SIZE_MAX. At line 865,
that is passed to sg_alloc_table_from_pages_segment(), whose
max_segment argument is an unsigned int. That truncates it to
UINT_MAX, and sg_alloc_append_table_from_pages() aligns it down to
0xfffff000. So a single segment can be up to 4 GiB - 4 KiB long.

I also checked this on the running kernel. A bpftrace probe on
dma_max_mapping_size() shows both values for the same device: it
returns SIZE_MAX, while dma_parms->max_segment_size is 0x7ffff000. The
result is the same for both GPUs.

xe_sg_segment_size() itself shows that the two limits differ. It
starts from min(UINT_MAX, dma_max_mapping_size(dev)) and then halves
the result, to 0x7ffff000 here. The comment in xe_bo.h gives the
reason: the padding in iommu_dma_map_sg() can overflow sg->length. xe
passes that halved value to dma_set_max_seg_size() at line 682 above,
but drm_prime_pages_to_sg() never reads it. So the TT dma-buf export
path does not get the cap that xe applies to its own TT sg tables.

Why the size matters: iommu_dma_map_sg() makes sure that no segment
crosses the importer's segment boundary, which is 4 GiB here (the PCI
default). When a segment would cross it, the IOVA of that segment is
moved up to the boundary, and the gap is added to the previous
segment's 32-bit sg->length. With segments of up to 2 GiB - 4 KiB, a
segment plus its padding stays below 4 GiB. With segments close to
4 GiB, the sum can overflow.

Two more details:

- The limit has to come from the importer. drm_prime_pages_to_sg()
  takes it from the exporter's device, drm_dev_dma_dev(obj->dev), but
  the table is mapped with dma_map_sgtable(attach->dev, ...), and the
  padding follows the importer's dma_get_seg_boundary(). That is why
  the patch uses xe_sg_segment_size(attach->dev). With the two B70s
  here, both devices give the same value, so either would work on this
  machine, but they need not be the same in general.

- The IOMMU code does not fix this later. iommu_dma_map_sg() does
  consult max_segment_size, in __finalise_sg(): it checks the limit
  before merging segments. But it has no step that splits a segment
  that is already too long. And the overflow happens before that, in
  the padding loop, where the overflows_type() and check_add_overflow()
  checks added by 1c8f6308e557 catch it.

These are the symptoms we saw in issue 9944 without the patch:

- On 6.17 (without 1c8f6308e557), the hung process was in
  xe_vm_bind_ioctl -> ... -> xe_dma_buf_map -> iommu_dma_map_sg ->
  intel_iommu_map_pages, and the log was flooded with "DMA PTE ...
  already set" warnings.

- On drm-tip, the process was killed after 56 minutes. A stack sample
  showed VM_BIND in xe_dma_buf_map(), building the sg table in
  drm_prime_pages_to_sg().

With the patches applied, the same tests pass (patch 1 on 6.17,
patches 1 and 2 on drm-tip).

One change for v2: I will round the limit down to a multiple of 2 MiB.
Sashiko pointed out a side effect of the v1 cap of 0x7ffff000, and I
was able to confirm it:

- The v1 cap can cause padding at a 4 GiB boundary that is not a
  multiple of 2 MiB. That padding shifts the DMA address relative to
  the offset in the BO, modulo 2 MiB.

- For a BO bound at a 2 MiB-aligned GPU VA, the shifted ranges cannot
  use 2 MiB GPU pages, because xe_pt_hugepte_possible() needs the DMA
  address to be aligned where the VA is.

To check this, I traced the sg tables returned by xe_dma_buf_map() in
two tests on the second GPU: a probe that maps a 12 GiB host USM buffer
(run three times), and a copy test that copies 4 GiB + 4 MiB, 8 GiB and
12 GiB between host USM buffers and a device buffer:

- With v1, in one of the three 12 GiB probe runs, there was 8 KiB of
  padding after two consecutive 0x7ffff000 segments, and the last
  5.04 GiB of that buffer was shifted.

- With v2, TT input segments are capped at 0x7fe00000 on these GPUs. I
  checked all 12 traced tables of 4 GiB or more from the two tests. In
  every one of them, the DMA address minus the BO offset stayed
  constant modulo 2 MiB.

- The copy test passes at all three sizes with both versions.

In v2 I will also add the dma_max_mapping_size() versus
max_segment_size explanation to the commit message of patch 1, and
carry your Reviewed-by on patch 2.

Thanks again,
Bagus

On Wed, Dec 9, 2026 at 8:15=E2=80=AFPM Matthew Brost <matthew.brost@intel.c=
om> wrote:
>
> On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay w=
rote:
> > From: Bagus Hanindhito <hanindhito@bagus.my.id>
> >
> > xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> > drm_prime_pages_to_sg(), which merges physically contiguous pages into
> > segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
> > behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
> > crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
> > adds the padding to the length of the previous segment. With segments
> > larger than 2 GiB this overflows the 32-bit sg->length.
> >
> > Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> > overflows") the length wraps, iommu_map_sg() maps less than the
> > allocated IOVA range and the error path frees the IOVA range without
> > unmapping it. Every retry of the mapping then logs
> > "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> > that commit the mapping fails with -EINVAL. Either way a second GPU
> > cannot import the BO.
> >
> > This is the overflow that xe_sg_segment_size() already avoids for the
> > sg tables of xe's own TT mappings. Build the dma-buf sg table with
> > sg_alloc_table_from_pages_segment() and the segment size limit of the
> > importing device.
> >
> > Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> > mode: an 8 GiB host USM allocation in a Level Zero context spanning bot=
h
> > GPUs, used from the second GPU, made VM_BIND on that GPU fail. With thi=
s
> > patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly t=
o
> > and from the second GPU, with no DMAR errors.
> >
> > Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs=
")
> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
>
> I'm little confused by the problem here.
>
> Xe set dma-segment size here:
>
>  677 static int xe_set_dma_info(struct xe_device *xe)
>  678 {
>  679         unsigned int mask_size =3D xe->info.dma_mask_size;
>  680         int err;
>  681
>  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm=
.dev));
>  683
>  684         err =3D dma_set_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
>  685         if (err)
>  686                 goto mask_err;
>  687
>  688         err =3D dma_set_coherent_mask(xe->drm.dev, DMA_BIT_MASK(mask=
_size));
>  689         if (err)
>  690                 goto mask_err;
>  691
>  692         return 0;
>  693
>  694 mask_err:
>  695         drm_err(&xe->drm, "Can't set DMA mask/consistent mask (%d)\n=
", err);
>  696         return err;
>  697 }
>
> And drm_prime_pages_to_sg should fish out this value, right?
>
>  850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
>  851                                        struct page **pages, unsigned=
 int nr_pages)
>  852 {
>  853         struct sg_table *sg;
>  854         size_t max_segment =3D 0;
>  855         int err;
>  856
>  857         sg =3D kmalloc_obj(struct sg_table);
>  858         if (!sg)
>  859                 return ERR_PTR(-ENOMEM);
>  860
>  861         if (dev)
>  862                 max_segment =3D dma_max_mapping_size(drm_dev_dma_dev=
(dev));
>  863         if (max_segment =3D=3D 0)
>  864                 max_segment =3D UINT_MAX;
>  865         err =3D sg_alloc_table_from_pages_segment(sg, pages, nr_page=
s, 0,
>  866                                                 (unsigned long)nr_pa=
ges << PAGE_SHIFT,
>  867                                                 max_segment, GFP_KER=
NEL);
>  868         if (err) {
>  869                 kfree(sg);
>  870                 sg =3D ERR_PTR(err);
>  871         }
>  872         return sg;
>  873 }
>  874 EXPORT_SYMBOL(drm_prime_pages_to_sg);
>
> i.e., after Xe calls dma_set_max_seg_size, shouldn't
> dma_max_mapping_size return the same value as xe_sg_segment_size?
>
> Matt
>
> > ---
> >  drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
> >  1 file changed, 19 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dm=
a_buf.c
> > index 90c9b90de..1339b0b48 100644
> > --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> > +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> > @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma=
_buf_attachment *attach,
> >
> >       switch (bo->ttm.resource->mem_type) {
> >       case XE_PL_TT:
> > -             sgt =3D drm_prime_pages_to_sg(obj->dev,
> > -                                         bo->ttm.ttm->pages,
> > -                                         obj->size >> PAGE_SHIFT);
> > -             if (IS_ERR(sgt))
> > -                     return sgt;
> > +             sgt =3D kmalloc_obj(*sgt);
> > +             if (!sgt)
> > +                     return ERR_PTR(-ENOMEM);
> > +
> > +             /*
> > +              * Limit the segment size for the importer: iommu_dma_map=
_sg()
> > +              * pads segments so that none of them crosses the importe=
r's DMA
> > +              * segment boundary, and the padding of a segment close t=
o 4 GiB
> > +              * overflows sg->length. See xe_sg_segment_size().
> > +              */
> > +             r =3D sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm-=
>pages,
> > +                                                   obj->size >> PAGE_S=
HIFT, 0,
> > +                                                   obj->size,
> > +                                                   xe_sg_segment_size(=
attach->dev),
> > +                                                   GFP_KERNEL);
> > +             if (r) {
> > +                     kfree(sgt);
> > +                     return ERR_PTR(r);
> > +             }
> >
> >               if (dma_map_sgtable(attach->dev, sgt, dir,
> >                                   DMA_ATTR_SKIP_CPU_SYNC))
> >
> > --
> > 2.51.0
> >
> >



--
Bagus sent from mobile; apologize for brevity.
