Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795933640;
	b=ccC+g6hrWwJv6Ysh/HQ7TQ0law4P9qd6s4etWsYUY/4SABqMH6N0kSsf+x6iXL+oe8L1
	 BVItZTtCLjROVV6gwPeihWwH5PCCVXy29+5c/YtH/DS4PAonoSF4zhiVOyH6iwLZm1i06
	 fZK2ujfNz3K1ssF62AvJWbkAjdVwToalkzgegZbcpsslWM9DYRpm8+8UVQnSP9E1nX211
	 NgEy6z5eTfgOK40VPPrrZ/5Aaz77rzA8MeDhM59YUkUQ9g54WqWqZn14TCRtKm+XtTWBe
	 SwMO7xmqV8xy7trjcXULZPC/PICJ/uZmcn8ysrQAqPvU7cOgmmV6ZvxXbHYzyOzG28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
	b=gFHYViF2b9JnPIlCDd2hMTXbHMDsERJZ/eF597VhWJ648U92uuB9xSXShzbVOOWecMO5
	 K3PEhcMp+Wrf/y2QVZXg54u/4Zlb/5TNctW/bdnu23+TfXAkxqxGNL7Ahi2OD8zKqQbSN
	 I3XZeCQD7o+tIXfkseFnM1DS48mDToHId0wMOO2KeJ3wGI9ddQ8I5equY6EfwJt9Ld1Pu
	 og7dGaSuyYJksvyelOp6qKUqLsbMxJk8w68buTrDG6m4dNw1mPb5BpD+mO8Lafqqe78r1
	 lXV6LCixKC9bs0lJkGHrm3umB+N5a6RND/dgusjfG687gRlE0mSxDcvlGIbkuF2UHSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cm/+1UWk";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA91606A324
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 06:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA91606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm/+1UWk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so11695896c88.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 22:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795933639; x=1796538439; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=Cm/+1UWkcwLgNXQUhwhTK9HXu9JH+Cc8TI6n/B/NDcoEiHHlieeT8qB+rr71H43UjY
         0stQzBBLpL9eWACg0AE45J4MJkicWoP/tGcYALWOR5WAd+tn4eYdXp4NzycKe/3qya3I
         1tnlC1suYdXORWb4K8ejnuRSx6JpScEzXFrfOriih8/c6yrYeIkx6qO/zcLS+Ra1yfZ9
         G8zuJLL7IY73c2VFWiW+/9K5EHiVAgXgK4hp6EhAxuVFfEI/Jrejn8Q3s9PdA5fVdzxi
         oiwRDbXEoqLKOpGzs8RbaGQG/hj9/5U17ewwgiF22PFSfBvqSsy1oFl8Ddl4Cv8rX1dn
         auew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795933639; x=1796538439;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5VboW3BBuR2IJRBGJ/opHVgtNfNVG+05OQWXskwBM0=;
        b=VElgB5xO5Ncqxv5l1OSzTdDIwEPFs/bvrlI5OOOHFvxW0xY0uCGNjRtYhsciEN66FI
         ZsbTG8ZeAEwcdH3mBhGnb5JYNRB3a8TMB3DCRJ4oEV/kaXQB/l5XGyUgYbWnTRfV1F3i
         6yZtQBRFhL6EPmFbi4vddM6jxhkgehI5x/b/MSXTz6Zm+J5M3zpaOzUCpFTXBRClt76N
         uVseeRRGlc55JyIqW8mOFp7wueZHgUCkOZibYZUzFu+JRr2OZxOHz2HOUqJ4yd4Y24aQ
         fewaBYqyf+5639Go8r7xepTgpzCRpS3wSqZA0TVJjFPh9Dh2KXe4QX+q7a1RdjiQKaoq
         0+KQ==
X-Forwarded-Encrypted: i=1; AL+hErEwfsmOlPLfhiO+v6diqJ6Plc01V+2MGxPU9ksj1h36UrFP1KgwXkiWpc+NQQliYyvHpTheTUg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R0Pw4+2oPRM9b2bn4ru5I1e5i/x9gtNLMWc9sBXYyUJMzFsAv
	XpA1BGTMZFV6H/EWjSYVx5iifAbnOyuYx7NWR9+aPoiEd7romAuq0Y5P
X-Gm-Gg: AZFdTZdyl9s5/5ZPjnN3F4Ge1w/q2BqmjkQwafHF5VK3l5jHCF7kz477mpxDA40Gspm
	TpNnc+B0ewZKQb6MNSimj5px+zItk5WVe+HnF2lqtgWNw5ZuqZKChQNFMLHLURwTvV1K8xo6Fpi
	acoE9vfpQ3tykUntMPhtfBYQYlmfiix33884EZkeA7CpfGWwCEe8Poi6mBsbTURb82g87lmu70S
	N9bnVS39t1gGg5mrwirw6KVvIVK3B31FCs5pa4UTI44VZspoIlozcoC47ijHgiLrJ7N0Va/CrX+
	LMJF2mgjacmHJVAZf5ofR4O4HakNBfSlXrqXAywJEq0M4/BgVZN4gRTcw4I9OC9xWtOJT4Hm0bV
	m/wJ3M7fH0jhcTg16DnuDQSiV3i+PDxkLpasMe8wgqX7OorDD93OnufzlH7f50r+CqaNCOHnW5M
	r/AWzoQs6hWdyfso2WIE78d6iB0NkU4PZsepG7pSeE+ILLTZZul7IBauqHdPeYBcsmnWYvjo/ZQ
	wGnUfsNFN8h2oIEaZ/lhpXIzahTXyM8sU/8lDpLyS14ajJ3v1gxsUJsagBgFaaqn44fGLdK0rMK
	7ef1eeHfJ98vde7g9HEhCIT2l5P/sxrwSrKq9NEuz/jPhtkTuOAeLa24i0PBlkLdrBZLjMw=
X-Received: by 2002:a05:7022:1711:b0:1b3:aee5:20c5 with SMTP id a92af1059eb24-1b5568ac791mr25545806c88.22.1795933638933;
        Sat, 28 Nov 2026 22:27:18 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:bb1c:13e6:7cc0:289a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm66948281c88.2.2026.11.28.22.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:27:17 -0800 (PST)
Date: Sat, 28 Nov 2026 22:27:14 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jeff LaBundy <jeff@labundy.com>, 
	Jens Reidel <adrian@mainlining.org>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 10/10] Input: goodix_berlin_spi - validate ic_data and
 SPI max transfer size
Message-ID: <awvFK8MEL5shuSjR@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-11-lee@kernel.org>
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
In-Reply-To: <20261127201050.3532488-11-lee@kernel.org>

Hi Lee,

On Fri, Nov 27, 2026 at 08:10:04PM +0000, Lee Jones wrote:
> goodix_berlin_spi_probe() dereferences ic_data without checking
> spi_get_device_match_data() for NULL, and subtracts the SPI read and
> write prefix lengths from spi_max_transfer_size() without checking that
> max_size exceeds both prefix lengths.  A controller reporting a small
> maximum transfer size causes an unsigned size_t underflow (or zero
> max_raw_read/write), bypassing regmap transfer chunking.
> 
> Return -EINVAL if ic_data is NULL or if max_size is not strictly greater
> than both the read and write prefix lengths.
> 
> Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
> Fixes: 4d395cb071a3 ("Input: goodix_berlin - add support for Berlin-A series")
> Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/input/touchscreen/goodix_berlin_spi.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/input/touchscreen/goodix_berlin_spi.c b/drivers/input/touchscreen/goodix_berlin_spi.c
> index 01f850f484c2..377c81a3e3c5 100644
> --- a/drivers/input/touchscreen/goodix_berlin_spi.c
> +++ b/drivers/input/touchscreen/goodix_berlin_spi.c
> @@ -133,6 +133,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  	size_t max_size;
>  	int error = 0;
>  
> +	if (!ic_data)
> +		return -EINVAL;
> +

I think it is still open question if we want to stop this at driver core
or bus levels or litter each and every driver. I'll sit on this for now:
the operation is privileged so it is just users shooting themselves in
their foot.

>  	spi->mode = SPI_MODE_0;
>  	spi->bits_per_word = 8;
>  	error = spi_setup(spi);
> @@ -140,6 +143,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
>  		return error;
>  
>  	max_size = spi_max_transfer_size(spi);
> +	if (max_size <= max_t(size_t, ic_data->read_prefix_len,
> +			      GOODIX_BERLIN_SPI_WRITE_PREFIX_LEN))
> +		return -EINVAL;

Could you please split this out so I can commit this separately.

>  
>  	regmap_config = goodix_berlin_spi_regmap_conf;
>  	regmap_config.max_raw_read = max_size - ic_data->read_prefix_len;

Thanks.

-- 
Dmitry
