Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291502;
	b=3QeQKkvMx36VF/J20UaFRYVPvO4jm+SVeTqU3vajJWgMTgixBpRABIdF5iifrbCgz2Zz
	 GLu75dsh4HaZXtDBHk621clFenDFrlKtQdk0SYTp3qmkQsnR962/yrYUwS950n+lyCTSU
	 /jyPMqq8SsKWjDxcaTLs4ZprDy2uv+6msGfT91WxQZtH1LU0HG1JCE5YZEEKQN6rvLl2s
	 SXIflpTXKXl4xzwlxA0K+8/l58rRpkJlEEsNw/AozwRMFSTHuM6aOoC8gCCctz4B69aP9
	 1y4m1LNEZgH9rhnXp+M+RRuRMbgCH7jCBt1DnlUGtHdrnuSieWoVP/HRhZBsfeyoG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291502;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
	b=mVQgEhhfLpyRD0xGWiuzWzx/hN49zD+w7EY1vCo9yfVNgDQd8T7HGCyF00DgpdwjTGVv
	 AFKH4xSQjkPyvU1YLTSFSZ1bZLjHUjtb+qAzPJWC+C4NS5WZ1kcyfRn87QcMwqGBcZmWt
	 wHpLBHISiBmuN7DoJjNcCDs26SBmi8i1doZ5/IpgHgJuZsRAvROpik90fOQZqjNFbpZZD
	 71w2YrMUtke1mQvLLc/zIKY57NJBJTJXgL9WB8s4iT7xMr/dy1+ix0URh6HtfcAjLf1aQ
	 +Ef8MPf1Gx3yzFV1m1yOtEM+DoaX3kvcDSPzXYZIDlpozGmJYU7tG80YN4y6JHD3WhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="KZTkO/ie";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FgIwAgpQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1366C606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1366C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KZTkO/ie;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FgIwAgpQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797291501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
	b=KZTkO/ieKDHPsU+zUmEcoSiiPPM3nKcg/YgFy9bsR2uXZpOcrjOe8IfHGr7BG3zV97dk2D
	MEXUlRr2Ac8pZcNdYp+aqHJ69a0lPqu8bCpivzQGvChSKuQfFEHFVeMBlCyTl0J2uuseAp
	h8ovvY/5AdSmld0MD7H5ADDT82jgD2U=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-613-hhjnbTrhNme4tR2wtAhKWw-1; Mon, 14 Dec 2026 23:38:19 +0000
X-MC-Unique: hhjnbTrhNme4tR2wtAhKWw-1
X-Mimecast-MFC-AGG-ID: hhjnbTrhNme4tR2wtAhKWw_1797291498
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so126042eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797291498; x=1797896298; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
        b=FgIwAgpQx6g370azzm6PerlS1mtVH386Oj1M6Ye7Vp1CUI6llTlt/2Xr5gpOLAUVYN
         /zU71SKjp7YFwyvpxHQatOGVSJ/HclYYmH1Ir7ArdonpXElE6pVBzCw7A1S5Wm0AFPQa
         /uesDLmauWwDYWWSF9aq1qEsjJfdpNLfGeuj435/QtknlprrI/CFQGb1TsPqZ0bjCzl/
         /uSDcsq53sx9rgbNxDaNK6jfdD5CNz3wNfBywMvyunQUporu0a5Not+6rL2WHwXgwpMS
         14hMIV91iZUfHSAIvEby5fkFATXpDwTTbI/zvY4ajNTPMxa7Hv4RT03p+RJiQEHpqyk4
         DiTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291498; x=1797896298;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Up9FEye0FR+JC5beX3gi7iicPZS/VxiPM3Og9+4ifq4=;
        b=XwpxorAhYkD9tgiSftZbV1eDzEzYhco8gH4WYGCrWv5aw/Rh6S8YG3IueLJM6OAuAj
         wOJacvMPVFkYmQHqvM2hEHtxsge4ZOPWYe+BkaiIH6VlsWiYwQ+vHIOIAYe2naiQ/Phi
         C6WDT3umuKHaf4Z3u8rvgggZwM4/Wd15bJqkSf7HwX3EuQRntzhjbIVkdUeGyNlS4q1r
         fGpXiTQswJOWYv41fSGujkzK2JX8rL8T6YKvO2J/8e3q34luPW7IfEPZBJ40O2TgWB5R
         Yby8Fsm3DZ96QnJmTIzVJ1pVboiAS3/7qHz5y6cuctbXt3fAZD1vwk+xTExqdvax2LI/
         9ZvQ==
X-Forwarded-Encrypted: i=1; AL+hErEgLkSkHa4XF24W6txK7P2Mhn9DMU0zkzb8X+rwQccx7AzkJiV8oRs0VwnLj8ESoCAA8M0ZIKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdJKtrSO3yO3XEQun3gcx/2g80NBW7pGaUoTfNOXgjBHw0m3ip
	qOuBsRgi8EIzl9i8UOeOZrh753G90r3TH+xYyVaQXOEvkI9G57kX7T8VabWWep8Uh5TMMExZrDa
	dgTe9zpt7gusXl1XMgnC9uXY5IE38wB8Z5HCDpPh8GjeWnoYOqzs6jLfBkA==
X-Gm-Gg: AZFdTZe/aqgvZUufDH0XHmKrFfL/AcHGqguZT4OAH53EsqtcHUFGLq1QZjqCQB8a1Oz
	W4PKOoriz6wmwPSofOkxx6GXjXROLqRUhqPD+F/Z5z1n5JYT7WrClwPMaj9ourX4nutnlYtNXZb
	xiIviIH7v4FDmPCCvYHoO+Y6veAMeRvqgeV/AbWQ2HO99Xos3TELvIvDfm6d8HwipBA42XRQ/uh
	X7HTA8ZCdcAsL1RNTkn9wvwQbL/sykEVpY6tr49lcSEt8NsKmo7VeA6IOEkb0yJbN65G0Hd7k37
	Hyjm0Xmr8RAtJeqAwon3ujv28SD0inDxGr/HbzjKtNud21WNxBS5PAjylGk34paC1tbmXPd9bg+
	dL8gJO+hmH2AC/01Jk3WIFCCXGf+yITzDhuRyaYq8onyy1Y6WjCAj
X-Received: by 2002:a05:7301:618f:20b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a3d57141bmr758291eec.0.1797291497573;
        Mon, 14 Dec 2026 15:38:17 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a3d57141bmr758275eec.0.1797291497113;
        Mon, 14 Dec 2026 15:38:17 -0800 (PST)
Received: from rh-jkangas-kernel ([24.20.139.33])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm276972eec.11.2026.12.14.15.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:38:16 -0800 (PST)
Date: Mon, 14 Dec 2026 15:38:14 -0800
From: Jared Kangas <jkangas@redhat.com>
To: Icenowy Zheng <uwu@icenowy.me>
Cc: Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Michael Walle <michael@walle.cc>, etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: Re: [PATCH] drm/etnaviv: set the 32-bit coherent DMA mask later
Message-ID: <ayB95mKVnhX4ZmiV@rh-jkangas-kernel>
References: <20261210-upstream-etnaviv-dma-mask-v1-1-82eb9e1ad8a7@redhat.com>
 <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7f60677a680b6189e2256253feb0db5b6b904b28.camel@icenowy.me>

On Fri, Dec 11, 2026 at 07:21:52PM +0800, Icenowy Zheng wrote:
> [snip]
> 
> In fact I think the problem is that PRIME is naturally against the design
> of SWIOTLB: The former is for zero-copy buffer sharing, but the latter is
> creating a staging buffer and explicitly handle the copy from/to it. Even
> if the SWIOTLB is big enough, the data will just not reach the other device
> because they stay at SWIOTLB bounce buffer.
> 

My understanding of the subsystems at play is a little shallow, but I
think that makes sense. Are you saying that a successful bounce would
still cause issues because the bounce buffer wouldn't be synced with the
original buffer?

> DRM PRIME should have some facility to ban SWIOTLB usage to prevent such
> kind of error.
> 
> BTW my previous case is more weird: I have etnaviv importing imagination's
> GEM buffers for compositing then with the 2D accelerator (because 2D
> performance of PowerVR Rogue is not good even with closed source drivers).
> 
> In your specific case, I think the memory is allocated by imx-lcdif, which
> has a 36-bit DMA mask -- do you have >3GiB DDR memory?
> 

Yeah, the board has 4 GiB memory. Some logs I have on hand from U-Boot:

    => bdinfo
    [...]
    DRAM bank   = 0x0000000000000000
    -> start    = 0x0000000040000000
    -> size     = 0x00000000c0000000
    DRAM bank   = 0x0000000000000001
    -> start    = 0x0000000100000000
    -> size     = 0x0000000040000000

It sounds like you've already guessed that the upper bank is the root of
the problem :)

I had some difficulties tracing the exact sequence, but I believe what
happens in my specific case is that Mesa allocates the buffer through
imx-lcdif's DRM_IOCTL_MODE_CREATE_DUMB ioctl, then later passes the GEM
FD to etnaviv. Because imx-lcdif has 36-bit DMA/coherent masks, etnaviv
works fine when it's configured with a 40-bit DMA mask, but if
of_dma_configure() overwrites the mask to 32 bits, DMA transfers start
to bounce.

Thanks,
Jared
