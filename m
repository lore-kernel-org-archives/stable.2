Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284537;
	b=etdyPRfW2/AxYPwKiZ8a0VA8cSVJXzTMWKNQkCm2iom34jITJ69TAz7nGL7IztRQlL/s
	 czb7loi2aAFF6BTNt06+FUf1461GIzwF0b55/uKsi0ANfQs+WyRDpnhhmUySj4MA6YmaC
	 yBfEHYiDQTnxNS434PHDnh/5NTZiBoi/QCt0sXz49I9TzdFvywpO5pFhFHaahJE8jnD6Z
	 8EduIEWSR6q1uy/1mFRLFyKS7m/b55dKK2ov6F3FX6pr7sdJCoJnsWluNeKmQQGCS/TOj
	 icuDoaTX0mkYDr0LSHtzZblOz1BOEmViLi+Gg25EZ5GMwsDSZedutQgUYTHECUvXLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
	b=XZLauvVZBDgl2oJ7dUqJxzpFVq2vpiUDJ8uxJ/XOszOlW1+VuBbhr5lqM3c5Jw8GNmUC
	 7pwDJbhhvydRAOUdO+Xn4kVhzCzODJjrYZbd1R4yve1PW0cdx/i9T2Q519JvYFDIOmV7c
	 37lWJUA4g0JACA/TCtJ10CLqFzsDbqkKr4FO30UjeTcwEbz87DudEjcHn9E2/ZKXd/9SW
	 GXpH5fkm42DlRKhKV4Nl+4UgBL/4l+2RlOPiJvQe26QumQCZ9NjU467CyfX1wgEOcjeRZ
	 FI0H7dLhVzdsqSvdNUgekfbmyeuWCFWH1aGTFkRFxf6Ihc6vevd+lbF/oJRIkZOeOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A57D606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A57D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh968rDS
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so4528943a12.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284536; x=1798889336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=Eh968rDSpBK2gJMb2KxvRtLdL+x1yj28XsnWc/rgGvy0VJIESoBZHyu2OXEXbWXHOL
         ben2kE0PKbuAdvrG9rfg2gUOZPDbeDT7EG68tSDx3JxSyizXKC6IWHlcvb0oA77/LPVp
         LtQNOZiS4WlVawpgcNbAvWzQEGO2Bg2XnvD6Bm5A7YNb2VVboEtL2hPB17udnX9oQQFO
         x8G3TJQqQduIjpda3GBtUAK7v+UbTG1pwd3hY4fnXuKyHgkfujA3YcAMFlRBwhK62EYD
         PU5iIaQRpXWNWPWchvdpOyW152YZIgVxZGRqIsNHfZbE07XnnKIB/+UPlrJEEzCAMLHY
         HVAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284536; x=1798889336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n6fXvfAPoq/vloiSCMhqvpCPOKMFO/J58sg8o9bNCg=;
        b=AkC70H95jtV3GXVXXRtx29wiXrnv0TSSQWWNaEl6xmsw4JDgZpxHRjEhkwigc4RF0w
         76ZR4M76BQUtjZJ9fz1Y4bT6mGaXRvWMtN/3hAIjol4a57TTyDNPJJwW54Vk+MREkwCW
         5mBXlLNphhlfxOVZRoWXpTpU3wn4hywg/s/+nai93qQQkGCkLjdDx4I0UyFDGHXrb3pS
         jtVWVjrtrBT8mSlx5mxzUV2GHTu9S0whR+5oqCEiXu9O7xZxr1/j3iA5K4lElif5CFaQ
         8ke0xKHTSklLjD/S1NhkdvPk7sP2HC9AH3T9jlaRNUsU1VDomFa5acT3L8gH59NSMJJ5
         h+bA==
X-Forwarded-Encrypted: i=1; AL+hErFHv9Sgx1b6IZchKsZkhilolu0t5NXUTg18JrntmdNxhaM4oWwcrQu23RHTHbKZBzC0koGwtTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXEOrx7mhyEdkDPXA6ZjUkheO+ZNTbennnXgppz9FJDx9SKJ4M
	WEzT+SV8oWWxwZD1c8slORssUFKipGH3uTpACBib+MWh0Ddi/nB8CdKI
X-Gm-Gg: AZFdTZeFxkev6iaC7P2Xn3CMO6bFkv48VX4+GKvfOR++5lhHgN20L71h0zf6NiCOX7G
	nzuOLejfEyBkAYhlY4t9SXQTUmRzlWdwXp5KXO6HHPvaC8ODFYfF5ezzt8+ZCFI1j3QZmvBVpNB
	B03Zw5yJg3NvNJP3Mt6yHcpqh3p36tAJkiPdQSwgJz3Z1PwB00HVIPJFDUYnlXtNu6XKGVzyiyq
	7k47dpZMTQ+LJtRgWL2hEFDiKYCqmQr8JztounTpbuJLE9ugesRS8+DwconjATn96QLGZg7SoTH
	s127E/rwg1OyU7to7uQ4arz9ud62neJbleQzvnsChNEgXrJbj0SU/AjJiA+IeZUXN4pg328rm0B
	mwO7yJnWy7js0l4OfT/GIP4AwP4XeyBeBruUF/LalKwaj4BC4FB/mT3AbAstyedilAj+mFyFA3T
	MjNx+gMeVI39UuZkO8H/3TUt6VoHUxWhWSg8dKktkrUMVnWJG7ryYL/kmYIL8Gu1ek6lYaajXmd
	moBp1hetxMxgBUmKWzmV9ojxRN1UfQvy+oocSDf+rKo1SiPZ7Il+uULgchSaoezpnvOIAyb1Bi1
	mmmS1xl9j+br1smWod6N1Z29PCXyHjYTLiIN5w433HWGulb/B57Fe7A=
X-Received: by 2002:a05:6402:2809:b0:6b4:329:109c with SMTP id 4fb4d7f45d1cf-6d2fcc61715mr7549540a12.4.1798284535482;
        Sat, 26 Dec 2026 03:28:55 -0800 (PST)
Received: from [10.165.118.96] ([152.233.51.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm5055361a12.32.2026.12.26.03.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:28:53 -0800 (PST)
Message-ID: <ac0bec20-42e1-4625-b990-9084dd85905b@gmail.com>
Date: Sat, 26 Dec 2026 14:28:46 +0300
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
Subject: Re: [PATCH v4 09/10] can: ems_usb: Prevent double-free of RX DMA
 buffers in unlink_all_urbs()
To: Lee Jones <lee@kernel.org>, Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>, Pengpeng Hou <pengpeng@iscas.ac.cn>,
 Sebastian Haas <haas@ems-wuensche.com>, linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223143500.2034586-1-lee@kernel.org>
 <20261223143500.2034586-10-lee@kernel.org>
Content-Language: en-US
From: Pavel Skripkin <paskripkin@gmail.com>
In-Reply-To: <20261223143500.2034586-10-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lee,

Lee Jones <lee@kernel.org> says:
[snip]
> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index 2d31f0b86859..cd68d7e8e785 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
>   
>   	usb_kill_anchored_urbs(&dev->rx_submitted);
>   
> -	for (i = 0; i < MAX_RX_URBS; ++i)
> -		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> -				  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +	for (i = 0; i < MAX_RX_URBS; ++i) {
> +		if (dev->rxbuf[i]) {
> +			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> +					  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +			dev->rxbuf[i] = NULL;
> +		}
> +	}
>   

There was a similar patch [1] and as I said earlier that just papers out 
problem. Seems like calling unlink_all_urbs() on close() is just wrong, 
since urbs are not reallocated on open().

I don't have that device nor I have understanding of why unlinking is 
there, so I am not sure.

Yep, that patch is not making things worse, but in general open->close 
sequence in ems is just broken

>   	usb_kill_anchored_urbs(&dev->tx_submitted);
>   	atomic_set(&dev->active_tx_urbs, 0);

[1] https://lore.kernel.org/all/20261119085329.539894-1-alex@becholey.ch/


With regards,
Pavel Skripkin
