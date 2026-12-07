Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668624;
	b=MhYLyxdJwv1Kp0GOEHMYPsX+qYLcnbC+JUi40kKIOyi0MxZQ9KlfakpOgE+fb1F5TrsV
	 u4eVBmBO+pYa7LlZfyzYiw0tJ3nxdMavxMnSjYdU5Z52frrhMLsrYGlknOErihwAIS++x
	 aL4EKiG1u+B8rMNzWO4rrKZC/8guX64HOXUa13E0WW2d9LLH2bHvRbGxKxrlsVS479fjE
	 euLDMZSfxh4R4LHnOgJqAJUNFmtptLXZ9iFhPjgUtI9T+57nqbFu3TvgWKKTKMFg1uCst
	 SOCVQktEtvyAkVAmBYB4Rc7nj4x513TdeO3zmi2uxb6psNUtUTMQXuUzYPgOOrk6YyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668624;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IUd52zKvCooSAQMcXajOKymUCKhbxe7tbG3hzFzjdTw=;
	b=C0a8T/byeObBSr5+FL3n3IV9d6NtTJcR4uiPqYjDJEeTryMDMpKguxqlqGl0QefKSekf
	 W8JGo7fdNh8wWXCOWX+D/truvoMFsPRx1L/keozh4FQwZYAt67QExGlZ1XTjUMYZu9HjG
	 UWm1xiWjnomeAlE7AvfgpEKgLdUQRrPxRu86ZAzy3VOfcMAzjRyP4tsThFo0SYj2U+H7Y
	 9ZZjrZprKv/OnwNHE0VVjjO77FnpLDrxuOgcZpFohx4d7ppAJm3GOx1bIPLML1Wy4Yo13
	 Vl3t0U3FhsXq3zfScWCw5dnJj6/0pE31JytHmBq2VrHdCXrW5QTbKT+5Ovsxeagcbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBE59SB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC29606A31D;
	Mon,  7 Dec 2026 18:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBE59SB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96561F00936;
	Mon,  7 Dec 2026 18:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668624;
	bh=IUd52zKvCooSAQMcXajOKymUCKhbxe7tbG3hzFzjdTw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FBE59SB5H2jWu8HXqgtE4vMKbP3FqvpO2WAUTFNMvJDRsUQs5n/0Cp3liu5r5CZmc
	 drx7Btu5J7vF01yua/iGgJplxgz6+90KhW/mIX8y/eyjfZjZRH/OboLDukbXCsBTFv
	 +/BEk7podjuINgvY29GLMyZrIXen1j5+3mFoMpef6Rp6meg9Wq08HkbURWI1ZAWrcI
	 5mXRU+jsTRkO42kBKn6pX0EBH+iyQmXQutYcDmxc+TZUDMqCdbIC0E+niadS9LZ5Cu
	 CbdEiXnGQjZPxHcS7svw6D24utXzTrO53gPcyusRRaoMAv0M07oQ8cLGqIZ3YnGDTP
	 PfPgSNxho2skQ==
Message-ID: <a0478df9-88fb-4b20-8796-64a06b6fa952@kernel.org>
Date: Mon, 7 Dec 2026 19:37:00 +0100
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
Subject: Re: [PATCH 08/10] platform/x86: lenovo-yogabook: Request IRQ after
 yogabook_probe()
To: Lee Jones <lee@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207175250.1097664-9-lee@kernel.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207175250.1097664-9-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 18:42, Lee Jones wrote:
> yogabook_pdev_probe() requests data->pen_touch_irq before calling
> yogabook_probe(), which initialises data->work.  If the interrupt fires
> before yogabook_probe() runs INIT_WORK(&data->work, ...),
> yogabook_pen_touch_irq() calls schedule_work() on an uninitialised
> work_struct.
> 
> Call yogabook_probe() before requesting the IRQ and unwind with
> yogabook_remove() if request_irq() fails.
> 
> Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
> Closes: https://sashiko.dev/#/bug/linux-6e425505-27f9-4ff2-a77c-95aac646b6f5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  drivers/platform/x86/lenovo/yogabook.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
> index 102f078f168d..877cf9c07fce 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -496,24 +496,22 @@ static int yogabook_pdev_probe(struct platform_device *pdev)
>  	}
>  	data->pen_touch_irq = r;
>  
> +	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> +
> +	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> +	if (r)
> +		goto error_put_devs;
> +
>  	r = request_irq(data->pen_touch_irq, yogabook_pen_touch_irq, IRQF_TRIGGER_FALLING,
>  			"pen_touch_event", data);
>  	if (r) {
>  		dev_err_probe(dev, r, "Requesting pen_touch_event IRQ\n");
> +		yogabook_remove(data);
>  		goto error_put_devs;
>  	}
>  
> -	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> -
> -	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> -	if (r)
> -		goto error_free_irq;
> -
>  	return 0;
>  
> -error_free_irq:
> -	free_irq(data->pen_touch_irq, data);
> -	cancel_work_sync(&data->work);
>  error_put_devs:
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);

