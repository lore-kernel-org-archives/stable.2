Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551556;
	b=k1gl7zU3bE1/RUh6sE0cM2E3MYlWrZPySYs4R9f/iwf6rf9pCQlU4Q9A7NjiJ86QkeBF
	 uvi3uqfdNw69XA6ZCoiKTtF0VTdeblw8Ss4NIshb2Uo4jiyd3b650Dg1hhewJ9Q6By7Bo
	 NEKnfqSPS0TgpDg17DokW/rCTUfj/e+WiJpbMltRKCtfMXwiW9DRhz7jTnFprpcLWsay/
	 p44CdqCA+AfQ5mPSKlSsE1io5U7XK+4BOPd7XSlaafEfHfPCWvGQOwPGZmMYWbohEiEsn
	 5KWTTkrQJukXIfQEbEU1j/cW+X9LVdkPZAbXJBbRduejafmBBZLjDdAWr6nT5CkNO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
	b=lOeBYQtP3F4KYSWHkz/SdIe25MP4mksjqzJ/TNkmI/yU7XuwFyYdUOnOATDx9MlbytFX
	 fqDpXILvVmvES+eLQKwlpTRfkk8fGrJYuOR1AO4n+54yGdzupf5w5m2Z3ChSR4fTWZw9V
	 8/RMn4W8do2oOX43ftnbwv7+8zcF2T3MwDoqVMVYWC7EFpJJ3RCTg6GDtbHgZckVJswdi
	 Af3en7dk2Mep9kE9RURqywopogda5kUll+auETQy/F3KwyqBS6H0nrqtCTCAfRq67dZft
	 411xmD3hl/4/hcK5rWh+kev4wZTRjqXcQ1ZIY7SRGhhPWmg/fUImOZmBUN1eXrPBAsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uEXGKFp9;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76AC606A69B
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76AC606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uEXGKFp9
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3693132c88.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551555; x=1799156355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
        b=uEXGKFp9IcOx0cwcRooRnN38lPZ2LgHj7xA3r9qogr1+wMMGVCKvA99uZ+JpSIDXtw
         edBU5sc5XiMw2FAE6komQtCWnS2QmKlwuK8jvo6s7f9sov0UNSdZt87Nt5C6ZUH9/09k
         EAe8jlwTXqBHXTlQF3ud7KOKGO5oW4KB67hwGDk1QmCCiIWS3gMSwP4TKzFuT1+VcNbB
         bUpr8GWoH8OE8vJRYG8DCkyUV8UXLQhHUaAXOUQq4KMeA2g0CLGy0GOz5ewCr67eSS6F
         iz+ZaL/Y1YbWSpofF2VB0NQMBy/XJxBlSYvtES6JW2coqvF/X1ZBvqYtEOCzqBxcEZBB
         kNUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551555; x=1799156355;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+pw3HS6UeUgbygUCgo+kEfDAlFQc/n47t/i5QTt5d4=;
        b=ti0ecLRknuUV/eRCNf/FzJP3L1X4p/1oZDYJKKL3321kKwOB5D7YQpzKsA6owwpA3m
         l8CMttjbyuGPCu6JiVvckWR8X4yzh8ISbH6B+PBPizXUc4o1eD26rxvLsUQGPWt1TC5h
         ZNs0G1yAB1tr278FmZ63ru/ZmHQ0+VrwOLI+PtF/boo+zW/r2taJhVB3zuUwYCcsh3Jx
         /N+m0vxDHli34Ek3w1ZdqvuftOhsaGeUIr5DA1CasvMH3UA4SiP+N7VpfvLAhY+8KOwQ
         5deQjwv34PPT9QsaZl2reAk3Gw42Y6ugI8iQTGAW269SaKc29JoID3nlTrWq1QVNOFAA
         eh6w==
X-Forwarded-Encrypted: i=1; AL+hErFP7v3guQPiD/7sHqEDu5qodOAgvKeoDKvaNA0uW2nus/CmWDaUwC7MbBNQKajFRqlEVpYbR4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsMflvnj+ZV/YTKcLBrR0jzjMEMWjDs0mQ9vfDv0ZcWrvUKLd8
	to+VYJeqR2tTLB/hJwucfE1a2WTQNy+47SKkkHh+gnHCg6v1sekAznPkORQly1tQOevmbF98Rri
	4M7GgL+s=
X-Gm-Gg: AZFdTZe4uEIeZI8nRPLDB3C6F4eePOoSIDjKp7K7jfazVNiyyS9GAAIXwWqrHz+wWFn
	dSxsB3ohZqLRxtbOyhJqZVIBhQzw3Qv5ebxyclhifxzw3l9kxnqFgMpVEYiJVzwtfvksVvOTB6H
	LGYzmtCURl6344AvJJRbpcalmi8axyBdDKnAgywoO4zdqkHSErA7qwTQ4RKoIkzICUrd9xgB2Kk
	DplCG1LUdwh18DTJHSI7zP3hjuxXSJful/wF5iuFE/WAcQOofE5/86s819N6PSKL5UkDn+qdzKY
	CBtQjgSePAj3Ssm8h3F91afymKSgq0RQkVlvDDy/9WtJBlJgPoCb+nGD6GrWczqBLocQuQfbJz3
	9qwMbij6tCKM9ace2ewKhMvLSXySY4rok73t9sKyu+pIP+ymhWMEE6ejpTspsoR7D2JcFlpvjiY
	ifDHNZH8iedN9Mg8+QlDG6PCn1AnVG5637Hb+ZskeCXST8rocUnJmCTHtN4VkMibjPvMxNlVvrT
	xcXUc+1dddmfig5JbMVqUcVk4Y6p0raD9FIXAbHt/+uvqInumLut/sa2+94+g4dmOBmuC50grzu
	KAaILiwTqOtGiDnT55q0m41jSpyA2E+EtXJBKvVBmeAwErice+YyFJm6/mruHSAulPpLPJTbNtz
	xkYYF3JLObN/3iXgULLWOb9H8sqrpRl2Dt5rsWNEmcfzQZ5m2gG5hkBWj1ZdDAHZg3vnHrglY
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id a92af1059eb24-1c9b96c91c5mr21413533c88.30.1798551554802;
        Tue, 29 Dec 2026 05:39:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm101543610c88.8.2026.12.29.05.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: chenliming <chenliming@kaihong.com>
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261228072736.1955522-1-chenliming@kaihong.com>
References: <20261228072736.1955522-1-chenliming@kaihong.com>
Subject: Re: [PATCH] block: reject max_sectors_kb values that overflow
Message-Id: <179855155426.250246.3348545526609872944.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:14 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 28 Dec 2026 07:27:36 +0000, chenliming wrote:
> queue_var_store() accepts any max_sectors_kb up to UINT_MAX, and
> queue_max_sectors_store() stores max_sectors_kb << 1 in the unsigned int
> max_user_sectors.  A KB value above UINT_MAX >> 1 overflows that shift.
> 
> Writing 2147483648 wraps to 0.  blk_validate_limits() treats a zero
> max_user_sectors as unset and restores the default limit, so the write
> succeeds and the previous value is lost.  Writing 2147483652 wraps to 8
> sectors and is accepted as 4 KiB.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block: reject max_sectors_kb values that overflow
      commit: 973e877515a5711b98a10acc44b6fc73b98951f9

Best regards,
-- 
Jens Axboe



