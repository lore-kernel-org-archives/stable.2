Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985864;
	b=2HpYrp0x9Zl2op08PXYScB8s6uxcDTSObpTPU6y7bPCBCuVVeilGAkPNgiSnR4gID5y5
	 zibel1ZCbWdK9Fg+n2vFz3m3QbxhTyQ6CPam5kDBfyirf3me8oNK6mhCAlDZWAft/ozUN
	 yO/guAClxeA2ksK0h5pCtpt99OLc9hTTj4JoSRilcKokz82Lq8nWjnmXdZ/ItHypDzpT4
	 FWBa6t/NDwDIodAk1UEi/SpdXj1JgE9ACdaw9c3gkjB3rwk2wSBl+0vRs2ez/J82/ZHpt
	 YsAkrdApmpMW4vrwW6chUAJoKZ0r2F7cbjpuJa4i4qt5xmYc33GPZ31IpJtg8WUX01A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
	b=ib+l0g8s44fBUNF5t6Kj237uGGJeXgtTjw1t2iGjJylmUbEwizjtbl3GxYopWEhKAqLZ
	 JgT+d2cx0VY7pYbxkLVu254Dev/MK8SoS2pEMa+UIOfKhDlF/s8z5UwcTteOlbnJprprW
	 NE/ygh8FY4ahgNbD+ylHB+U/8XYJRf8h2T0X1oTl939uPNp1PGGHU+Pmi1JxwTzspnin/
	 NGX2pvCpuzziacvVjomQJCnJtBBq/83keOdSX8zX5JlQ966jaiS+iuGmmBUP5u67BYoGp
	 m2YqBR9wZmEcccSyPyIkN+Kig4OO4H2hjsA17PzxsZ6nCy0LS9/G1xDcONdr+i8uxYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot+0Y1XB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A22606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ot+0Y1XB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389b2887035so770804eec.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:44:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985864; cv=none;
        d=google.com; s=arc-20260327;
        b=P8jBJYn5ucU5TJJRO3uwPbTotYfr0gYzk0VBC8egIu8l4w73smlQm1/+YTz+L2isb4
         LUygSmwZd2ivS++oR1vBf7XGYV7Q7UsrxEvNtlOdc+Yf0XeTm+TScr16ItJS6qXkBKZf
         P8y0RWCo0bcc+6K2owTN00ooKfQVdebGDw0DkmvzLkHetCJtSEYtu2hCAI9fCt5kUxgR
         V7qAe3QCXH0ntfRYJMKtMv8tNplAVLc8Svy41o0HcRlZ4IBagzmCJyB86OJOz5D3ib2I
         bSsawtc00aOE1FbcL1wbG5xX/TZ1GcKTrnZ6mdcQ3hKel/MT60mUpnD9pfc29tFbiDlJ
         fp6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        fh=uQIk8dXeRxVjPHRrVXHQ3yZgk5lJjwE4aZzPRYMCQFM=;
        b=hEI4xwzXU6lEIzyw+WYKWcf/k8/TRkTCcylyymNlSULaHaK4Vh3cX2/yGBnhVnvItL
         5DAS4n7aM7FPksVFRMMhO62aMXQN9mD6LYKYaqIjhwtIwL0V1ui5X0VHIuHRiHx3dEb6
         jlQ6Jv9W1jKbnmq3d0H8EukJ9kWjGoAntgZoPUU08J386Wf58b3avhcxIL4qAE4uYrsz
         1FADDKymd4KlM8+lYa/ocCfL8foQ+IGKl5Qvv0hn/8rkubfVHRpNzQXVLC7Afjkv3tc0
         cHHRsKM83jT9mI9EO7/MHlOmfSrze7uYwMi7guWvBsq0IG4AV5ttm4rcPwBl8zlxvqpH
         1Q5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985864; x=1797590664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        b=Ot+0Y1XBW6AWAAChs2wW5QVnfHCddiqfHzZDqSlhNQ4are//8x2KEHvDRAbEWfon8g
         NkJJPBTxjbtr87tbwfgrKY+eLE0pDd+3vuGpU3QlnkH8sQDbhIFTXOB/AJmsaCBWSTxx
         jwoLVLp+IMBLWMEeEJ/o8B5lSBpEq+boB5NEAZWQWFpzrmWAZgMJHjnhXrDQEyHVYbZP
         e0zMgHo43en6ZCwOywHVuZloBrNS2bDfhbn+LgDHhOTfrAbkaRhGvevmgL4/FF9qK478
         Y+MUwmmNcdm5J6AWEjZ9aBKKsHDrtOrkIGHTX3AVe9JpsiQFDmOHKMdjt3Q2ni0Hp4eQ
         doQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985864; x=1797590664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eychHEzjlUOZqKKde3nAtK7AzrMNJv7sEE9siu/LXFY=;
        b=AJDaXybjevo3o22pIUEi1fR0dVHO0CJ74xYum5fuePq7+keNgom0+k2vRkPwjtbu+1
         YZF1XdL0yKvtV1mekl/flbpp2kIFNfDkJFvqv7LeBxzFTyJThT9Dxz6N4KHujxitOXdt
         CQhpUtft7He9JrLVU8LqMNYobWZqO7u3BQhljM76vTOI+bLVOTtpGRUh8eMVf/bGjNST
         G3g1hAWRyewPJQMw77sKuDiAFmn4HZgwiGxNUpFSbzHs2Vz9aqV55UtgU8k1n/24oi9x
         fd41dip0+OwBtGEUDgDAyz1pLR5L1Neyq1WpNbk3dOjd4qTSrL4BuVEZCwqMNZjIfMgV
         90rQ==
X-Forwarded-Encrypted: i=1; AL+hErE/7jaOAJVcXIR9+e02RVqE+H3KDqv77gEt8FQo0J+QUsFihSFiXXXcC/kBVCCO58xxBDg/4v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqASi8g6kDGs/Yzwpn1LoVyVnL7SZDC1+6y+0/hF6tIK4KIDoU
	U/9HyuaS42z7soW8MQ41osde0KKLwsooP+0UsjR7DBeWie0GcAVbRLaEomcDUuUeEusEM+q+61k
	uDCsjLsNbKceexMm9dOVOSsZalD9Q9tk=
X-Gm-Gg: AZFdTZcsq53QfgDE6RZuE3fZXx8dJNFt/hUpZVB7plg9BWuJWMKnwmAgR1fiZViNfDN
	t3B4xKkrKDsmD5gTwBGXnYUmJwRQ1lLMTwe42B15OsKaGIx0AEfQ0mrajUJuTFgehLPo2v6c59o
	PR6VI4Zkl59s56c6C+e7/sUN33iQF3zeA5Pi4eBisY4nj1IVz4VjO4lcsIwjbcAyNVu+KI5ztsc
	WXa/+XfL1R0O0YaE1Ae63hHO0YWqWMutZvLqNgjT+sdlMxLXoSbfa4lYLYqoLWK8e+TbVrb5ayw
	0rJHUIiBNDvgN4pwCmKRHQZFTnLKCpeYoQ6MqPGk7k/31q8dorNKmyFJB2n4Ozv61mXNpR7c/+L
	rCDZuUPwBpl2f7A8qKNWSIXKoWKGqsBsW41YQmj15vdklvhBqAPgK2+cjvOWBcgqzprA1fA==
X-Received: by 2002:a05:7300:4312:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-389e34ca652mr2237667eec.3.1796985863436; Fri, 11 Dec 2026
 02:44:23 -0800 (PST)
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
 <20261120-etnaviv-gpu-freq-trace-v1-4-445fc6eacddf@igalia.com> <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
In-Reply-To: <7ab4bc55cf16d34f76c7a4c8757e9a76aa0124ec.camel@pengutronix.de>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Fri, 11 Dec 2026 11:44:11 +0100
X-Gm-Features: Aa3M54pJ5SgGB63VQeSb1RBPLmRY3zQLhoS2bvbJ_nZroxIOQBXovhu7kcWyRGw
Message-ID: <CAH9NwWcJ=8HcK59L+gCq6RmKH3K=vTSrZuXoh4NdRiFBD=NU4A@mail.gmail.com>
Subject: Re: [PATCH 4/7] drm/etnaviv: Don't change the clock of a suspended GPU
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, kernel-dev@igalia.com, 
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Christian Gmeiner <cgmeiner@igalia.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> Am Freitag, dem 20.11.2026 um 11:40 +0100 schrieb Christian Gmeiner:
> > From: Christian Gmeiner <cgmeiner@igalia.com>
> >
> > pm_runtime_suspended(..) only looks at the runtime PM status and takes
> > no reference. It returns false while a suspend or resume is in flight,
> > and nothing stops a suspend from starting right after the check. So the
> > cooling device can write the clock while the GPU turns its clocks off.
> >
> > Check gpu->state under gpu->lock instead. The state is RESET or higher
> > only after the runtime resume or the init reset has programmed the
> > clock. A GPU that is suspended or not reset yet only stores the new
> > scale, and the next resume or the init reset applies it.
> >
> > Take gpu->lock in every place that sets the state below RESET:
> > etnaviv_gpu_rpm_suspend(..), etnaviv_gpu_unbind(..) and the failure
> > path of etnaviv_gpu_init(..). etnaviv_gpu_init(..) also keeps
> > the lock from its state change until the init reset is done. Otherwise
> > a cooling request during the reset is not applied until the next
> > resume.
> >
> > Fixes: bcdfb5e56dc5 ("drm/etnaviv: add etnaviv cooling device")
> > Cc: stable@vger.kernel.org # 6.6+
> > Signed-off-by: Christian Gmeiner <cgmeiner@igalia.com>
> > ---
> >  drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 14 ++++++++++++--
> >  1 file changed, 12 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > index 0a28e21feb8b..c819f5fc4418 100644
> > --- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > +++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
> > @@ -886,9 +886,12 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >           (gpu->identity.minor_features10 & chipMinorFeatures10_SECURITY_AHB))
> >               gpu->sec_mode = ETNA_SEC_KERNEL;
> >
> > +     /* the cooling device may change the clock from here on */
>
> Again, this comment describes one specific issue that is fixed by this
> commit, but really the implications are much broader: The GPU state
> should only be manipulated under the GPU lock to avoid all places that
> check the GPU state to race against the state manipulation.
>

Agreed. I will drop the comment here and document the rule at the
state field instead.

> The code change is very much correct, but the comment make the
> implications seem a lot smaller than they really are.
>
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > -
> >       ret = etnaviv_hw_reset(gpu);
> > +     mutex_unlock(&gpu->lock);
> > +
> >       if (ret) {
> >               dev_err(gpu->dev, "GPU reset failed\n");
> >               goto fail;
> > @@ -952,7 +955,9 @@ int etnaviv_gpu_init(struct etnaviv_gpu *gpu)
> >
> >  fail:
> >       /* the GPU is not used, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> This doesn't do anything. A single value update is always atomic and
> can not race. If we really fear a race of something against the init
> path, which I do not see right now, the mutex scope must be much
> broader to cover the identify and reset stages of the init, as they
> mutate the GPU state.
>

The lock is not there to make the store atomic. The cooling path
checks gpu->state and writes the clock under gpu->lock. Taking the lock
for the store makes it wait for a cooling request that has already
passed the check. Without it, that request can still write
VIVS_HI_CLOCK_CONTROL after the state went down.

But you are right that the scope is too small. In v2 the lock will
cover the identify and reset stages in etnaviv_gpu_init(..), and
etnaviv_gpu_hw_suspend(..) in etnaviv_gpu_rpm_suspend(..).

> >       pm_runtime_mark_last_busy(gpu->dev);
> >  pm_put:
> >       pm_runtime_put_autosuspend(gpu->dev);
> > @@ -1792,7 +1797,8 @@ etnaviv_gpu_cooling_set_cur_state(struct thermal_cooling_device *cdev,
> >       }
> >
> >       gpu->freq_scale = state;
> > -     if (!pm_runtime_suspended(gpu->dev))
> > +     /* a suspended or not yet reset GPU picks up freq_scale later */
> > +     if (gpu->state >= ETNA_GPU_STATE_RESET)
> >               etnaviv_gpu_update_clock(gpu);
> >       mutex_unlock(&gpu->lock);
> >
> > @@ -1888,7 +1894,9 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
> >       }
> >
> >       /* the GPU is not initialized any more, a resume must not set it up */
> > +     mutex_lock(&gpu->lock);
> >       gpu->state = ETNA_GPU_STATE_UNKNOWN;
> > +     mutex_unlock(&gpu->lock);
>
> Same, single value updates can not race with anything. On unbind there
> is a very real possibility that there are still things in flight which
> might check the GPU state, so the mutex scope should probably just
> cover the whole function.
>

Will do.

> >
> >       if (gpu->mmu_context)
> >               etnaviv_iommu_context_put(gpu->mmu_context);
> > @@ -2031,8 +2039,10 @@ static int etnaviv_gpu_rpm_suspend(struct device *dev)
> >
> >       etnaviv_gpu_hw_suspend(gpu);
> >
> > +     mutex_lock(&gpu->lock);
> >       if (gpu->state != ETNA_GPU_STATE_UNKNOWN)
> >               gpu->state = ETNA_GPU_STATE_IDENTIFIED;
> > +     mutex_unlock(&gpu->lock);
> >
> >       return etnaviv_gpu_clk_disable(gpu);
> >  }



-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
