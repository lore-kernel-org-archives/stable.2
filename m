Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542378;
	b=MjqaO/4bOQn0iwVf6r2rVXojoo9VJ8XZznLBbfOWy0r7qtz4bSAY13aE9osJBnFKMewY
	 tRyuhCjUl3EuzVqpaknvjFHZR/hnAoLvLcchcjLkebNm1HdPwtpc5pp8vZAwAQV7dTVag
	 4isWdbZwEbH87yVqZDFLEgInYxJkJ57hSs4vl+/Q88R+pLIjx2RQcNZByhk7iRw4jhQzB
	 LR5uOPDzPwa9rT+bVCwW8wXfm5ZijOy6JjQdmbrlL24oL5Rah5oeeMF5T8hJU5geoUqg7
	 IDgPD66TrmwkmkJ/5/BJVzlSTv3jDCi0F9nK9Wjc2R6BuwkZVo5uh7wNgFs8XlDfCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
	b=UfNuALfjrjEyJwmLU1hPpAu+QmOv80JXznoF6tCrcn7iMOu8qnDTRYD6lUIlSBC/zwcu
	 WIGjh3qONGPupMwiB6dMyWhYJOBtPysUmLBsCirs6XgISMZPtF06qplCgoebOs+LEO6Of
	 X72vTsHL9/oweAYx6YcljyQzJH5R3UJqciGg6SMECNZBK0RMhBQ/AqZ9JH9pgwcmhtBer
	 mKZyAxJsMpHQHDUXUBSaTgzw6PDjAukJVArodkbrOqs/4RNNBZJiQUqq84dp/yK2MYq4U
	 9YDoxxta2H904o3RG5NKM/96Uj1bBvHtqSp3/mC8eGW1ybj23q/npjkGoAF/jSCFltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922B1606A683
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kJJSITgb
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1320099c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542378; x=1798147178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=kJJSITgbXiO08bm/3kHjWgrV4Y1o4Y6BMFPXR9NsE0mSfPMchvCGjjJghbrdhV/2g6
         7Jt4GoqJfC1ssLQEXqC/7qD9JSB86KZLRnFsVosPkQR8Xg0pGVhXc5DBGGp7L5G9daXE
         yT+DgIoAozJ1EJOsrcfopeChjJt0oantcv7c5mmdnXP03nDA6NiJ4KpMwhOoclBiFi9m
         LbC3939yyIdcjOXQy79ctMWJGaxHzwToC+oo4XU7RIe4peupcj62HIXcx4Rc75+p8x83
         jDsPML8yltg1rKq9ykUNs3gKoR3uVHbr2C/ccmwaVgNA+ageOYWHeLfMRWHZuWGj2Y33
         D7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542378; x=1798147178;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiciSBdfXznh/c3bu0M6vqawwF9sVW7jpJcoR8Rp3z8=;
        b=j67CcqiYEdx72o7c6lY/UgHp3+rB/I9xDivSt0dhJmGX8jlfGg8WMLq98dBJ7tG5rL
         FmUwf6O2qd3KRu9I7t3G70ThZ78caDEIk6MDYtndmXnqcqNetRnjEP15FNRupP6fo2Ba
         UhuTs83fTNSiOi9c3zb41PYqr/B+oI3bniP0Vp7B0vC/f/QVfcOmcXmNV7/euclfOBSi
         cdESv8PHGpYw2Ms7oZDWF8MF+4UkUnDoDmeOfuKKA4+7GC8jPmBUb2gnOJZUmW6+W6UE
         VRW+qt3/wBIyBS0d+wO1KItAePARqTV70rDh8YAgblbokgUoitnDqVuRrStdcXQR3Vlq
         z+6g==
X-Forwarded-Encrypted: i=1; AL+hErG9b+hIt/0yZiVAfWv03CG5xwqd9WfwkPyBWng4so1rZWo38cz4SL/BV8y5lrvHacIwcV8rO5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8a0fRkBsd6q1+XYB8GIlWgSFwXXsew4Fg3x2mlaNmjlA0Oxks
	5hKfM3k2hEd/fl3ln/1IAMhjiZQxNE50fAgotn58qonFeKx12AbjN35fbaWuA6P76EYkKLUItV8
	MidVdhsw=
X-Gm-Gg: AZFdTZezkf9jy0yfbhmW0jevM5NdC7ItzobEf6REngPR5Ae2Gz2A9Tyy+TPI8NG9oLm
	4zyBDJBdNcbzg75YC2wMK61mHOZXCb5LJMoaZjbhk1fAp6ZFO2OjwZkw3eDLCKFe79Jjd5S6koZ
	ieWu2huEjSs8puHogBtcrfv2PcrVANzVZbSZZIx03H/qoqxfA+wkhnuOBJvvFgIQRwmGE6vT0eP
	YU4C6klstbQiWusgusJjrl5xXGjWORjhhcway7/hOcQC+ASvsrC/7ztFOvk7+oQ4BbwqfilJVnr
	xJaomoaL/czqiRCOFKq0AZrUelVs99fHfHN4HPCitw/Tt3vAFORK6Q99WRnDuaFIdx1bcNIwyX2
	W0iwtSN16EmdW6y2SQAVas4cZnP7E3DPqDrHokt6qMZ/s6lIc8L9RLHj94FxkVlcpxGX1B5MWkN
	W/0ENgDqXV9oOhO26H5Nx2quEmMDWM25g82tRQw73J060yCiuGgiHMsM3MazqEh5P0xB9GWLkuU
	5Oaz3JCQhd9c1vn5KiS82zMJPvW0KkOTKvsYinPa0ua+I/cYt+M8UKfPG+O6nUgHhzXguoyZjUj
	SnIzvb6JLX4pD86s/wD1OlCaA8rMY6LyYwyM5kOWOxk45ks6EvMb/aZwrOyZ2TafQaqzdlP3F6f
	YcAiTt62sz/eSz4z6wzboA1gVt9KzjYer+qQd+kNCBPQdeVxaJIXSx4ktRlnijGZitTkOLg==
X-Received: by 2002:a05:7300:691e:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38a725f02ccmr4233780eec.20.1797542377686;
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm20701871eec.15.2026.12.17.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Lucas Jacques <contact@lucasjacques.com>
Cc: tj@kernel.org, josef@bacik.io, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261217121929.33229-1-contact@lucasjacques.com>
References: <20261217121929.33229-1-contact@lucasjacques.com>
Subject: Re: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Message-Id: <179754237685.554856.5103037915867137627.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:36 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 13:19:29 +0100, Lucas Jacques wrote:
> throtl_trim_slice() reads jiffies twice: once to set slice_end and once
> to compute how far slice_start advances. If the CPU stalls between the
> two reads, slice_start can pass slice_end, and the next trim of that
> group hits:
> 
>   BUG_ON(time_before(tg->slice_end[rw], tg->slice_start[rw]));
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] blk-throttle: read jiffies once in throtl_trim_slice()
      commit: ef4a3c414cce816f38bc35d047ac435772217198

Best regards,
-- 
Jens Axboe



