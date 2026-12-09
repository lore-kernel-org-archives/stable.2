Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847976;
	b=MizT413NMKxG97JXVOJKM3iD3nU4F85R3nlPDFda6TFZEhIv5Zn3HoFg2S7X2FM471i2
	 QmZBFjGlp4KXbbc/Z4EVXBvFcmG/nBiGrHlCTTwiLce4Dm1BpU5iq1PpgocGVJperZFpN
	 8vdshunCdzdWRH/IeG2sTbo8v1Tt8vDxnsxLpSmK99tS2pAFcU6j32pb920v9VN39+wCd
	 cCqauOQ+M84hhXIbs7FU0jK2voxOW4ls6w+ra4W+QGsEfLnq6SF+UjQFww/qPI9UzlE8D
	 UgSgQxMUT4vhFdeuPWe9yhSA2SAbvBcwXt4dttomJ6oI02uV68G2qmbOZqK+xLA+8mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
	b=IwikqgZ3i9fBgGc3YdNyGr0GxIoBcJXHP2liRdu+J4H/zpSXcCSxWuJVxiJWcB8Mio0z
	 wWUl82+iyFjo4Bp9VC4XvesBL6qBz2WJ3N8VZKq0jCyPZxFfsyhyYzs/hOUMowWjNmC0i
	 2G4VFW6l3L6oFGhKEll1by/Y5qK+HG4ta7cZLtYpfsuj8hbjUGSTo/Qx0yp2DXKspr4b/
	 Sq6C38d9CrmXBSjSMC0EWk43xTIwNx+wjthblEYjs/kJ+HPf/xQq598bIgjETeN5zThGS
	 r4qmBL23wy184wzhr06YcuHwNh8cyxScIujy1Ju2gn+2ZroNGt6/+pDdapWxAeJ1JRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rvhy/we9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA30E606A327
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 20:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA30E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvhy/we9
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d6deecef6so13165911cf.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 12:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847975; cv=none;
        d=google.com; s=arc-20260327;
        b=FtwJsXXCFJM17ihpjiyBnd3vqJnuIifcdF41AgnVHKqh+Daz/3hxqIO3xTDkMCrjdB
         I0+JaqoAnnKulerpdRibBgEn8zBaxXawdSGLNM/3+iV2JWGbu6suwXDmEzbrgHwdmqO8
         St4IqI3a5RdMAzhFuRtCi8ledDPqxRWNIwOoiWHCeY9Pg+AlZHQCaU9yf8UZ4Tsiqpu5
         CsRVjUHoCbNpictSRMdoJ3S0EV8ijZDi8wdN3jOrpfu6Orruxo4W1UEiDQhhzYNORfmF
         kd3FuOS3sImqZgYgM0UqhRTMZusAqyJsPNuGooMyHrQ3eDhYowqqwOYRbuzsdZaUrhH4
         kFug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
        fh=FDwnVAZv1YdX/iPh1YHlViiv2Ood3qGq/4YujDmkvwA=;
        b=nXJsO0u/Ob9qHhi8nzXOvJSAtBNdTDgv01A1RRsahpEaYrhyjVFOBEwHbF1FGWUoJR
         7rptfSIcg1fRccZ+vjxuh3Aeumk+IlBtB3msMt1g8Bg+nVaY6eM++X3nWlGevsip+SzD
         8+MKz4mD3lI5ZVwQQHsnRwxwdGSBBVtG/GSTd/Gz058rytHoUKgmx17nEIf3y8o80w6N
         wOP63qCnTapOxrQjc+WLXiM4cwEdDJVV3HecQkq0tnDu6A8L5MIbdIElUzdKyzsVVlDF
         ZPHN/ZDHG0eZdZWYZyDhetC6eTFvpfZCIY+whhfwbLWDw1rLvqrEt7NORgLHwwocw9CG
         3v+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796847975; x=1797452775; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
        b=rvhy/we9akRS6N1h6UEZlnY1gyZ93/n+nW+oWSuy2bKkLYpYAxS3vB6lhLy7ZW6rmN
         plgoWWii9Nq28/D3y6/p4hGN8Q7j7mN4fzjjDL0gTViRdb0QijHS4U9DYuA8B17geYX4
         DIq8xD1PxjeAfPms8NXHGsjNHXIs4awyrAX4M1NPCGkk2nyszMeYBs8cAYwNjiSWwV0a
         rGh1rMnb64tpXb7ZmBkMOopWbK9jkguTLJA/YKG8kHyo7i2BYD0fVt32zPdRUwSCnSpy
         +abOgSICYzs9/OAFAeAQ7ag25BvDnnL6e2mggotNUmu2arE4ZuElmF45w2oVzg/jp9Iy
         phyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847975; x=1797452775;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mMF1haTDLcK9o3rv7Mqdc//sLCuuV3o8GhaQxWCbGro=;
        b=E9YbH2aQZuZ0P11GlxedF+HmE93oifA2wS+ly2dedst/vFnuUXFeAV+OAr31tlkhru
         SdD8TYFUD4gSCN+qoMuB7b9u7dimRISnRvDJiazeuYToYfOuXkMUqTy5WNw+Dj9qj6Fc
         opPh1xU07TNuCAexbSQNUzvRguk1K8NILW1DX/1XWKjWfrWuFm8wumQiNqeecG7PQLp8
         4Gd3eLVo3uxvxD9RneU4UbdgUMozzDZINTepH3/e/cl4SE8hOBHZWJuFM0ytma1FiY66
         wiXUQ8oN01UJJNmyumR9cGB7Lsik36Xa0YyD1wmdqzvHeAp4X8L/t+PT2NtoIOCvCsgS
         w7SQ==
X-Forwarded-Encrypted: i=1; AL+hErH7m9T+GtZvPTJFoQ3HMw5+PtOqNHAg15M3uL/JJSS7OYdaNySWavemRBgaFjUfm8Khxi4eXck=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Li92n54Wj269X5I9I+w2BAIGF+S2yFJYtmZEzw3S2BB378KXz
	MikU6GXYeOUrhR1X0dp7iOWC7EZxw2pdd6+zqqLUf+9MPrrSihgqj5pe96aNRqhTvY4HNr6D0wp
	wuZAwsG/be3M6TzavA8SWap3UBRIfknI=
X-Gm-Gg: AZFdTZdLatle/m/1ZGzDwGE6SmDedxkUpDETEEDdjuw1OEZNVx0wRsCB2J7pRJh8yxk
	YJlYcaz/cwCjKYQseapVJwnWy0m+u7taDVr3V6OV6WGfh1KI4hvpmWN4nct7g0HlpgnydYKNZWQ
	1p4ZXG+E8mqGs6Dx+trdhia40s47hN1/3nbWEwv6NjBTOqw3dTfsDN/plQRluZaTnAOzyNXOB6V
	fgoMqiGGY+4Wsibh3UAlOcKOF3AoNvvvjj6qeOTIuzd2XlN6uqGURJxinO1cW800+rrmDfUpfk6
	qRUn5Lo1eOQwtAA3qcbHtfTbTZJsHiCuyF09ddzxKDrFPDyCWFZ1Wl++diSZR+hjebHu5ooff7z
	JYWdR6EVZBCI3EoFTo/6babhiPfjIVr3lO81pZB2TO5wIibI3o896FdsJADfUJlFU4SRCmA==
X-Received: by 2002:a05:622a:2506:b0:54d:ac62:b7f5 with SMTP id
 d75a77b69052e-55e7d8ca179mr57338691cf.3.1796847974646; Wed, 09 Dec 2026
 12:26:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com> <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143607.7351-2-tvrtko.ursulin@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 21:26:00 +0100
X-Gm-Features: Aa3M54pk3_hzuzx8nmojtJ_S16L5qsOMj7a-pLzEJrE63gCHu1ocu_WRsOZpOIY
Message-ID: <CAH9NwWc-PxsJJbuYU-u5CQDw7xzpQymG=+W2CE8pJbP1_RNiqA@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/etnaviv: Check drm_sched_entity_init() return value
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com, 
	Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	etnaviv@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Check drm_sched_entity_init() return value since ever since commit
> fd177135f0e6 ("drm/sched: Account entity GPU time")
> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
> the input parameters.
>
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: etnaviv@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v7.2+
> ---
> Compile tested only.
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_drv.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> index 7bd7aef723c3..53003c31d7f9 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -83,21 +83,29 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>         }
>
>         for (i = 0; i < ETNA_MAX_PIPES; i++) {
> -               struct etnaviv_gpu *gpu = priv->gpu[i];
>                 struct drm_gpu_scheduler *sched;
>
> -               if (gpu) {
> -                       sched = &gpu->sched;
> -                       drm_sched_entity_init(&ctx->sched_entity[i],
> -                                             DRM_SCHED_PRIORITY_NORMAL, &sched,
> -                                             1, NULL);
> -               }
> +               if (!priv->gpu[i])
> +                       continue;
> +
> +               sched = &priv->gpu[i]->sched;
> +               ret = drm_sched_entity_init(&ctx->sched_entity[i],
> +                                           DRM_SCHED_PRIORITY_NORMAL,
> +                                           &sched, 1, NULL);
> +               if (ret)
> +                       goto out_entity;
>         }
>
>         file->driver_priv = ctx;
>
>         return 0;
>
> +out_entity:
> +       while (i--) {
> +               if (priv->gpu[i])
> +                       drm_sched_entity_destroy(&ctx->sched_entity[i]);
> +       }
> +       etnaviv_iommu_context_put(ctx->mmu);
>  out_id:
>         xa_erase(&priv->active_contexts, ctx->id);
>  out_free:
> --
> 2.56.0
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
