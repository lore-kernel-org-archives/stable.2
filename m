Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176045;
	b=NcuyL1MtHCeIL0iepWva6tdKZqrn2eUh+T72Lc4lAq4gOXoG7oFwquZq5QbOP3AmgiLf
	 460bN/uCb22MFEablFK1M5ambWu1ocXTCdB0O9HGOdXArWoizBB0ksg1n4gzmUZqbxDZP
	 NShufS705GFz4gaUboYyXsjFAnP57GBzxUjgRcwEmR8q78/LoAdzET0IL9m2CnnfLcq3o
	 TQ6jimJkmRhaai2BSRlqeNwC7pz8pTwnx5NzlaOJfYsP48pc0SbxtoMxaY9sPhJ3Jmu65
	 m3IJT7PqRgBbTr0SC0om/PadDirq4qH4TaJlhAVEi2DDxmh56TsXwQn06du/7oKfxkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
	b=WbirzkuwqreJF++C2pj37h+U4+SLVaBFbm+QOWSceSD19bWkyV1yM11IZr3RVyLdwrnj
	 3p7vkwqxEq0fREyYoMk/i64VF1U/lQdORCsg8Vb0UFX1AheV8eTi+0dBKxr4ji6lEsVjq
	 6cVqiVpovpTJrKp7nwdTUB2rHwkyN2fQNKr4mogioJiDiQoLzsUlfykrMA3Z53h18KS85
	 zZpqo5tuWRWvRkpcLFgHPEXyAXSvKnwyi6vnP1ilI1gUZnytyKm7uwYwsCSLrLhMcSSrI
	 Wi3/uPRp1mIu4bV27QHaDi66pkG8QWXGaS7uqj0PL/Vbw68G1wpPE3XB11KTUqR3v0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhUoEAro;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB14606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DhUoEAro
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so3259553eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176044; x=1797780844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
        b=DhUoEAro84bxXItovnni7b2NwMWOLDnGWZvi7/2qHvY1kuDPAw4wyWOm4MhgsEwdTE
         0Qc+btA8ISn4KIM/ynnNtDVsWeXoWHC3I5UCxbrxnQhWnXiJxR/IULivanMrQ38YvvSU
         O9bsgBajIbNCYJ8XXGhIb0PP1Ssb9H9zvk5dOzV5QaKQ//cfnEYwdXBqb+TwSZNK0s07
         z4akMMkOwQ7eE3TjO/Jpx/zOAUlPkMF4ZJW7R9UER99e92ISpwR33ohSiMu5QXRwBBv7
         D5R+DfmCj9YlEWhjd2M0G0E3XVGPk+ECgX7Tept58m4jKgBsfQkkTB23QWzDsE0JxESP
         KXSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176044; x=1797780844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+TNmAiK1bV3VzJud1sSb7GaULRLOWvCTKtggteJSng8=;
        b=XVoHU21J4A73+GZy86jymXMhKVNGobsnmtpiKsFuaIpDvYGeRBiLdEqsKLqXAPiCXD
         V/+jPBnQqRcIJcRMyVk5k50FwYbBkMuRVAFpuL8iG9yhyd5NQolFgAU3UrHqUOAqqWUr
         m6obUzZ4ulLpplpotXaWJUg3RLpUojGbdSSQNWv8GwAW13PFDZxrg2dNBsB6A7IsuwVC
         55NjmlmaXjlZf0j+kygi9LxcEXwzuFjZMbkptLKV8px1LvLevZamKCJWxhrDX3XM380d
         Mirmct9gwgOH3N/GhPd+Jat7ovU/+gKzVr12bgCfyAlD4irNwJmdlT0fpSwlBW+T6+2Y
         Fssg==
X-Forwarded-Encrypted: i=1; AL+hErGJ4ohuIDWR3fJknGI4aXjR3kAQBJkn1sD67WbpHdkVtEz7cC2IJJmogeWc1rXSUzBqWlHka2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4xiv9VvAyNguzRUsaP3+x1eDwUCWuNvz1A0NeXqbEsuu0p69+
	dqzZ0d7qDg3/k8IVz/T5sYp+Lp4Z/9Wk3hUrGEmc2+hgpjzKL8OjQoG3
X-Gm-Gg: AZFdTZedSIPopDcDSb/7T1H4IfBW9tAWI2as9CTuPGwRpnQm7i3iLaWdaYVmcW4BvcD
	0Hq13tJ69aiBE0GNOkL1HgSOGsXl39rlB0u0OBTDCuWbSlwFnfMcBPIRui/i3FVss8NQVOXNG88
	fBdm0oWIQltUqjeis7Vyu++GSd6sK1rVNjMamR+sYTumbUncSkT78t3PKLO70teXUUxJHfN+Awu
	QjH1uoBAAA9fIRXqHWBUY6Z4x0jEJ8MUyZgibijJiquu+b9nXR42PjbmtopeYfL8RrYj+fse+2G
	CmgZwMEl/4B2mvrij6rN/DCeJkzwzGDKZ59huD2BEJopBOjhI05M1nt7aLqnu1SIzI5XU/S3qCs
	hjniTK2OMiD16QmNXx5guK7LyrU5r9yTPTqhDYB+tXMC6e90eOxTqVK6RC34kTT3t+RxEwjA20A
	x1wUbvKjnrh+F/vORIOpNmcXWL/dZRKJs7MOoRTjhImsW+hXl+LHR9bPQstIUbVj4EfHPbq0t3D
	xj7pNaNLo7aBolF0jvR+p69oJY4XAV6UQpOKy+u2PPv/ObpC0QyHXWrsPzxoM7eSVOaXUe6e5N3
	sIaXHLN/78RMDySsuefeZQ+xfOMxw5jQzWi+a8WW
X-Received: by 2002:a05:7301:380c:b0:385:b8f4:755d with SMTP id 5a478bee46e88-389f636ff6cmr5312408eec.20.1797176044456;
        Sun, 13 Dec 2026 07:34:04 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm15267748c88.12.2026.12.13.07.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:34:03 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 15:33:42 +0000
Message-ID: <20261213153342.25892-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6v9o5r07vpwgLa@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <ax6EIT5BAMpcIOEl@ashevche-desk.local> <20261213121926.420249-1-vineet789thakran@gmail.com> <ax6v9o5r07vpwgLa@ashevche-desk.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 13, 2026 at 02:47:18PM +0000, Andy Shevchenko wrote:
> > The conversion replaced the goto with "return IRQ_NONE", which skips
> > iio_trigger_notify_done().
>
> Yes, and why do you think it's a wrong behaviour?
> (Note, I do not know the right answer to this Q.)

Because nothing else ever brings trig->use_count back to zero.
iio_trigger_poll_nested() sets it to CONFIG_IIO_CONSUMERS_PER_TRIGGER
and does nothing while it is non-zero, and iio_trigger_notify_done() is
the only place that decrements it. Disabling and re-enabling the buffer
does not reset it either. So after one failed regmap_bulk_read() the
pollfunc never runs again until the driver is reloaded, and nothing is
reported. A transient bus error becomes a buffer that silently stops.

> Yes, the difference is in the returned code. And this has to be investigated
> using the IIO core behaviour and HW behaviour in this case.

IIO core: bma220_trigger_handler() is the thread handler of the
trigger's sub-IRQ, not of the BMA220 interrupt line. With its own
trigger it runs from handle_nested_irq(). With another trigger, such as
hrtimer or sysfs (bma220_info has no .validate_trigger), it runs as an
ordinary threaded handler. In both cases genirq uses the return value
only for spurious interrupt detection on that sub-IRQ. It does not
touch use_count. That detection disables the sub-IRQ only after more
than 99900 unhandled out of 100000, and after the first IRQ_NONE here
the handler does not run again anyway.

HW: the BMA220 line belongs to bma220_irq_handler(). It reads IF1,
calls iio_trigger_poll_nested() and returns IRQ_HANDLED whatever the
pollfunc returned, so the pollfunc's return code never reaches the
hardware interrupt handling. What the patch changes is the next DRDY
interrupt. Today IF1 is read and the event is dropped because use_count
is still set. With the patch the data registers are read again.

Whether DRDY stays asserted after a failed data read depends on the
latch mode, which the driver leaves at the chip default. I have not
checked that against the datasheet, and I can't test it without
hardware. If the bus stays broken, the IF1 read in bma220_irq_handler()
fails too and returns IRQ_NONE on the real line, so the existing
spurious interrupt handling covers that case.

So, as far as I can tell, the return code makes no difference to the
trigger. The missing iio_trigger_notify_done() does. IRQ_HANDLED in the
patch only restores what the handler returned before 5c27f1332282.

--
Vineet
