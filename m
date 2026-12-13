Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164392;
	b=I1eZFfLjVTCWCfrxZheI4F7iVBtdlow0QI2TtJvMTVyq6cluIa9BP1wDH3TBchhKPEIr
	 3ynbGD0u3vvQ3UShOKX2tkIFFmY9yII2dRmi9qzpE8NHiYD3QPAhNdRIlgt1WHuT84ZW1
	 z3c1trA0wjdVpSct7jCjNjJo8RPhh6ynAaEdDIeLXYxeRgOeP6MAcV/k1fN6MqzusCW8z
	 Z4IPuo2wRocL9/Plsg4WspOL1Gtq3db99OE40HEHNCQinzHccDXSR+n3XvD+hGztW3jq2
	 y80x7JSndCvL9cZPFmhFkGoN0rr1xH7x5RFnAnHzNVdnlfSzFBpDO8qFGFFT5RPSW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
	b=4/6bWNAkMxv0Sk0IiTudAOfH48kIccC6lpNiUuR8K8FHiOEYdm5szmluONi7zfsO8Adj
	 L3FucsW3Shr0983fo6JsCD3MR6/g0OtipmvkfK6h8xZ9BLfDLsLT7ZMjg768mZB5ar/uN
	 KbgHwaTKlb9vO/JMTr4HsGg2pT4dg0Nk31qbCN5gvn7gpVtjJ2tPgJuGw/YjX0QOH5kjR
	 ItekdAWTSYsescu5Pjzndr+gA37nLk3Sp7O3u45UIhrVZZSAks0Kl/uX02Ds61iAYG22j
	 ZQUAf1+fNNj47NBLHxGFoxyT7RiqF40Lf+5TrECcLK1H6Q4WBiNBqieh3EFyBkj3GVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvwG6fd+;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D84606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D84606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DvwG6fd+
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so3663387eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164391; x=1797769191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
        b=DvwG6fd+zgfahmtp/LUwCX4KQkvD1ZPJjOO2fK5+V99wuSUAzTbtenqA77yBUdXdRC
         e6HcjX1iN3buEV3kQ342Eoc5wrbJqtv6b+i2ysD3t8rifKHU6mlfJeVRMmvXgJEIBv7D
         N99OmmIHhYiuaFj2d2qDtDManCYfKTRX4CEFSs1kICANkoUwO1OeW1u8ycNSBRiIueCZ
         FdMiz+xUdZP0meQ3hz+4utK9x3nentJ7lvEoFjb6W5rO66g54SPeGl+DQ8q2OqvIgLqG
         la1NCullYI67QR1xHv3PBoxrINhL+EkVSOjJ9kiXGnQHVoEvFD1j1oJB63SF7ERfnN0i
         ubLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164391; x=1797769191;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2CoR10T6pmPy3NlfdDa+lkCMYufW4Xc5X0So87ixZgM=;
        b=mQedk500YJgShEo90R0MBTRfrtjCJ4rdHKIQ28TZq8idMyHt+/Wpy4B2ebUKZw2st/
         gDg+13vsUUNv0GFAZBoyZAnhKXOu459z5kC5+ewK/xNxE2WOgBbruwGE7l5fC2yK11Dy
         DZ2qAFnGcYNnnIhOuljjuOGpKyHf/SpPNpiv+7BUndnWhu0NyxyvB2gdlGhMg8K/6VD6
         4+m6QbQJzY/OhCvVTR9Jm1U/XPSsKjL/GsWe9AkOMqlkY4IiyNgZHy8rZ2yB6cFgpk7r
         UnJXNdJNEyrNW9VC78jk9IDd41K98a24fhIzoZUjR1EeLuaXTaLNKQrRe1EM8UxdzT0O
         se2Q==
X-Forwarded-Encrypted: i=1; AL+hErGSDnyvvZRYyEIlTCnryVJl5MWjjwK72mGw3vopMkcyvpG56Sz30dNPL3ewQUCSRCmkC4p09Go=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfuX676GPWJbNYAAf98NeDYegNAyZEcAQswRoNjUul9/Rd4DXe
	xpV9Nq2teZfW3u3iWf3RSBjCqJN2iV4UQSIbDbYivZ5TwWKztCCsJB/w
X-Gm-Gg: AZFdTZc0Fjeo5nun3PleiILuBO+cUbmsF+BIfgMb6gj4b/wo2yrp0BdMAHpkKLNA6Dq
	0GtCvnqE+VSMYdbp0ysPwHDYC/0R0l+X2olqfbhlp/bVCDEPO+GiPrQPV1DCQd2+nYDH9l7yg1A
	5rGhnVtS9ekJXgISsZi6DdSgvO+gh2CFk5GtzGfuV9A60N8MHZWJJ5PlR/QUKOaH66XU9kyYzzz
	qhrYvTCqe6snwAHALop4L/WSMpvVAkjCVb88nhDiU/whkk0kemUheAtviCCrWllgTnUo+S9Nix3
	TwGH8CaD0MkQJLmzIHfYpG7emmK7WQgLkwwfG89/sFvs7ufjef33dtzfLeZRbu50kqTyXmXu7Pe
	40poeu+c9l1YSfvymIV6hDv+OofA0sFSTWOk3l2RfeTaNn8+FpmPM8gxIIFLhFDvb2xVnnUo5KS
	ISILK9CJX3C1UXJ7ThvogAqwtD6UHMWFOZgLOK4r7D6cCrtYfa9fqfcbQQ665I7Tzi0rgOvgER7
	CfDzBGerhYJS3dDQeoyHTDyYsoXs27fTo57rq8PYtwALDoBrk099aM7qUr5GN6O8LdTagnj6E7g
	E2MN3WZZEicXEsTRwXDqkB9z4IgYePbdapng/8Jurks=
X-Received: by 2002:a05:7300:3b0c:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389fc90eb09mr3843854eec.6.1797164391111;
        Sun, 13 Dec 2026 04:19:51 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm19441944eec.3.2026.12.13.04.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:19:49 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	petre.rodan@subdimension.ro,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data fails
Date: Sun, 13 Dec 2026 12:19:26 +0000
Message-ID: <20261213121926.420249-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6EIT5BAMpcIOEl@ashevche-desk.local>
References: <20261213104937.232440-1-vineet789thakran@gmail.com> <ax6EIT5BAMpcIOEl@ashevche-desk.local>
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

On Sun, Dec 13, 2026 at 11:40:17AM +0000, Andy Shevchenko wrote:
> > Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
>
> Are you sure? Which HW did you test this on?

I don't have BMA220 hardware. The patch is compile-tested only, as
the notes below the --- say.

I chose the Fixes tag from the diff of 5c27f1332282. Before that
commit, a failed read jumped to a label in front of
iio_trigger_notify_done():

	if (ret < 0)
		goto err;

	iio_push_to_buffers_with_ts(...);
err:
	mutex_unlock(&data->lock);
	iio_trigger_notify_done(indio_dev->trig);

	return IRQ_HANDLED;

The conversion replaced the goto with "return IRQ_NONE", which skips
iio_trigger_notify_done().

> >     This is the same bug as the vl6180 one fixed in
> >     https://lore.kernel.org/linux-iio/20261129-messing-fixes3323-v1-3-f01aa73aa628@oss.qualcomm.com/
>
> Really?! I see the crucial difference.

vl6180 returned IRQ_HANDLED on that path, while bma220 returns
IRQ_NONE. If that is the difference you mean, as far as I can see the
return value does not change the trigger state: only
iio_trigger_notify_done() decrements use_count, and
iio_trigger_poll_nested() does nothing while use_count is non-zero. So
I expect capture to stop in both cases. I may be missing something,
though. Could you tell me which difference you mean?

--
Vineet
