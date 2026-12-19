Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797668903;
	b=DELDo+33zi4OWlV4jSFaSwyZMldsuV20usCbWNNSsYVObKu0zovGa51Xm7+BN1fFeo5A
	 hAnjxqPcPTMU3sFyN8hHiONDO4UwqDGzVL03Ll9ZIKl0SZiaLzw/3xkgCAt3dSE1BI8AN
	 YgS+HDJt1yuI5MDkCF8hQXlG0y0++NiHo7oabWiKQwOAUD/uyUiOCHjbI9x2/aHTmuumN
	 1vsG0eL54u7l+X422ZJm0uklD3Yaf/lca3pnDFI2YX23yLMg9xCt1o6uWfmzbGT1KTJAB
	 H5k8ukgFukcYZV7V/wCJyWn9nEl3IbfJdaHgdKWvnRpQWmc9aFF0CNJxYgDvZZH4OBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
	b=re6C8lOIi/lhNsb5cXxd/SfwRfuCF9v+dx+Kptw5Hnv4Ck2X5bu4gYxRy/JnDmquQ5wi
	 f9fri6MgxFqL5jhtZyFNbSMk9pbss9imMo9fCFOgRWxcfng3V71JXB80D1ZXcfwfm2Skf
	 DrzdRDSbLm5LdZ8JY3h1ZDW2yzSvRwjbhcnsicj5B7NDrIWB8q4AlCljWo6BsGaJmQf3V
	 whisDLtdxlSn2ZSfOzHU5nbxU+z2WjFPJHJ7K6qk8uMFlYyhzwkZpKXCGiJuabwkRAQJp
	 teKsGcy/3nYiYb7+rlGKe6qhtcw90jLgVprOj0C09mSolpOjMkO5PaoeqCILkWgZb8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ulL0qi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7DF606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5ulL0qi
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db23d8892so2314287d50.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:28:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797668902; cv=none;
        d=google.com; s=arc-20260327;
        b=Nf6p4PI8e4ClH9G37Q36VQ+iBmBX1tiLTB+S7nUpfvQSPP3BTuhZD30BrKwRhpGg2Y
         izVKR2tM5/qo1CySjkIsjgrEwD3I7t8vSlCtodr4cO5HpbXs0pPti8ccD1bme6t5h1LH
         DBN1h/aP7ag+5BoG5acSfk45oL061x0BH2msrApL1SKxsBlZ1MdynjJjXUaJmASckxl7
         t3dRvm/ul1GEWe9AUKyYNNPUrMxihcO5R6jWiWsTwYwl78p8aDNNDdcIH+4O+rAEGob5
         GG2O9GbQE8nqITTE5YiRI9rFHAuUSk1GJ41MEmKdtmnUP9fNm2lWSrwfliGj16s9lf1T
         BCIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        fh=WnE9vdKTw44d/mGbnb9bZ7pQSDK09D/AZ54h1UGoWM0=;
        b=Y4bBDw/lVRqwQKgf3rikL5nu+D8R/7N6Or8bsbc9ysB3qgd2i4fCeCb0Dn/E37lI1n
         UaVXJfBDUb5ZAR3cDgMM423WGU4prRyxD5cAYzWpOcPVzY3xYxJI/4UNgmSLU7f/yskX
         X4I3PnJ/OGPowQ8fk2NPlBoodSIK7BpHvHBjpwg03S0fWksoTvm/P+9BdiMFWbCtVhQ+
         1Vs52VEbxioLVeckynDMfTPKL9nTdyuPZyhaeJhVAX8W9U1/E8y9Vu2Wkj0JnWkXm3T5
         u/AREeITyqfbsnr85n9WHXHu62qjooN2tkddOybh9+TIT61Ne/Q6vBbH/QThBj6JYsBH
         Ebuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668902; x=1798273702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        b=U5ulL0qie8M+iL5RCRNaf0i/h5OspZdYBim8yEEmwYNoJW2V1Brqy8nFlTt5OWL0M/
         oldGoLb+lOXSVcyPpRX+HvHQreYX8Mh6AeLAZf0bpAEvG06+gZOSnvi0Lt9dJGOfYBDq
         OImvB9mPO1W15DIB+yEmJxPM3M1VR27qxHCFYOeANjl0cPGd78FIFQbLCZiUvekk9nHS
         Rcja7x14ozPWU/6LzTRi5WFOJGhCMlzJA6tuWTjWPB/irXPsVO4XB6Ks7htLSGA06Avr
         obEmF0ZEh5Qtrs3BndxFeeShRX0WnqArudLF3Y7WG8ZiPG3rVTH1alLi0Y26ZnNYzR3o
         sRBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668902; x=1798273702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
        b=S6UeNDm/LQTLYotsniCREyzMJKLysytESECK6HoyJcg8SEM9p5elysyc9spgm5QbbX
         yghSjYobEiQTpctIO32fd0skZrR9MCXg9thmpCucPovplsq8B/zXVCZcKOdW6KQgzV/y
         nr1aeOuAb7A6nZ4l2etRbKJH3Gl2oL3mjVrwwIxiIynKCBmOm9HuxsSoBBn3KZUgsizY
         amJfP+Qoxzq8wuUPGyxxE8q4SGhV68Cw7sP0RPezYnySoulN2zXKqmZ8xfMfOwMPXOWE
         nORnfbqVLbxv88bIhN39OaQBdse4PYzvi80uv0SxZH4mWAVcsNFPjrRXf9kn1nctvx2N
         6ViA==
X-Forwarded-Encrypted: i=1; AL+hErHH5wULz8LUd6QlyGGXJ8DnjCscaW4AISkyGQYiORf/rtM8RKqlPACZTQm3EQSe4JIYQxCuLyM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoafxCeMZqm7yzKRvHFuI0Fc5lpGyOTik1ogqoNEFZvC56u3aH
	Pl7k5Fbvn7VHXKwJOJ7sITpHEQI/eMvBDwn50MOWTlKyGfj2R08WhDEbPeE9Syei56TVnzOXPFf
	A6JN46sfPaUkWAceIxyCahDucCLJMbBA=
X-Gm-Gg: AZFdTZc0Y628C9f2BKJoJbWFZdhSDt7Xxr3G81z4TanuKT8ZWJ0qlPMEpuGgi+2Tiyi
	0NHG+Sp8yNgI7KOq+UDMUMOl63QeTE7nrHw7QEAiKwStGETlEHYwUOIBvH3tItK8TLlMoSag+Q2
	4xR5pe4JK9MAK145UE/5Hqt0e+VODe318WS4BG8nl4KKANpi2rDtYh+NBstinhHSc1u3vW9HNpV
	T9q77X6/HfapgxJTkR4yzm/LhSkeI+MvfWhPrbdCA4zeYVfuBUN4BmXrydHLzVtKUUfpPZuw9x8
	+vB0/Z8Qe7dOLWqDBrSaHOOlvtjkXyBfln2P9/M7tsvTplmd/C7K0asvVq4zAcqg9JCw/uf7iLi
	+xG/rmvIFw44FoYjrFxhFHykmtOmXyGtlOue/Wki3L3VAaUnwsrwSA3Jrrzx7Yf8+tAqTHmkL2U
	lL3/Je/w==
X-Received: by 2002:a05:690e:47dd:20b0:67d:bd3b:3b63 with SMTP id
 956f58d0204a3-681d9e968bbmr229984d50.30.1797668901886; Sat, 19 Dec 2026
 00:28:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261114062448.1513-1-arpe1618@gmail.com>
In-Reply-To: <20261114062448.1513-1-arpe1618@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:28:11 +0900
X-Gm-Features: Aa3M54oiGD1mv8wRB3H_s-yb0aMN-lswpI7zqzYYraNyP18Xk_2pOlqttVM6GPg
Message-ID: <CAKbEznuogFvBj1zys3R-DkGP+D3O0N8mTWq_1=f0ptfkSpzzwA@mail.gmail.com>
Subject: Re: [PATCH] drm/imagination: Flush the MMU caches after unmaps done
 by a map
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, Donald Robson <donald.robson@imgtec.com>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jiwoo,

On Sat, Nov 14, 2026 at 3:24=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> pvr_mmu_op_context_destroy() flushes the MMU caches right away for
> unmap operations, but defers the flush for map operations, which it
> tells apart by op_ctx->map.sgt being set.
>
> A DRM_IOCTL_PVR_VM_MAP over a range that overlaps existing mappings
> unmaps those through the gpuva unmap and remap callbacks, with the op
> context of the map operation. The flush for these unmaps is then
> deferred like for a plain map, although the page tables that the
> unmaps emptied are freed in pvr_mmu_op_context_destroy(), and a mapping
> that is replaced entirely no longer holds a reference to its BO. Until
> the next call to pvr_mmu_flush_exec(), the MMU caches can still refer
> to the freed page tables and to the pages that were mapped there.
>
> Record in the op context that pvr_mmu_unmap() was called with it, and
> flush the caches right away in that case as well, before the emptied
> page tables are freed, as is already done for unmap operations and as
> the comment of pvr_mmu_flush_exec() requires for unmaps.
>
> This was found with an AI coding assistant, which also drafted this
> patch and its changelog. It has not been reproduced, and the change
> has only been compile-tested.

My understanding of the context is:

- Unlike a map, an unmap must be flushed right away. Otherwise, the GPU
  can reach the freed page tables and pages through stale translations
  in its MMU caches (UAF).
- A VM_MAP also unmaps the parts of existing mappings it overlaps.
  However, the flush condition only checks whether the op is a map
  (op_ctx->map.sgt), so the flush is deferred in that case.

So this makes sense to me.

Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

FYI, patch 4 of my series [1] fixes the same issue while reworking the
bind paths. If this one lands first, I'll rebase on top of it.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
