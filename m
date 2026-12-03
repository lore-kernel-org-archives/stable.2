Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319749;
	b=Tjbq7o9u+sSvvKwQBe1DAcXw9oiWSySpftGN53R5mvPvo1505AlnWZmWfMFfVxkz6ezF
	 c43vpcPnjtTGhKRRfToXERsP7rl366tnHtgFr5hfsU1WLcA7V9Fwt+uZ3NqMiueUaUe7l
	 HJsKvGzcKBiirH00ucRuuUCEK+eM65NV6tyKlLlt6sgRlDKqjf0wTv2CmgYheX15hQXq/
	 ahGM/W/1UngYdIyOS+EhURBMPWw5SsUgXcU2j/Ol6erKFcLLPx+qL0BT2/TwwvXEd63YH
	 fXeQxJQ+0ZCaiyFvH77jGGFvE/pMbPTacohNbc3gfhulDJS/IaggmoTIt9nOdcz4ydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
	b=t0/e4arOqIKgIpVdNVB5OMV6zU1r0sIxdBQsOuVT8OCz7bpCNzeRRa0wHiB4+706ng5/
	 zDf2aw76bevcN5oC8FqkekH48d/3JTEHKrDTMbaKpm5EYgM576BbukTENOEbxYnXtkqu1
	 i+aIMDc/sj5WCgItuGXqWHQt8Jlk8h9hGlvrBaGuZ2vM80BOkfaSSBB7naAm8kxeGevV6
	 YbHwFaHD46/yBij7qNOnruQwkIG1F/wVmZe2Mc4LerjIWeTnuaGVX3PPE1AssLE7sX8Su
	 B/3EPAr+OJkfyqO6papt/lWWwg3l5K1XrHWzQm8khWFODeZYuM1qxXeKfifYXuAw2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7E0606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgyY4eqg
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so75168f8f.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319748; x=1796924548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=VgyY4eqgzXnohq0bxTXMXigHCjG5Q4QFgyCZySAqjWgaXn7IsyVeuC88WDNp79fFKY
         aEpTKhuMj8JZfT8CKIsPmQpPlF03hD7YCqQ/HoJWTkiY7QxtWh/zSuHnaE+K/LC3rx+2
         eI4jK5mLU9XnTUPch+3x4OHD1ibmGUeoLxzApbtKmpEGy6Du/Bq1OK2cMow32iITw4MS
         2UkP/4mbrFGOmcHu8m0Jid21DABY6RtECanRsKzAL1dsk+/V2g/oF9WzchotjaGPEHAv
         WwU9hq9vv4WgN4FDafYYVhHW6igaXzUaGbw70T66SfgMKY8jPbcemZLXqg0jT+a8Ty1x
         oXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319748; x=1796924548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oRrTcMH64k32hXc1N2I+V4t32m41ZKLVZb0MTJXIeIg=;
        b=ktu06OHafiYwowFImGi6VVdDaQ/XKafUIV9HzCq0Boird1U2qVEZbWC+B0ii/ul6PQ
         ZBH7lI5t8B85hDahWWAJ3xPTK+ns8Ybly5axjR7OrxcQ2/5k+0w0B8YCbdkl6cPw5V2I
         LCJEQyTJjDHOSEdiWxsLJayMrDTCq3cUlJooqfTNGYcQ0KPS+6Z3xPduDGBMEe07URzU
         vb27ZKCVhXSRWnTUMZUwjCZtjrqCQajDJL1znwUtTA/bpXAdaM/gmNBLvONMOVdqmGRT
         bPOxrhTzwoOJ5lKYgz9dK14iI6hoOrjiPTqCsb8qJ4ksQWCqFwMgAirGn8BQdTSVYM4D
         dS5A==
X-Forwarded-Encrypted: i=1; AL+hErFxMDEWquYCiTpnc6AP2jUgrP+2d6ddqj/GdbYgEbtGZKo5uerUwdtD1UJANbrJZ2U4VWytTq8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9M6Bj32uYCpRne2P/YbXrnUpa3r6CmV2xYU88lfELWrI380h4/
	LBG+mB1RkpvP0PIkoWIpAiVKjsOfFul6Orxi20k3t12AM1ucTO7HiBQO
X-Gm-Gg: AZFdTZdugnptgfPi3XtspHmx0G9lgoxu2fDO+1AoHlmPbTiGimyUliuhTNeLGX9m9JM
	VSfy4MnPBzLbJKoYQypOnVAQmW3b5XwFb1oQL1cMvZkxsxxPSo3B4jQpH2QxuxXbz7ida4WbcXr
	pWWI0H39/0BEZXpYUVwFZSEV5YWH4sauFSoUEZsB+uUFtQ2y4pKi6/IJbuZRn1jeBfX7mfM3ysG
	587JxSsj9Jp/6SDWTjYQPLZcywG0+THYr/ucvCIUOTV3e2S9OqgPDcpLt2g1o5nqmeNyk5EkcTT
	hsxMAvxp5FMHUUWW+AQ7NBlnf6qEQsROmCtvTJGnECmieMvbzVN6bRmwW5S9ECYfawBgp2uR5lu
	NMBKt1649IYXNW3LIdBWpUcJEItEhHl5+J/XF8R7tYG2f/wFc+4Maeu6BxBZ7mIGOpm8urgh0Nc
	WWJZ3YWHvFUvR32tFJa9AEB+gB4zDQvFocgEH135xDHhDw+Xgxt8dQxjgl7blTn1a+vDuf/7xJd
	oOeMMPtt5eIB96V2+izQ1MEzJ4+W6H82mu6/i6ekLBMmgP+Hznl0mUN2qweTHFgYjn4KXLbox9C
	AgMcXU8A35YGS5YmRIm9fbU8rjPjYvssTNtYxnAV8j1zXdj3eIz4PKz8dYzXPnszY1pNRwyF
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr92268682f8f.40.1796319747611;
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
Received: from localhost-live.home.vlan10 (053da82f.dynamic.tele-ag.de. [5.61.168.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm443976f8f.32.2026.12.03.09.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:42:27 -0800 (PST)
From: Joshua Covington <joshuacov@gmail.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Joshua Covington <joshuacov@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <masneyb@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	linux-clk@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/3] clk: allow a clk_hw to be registered again after unregistering it
Date: Thu,  3 Dec 2026 17:42:18 +0000
Message-ID: <20261203174218.142726-1-joshuacov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179631580115.3767986.8710364303949635390.b4-reply@b4>
References: <20261124231751.83938-1-joshuacov@gmail.com> <20261124231751.83938-2-joshuacov@gmail.com> <179629359981.3767986.8254684000680163977.b4-review@b4> <20261203151954.139565-1-joshuacov@gmail.com> <179631580115.3767986.8710364303949635390.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 05:36:41PM +0100, Jerome Brunet wrote:
> I'm not too the sure the WARN() condition is needed though.
> It is very late for such a consistency check and what it is checking should
> be guaranteed by the registration code, no ? Can't we just skip the check ?

Right. I took the check over from Brian's proposal, and it never
triggered in my testing, neither in the KUnit runs nor on the CM5.

__clk_register() sets both pointers and clears them again if the
registration fails, so for the clk returned by the registration the
check always passes. The only case it would catch is if
clk_unregister() is being called with some other clk of the same clock,
e.g. one from clk_hw_get_clk(), which clk_unregister() has never checked
for either.

Brian, unless you had a specific case in mind for it, I will drop it in
v4 and clear hw->core and hw->clk unconditionally.

Thanks,
Joshua
