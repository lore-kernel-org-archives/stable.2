Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159823;
	b=32riRt7BVxmx4pmhCQYPui34lCbc2HhGLNFhc57RoporQ+UEfl58Wka3HfNg0UczHr0Z
	 LRBIY85la4w8yAFIFVAk6Zpq81TMgoQcpN0JqoRDgXz8KPMds2hQf44w6oWY1D2hYZAz4
	 SwO0vlCPnvJZNQqYKrHlJtks2e8ylDP75AuB70r5g0d3gBIy5lk20eqRilv+B+hf5B4Og
	 8tMXsCbexiry2k9by6Lv2j8wu0IV7kbPd3sdqbKQjm8l791LVu5MWJiFXmxHX62OzwvZF
	 75UpfoTXcrsn2OKTHI+ioy4PmXiauOPG/TqEh9n2b7XUeX0qHrS9HVbKUpzRye1Lhuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
	b=Z6hp+COW+6Q/IikdLYreNInxu+ArDxmPPJZB0giZWRNBIRUz6WoYSEskSjDdBK4BPAhR
	 vgZlSfPsDwNAzGMFhPf/E5w2xcfT2c5uepNfEdXCKojQab0p3N5FSYwCRJ45IJCaZLzb/
	 +UvXrJ94O/8RXnhCnKOkVA9KX1uP8a6ktqpIxPPRd9u3Njw/kmfcpsZKD+GqBya2D9M/m
	 4lgADK9q66OOxIqe8M9Q84J3orcd+LWzFe/VaQr4fvj0notofJWhboM33GAkDkvx+rHqY
	 YzMbmBm7CMIviXhLeU06dT6IvCzUXGwsMtleAhrAoaSIWk8FzXnqxebZFJr3CDxBqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V7GFtdbf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377D8606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 11:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V7GFtdbf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5943575e9.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797159822; x=1797764622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
        b=V7GFtdbfSoUxjumh8y6sDkYKBMuRxyKW339KHrEg/BJb2aqpR8N/FDDAzk4Z7OCAwt
         CvQRk2BtTVOSYmCLP32Y252ieWoSpQvWBcyE6C2bGKbI2Vanct7+UYar6qOwTevvj3NP
         mpLr/tNAd2ULcxTH25ru+9wtZVmp+Pu52HYDKVvYbU0z73m/r3GLnVsY8d5xpJT1EsWq
         agoabe1pUeQyk4BBigtbVo+mfOHkP0pyP+1OSby8HNzm1iNHj4OSAClX9m6yvHxYLvM7
         M5yK33Yt4qa7A74zotd8nYSQPPrcl9yAA3I27WkvXSRduaQRgpzOqPEj+X/2vtuV4ZgV
         IKaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159822; x=1797764622;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyCAupxF3j7ojMaMnDsDIa/nQtuwHf2gSefkmm/bJa8=;
        b=Klc3YA/GHXcCkVn197eJnXRUl5jIuVcfl8shrgOfv0ZKxIGFBdJ6cYUSsMCXUrXW/U
         ctgWK/9bT/oaXJpItJpL69Wm6At7E0wIw4itVb682XMr5Wol2qZ+leIxq31U04OHppyU
         YJDtQonkXxkdfHLEL9bNxrhGMwGXaNUeVYfW2Kzhb9aCQQcqKGLEcR598B0UcHjwql8T
         tsNVLoBUJoiKMSN8/ZnwYjt5YDTzNwrnljPlAbI+SwsCFw5m+bZuLWoC3N0mMD+5mUAk
         +yue69wdyILUIBKxh2Nssvg0V0/B1k6dAy53VqD1EXR2snCtp7nKjk1DWr+nmrPWqVoy
         JIZQ==
X-Forwarded-Encrypted: i=1; AL+hErEsaxKvaN3D8RMP1cye4vizoMYmdbkezp3F+t2NLSd+d7swyKvw9xxfaXO8kc60JbwHa5g8ZrU=@vger.kernel.org
X-Gm-Message-State: APuU4Z86McNP6a1kzwc4vVFKRb1czFxeYheuWcBaNmdeXNzMKWLVMJtb
	Qcsu/WbL0Z+B6Me9S2Wvvg8XqDbj2W2HO7I6QQtHGWpFjpe1nLHnghvb08TluY9V2IE=
X-Gm-Gg: AZFdTZf+eAUdHbVToPPcuZWaUNi8e6qhKMrnlTSQ4UYqrUa/H4UStKJnbWYg9k0HxUa
	fZ+Ynb16H2P7bKkU/PSHHPxAGX6obmDsh7LEtU5mPVFZLP97PfdO0gZlsG8JK0/LQ2lmBr/uOVH
	xM1xtNQmNa7QRJDNQzTbB+eZwvzsJt4Qv62AjpbosFL15uy2B+dMV00Uo/xCAuwv3rpYebzY8NE
	yL6qVTePyxQbn7Y3r+X0zGl9R8dQJU+z/U4dtAXDhbz25X5BRMntCT4cv3TjCLc1XeSBui/LXDp
	mmC/g+yBriNEJkDi9CAweVfMQ2Ut+7qE56gBSPulLK5dj9md5M2TzN0kykHp8+0qIzuCYIM+rbX
	dpuqT4xhifWTDt4mkYuMcTOLvvBF0My6vbWULmVHS49z3UVts7FAYiZUz+x15GRo4x4YRpT1WPh
	fK+j/vO+taSonIvH/J4rkDCQh3WNwGGLquVl8vvWVdHH4XvDsborAs0CTrDGr2rIJb3n0DOf3i/
	HvcNcIsSoMXe7IWXfBUMT09Ctt3zFZQBE3lPdKrTRnplZMESvWpfM3XRsP8wDr+kthrtpi7m2e3
	QuYvdprYi13i/+A+ccoAIMhe2XjMrWJTU/vJQs8zc91IvCnnJihsEJ5tRCv3ZNA=
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc34d8421cmr71360315e9.34.1797159821590;
        Sun, 13 Dec 2026 03:03:41 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm198000085e9.15.2026.12.13.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 03:03:41 -0800 (PST)
Message-ID: <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
Date: Sun, 13 Dec 2026 11:03:40 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, bod@kernel.org,
 Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, David Heidelberg <david@ixit.cz>,
 Frank Li <Frank.Li@kernel.org>
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 08:56, Loic Poulain wrote:
> HI Bryan,
> 
> Adding a few more people from the libcamera/framework teams, as I
> think their input and guidance would be valuable.
> 
> On Sun, Dec 13, 2026 at 2:35 AM <bod@kernel.org> wrote:
>>
>> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>>
>> A previous commit moved all of CAMSS buffers to use contiguous buffers.
>> This was done because on systems without IOMMU we need to guarantee that
>> addresses supplied to the upstream writing bus-master are physically
>> contiguous.
>>
>> The problem is contiguous buffers derived from vb2_dma_contig will also be
>> uncached. This causes a massive performance collapse on some older
>> platforms which wasn't immediately apparent on newer systems.
>>
>> Revert to the previous method where IOMMU is available. We want to retain
>> the fix for non-IOMMU systems as the over-run is definitely a bug, but for
>> systems with an IOMMU which is literally every system since aarch64 we want
>> to keep the existing cached buffers since the IOMMU handles physically
>> discontiguous buffers.
> 
> That's not quite accurate. vb2_dma_contig_memops does not imply
> physically contiguous memory, it implies DMA-contiguous memory,
> physically contiguous without an IOMMU, IOVA-contiguous with one.

For a system with no IOMMU it is obviously physically contiguous, anyway.

> 
> vb2_dma_sg_memops, on the other hand, gives *no* contiguity guarantee
> at all, it is up to the device to handle the individual segments.
> Our hardware can't, which is also why this patch only programs
> sg_dma_address(sgt->sgl) and hopes the rest follows.

But we are disjuncting on has_iommu i.e. going back to the previous 
behaviour.

IOMMUless systems are the corner case before 2015. When we have an IOMMU 
none of this churn is required.

> 
> For MMAP buffers iommu_dma_map_sg() happens to produce a
> single IOVA range, but nothing enforces it, and for imported DMABUF
> there is no contiguity check at all... So a write engine may write in
> unassigned memory past the first segment, which I agree is not fatal
> for the host in IOMMU case (still a bug from sw perspective).
> 
> So there is a subject here,  rather than switching allocators, we should
> keep dma-contig as expected by our hardware, and allow caching.
> 
> My understanding is that we should set q->allow_cache_hints = 1.
> This lets userspace request non-coherent (cached) memory at
> buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
> then let it handle the cache maintenance operations.

The LLM suggested this to me as it likely did to you but the answer 
"churn userspace to deal with a bug we introduced in upstream" is wrong.

OK reading on a bit I see you don't suggest blocking on that.

>  From a userspace perspective this makes sense, it's up to e.g.
> libcamera to know when cache maintenance is needed. For instance,
> if the CPU never touches the frame (passed straight to an offline
> engine or to the display), there is no point invalidating or
> cleaning the cache.

Right but landing the change in -next as is requires churning libcamera 
to unbreak things that work for users right now today.

> So I think the proper fix is not entirely Qualcomm specific, the driver
> should enable allow_cache_hints

allow_cache_hints is a separate new activity not for -next. I'll post 
that patch, I simply didn't do that _now_ because we are close to 
release and the priority is to unbreak userspace.

> That said, given we lived with the previous approach (incorrect
> use of the SG list, but nicely cached buffers) for a long time, I
> don't want to block this fix. It would be good though to mention
> this limitation in the commit message, and to add an inline comment
> saying we rely on the SG table being a single DMA segment, or/and
> even enforce a single segment test from the code?
I'll add another patch on top to check sgt contig like exynos_drm_gem.c 
and vb2_dc_get_contiguous_size() do, but this patch should go through.

I'll v2 this to add a comment about your concern.

---
bod
