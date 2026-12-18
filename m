Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633890;
	b=X7fxv742Yp+lnBg+MNCFDG/nfbk4mdM99wPy7PdburNOHNNg4lMu2Gtr2ZJ9wTe0ttBq
	 mYmFnxqrHKxWfJVYUYmlJ0SQEoffVTCAUcfEoODADFcIuLx/wBl134drUbKaCSeY9s20V
	 ZASRRyAOPZmTqhWJbivM5FXclcH4kNoK1ntwM+k28H7j7KyhOwdPWPSKYhZeXyKAuWtQW
	 sjHsfUfIFR+v/nZkbcrkmMl+VpwSg2MShaOrSnRallfv1xBSNDn9hPBYpI2/DfFhggFb9
	 moPehfI3DoFpTyB1256S6B7wODklwR3Ru7wcowwFQ/ERgu2iZ8XT57O+S+U03e93CrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
	b=RI+ooBS4jIg/IDa8fH9Svc2xhrCNhI7g89M+KFmO58ZAoCzOo9hlJ1nNo2++dfxzrZlX
	 auAoPtCieRaGR8M7jy6CRYCKFX1kozelnme1njAOMHietU1Knjm7sQMpsjgdhKqY1cdIH
	 I+VbESA4pVTD090s7/eG5VzWHXhIr5O2mSpIAq8Qr8SROVEGgI9KLxtgOvBeCk7k4Wsec
	 SuVlCb9mcB/G/CtCvNnEFQo5cF9yyLrlwR0hH1S4BJkZLOx19hNl3jwAzjqUEO9bidOuI
	 aveHP5HOZiZRA7PpcKr4YB37EbkBgsOxs05fUHe244qKuoCvi19owjY8ifke/PPpYfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmIsdewh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 379DE606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 379DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmIsdewh
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1176789a12.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:44:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633888; cv=none;
        d=google.com; s=arc-20260327;
        b=Pw0NnWA4+Joy4K6VId0x4QH8ciFcEDOXBvHqOUPIFygFgxOg7Pd1NTWUD5+5dLTTD5
         9TBYBk5CmhMrpLgBtF8TOt2PH57SGkPPnVhOmQ1L1F9crULFCLTRlBhi1nvPylReYZ40
         eG5Zsjb2NKLtqrfK8sLpvm6jiMtFV6QswRO5WTX5QyKfN2jdlCmpIwyYGHAdn1ozBM+W
         PvAh92pwoa11w1BhjxvPm3Hnaci3rPGvlxu8ZpBmLLtJsoNTEjnXN7xONK8bCS5YPtK+
         wHCgqK3/z+2xPOevI9tjCk6RPaFXfVHECcXvwaJG+U+mxq9q9b5n8uHsVI9jzmh7Wzi0
         daBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        fh=E7A7d+UAKoOSmG2G718Ab1L+xiHaUEaC5l9NOPjCJOQ=;
        b=EbprKiA8lyWt6QZyI+SCOx13+vKGKOmgXvPB+2OJIVvEmWAFJEjcjIwy+yDqch279u
         gat6GrhNsXhfoHB/Yot1VqKl8Nw0xcNZ64pDObtyIplmK1p/cpg8A8a0gNA6rLTp02ly
         qfUvzaSPeNiVdaAEELdeWIptwDS/BEgmQBzUsKqr8GHPLg3c1VGx57z2p/I3HdnJ7ih6
         PAbuMwQt9b+oHykKJL+p3bdIMjjzdRq5VvInJ5Zxec7lZd6FUn6fxxyOZSgPobAkPbvp
         7HcolQ8CAUYIh4Ji/GIdvfPZBiU3qBrg8ORw0D0qwsR9nRu4i1NSlox1BRayquyd7Zfp
         akzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633888; x=1798238688; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=WmIsdewhJ5col1FvXZZXLzCzVoStGsuICn386k6CZCw58cetusrpH+elRQOHCGvGep
         ugtNlZoZvFM9Mg0JjyRrw8A2R5mLm/Iq4cp1+7uDR/FWpbc+fNSjHgxBOl+sSC35MwjK
         EttUt9qHv5Acz0D0l6rIWQd5WLPXndrjjENj7OLmm58GtA5SWv4XL4gQOH+9aS+ln2n/
         sg+DRtLyZRpahRkJQLs6fPMN+L5M9fdjjSowi8+CRubMTtQVj+fV1R9oWX4AAwyYBbz6
         l9Az5KA+QJ7GZq6rXA6ume1Rsx8baGl8nekXCRuBMVYRuDuKuVU6qNtnClQaojuaYqmr
         JOjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633888; x=1798238688;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JAwliV5trLVWsCBbb23hgeBPxNDuB1NtDTr+sFkGdyE=;
        b=MItVVw+ht3T1con5y0mPnpPhSLGHWEBt/+JqY0AR8pcVFVAnWUniNWrnmsddTokrIA
         tO55MbxnSCxbWseGzzut1rc+UWUnUQ1/jVybE1BmIaP5S55iPyGFmBwzjNkXI9vwZ509
         DXjqd/UBwQ2h+xzfSXCxArihaldzMajtXTHS6KDDMiAboy4JRTi/P2wrlh8If+ZHcjck
         KojykUV96aOoksiKK0JtaAMwVR10AjnRKg/G5Mlorx/UsNRnxnPDZdYy7n0z9gPydI2O
         5H8fxu1NV1UhzGXlxbz11dVt9j+Msbcm+tYsXdOtDmctF1T8c7Ek0dBpIsYT3sRr8X00
         omNg==
X-Forwarded-Encrypted: i=1; AL+hErEKVRYsGqk+PN0r4Jw6x9l+OQMygVkS4aoJRujwvGYMY8RHLGlL2ktyC+IMIZ/rPRgnD7VK42w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAHMpVrVNBINZtV8jHzyGvGXnAmMvVIs6V552itdKk1JieFZYx
	FUAO6o1YtaVWPI3ioejtg5CLn46gjC8yd75zGAzrpvZUQ811I7KuZaLhQjU16hpPNlzrrzlByYb
	hDzuR4xOojJQ92q49RxGDoM1BjOlHUVM=
X-Gm-Gg: AZFdTZcFaGJ6PqD+RPMo6Viqw8St0g2/jrAY0pbVvXLh4ev3W71X26yatQQDIQrae8j
	7Exk7l/bmplAS7D8aEC0OB88KaZ6JcpZa74g2QS6T0kZhakijBIpj5ymErzE4hS87XzbQB61SjA
	9O/J6JU2ybiqiTgrWjPJtQ8+4p/wKmlTAC0sMO/BiztHaRPdqZ1r1tKhHfXQUGEcCQ0GKRk6XBj
	XlFlR/Cj+wEbUN9wx6qj1qCrdOVd2Sjq8JlrnLXzzTFVbfidIYcKIgw0S75OWoON977iry9YvTL
	4F3eJDTQUZDqcWrFYHJhZ2oY20jXtTCptRSSJVsk9+fb5W6M+UxAQWZQC8AVduPxfXCBFRgXdkM
	x0SSxSlJg73T4Z99t/i+t6ZBo0we5VC0RE0v4pagJYAUEUiF4QAFU8AybvQx7sqfic1YMJ2JaqJ
	Af/H62+Hg95zhSoqrarZO/ntja9iDp45U8Ox1IhQqgC801Wrd/DoO1RlFJ9usSioEg
X-Received: by 2002:a05:6300:210d:b0:3f8:e0d0:1de3 with SMTP id
 adf61e73a8af0-42cb777ce59mr44500637.46.1797633888392; Fri, 18 Dec 2026
 14:44:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com> <20261218215027.21486-4-janlugt@gmail.com>
In-Reply-To: <20261218215027.21486-4-janlugt@gmail.com>
From: Dave Airlie <airlied@gmail.com>
Date: Sat, 19 Dec 2026 08:44:33 +1000
X-Gm-Features: Aa3M54oq7ci0id01RhlM1DhxKdhbIdR-quc-mrpHCcaBLeg8c-tpaapB2UOPyuc
Message-ID: <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Jan van der Lugt <janlugt@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>, 
	nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Maxime Ripard <mripard@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Timur Tabi <ttabi@nvidia.com>, dri-devel@lists.freedesktop.org, 
	linux-tegra@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

At least this one we've had patches on the list in the last week for this

https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t

Dave.


On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
>
> Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> reservation object, which also holds the fences of all GPU work
> submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> unconditionally, so moving such a buffer waits for all outstanding GPU
> work in the VM, even when nothing on the GPU can be using the buffer:
> when it has no backing memory yet, or when it moves from SYSTEM to TT.
>
> ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> long-running job is in flight, creating a new buffer therefore fails,
> and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> in NVK).
>
> Skip the wait when the buffer has no previous placement, or when it
> moves out of SYSTEM placement into TT or has no pages allocated yet. In
> those cases the GPU cannot have pending accesses to the buffer's memory.
>
> Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> benchmark whose compute jobs run for more than 15 seconds failed with
> VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
>
> The cause was found and this patch and commit message were written with
> the help of an AI coding assistant; the testing above was done on real
> hardware.
>
> Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> Cc: stable@vger.kernel.org # v6.6+
> Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> ---
>  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/nouveau/nouveau_bo.c
> index 6dcb92575eb4..a5bfeac0870b 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, bool evict,
>
>         drm_gpuvm_bo_gem_evict(obj, evict);
>         nouveau_bo_move_ntfy(bo, new_reg);
> -       ret = ttm_bo_wait_ctx(bo, ctx);
> -       if (ret)
> -               goto out_ntfy;
> +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> +               ret = ttm_bo_wait_ctx(bo, ctx);
> +               if (ret)
> +                       goto out_ntfy;
> +       }
>
>         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
>                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> --
> 2.50.1 (Apple Git-155)
>
