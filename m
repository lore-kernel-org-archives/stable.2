Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437685;
	b=3xRxLY9ErguqX4OhIY0NeosKl/RLYeZl4+t672/0j1BJIRsasA5yZIGJLXHanFJse80r
	 6XBEpuYoEH+JuUguAULab23meoDre+bkGirpO7d4tqg9Y/caGLzkS6uMjsmLbbfv4Zlot
	 1i67IuhgWg8Dcm5H/nCtqIcun3Lmj1OSwbNWKhfotXZfLQb/+SCsqsOKd9nKqwncLLZxV
	 aKtRgnSLeWmkEgahi0vaIu+2Eztdj/1G6sLG9IGjqOez2TgqzBm7nXVIti4ez1+8arbm1
	 ZiBiXqWN4tnhal5LeGM1Zt0ipmaz4+mH2xEiQiul2IOcpF3WtcREAQu+uI4N0rbhbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437685;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Debian-User;
	bh=ZOlgzBWfzHFdd9jVibNVho3yz1Ndd5VMLOkPbL9WV/I=;
	b=aI7ZcoxJArLshL2JeW+dwkn2nYLiDG7BB6QVaSz/RcQBEuuO8PEenI8Ihw/NLQgMxSo0
	 WFyaQQgediDNMyWj3m69DHq1mTae57qEBpsNiA/i+bs41AXtK6fDh0ycRP2t/r0XO/RXC
	 ZL7oBUbsr8TZqyxp0KJO3cFOWgwOddjqE+7mbUTBTW3utxXdkg2T/LyP3JU+rFXDkxSIh
	 T9OnZlHQ4STgAqKaYKaHTCyh2oPrNeJFiftff38dN38pPrZoeFo6+V5IedJtG4WYrqTLE
	 NYpRavHSAVT5jX3f98i7E2TQagKj/oVlGWvx5R1aYievfzT+SyU08PC0kOVAjZ8P3sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=KVHP7Yib;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6C0606A31F;
	Mon, 28 Dec 2026 06:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=KVHP7Yib
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ZOlgzBWfzHFdd9jVibNVho3yz1Ndd5VMLOkPbL9WV/I=; b=KVHP7YibL+Sj4/l4cA37LD73bt
	UbLvDo6fZq303RPtYQ1JMt7pzzDvLZMvavsgdX8CjXCxKGz6PWQOgVFhZXcxJk6mHjw3Cye1+CHki
	Cs7lqqNvRAhkuicYQ0CRaVnf7zJiYApau8PRqFMBF00HO9da657lko1TqCX72bMqcc+ceVULRjibC
	1Pmb2T6HfAFwSlc+tqTBRHCyYs2mOKN50CCr1G7ps6KPUyPaCDDCtMo45Z5H8h6WDuCbcWs3bn4Wx
	D4obKqEbgilGGJjA6rHmkNFuk4GHyGpManwB8ujfmpqtqXhpbaUE9uftWZrn6CEmZvZPX6ScwhvdZ
	eKz3f0tg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <carnil@debian.org>)
	id 1xi3n3-005zex-0R;
	Mon, 28 Dec 2026 06:01:01 +0000
Received: by eldamar.lan (Postfix, from userid 1000)
	id AB06FDC0B59; Mon, 28 Dec 2026 07:00:59 +0100 (CET)
Date: Mon, 28 Dec 2026 07:00:59 +0100
From: Salvatore Bonaccorso <carnil@debian.org>
To: Jouni =?iso-8859-1?Q?H=F6gander?= <jouni.hogander@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Andrea Bolognani <eof@kiyuko.org>
Cc: 1158226@bugs.debian.org, stable@vger.kernel.org,
	regressions@lists.linux.dev, Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Uma Shankar <uma.shankar@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [regression] f1f5942c3fda ("drm/i915/display: Flush the fbdev
 frontbuffer") breaks unl0kr on Surface Go 2 tablet
Message-ID: <179843746433.653814.4167467911350292851@eldamar.lan>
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
X-Debian-User: carnil

Control: forwarded -1 https://lore.kernel.org/regressions/179843746433.653814.4167467911350292851@eldamar.lan

Hi

Andrea Bolognani reported in Debian (https://bugs.debian.org/1158226)
that after commit f1f5942c3fda ("drm/i915/display: Flush the fbdev
frontbuffer") unl0kr on Surface Go 2 tablet does not displayed
correctly anymore.

He did as well test 7.4-rc6 at time of writing and the regression was
there on mainline as well. The bisect result shows f1f5942c3fda
("drm/i915/display: Flush the fbdev as the culprit in
https://bugs.debian.org/1158226#27.

For reference quoting the original report:

> From: Andrea Bolognani <eof@kiyuko.org>
> Date: Fri, 18 Dec 2026 18:58:21 +0100
> Subject: Bug#1158226: linux-image-amd64: Version 7.3.8 breaks unl0kr on Surface Go 2 tablet
> Message-ID: <ayVznX31L28xgGv3@meyneth>
> 
> Source: linux
> Version: 7.3.8-1
> Severity: normal
> X-Debbugs-Cc: debian-amd64@lists.debian.org
> User: debian-amd64@lists.debian.org
> Usertags: amd64
> 
> After upgrading my Surface Go 2 tablet running testing from kernel
> 7.3.7 to 7.3.8, unl0kr (which is used to input the LUKS password) is
> no longer displayed correctly.
> 
> Instead of being presented with the unl0kr screen right away, the
> display quickly flashes, then the following messages are shown on the
> console:
> 
>   stty: standard input: cannot perform all requested operations
>   Ignoring invalid config file /usr/share/unl0kr/unl0kr.conf
> 
> After ~10s, unl0kr is actually displayed, but it appears inert: the
> mouse pointer does not move when interacting with the touchpad,
> on-screen buttons do not react when pressed, and the cursor in the
> text entry does not periodically blink.
> 
> Despite appearances, unl0kr is actually operational: punching in the
> LUKS password via the keyboard attached to the tablet allows to
> proceed with booting, and even touch input is usable despite the lack
> of visual feedback.
> 
> Messing with keyboard input can restore parts of the UI. For example,
> switching to other ttys with Ctrl+Alt+F2 and similar can make the
> text entry appear, complete with blinking cursor, after which further
> keyboard input is reflected as expected. Touching the screen can also
> sometimes make the corresponding part of the UI appear.
> 
> These symptoms remind me of #1124634, which I had filed several
> months ago and affected the same hardware. The issues described there
> are no longer present in the booted system, but the early boot
> situation is somewhat similar.
> 
> The error messages reported above are likely red herrings. It is true
> that the keyscript for unl0kr calls the stty command several times:
> 
>   https://salsa.debian.org/DebianOnMobile-team/buffybox/-/blob/debian/latest/debian/initramfs/scripts/unl0kr-keyscript
> 
> However, I've played back the recording of a successful boot and
> verified they show up in that case too; they simply disappear quickly
> because unl0kr is displayed pretty much right away.
> 
> I've also tried the most recent kernel available in testing, 7.3.9,
> and can confirm that the behavior is the same.

The regression is thus as well present in the 7.3 series (where it was
noticed first as the problematic commit was backported).

#regzbot: introduced: f1f5942c3fdac3bb553d0019f60d11ca35f9b836
#regzbot: link: https://bugs.debian.org/1158226

Andrea is on recipients here as well in case he needs to perform some
testing.

Regards,
Salvatore
