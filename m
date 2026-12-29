Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526806;
	b=KF9uMj1Lh1NhvYwGbck83cKDx+FYJ08DgMRyMhOPXFWG5x32/A5mBmYoaSllWuXLeX7s
	 nISYQOEnooEgqcHpuA+zwCzpKCtq85Pm3axuEob9LayK3U7no6s6fPM+m2hjevHC12XyU
	 +BTm47wWWYrT34Q4QRDhLpqBu4hslQaJHmnIdSNlUAEmQFM15ppmFoHSK5BIR77oLU+sj
	 QdVQoeTqrdMLKK3v4U5+7w/halzxqjBMnkr8LsEReDHb+kt5/LtnguwHeFdk4p4sy40m6
	 29oDmxit6id3mhaUMC4u94pUftduU57X0FzKkmmdv4ZKZVIzmCSGzwIARx6XPLtq3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
	b=z7xPWBH9vJiMq2Nn35pmSCu8+FKW2SeFBQmCUri0KrzZlKB1xi74CprXER3chI9KL2yi
	 wXCscEOlsd0+At8XumpDAL0N7TRz9oIX0LidcQ3FEJP8kLRJsareg3iL+Tfdu/bYuet7F
	 D5HfBnbr07UQXkDe3xMROMT6B1Bk/2oflcFd1V5ixNololTaRUJNiy2B7zUzzha4CIoYf
	 FLH8vmtgU0XtvoCQLL9ndUCr8BiRhLMtLufmRP1rNzYaUA1O2XKqct0fZxLq0raOIEG+o
	 SRUJybs/7/+BFPvjQk2Z9PWLcYs2lMw2J34sHfW3tba4w56SevrkKAGAfPVY4bXrnFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EI3G/tja";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2874606A692
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2874606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI3G/tja
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso10045704eec.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526805; x=1799131605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=EI3G/tja8cQlbsiAKiJJ4O2/OO2xTmsbc2ATyxE102dZx1xcV3jQEyanwnACV/ZAkj
         LCqnCyuuD9A1x0OJDAHBuQpYDfD3wIvPYdppcHH9uCZodIe0oHlkaG2qCqghKqDcFn2a
         CtJrSXr15yYsiySHItFpmO78duCFNEqUWNNKYIpFJisdcZpRcfk2A7c/qcKj2p9Qsdfu
         htdng46ndmXeOlFUHyKO2pNvzckwCxoBBRqoQBO4AiqT92f8pR8kusFR0Y8NOxRU0bpC
         CWK4mdYHV756be78nJ4mXPxwgFwcwC1IIn9V9HWO5HLtku0wTw+E5B9X/CjoJ2o+cJZj
         68eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526805; x=1799131605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=doA3d3ieQHS8E/IPskFlF0zYoM6C0Hk46QZ8hf0jmNG7Uf8M8d7n/AYkZpB2PuK4Hr
         iGCVQjr3HyzfCrzIRQOExpvZC87QE0xqoBJ2wwBV9btvQOX7TkK519Fv8BdRzP9Z38IG
         GuHgno6zFn3WmvJHZUu+TE0jB16cgaQiqu9Ae3IrzDMYGuEDkwJKy1IXe+M51W+KUq5m
         wP4mZKAzP2WXMHr/vSGsMiLl8ISp9jzIiAFwuH2mIJszSnCgC+zXbdYHazeKtftNJEox
         yMCQzGpbg8WTfeWOgFrZS2fr4j7fVSUypTALvm4JiPCVqnyCmSONo7XXsKieaUq12Hjb
         mkbg==
X-Forwarded-Encrypted: i=1; AL+hErHK/LEQD610rKhQasMPnGQ02km5qg1QAW5MY1Zv5vpJVRndsUy4HAUKL966Z8MLOQHaAnVLqNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEy6rAF+XZCfY0anMUojt3SgjrBRXyoHW4J3cNQqaAwPmlwZz07
	m9hvvkiXb34myhjkysl+6uwsqxedQ4YtPAxnUreHR+tVSkZ1d3LNDY8W
X-Gm-Gg: AZFdTZe44BPMEhaVxYICjdbn+GWAAl0vaAtZxbbYyYl5RMsSjf/0FYLfCFBtQKjQ2it
	LmmfI1gvjzUENm0iOYWdTyyNxKLD4XA3J6AcZeH6xaMNICoG76rgW28Fo9j1xUsA9Mzw9scWz2Q
	NYHcTTgCQjp3pyAVXZnUuR9Rol52peUJ8CYUX5Kq49djgxVv2bB99j0y21NZRTiW5bhnE5y1w9V
	VCddXZ17DH6P2yy/BjtLiV50ILN9EnlSJHdOhl/nn1WL/g0D71nlgDEECU7/ckJinVUlkEn0quR
	0VaCr12FWQbJZ59pUU5+l04yHwJmy9/yBiZ6KWY7ORErrCrK0bLySBwzxtFf6qqFn5siVT9uw+R
	82Rl1c4KPRL6Wj5spwUBMHeOxUYOmVjQtFzkldfP2SB2IK3DeM/eNgY55zdgOAAsR1IGFF3992V
	jMMHo349BvtVpPV8hFHJ2AIW5rIrb8gK8LGEDzg5dgzM9CrfuBvoN+ZS+8GsaaAPeC98+tKf4tJ
	NoFVkwcfoGR7V44WBzWgygcBzisyv6TH3ZDLLDEOMFkxWZEX8/fe604IOhkSH1PJbiY1WwDgdLm
	/+m1FOLOEmNfaLpY/z5e58H6EiWO6asf7M1KGfutWrR6xAPYOpLxhVClmxAQI4d7wdr5K+8y5m6
	BBhIZZwvZwoekTqKo
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr30025016eec.12.1798526804593;
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm35820131eec.21.2026.12.28.22.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Date: Mon, 28 Dec 2026 22:46:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: tom@tom-fitzhenry.me.uk
Cc: Artur Rojek <contact@artur-rojek.eu>, 
	Chris Morgan <macromorgan@hotmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: adc-joystick - invert using axis code, not
 channel index
Message-ID: <azNXTQbx1l9MDi8a@google.com>
References: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>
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
In-Reply-To: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>

On Tue, Dec 29, 2026 at 01:58:36AM +1100, Tom Fitzhenry via B4 Relay wrote:
> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
> 
> adc_joystick_poll() and adc_joystick_handle() pass the channel index i
> to adc_joystick_invert(), which looks up min/max via
> input_abs_get_min() and input_abs_get_max(). Those are indexed by the
> evdev axis code, not the channel number.
> 
> Pass joy->axes[i].code instead, matching input_report_abs().
> 
> Fixes: 6560cfcfb465 ("Input: adc-joystick - handle inverted axes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Applied, thank you.

-- 
Dmitry
