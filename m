Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985455;
	b=AICpBd8obqHuN8qFR5pBD0MRucOC3L/wZ2O1XkUDmexw6bgTn/WlgB1SBC2froiWUOt0
	 SzJcNdBi7yaw6bwZX5SAgvKLjY1EJX+7byr8BKLL8bV1DlUsZYeZdRT4Exr6RAVFZkVtk
	 cLPVFYrEDpcpEeHnHOMumOPDAkpBecZD3so1XwzWSRMWRGsVEUJdkjKcAonK9oAazfE0e
	 WKppEUlBTN/1kdJbEXZnTnzoG5JzYXX1A9KYE4JRFhEToMVAZiojiA7vXfWt9KcCI1lNP
	 yUY74IPNTlUCseKoWmDC6vidL2FoxWWBH9zt6g6VOI4aGivno84HWgsVT1+zb1VKF1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
	b=WX7wUxGrAD9id3QjvvE6uv03znY0VCpYy4yZZN8njQUMwVmQByQV0J57F+ypnQ8Gx5EV
	 ZW/O6l0+Ld5T+I4Nv0aYH2+ZuWc6nXi90sHZ1wFD41yqTmu+Xeg4o1noiTDCZcG/giADW
	 5D1Jj45IDVTIiWcBk0uYK9JwQ9NDZ0MKJOStPS+TSURTZh9UeF9ctQxJniz1yRM9+9Pxd
	 iOuakP9ZN+dNfSSvW/P03mUa+MVehqMRDHCYppdyQBo5HNabyEYPKvOM6yMb6z/ExGWEf
	 tl7xXEAsO0BlCNuYQVn5mVtpwf97mAlJc7CLhfrdk2usbcrJVnETbHV9WHG8jI4UTBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2z64gj6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28A3606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2z64gj6
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1677371c88.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:37:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985454; cv=none;
        d=google.com; s=arc-20260327;
        b=EZt35eYNXgUeEgsfnK+CNx2iiC/E3jN4YC1gJ6MRdO7Sk1wCzEuHAiH7VGI/S+xI0Z
         A9MxeEKwI+V+L28JDUFAMIKnOASoQDaTwWwCj3uSipt4YKsPVCAfgSKAfCFvkB8bZEuI
         i1jneY7LNEBSlXBk+XP/mejWd1upmswf4Cyd+4DdHK7IycVG9QGq1G29lIPDMZi04xIX
         sLVdrtvBZkiTZA+lYGGeBHDIjGoSxJs2mjeu1JlTXnp5pMbWEboffHDKUmUyYu6q/hW0
         UxicmgFeT8zckkjNhkr+66RfVq28Xd+qkZZIzOvpWZ9dEZSDIY1gyXi1j5bYUOTqVvNT
         gmKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        fh=r17GIGV52rA6PckHwUlSwJ34m4QZpEeGQRVoeOCT8XY=;
        b=lKcTUOsTuHcd7YkceYstfINGf5QxWUqLvUqRQGeYOsCerUWcJxmSyDTbZpdGY1mKyu
         fkuP7Ez0G5LUfrZMn0Ah8FOdeIMLzBWo3GNGTOyiB+/1AJJgyvYL37v3/0xTVXy3Iz0b
         uqKIq5Snopw7SV78pSWzzQlIZmeeiHgWPINzRE2/uE9kkvrJkQjWdqQwLLt9kSSbziP9
         uiM0SCJc7zpfYfssE5fhxGEpRuqmIYP1JB1PJNeRVb66UVV5Rcudp+zMSWcshnrBy4/S
         VfYs14FAkZLyv91yahjtOAvQ8/oF6a+pEU32rrNPzkcsqPv0pNDyPIbqxZLyoFzShKMg
         kleA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985454; x=1797590254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        b=s2z64gj6XEabOPDXA1JtEjLD3RQYJcayWHl8vVZ9g7+JBYLVayQhweQV0X1aQbEoVo
         vStFksHAlDtzg04x1+/Fx8frEAdvCwXYNqLcnF2WhvxDmJxmPpnoTigz5Zz4iLhlTrAM
         dO9WWpVcZNVp63fIu0T93NSRb0zZ+Wljp9X3XJsDcspN+Hmthk/crB4Gd+oCdi7R4kTU
         oNqMda/CKmdzvHMPCOIGD5itHjvlXaDmUnbMqZz11ZKIAHkPxOXZW486yeXvIi81E88/
         cON3rjSsobeU1dHc6aif744g0GDwqN+N5lWBezasCi+TmwLXSUu8tgK4eZq++MWafRHp
         NptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985454; x=1797590254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=knkLYZjE6TnldwpeVH2PTNobYLeA/kgBTRHL8OErWns=;
        b=uFO+jfQCdNm0Ca8DVtp1uaN+pvzI2YqxY80/h0gusdOE/PX9edx6Rz6sPebEhJMo8l
         RIZXXhVFxwb0R6Ylhg6rqwqq50EMM8SVhoJaxRB/gBWdKD0x23wgCcOCVlzceyPR4HHo
         g5QKejvUzvV41g9WClcO/Oup4apEPHVwEDLJgo2kyf0xE+FxQB0D8betwAUfnQp3oJhY
         v4tBYRP+UjSSk9JQb1NS8whbn6PlMKppb0/fpxV8q7NbsRlKXlnDjK5c5SafGEMMc7aF
         D8wQSH0eaPiV6AVnHD5NNsGkmTgAEo1rvIKha7hOmxNglwyjkF9uPK3P2iSXh7XY7qO+
         mSYQ==
X-Forwarded-Encrypted: i=1; AL+hErHA+ubpgVus0bmG6JC8Orr5ZUd3SepvXDPO36yRUUwMpzC3ns1hGY1SWSpv94yPgVcS25JWZ/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRcSzvJOkvFwkmss+73FzSW5A+Apy8/xSz/3ACuQ17yIvlQN1U
	acGWIAydUhw3CeckG58eHBmlitcUBIXAtjW84OIwfId6gJVPit535ocDOvgGk1gCNBA+fZ4m68O
	nKAuihwea/33rhj+O+s7mniKtLCpm4g0=
X-Gm-Gg: AZFdTZcLVzvFt3xl+SYFysE+PUX+/qhOLG4/+Jd8ysdIZhU2v4OLX4Kn/sUDi2Pul4I
	NgvVy1dBSUQ8xT3iFKsKq8aEXzbj7If8ieLUH1DBrU9DnshG41/bji7PXSLmrV3IP7m90LWT9LO
	VtJ8i0jQnAk6OTS6ZadstM3/a2Mpxa7KCQAPDY1YaGnzrONdgiVDPTgaYf3pghY9fA9z4tea4AH
	3IPaaRQNIhDEeyf7Thup/l71ekSBmOHk+of/1f/jBuAO7Qq/r162iqCc+JnAlRjRuXqft9kc8yd
	/v/DLkm/X6jTkhTOcPwlfHCKF5DTVHF2+xt2sbOqtxSu5nf2ew1hH+IjWOkivZ7exb+TQJkVMvS
	Sj3KrJsM3r32lTs8PbvqMzkAAdaQlNUxUZZkI4lRXlFTEiusobfv2saGgM2XEF97CEB9lCg==
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389e34ca79bmr2381779eec.2.1796985453567; Fri, 11 Dec 2026
 02:37:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-etnaviv-gpu-freq-trace-v1-0-445fc6eacddf@igalia.com>
 <20261120-etnaviv-gpu-freq-trace-v1-1-445fc6eacddf@igalia.com> <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
In-Reply-To: <33cecbe10f52b5af38e2cf965b75e65ce51b69fb.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:37:21 +0100
X-Gm-Features: Aa3M54qzKZyjjxvqcXP4iC4pIPDYG2HAEDzTK-EGV1pdWlBInSLmbN7zQOUQt6E
Message-ID: <CAH9NwWdEHARViba8R=E6d-Q9qYiB4uRccciW7Nh91N5_UD1s5g@mail.gmail.com>
Subject: Re: [PATCH 1/7] drm/etnaviv: Don't set up a GPU on resume that is not initialized
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lucas,

Thanks for taking the time to review this series!

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > etnaviv_gpu_init(..) can fail, for example for a VG core with FE2.0,
> > which is ignored on purpose. The device stays bound and is runtime
> > suspended and resumed later.
> >
> > etnaviv_gpu_rpm_suspend(..) sets the state to identified without
> > looking at the old state. So the next resume programs the clock and
> > runs etnaviv_gpu_hw_init(..) on a GPU that is not initialized. An
> > unbound GPU keeps the identified state as well, so the next bind sets
> > it up before it is reset.
> >
> > Go back to the unknown state when etnaviv_gpu_init(..) fails and in
> > etnaviv_gpu_unbind(..), and keep it in etnaviv_gpu_rpm_suspend(..).
> >
> > Seen on an i.MX6Q with its ignored GC355, and with its GC320 on every
> > bind after the first.
> >
> > Fixes: 647d817d8071 ("drm/etnaviv: better track GPU state")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 6a4aab75ebba..2a15ae6135f5 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -951,6 +951,8 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >       return 0;
> >
> >  fail:
> > +     /* the GPU is not used, a resume must not set it up */
>
> I don't really like the resume part of the comment. That's the issue
> you are fixing here, but the GPU state is supposed to be a global
> thing. Maybe just say the driver should treat the GPU as in unknown
> state if the init failed?
>

Agreed, I will change it in v2.

> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1874,6 +1876,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >               etnaviv_gpu_clk_disable(gpu);
> >       }
> >
> > +     /* the GPU is not initialized any more, a resume must not set it up */
> > +     gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> >
> > @@ -2019,7 +2024,8 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > -     gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
>
> The GPU states are ordered, so I think it would be clearer to write
> this as
>

Yes, that reads better. Will do.

> if (gpu->state > ETNA_GPU_STATE_IDENTIFIED)
> > +             gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> >
> IMHO this better tells that the suspend drops the GPU down into
> identified state, when it was in a higher operation state before.
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
