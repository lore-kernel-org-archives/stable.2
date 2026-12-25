Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200047;
	b=FIdMUxha1P8Yxf3PKl1vUVclgVdn0Yr4VgsnHIyuKCMqMZ9v+2W0PRkMDvpOalsSgk5e
	 U5YQLzr+2hF1dD2622dF0JIVMbODCIDJZOVkSC6Tgr+yb4koYAJH6pAL40bvXt8yKE53F
	 dPYXA6ACjHh2gvrvy1yqhjxQMUZtvOQqnyekyGZHQE9jf7tA5czDqhbtTQmPB9A3EwJ2j
	 /AgQ04rcLKlZia4jaQFmejAOdz4Qe+/vNVf25TE4HsEWRkQbRGNWqZTOzpVmy4xYHnJ5z
	 fv70HyCnPVF4kwQfoUQcXJ3Pyzfw15xMm6+gKgdj90we0nqgR8ulkAN1sCfLJWr34Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200047;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MeWt4kQywX9vZ1nadItAy0AxplqiQTad9fCkb6Xow58=;
	b=TN9v/zqyM+aaWA3UYem10f/c1K/SZrNnUzdtX1efi0YOqcDFqJQv91sp//XNQ8B5Pl3Q
	 7gFaVijyasjUVyfx804HHuw3xbNnGGp3omxjSjEj0WJ6FrnpkCWuwyrhY7SEJ/0Q45uLU
	 OsL+Zq2qObWY7kVq5mtQBLx8QXQJtbGR4EQLGzxJI3VCETISUf8zmMrARWp00vfaYoxMa
	 UwMjOaQ8DRhaV5Sp8hw1A7UU5+9xo1h0CYsT0qYo/YlU1I8vnOVQk+FxXDhVDcTuOtGVf
	 87Nyvs1dr7CAmgLEqlHmtR+cFOH8y/ByFYQ5RxfwILKZN3lxQD56T6zK9yROX0TdepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="EBWoR9/h";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81217606A31A;
	Fri, 25 Dec 2026 12:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81217606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=EBWoR9/h
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E766E34;
	Fri, 25 Dec 2026 12:57:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798199857;
	bh=rqDh9bUZIIX29tsA3qst6aix7N+xUKh5K4FsyVYsgLU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EBWoR9/hnBmdcTVt4piKZcdHmIHBF8aj7VEStRe5hzVApW32+1YPo8SEIbheoHXAd
	 wPUDRO6KHW0mJEjrE5BC1Wa3pLd8D/j+KDzyDG8h1mWuWM57zUMbhtdYxv73sTwCVP
	 8h0j88jI8LOnO62C3BDNO+AhDXBhDviBQNyeWDQs=
Date: Fri, 25 Dec 2026 14:00:33 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Suryansh Sijwali <suryanshss1011@gmail.com>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev,
	linux-media@vger.kernel.org, sashal@kernel.org,
	gregkh@linuxfoundation.org, niklas.soderlund+renesas@ragnatech.se,
	hverkuil+cisco@kernel.org, lars@metafoo.de, mchehab@kernel.org
Subject: Re: [REGRESSION] media: adv7180: progressive mode no longer
 programmed in 6.1.y, 6.6.y and 6.12.y
Message-ID: <20261225120033.GB70098@killaraus.ideasonboard.com>
References: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CADM8ODZZZErUQZ1E2f6zawOxaAr-qkEs0rpCqeqUH0Q6_ytjew@mail.gmail.com>

On Thu, Dec 24, 2026 at 11:04:36PM -0500, Suryansh Sijwali wrote:
> Hi,
> 
> In 6.1.y, 6.6.y and 6.12.y, setting the adv7180 subdev field to
> V4L2_FIELD_NONE no longer switches an I2P-capable chip (ADV7280,
> ADV7282 and their -M variants) to progressive output. The driver
> reports progressive, but the chip keeps sending interlaced video until
> the next suspend/resume. Mainline and 6.18.y are not affected.
> 
> Cause: the backport of 46c1e7814d1c ("media: adv7180: Do not write
> format to device in set_fmt"). It removes the register write from
> .set_fmt because ".s_stream callback already calls
> adv7180_set_field_mode()". That is true in mainline, where
> f55cd3798af8 ("media: adv7180: Power down decoder when configuring the
> device") and the patches around it come first. They were not
> backported, so in these branches .s_stream only sets a flag.
> 
> 91c5d7c84927 ("media: adv7180: Only validate format in querystd") has
> the same problem: after VIDIOC_SUBDEV_QUERYSTD the chip stays in
> autodetect, because nothing programs the selected standard again at
> stream start.
> 
>               set_fmt     querystd    first release
>   6.1.y    b24f9769693d  a19feb139702  v6.1.159
>   6.6.y    20e3fe278b2f  98dfcb4c287b  v6.6.117
>   6.12.y   115a068cd28c  f6405d5ea261  v6.12.58
> 
> I do not have the hardware. I reproduced this in QEMU with the real
> driver bound to i2c-stub, reading back the registers it wrote. So this
> shows what the driver writes, not what a real chip outputs. ADV7282-M,
> VPP registers 0x55/0x5b/0xa3 after S_FMT with field=none, then stream
> on:
> 
>   v6.1.196, v6.6.166, v6.12.123        00 80 70  (interlaced)
>   the same with both commits reverted  80 00 00  (progressive)
>   mainline a79543c10b20                80 00 00  (progressive)
> 
> VID_SEL (0x02) after QUERYSTD, then stream on: 0x04 (autodetect) on
> the three releases, 0x54 (NTSC, as selected) with the reverts and on
> mainline.
> 
> Reverting both commits, querystd first, is clean on all three releases
> and builds without warnings. The alternative is to backport the
> patches that 46c1e7814d1c relies on, which is a larger change. I can
> send the reverts or the test setup if that helps.
> 
> #regzbot introduced: 20e3fe278b2f
> 
> I found this while working on a tool that merges stable updates into
> vendor kernels. Claude Opus 5.6 (an AI model) assisted with finding
> and testing it.
> 
> If this leads to a fix, I would appreciate being credited in the commit:
> 
> Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

I don't credit AI models.

-- 
Regards,

Laurent Pinchart
