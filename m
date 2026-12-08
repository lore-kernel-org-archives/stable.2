Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746129;
	b=Jrg5AnR46rUD3sqKVF04R0F5Rsz7pJa+hnlo4Xxikoi2EpQu36iarKDnF81dyOFpXWI7
	 1ZDkdZgM78AYLWgLhl45StuL77bcLGuCIKkk8bj8x00hrsDno+ui16/jkdWYRugyGsP5J
	 SMgQOxeMbsGVfztzI/ZZh2K/IzMWhnCXS66yKZJLUgv2tqa2sVkJRldZgMEDCtPSsHOwk
	 dH4C/R+GZKPLMfw4FuxdkD+HpKroBXzcoAm9tuq59yZrmnK66bXN40/wLvZ++JaQczuyZ
	 DNjI2YAKGKZGuUMVxpJXIIFzZk/CbvY/pBQ5dL79AfHaE7TCjTfqU+whfkFLFQW9p7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2cVTCiylozoae90p4oUHjPQC2XTSdqjQ1veS9vqVBxk=;
	b=Kjv92FeiovuEpMQQFBxrRqd4mLGVmGYJUihTLxaP0WkCuPdQdPA0TuvZU87a78gvaHhA
	 fLdOfIIjk9IWCjMYzppe3MCrO3iW13bgyN1zxEESTzf60YwfDAECWdwQtEPzxllS2NZyJ
	 m09AqyltMrgX/ZdqCOddWytB3dQ8De5dxPk7WLzvFZK4vlRjQfQmytpeJc9HfPsR6wyc6
	 ANW0q1QqAsjCXJx++y+SU6gB57J5L5niBvu2XjZPprEzrPON+bWGMmZ8HNcBwJjwzMP4M
	 y9wjKPBflPhYQrgj6uoRDs9a5h2BslTBXSokeQ38Kq7xoX0p847GzCGOrDFJNUOwuIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRTfnSeu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1901606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1901606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRTfnSeu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so7272655e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746127; x=1797350927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2cVTCiylozoae90p4oUHjPQC2XTSdqjQ1veS9vqVBxk=;
        b=kRTfnSeuaEHqBIT61xebZGcMuNyK+fJPrWWnZWjLfNQLXLcws1lc5XRPtB1Yd86bdw
         o6oULay2fSNkf4d/gXbNtKp96jnIpqomF0KVWXIpmoKfyMp3r8lRJBF+1RlroHsFsMpe
         wnNNt7qQB6eZr2cD9/JbmFl97skAFvY4r+64AIGqPq/Dae5wvzW6gtO3R4JYufOPnrY1
         n2pRGUiI0aWC6ePbvWrIbwfonqPZqkAGO8ebPlBPje6skqZVSJjuxT2gzD/go5/NnAz3
         AJ4yVkvyumBdh8qXzf/IF/VeHHnkwiWmQuuaaDmz5Eev9Pcm0sSlgu3VREhaoBEJLeGb
         vSTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746127; x=1797350927;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2cVTCiylozoae90p4oUHjPQC2XTSdqjQ1veS9vqVBxk=;
        b=GYcjKqJal/Tbzg+z2rXBhBony34Kk7pUmj12iDj+PICI+u/60Vf2cM2dVrXxsHNuGM
         rvaMAAOY8lDuanCP5c0xYXaOdNaaHXs2ph9JRgSwveJaPqscMKN5K0lcyIS15CeGwkg1
         Rph72ZRL9CUcE2jldNoML3NumRSBBAABVi1CNSY9eETijZzI4GGlU9PAoepeV4iIwaL9
         z5rv8kjklW1umOi+YX5rQcNY9C4EWpcCQNP5uUDRNyuCQEIXou3TjTJhvHEbyq6r+2hF
         NGED2FQIWMOcYnlaigAyMA3CwqH7Oz8E/3uN7oFWf3UTlBJrDNm/YY8ChAJ5jqyFXfQP
         gpoA==
X-Forwarded-Encrypted: i=1; AL+hErHxkqq5CIuFmMX9BkKOjUi36H/UcuozzU9G3w5bHw2KrXJNKEyOvWT56SHa4LvoAwA4/TJ8ckM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l5D/IqNzpY+679tf4c665sxFjAX1efbBTAPebKgNHeruF5sR8
	27q4aL0klsTowmvqSd6fHcse4qSTBtkaLZWZxYRC4WAJp08ExlSOEbzn
X-Gm-Gg: AZFdTZdsPI+Z8CxM3D0H6QKHUjAvlV5l9f7EylnVDrAiq0SVMB87MCgY4WDaij39BMJ
	U/P9dxLPu/HsODGPMVH4iAWaP4RR+/kCNrNZAP+a8SCfyxRdcXWfEpE7Gv/NJXuJELr1/PRmWBu
	uLsnhgOriyJyeiX4nFo5uDWdr8YWMCPgM01nzMIdZ1X4r5qVOz8RWKA1cYb/W0HQYguEVHyHIBX
	P40r0wx5ijrwHk9xBQq5JenEKYZZ93oVRY3DKLk0qjrh5uU6xsl9/id8OLwnheteEI7L0Nz9Aq3
	0uD7o69A6XFgy9ATYWvu07jHdjrx7CuRQatAMyyMqSbdTeOBduTMcp4tsJaLw5zTjhsZYhwejdR
	8ncjjnzjo58TwBqxtIwzIuA/BqK+XtpucVmZphA8OBLQY9JTRGnAA2OIv3rRh52ykXLpon+P5lq
	03bnWz4mZkHwKID2j5Ihz+Yca3IgecxyVPXTiM1JHrwcrlbSD4e9UC+LcLMPNEzjf8vSy8z4n9N
	98CA0T6K99H27/py2mCXUOOm1oKzqX/kA9jRt904LdfraXhyf0VvwI2gK4PQ6jmoI+4qBIVjwy8
	Pdz3VX+SENQywtar1jKvj06GwEzzdI7O5JKKCLz2qiXx98ga1XYpojNSjJCxTZjG
X-Received: by 2002:a05:600c:a010:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc06ba0fbcmr67067705e9.4.1796746127159;
        Tue, 08 Dec 2026 08:08:47 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c58b9csm34046245e9.2.2026.12.08.08.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:08:46 -0800 (PST)
Date: Tue, 8 Dec 2026 16:08:45 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Horatiu Vultur
 <horatiu.vultur@microchip.com>, Richard Cochran <richardcochran@gmail.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: phy: micrel: avoid 32-bit truncation in
 lan8841_rxtstamp()
Message-ID: <20261208160845.4ecfb8d9@pumpkin>
In-Reply-To: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
References: <tencent_17089CC2B99FE8CE57580A21C0C7A2B1B60A@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 20:24:43 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> In lan8841_rxtstamp(), ts.tv_sec is a 64-bit time64_t loaded from
> ptp_priv->seconds (s64), which tracks the LAN8841's 48-bit hardware LTC
> seconds counter. When combining the upper seconds with the 2-bit seconds
> field from ts_header, ktime_set() masks ts.tv_sec with ~(GENMASK(1, 0)).
> 
> Because GENMASK() produces an unsigned long, on 32-bit kernels
> ~(GENMASK(1, 0)) evaluates to 0xfffffffcUL and zero-extends to
> 0x00000000fffffffcULL when promoted to 64-bit, silently clearing bits
> 32..63 of ts.tv_sec. This corrupts RX hardware timestamps on 32-bit
> kernels whenever the 48-bit LTC seconds exceed U32_MAX, or when the
> wrap-around adjustment at ts.tv_sec == 0 subtracts 4 to -4 (yielding
> 0xffffffff instead of -1).
> 
> Observed on QEMU ARM32 by invoking lan8841_rxtstamp() on a PTPv2 L2
> frame: ptp_priv->seconds = 0x100000004 with ts_header >> 30 == 1
> produced tv_sec = 5 instead of 4294967301, and ptp_priv->seconds = 0
> with ts_header >> 30 == 3 produced tv_sec = 4294967295 instead of -1.

What date had you got the system time set to?
I think it has to be some time after 2100 :-)

Hopefully no one will be running that code at all well before then.

David

> 
> Use GENMASK_ULL(1, 0) so the negated mask preserves the upper 32 bits of
> ts.tv_sec on 32-bit kernels.
> 
> Fixes: cc7554954848 ("net: micrel: Change to receive timestamp in the frame for lan8841")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/net/phy/micrel.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
> index ac3a12d0e088..b35bdaa2f0cd 100644
> --- a/drivers/net/phy/micrel.c
> +++ b/drivers/net/phy/micrel.c
> @@ -5322,7 +5322,7 @@ static bool lan8841_rxtstamp(struct mii_timestamper *mii_ts,
>  		ts.tv_sec += 1;
>  
>  	shhwtstamps->hwtstamp =
> -		ktime_set((ts.tv_sec & ~(GENMASK(1, 0))) | ts_header >> 30,
> +		ktime_set((ts.tv_sec & ~(GENMASK_ULL(1, 0))) | ts_header >> 30,
>  			  ts_header & GENMASK(29, 0));
>  	header->reserved2 = 0;
>  

