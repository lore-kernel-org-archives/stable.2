Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808882;
	b=sFaMSASnEsn/nHXxlj/Aph48kcxLmsU2pzAgUPoiElEzokWmRaE/xy3X+TPzb8k4xZ8L
	 b1R9v/g7vNSD/mvG6XS57D0YBPWZoYX9Aa0xH238wBdSBcNDa1QA9RrSbisdsLoqeqxuG
	 KBLesGgpFxGkW5pbOs9zErfttoMLhdhZyNCPnB6rjb7xuGcyPAzLnvT7JZYo9A9m3I7H0
	 OeNYisY5TK0SxgZ2axNwL2rUk340CXiVFvcEhYXTKOz6DD92fpWxGJ72TDE9kH6a+RnHc
	 zrb8IHTMaGEL0cw4DT7AIqjTq7KoIOOz6eFWWah3tUK0CvVYAimQ89pHi9SB/uuSGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808882;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kF5ECytf3GN/hAdrLBZAKn95tl5Gvo2NGf7ZOGQRX/4=;
	b=K+qLyG7md+QaFMIFtVYAdppXSR9PADzUnEUIadmElZVcleeNF8Xlqy0V78Q4Du9T+ER1
	 2sOCCVAfzODj4Va9a5tq4VkkPuWAWmX3GIcaOHl8Jbc7xKAQoDfvtnYYXJwTFXOk9rqkN
	 6z5H5C1lsZ9aXZ5MkQbLSfuXXCyAbzfGG9nJmCQuv+XooC73EU+yIWfJn21J/2lWchGup
	 Cyz1KIRRGVD4lvYzXhlapSR6dnSD9BstEXX7mIevyBZY9MvhTYnKwmjAagK+RTls+UjZh
	 wvPHPlobjop+ckx10KAmZb7A5HJXUScGJGmBaXUJu0K4EewYufHABItOWrqxQ09sWTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Zo9JLrPM;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965D8606A32F;
	Wed,  9 Dec 2026 09:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Zo9JLrPM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=kF5ECytf3GN/hAdrLBZAKn95tl5Gvo2NGf7ZOGQRX/4=; t=1796808881; x=2112168881; 
	b=Zo9JLrPMMdDQEeqqBe71NIRvWK5cynWBhJ3LUtLOzxDuSAxr3fArDHDeY167YxPWTJdxBM99neF
	X2q0UjdSTs2lCz0bUMjS7zK/MXUATDUnX4bNy4LTOFFmf6JNEG2wsfJlWlErRqfuiQsyuIgiDgvfU
	oNi61EveCwcWX593L6hHS0JhVYdLiG6N+otrKwnH/vNP8t1WmJv1suOQcB73EPY64BH5wJPPCbi8V
	qK0yDbkO5X+FV230IgTq/OHOMfzRJ/TNwsXQVOMLYm1KrDn2eaJY35ecfJJnDtBE9b0xoz5aZgakO
	txDNAUZUNTz6a845igkvv/F58Z5uQLiobTgg==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xbE4M-00000003qTe-2Bs8;
	Wed, 09 Dec 2026 10:34:38 +0100
Message-ID: <c7791206-5bc0-469d-802f-377c4721be8b@igalia.com>
Date: Wed, 9 Dec 2026 09:34:37 +0000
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
Subject: Re: [PATCH] drm/msm: Check drm_sched_entity_init() return value
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


Gentle reminder if anyone on the msm side would be able to give this fix 
a smoke test and r-b.

Thanks,

Tvrtko

On 03/12/2026 14:38, Tvrtko Ursulin wrote:
> Check drm_sched_entity_init() return value since ever since commit
> fd177135f0e6 ("drm/sched: Account entity GPU time")
> drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
> the input parameters.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v7.2+
> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
> index 8d550d281704..16852cf0c081 100644
> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
>   
>   		queue->entity = &queue->_vm_bind_entity[0];
>   
> -		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
> -				      &sched, 1, NULL);
> +		ret = drm_sched_entity_init(queue->entity,
> +					    DRM_SCHED_PRIORITY_KERNEL,
> +					    &sched, 1, NULL);
> +		if (ret) {
> +			kfree(queue);
> +			return ret;
> +		}
>   	} else {
>   		queue->ring_nr = ring_nr;
>   

