Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067681;
	b=Vd+uXzl4xrF1TRd3atzU1DJ0EP1WKAVM+GBviABLnqzpV4joxi02IbBxWmXRG5x/zLGo
	 MtEevifCSt6sE4YXSQXWJVradtBEDOgBNdGC4sLp9D8R5IREFU4gh3zVuvQeX2bV0BkXp
	 +kY9B2bHmkG4S5rNORG+P4fBcDxXfGcqd9RiP1M6O51i7UfovgFIAYD4iZnUrkJ0NtfLf
	 aBFySRSYECZIdeErdZeyaUqUCfIhYncSBzVXOOlO54fdp0Mf/1N4jeZFI5TuTJ2O4fTob
	 aLZuFFQLgEgkCl3749+pcHAreb4rfk9IULaNyTqwNXzV/H6RLdvAQsdVLaWmdPrxLpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
	b=1q3QsKZ3vnItrp1SDdPTIU4fsfEYIxnfvSPkREuSPcEActRUNBLqhw+KUwwil9KesS6F
	 fvflmPNRgdbOAIEN5L2M63mhBdSwRbw9GFFpEgTjgEDQ8QmBk9560TIGCOIJTV11A+ep9
	 SenJLwqsNoehfp8k80slTMYyfGqlZZ+mN/Xa5/wEfSLYWxedKJmfCf3rzJTqlySEEYMRd
	 kdbluzPvqwTWznPqAGaT1lPqPtOFSWuN0PTmmeX6rYJ+x2CdC5S5mXRpSQlh7iSUWgHDH
	 svZhzxpSU1kDTcy7Tig16OXurRqHokcYyWJYPSsnSMY9rsl1S36qo2NHcqnKpN2pu+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904D3606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dn+l5BNa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso104687475e9.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:41:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067680; cv=none;
        d=google.com; s=arc-20260327;
        b=aKr0uqGnZVJ6YIklXOlcICZFL9Qz92RnOnDtQfaLM7TrBqDt+e6oLIMH3WBT6et0Ns
         EglDYQW0XM/pBwxCg60pOPWJE8t8mN/EIgRDnyuGLp1uRAtpobrZt97N7DPkHbZImty5
         rnQYi3vBG3zutNQGf0WkzLw/syNqKVQZptstu1eV/yr8Gn+nVaDZ1/fLedG4hpAHmQXV
         C1UTxvntv0thJRHkXi5W+d8I2Dul2zbn8j3Gb25wC8roLy8ZKVpGEHF73k4gJJ1extmJ
         OyU6K0vh3X/BXrg1lw+d3O0pinY3zlU9kvjoW+R5noISh8mqiespbLnTX6fLxDL7qiqP
         7CwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        fh=JpbMJRwfZ+hPL0M9PGsykyYS3HiTxGCRPfcoKkSXuHQ=;
        b=AUdJF++rjNy/+cvtdXgycJAl9ce+CLZX4E6QL5YZiOBLv1oF7C6KTUEKfLwjvKlacT
         EQjuKKEoe6OgT0gKYnn0Mn0oICZ+yVrYy0eHoZXrBHfsn+B/UyR91zagoDvNMbUYzWsv
         GctUloZ8mKl9GjYu/q3uWkzKTeuneZsx3n7BzI7FuGUjSvcr3RYXQcHAxlR9X+IhNiEm
         oolgdK9NQ8K2v9RQuyP1Rrba21yYiRqem/ta9FHR9MvFCAngmZ812EJi1PxHXbkE+Oxa
         9z878D25EI3ca3/VQZwukVqSXDw7TZotIfdikNvnwceAMS0Eu0GgJQ7esRxRDo1BSJai
         3Luw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067680; x=1796672480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=Dn+l5BNaF67/ragAPuP2FOuxigfGlXMrTeE+CYy194ukuG+ojdPfnTHz/c+nydIa6J
         31oB3Sgzb19kfo5Zc3AOeMitve4mtJ99V3dXt3ZDuUFsSyO1pyLVHJJRVhEjJvxk3nFY
         ZTOoHSKdbfSzGT8eKNi4/+lG4V9cQHCoWO7jXDoyHUgAISYtbunW3Eg9YezQsmq7ic57
         vPdY9Ck+WZwFGuVuFi560xVHsV7zYTC2TsPf4GuUPb8ubPAwfsugyVlBUbEMekt0J2zF
         9VMEQe2NaQGDKNuKkrmIq6geTKPPUVhOVAXjbWecZ90q7fgb3rcCvgW+SePnSNdbWECO
         v9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067680; x=1796672480;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VwLjkTwdOfLgUu62GciaJXgIR8vswrYaHjSieQsJkno=;
        b=I53Nr3/tQFJHgzpm38izItdgT6OVqoSQCBw8VZUH9Vc2WkKcDNXBeA2CGsYwXPeL1F
         J72tvpyr7tOPGvg9+s0EsHeE3a3DrMHcoFJJ98HqD6pK5duTvystJUjnyBW+SWPH8UNb
         JvFQCoDe/shPdUeXkQDUfSOZRJZQQpeqDAcShmLAi3xQrPcTTXI+T4AHCM1iFVfVn9zn
         FG6SzIIg+RwlUigFtLNK4s8BYA8tHNDK55mF0AlTwayhFvqROr+XutJdM8i5FPfBxrx2
         LReHTdlXI2RR51YbUIIxH9ZGzGBtTG5EgTdKOuS8kgQLI3WC65tfnW4yerYhbAgykdcw
         w1Ag==
X-Forwarded-Encrypted: i=1; AL+hErHloy7if87OoepXT8LtdttZQC9lSccT3OtNTQahw/1zczD7SXvJ5fOgYhafSFCpZDDtj7RnRVM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+h9e4J4AQ5TggxAnNtohS6q7Pl0Aj986QPsru1avxu6bRpqjtu
	21sqtyGsKxuHC/G7Yrf/mghshAyRFMr3JWX+I3aN+EeR76E8ZlvXo8DN5yubUh7J/o0y64M18L7
	x/+4Kn53EY0hOiyN3B2+TlCLk0FSLwtk=
X-Gm-Gg: AZFdTZeAlZPqre4PM0V0Q4v9fUP4EF3D5hRQJkp7pLkA7fIGRy2MaSI+3xpESEbNkdE
	/RfN7qojPq4eQJyJpGpgGn8/WG+5adPM9aPUPcwZ0qxHrJSXIr9mMAKEQP9CUfGH9bGkjZGzvYr
	T/WmwkcQztxcxrRQQ7871X9U0kxAQrJcDuz94qtuoHga3JS1oB1YnbUsdtwgtng9fj56Nfwsg0A
	Gjv1fIuyGuQ29f9ViEGG11hSeJlS88433dnZp8eO6VGa5ZkWj0iUBvrTIHc5KELfn4EWYmwLCfL
	M8qGJ3WthVQT0gCjnmXoZ9si1JksqGPaGp7T8yCk0PqRkkhdM8xEKOjr0QCUwXwdqxhnFMcW1aO
	vXGwXpEMUroUfZLNbsEyl24AyOI2Vt6vCGLZd
X-Received: by 2002:a05:600c:1d8c:b0:4a1:c5eb:b445 with SMTP id
 5b1f17b1804b1-4bb88820436mr711631665e9.35.1796067679885; Mon, 30 Nov 2026
 11:41:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-upstream-drm-msm-dpu-dsc-single-slice-v1-v1-1-4744ad5b9747@gmail.com>
 <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
In-Reply-To: <4AC9B201-F638-4ABE-B7E5-ADBA91DBD997@somainline.org>
From: Alex <alex.andries.aa@gmail.com>
Date: Mon, 30 Nov 2026 20:41:08 +0100
X-Gm-Features: Aa3M54rTurDsdjRE3Yuv0BgnMSiNnlQPr8yRsj8qV8Iiz5hJU47yb4bb0hR_wiE
Message-ID: <CAJ=fs+THbsY=0V7MKhathsOhnncA0YZ6qw25Y0tujH08MzCKyA@mail.gmail.com>
Subject: Re: [PATCH] drm/msm/dpu: use single DSC encoder when slice_count is 1
To: Marijn Suijten <marijn.suijten@somainline.org>
Cc: =?UTF-8?Q?Alexandru_Andrie=C8=99_via_B4_Relay?= <devnull+alex.andries.aa.gmail.com@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Sean Paul <sean@poorly.run>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for catching that, Marijn, and sorry for wrongfully attributing
the "Fixes" tag. I mailed a v2 of the patch, pointing to 7e9cc175b159
("drm/msm/disp/dpu1: Add support for DSC in topology") where
num_dsc = 2 was originally hardcoded regardless of slice_count.

https://lore.kernel.org/all/20261130-upstream-drm-msm-dpu-dsc-single-slice-v1-v2-1-0df82a030ab8@gmail.com/
