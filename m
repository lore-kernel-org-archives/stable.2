Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592869;
	b=qTHQHg8ZpqoCkv3l2xigqqFti4GNtLgRrLC/7nhDK1g4mu3ZlxsoW1tQfIW7nYheVopk
	 p1DXiyPaJkAKuCD1BLNz7wojSEPTpKemNDVB8FYoq6c3bocVKPYNZY7dgK/3+2gABIgwq
	 d4qq15vLiSpnqJ3J5Lbd5sbtCbihT05XhFipVJ68Ai+ZwrnFUNQooqRfPiBpCIWzYR6yL
	 5sJoiRGnAkv9KDyXM4C5v8Wrc7/0GNeHmFOa8JupForTzsP5aJgTQKJH+c2GpvYdsbGpF
	 RijIcET4+oneXjn2RsdwHKNbXZ4hwi9S14vNfg/Am+2547RQUwukhIj/tN/irB/gJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HCTVj98BMt6nQFP3E56DqD1hvyY4Dp3YF89XOAIPv+E=;
	b=TlEg/2Fg23vQpUrQ1hVIoaQwLeVWqcmy6Q7/xFis48cZL7S1H/BxLLA9k9VolJwHz7w/
	 nfovphY8YXelm237OO00qNNVbG5qpdve79goEMOIBXkVc/26BTt18hujAokis+YA0S/rg
	 F13qEXTy8jZR7170cK+t8A0BYSTnXBD76Yf5pAiy+A4SR3tfzOqDWL+YPaEZLbVdQ9jGK
	 CxqYJtUkRKTFXnV+nYTftZ+xXvB+jO2UPHaLegZua7Kugd3aq9IubOqXMv6hxtSeZm7ik
	 Dgr0YCuQYW0BkcyrlV1GDpd0KX2Qry5DlWxWtNfXaqB2RQI1bFzWTEiTcsfwrFSFr2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=kb4LUykc;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC00606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=kb4LUykc
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11975095e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1797592867; x=1798197667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCTVj98BMt6nQFP3E56DqD1hvyY4Dp3YF89XOAIPv+E=;
        b=kb4LUykcKLHzVNKmbl/qB2EYPx2Xe1m2Dfi0n7NrKjtZU6Er/3D8fAV1kGQYGtZr5R
         16UEMeWbIQCrecpWjbwyexvAHY08XhpD55dylHMT0b1DJvQLw7hGpfRSBZuel3NYm3y1
         QaDLm1yKQpYv+sWZvq2aqtHKu2GGjrp05a2ULJMC4j4/6YL0HuM17nCB/kd5qjbk9gpy
         JFKR3XPacZdJJI20kMm1XaKYvx06jAKis7COd9EI1LuosM1OaXPNfYx9C3hDCMOwiAW3
         h8Dyz3QcTYqTfPhUdo1mVz42XsVn8fdaMvHoUqUdxcIoWN2ZaQAwwk70qZ74d/zn6b4T
         /LDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592867; x=1798197667;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HCTVj98BMt6nQFP3E56DqD1hvyY4Dp3YF89XOAIPv+E=;
        b=AqRFdrrtvFlaNijEG9ue4xoI+1ocAmPVGO4qChsLCjGCD64spTBQ/rYSzAsdmMd1EQ
         96Az1S0UCyE6ve2kP3IhpYdb6aKN60d0g78Hku6WTHYvVB0pdf7g/DS51Ud9H9Z/71Fp
         t+nz5uibh8/P9c54VdBqecri8TULv6TWC8Aoq4AjgkCAUF6MxTSKlrFBkInPtzPehn8T
         bL7jgrUlcTnHI/R5ub2wMZHy3rK9iCHlh7ZMNGiFigK5IK1SbyXGkhUg2OrilI6YerAi
         NbUseFtvpmekjYdwTpiVGq+W9AQW3/d8qOzEIEVIbQFs3pcmo2tabeGCafallwph38pt
         unBw==
X-Forwarded-Encrypted: i=1; AL+hErGErYhi2TRJPtcwJ0ba7ijDVAeAnUloKkW8W3upXJL3fg0Asj5pr/gSPyDfc9OwYGlRtWhIIb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAqysM9Sb9NtqPpPoYYRCXdTLj9Xl9e/uY8CB4cipVKxYaJC98
	jaS1qNO5xq0WNtztc+vzh2laQBa1i2ZIQ0HTTqACQeCKKyfb17HVDRo79TBY7mOIadk=
X-Gm-Gg: AZFdTZdHsEOmR8yH6baf5d7yqMWQ5NmK+dw1uZnkTSdDdXmJA3wz+TwwNNKWZ2roz8C
	DivzlL/tgOFEEchGvUdLnLhDuZztgpfl2H2hPWfxNFNmB26wiML8LOvhlNwuaTUVjeV3GttxUAI
	uTXI9u4Sojo/S5TNxaVA2/DQl8z4B6aVO7GvlDrPNe71AGloR6yJLTBZyefZLZDdwxIwziQHF7m
	hSkVRC6plsLfXmAGKNNi8jzZte4IQ4EBp+4phuAVw46enB88FwaDyOw9+MfC4LoSeMkwsIBOTRj
	XQ7a++7GCZ0HCmt4eQ+gAMD8xsbPwj7SI0zYf3vBIHh3vRkXxUMH70N1TKvXSD2piypqgIjNSZ3
	IbOz1mK2P5qgyBVySv0gR1xEwmIODFfVxB5tt/RF/SyoM85zvQwngJFat3HFYRUMeShmRGTg9d6
	+kL0lu1wD1wGrxGl9Lngw4oDZOLyE5S8yrLBj9MU2+LdvZc+hI8X/A+tapr/WASXfc5VqtFT8kv
	+2gDIBmqVyDnp0pRExewT72DyW3qoPYCwBqrK9laYkPhIVEoTJoBh/tAcdBuY4s2ihZBMiJWIY9
	DtZyozlGrsqOa0mvwhspViR+h9dckuT6DkyIe7ZU+jXXo+24HqKbWJJ3OAl9TL79W/w=
X-Received: by 2002:a05:600c:3b93:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd9e1267c3mr69624835e9.32.1797592866601;
        Fri, 18 Dec 2026 03:21:06 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm261646215e9.2.2026.12.18.03.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:21:06 -0800 (PST)
Message-ID: <f8ded19e-5f70-4ddb-aed3-78417592f55e@ursulin.net>
Date: Fri, 18 Dec 2026 11:21:05 +0000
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
Subject: Re: [PATCH v2] drm/amdgpu: clear ring backup pointer on init failure
To: Yinjie Yao <yinjie.yao@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, christian.koenig@amd.com,
 stable@vger.kernel.org, Ruijing Dong <ruijing.dong@amd.com>
References: <20261214204101.3075607-1-yinjie.yao@amd.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261214204101.3075607-1-yinjie.yao@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


Hi,

On 14/12/2026 20:41, Yinjie Yao wrote:
> amdgpu_ring_init() frees ring->ring_backup on error but leaves
> the pointer set. Clear it so a subsequent amdgpu_ring_fini()
> call during error cleanup cannot free the same allocation again.
> 
> Fixes: 77cc0da39c7c ("drm/amdgpu: track ring state associated with a fence")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yinjie Yao <yinjie.yao@amd.com>
> Reviewed-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v2: Add Cc: stable@vger.kernel.org
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> index 411c74802d20..e5ecf0c0d538 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
> @@ -356,6 +356,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
>   		if (r) {
>   			dev_err(adev->dev, "(%d) ring create failed\n", r);
>   			kvfree(ring->ring_backup);
> +			ring->ring_backup = NULL;
>   			return r;
>   		}
>   		amdgpu_ring_clear_ring(ring);

Hah! I was trying to fix this and more problems in this path earlier in 
the month. If you look for v4 of "drm/amdgpu: Cleanup on ring failure 
properly" on the mailing list you will see it.

I will rebase on top of your patch and hopefully re-send soon and would 
appreciate a review if possible.

Thanks,

Tvrtko

