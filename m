Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356914;
	b=4sTCcwbw0TP2FO62Me8GtSjjwuMhSoOYjW17b/Nwo0DakNBICPI8KJDrdFxBY8FE0/Y/
	 XtZ9pnjOEEnJ3eFXlz12VrZg9szVPCW9xYFTGZfP2UXCebVhWYbNL6K54LXtAfMsOyqiv
	 lR6p2MUN7m3zocmqrV5DUG3V/TDacUUoxWZ7Xeo4JquqqZyzus/5IpOUylw9kCKfJvloI
	 rdwZt1DX4MI1euP9JH46X5Pd3VLgU2qFX7eH5i9XESbJZsM28LYk5L3LWACJ+3UjLbqBH
	 kR0CH7LamLJeVL5wJHmH9eXeiIjg7tAyZlEvAMdm5D/E8W3cHGHPhJxwZYzZscs34Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356914;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ck1223tSU5nnQS7PVP69H3Ah9dI2WXdM1SguZ78XgIw=;
	b=XpDkKNM27GtA/XP9y2KfHa6RFXy7QTJIcH3xbpiHJmrZCyUWHMeDyBVL12Szm4VgPF+Q
	 7JIOaBmv3YUX0a92bm9pXWQdy4HpB58qhbEhhEwOhF2HJIp1b0nTbB2PQsBlhY4aERqA9
	 N4OeKXCOi5kzsLVwX9wWkBz8QXAvLU060e1yvKNyyswdI0R7/UNOKz9c0FoP0vqYL9QUz
	 I6wnAoKU0hK5Lxbm8SWRLGRWbVD5mCEQ/b1vebEJCImwYsuWSuUHsT0FYkkcpcjpFpQs6
	 fS2FqzAQKHBY1+JgKhHEg2rNAmGURIj9kQBCrC2hw15FviizMEicdT8N/Jzaci3BHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpJaG0Vg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB2D606A321;
	Tue, 15 Dec 2026 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpJaG0Vg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F8C1F00936;
	Tue, 15 Dec 2026 17:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356914;
	bh=ck1223tSU5nnQS7PVP69H3Ah9dI2WXdM1SguZ78XgIw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mpJaG0VgomafJh8n4C/4whKzs/2Wld2lxXYmVDxWucRVj7fWj7Ys/C5nuX4qMBVf4
	 7EGs6v2xNtcR2rgUmvnAP8NvPiQvtSspRcpESwe/TIQHs20wIxCwB4mRj1/0cEwBmg
	 ID9tGQGhhF6toOuUnD2NBjHwp7Px98wMT9iSCkoNYc/E0eJ449XchRopUekVirx+R1
	 nFVFPGdL2soYl5KNHmj3R1sK+WCOxxmQIqi2PEz3JmIOYt4i3of6LF30LMWloFdOYf
	 ZqMGBpLIhs5QfXCwKM90rN9sVA3ELkAYai+So8WR7MMFdz4WT1FLokw1t2Ao5RRBUk
	 Vl+3f3p6N3YBg==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 linux-leds@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <166FC529-0056-4D52-9A1E-F3ABA9E70561@stu.pku.edu.cn>
References: <166FC529-0056-4D52-9A1E-F3ABA9E70561@stu.pku.edu.cn>
Subject: Re: (subset) [PATCH] leds: lp55xx: set each->chip before
 registering the LED
Message-Id: <179735691113.10014.13146946751980261776.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:48:31 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 08 Dec 2026 20:21:38 +0800, Yuanfu Xie wrote:
> lp55xx_register_leds() registers each LED before it stores the chip
> pointer in it: the loop calls lp55xx_init_led(each, chip, i) at
> drivers/leds/leds-lp55xx-common.c:1070, and lp55xx_init_led() registers
> the LED class device (devm_led_classdev_multicolor_register() at :521 or
> devm_led_classdev_register() at :523), which publishes
> /sys/class/leds/<name>/ with the led_current attribute before it returns
> (drivers/leds/led-class.c:537).  The assignment each->chip = chip only
> runs at drivers/leds/leds-lp55xx-common.c:1075 (master 292ac9b693fa).
> 
> [...]

Applied, thanks!

[1/1] leds: lp55xx: set each->chip before registering the LED
      https://git.kernel.org/lee/leds/c/cdcb15625853

--
Lee Jones [李琼斯]

