Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124639;
	b=s44sdZP0NOaL1EiuSSI+JYLjPE5w3R81l+QbXtZHCgBj/BO1hFelE9cJvKMXuS4HYgXt
	 ae4xWuaqNsimT/ZCMK4G5YbyAIHQi1gSpN125jkFeLl9h8ZwYh7UQmkb1xgRYW1Ziu2du
	 paJV1XvlNtt21GWDWyy35CnQUSkdW5U2wWxjGxIGxBIaZeiKU3tJc4puC5kK/TEjRNeGM
	 iyEm/6NVB+OXh10b+AfteQnqqMsy7icFWDH9P36YH9Lt6EOTEHsyrKKL+NpQ7RRni7FvG
	 7yXRUx9OV9Hky0tXPMFqV4jAXKnu6uioix6Xcuie2m0YC0eMO/jIk+38KxbOf5m8VEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
	b=vD6UBYjkE5H0gmlxerSpW/YVjPlxWLvF/SwAeLDJJxdCswuusReiB7od46ZC+xH6DMnX
	 LQPtFqQ8sHmVd1vaJBJMWfO8SItQBumkL6XGjNvshInKBJLnwfvRKTa1DKQRWkv+g24CJ
	 mhkSQPQuGloZN+XfD9gdIZ7fvpORhNg1IbJOVBSWJgiBxCb5oBRa6FO491nDxMSKJf/jY
	 pXSpZ4dcFNkGmNUUGQpjZISmHMZKwnth5S2VjU+INm7df8ku0W2n1foPHUatZ7H82D22a
	 nAEamigWFKziVTCwdj363SvP95QdBEFDAvwCzCeH1XGbQ0ITK7BQeAvcbVKBUmJhS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZjdXQC5y;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FFF606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZjdXQC5y
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1961472c88.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798124637; x=1798729437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
        b=ZjdXQC5yPVcOxjmdMG7NVWJV1xo0rwVlj9qfstCSmSQsnYGMZMp4TUym6rVh+FNc24
         VqbrqH2z4+FbRBbBTdra7KCpmj+LLSW8JtMK9XPAfxPZ/DxeoP8AwTHS1+9UZ98FMHg5
         usWe4NuBWaJrikYNgHtABiqms6VaimrcpjJgCTpoINrXJHWizsmA6fspDcCBz/5Lotsw
         L5LD/DFxjXWPRBKtr9wlhjoZ7Kv6ts4F+inVOnZe2Ba859IvZAD/L5QniikbhYg7HDeB
         FQxLE2N4WBU7gOOUwHmQk7ytVnq1tTcq3sn2Jsw0PlLoLwlViluLfTsqICs2FuYD7q1L
         pWwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124637; x=1798729437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=av7vh2EY2B8LRW3tWKC7hNsvMBK/ZdJ0xjQF2MC3t2I=;
        b=C955ylLaAd0gxK4/PQ/O3THSuzn6sKnNDTpJW4SUqids8wQmJQkKUJ3BHODwSoiT6G
         AcAm0sJtzZfgvb1D0t0mYuRTFFnz5dVO+7RuEzGHVs1VU3mIbBXz4bGDZtFQgFsV5gcy
         8h1LjvKybMqB+1/pfxfkXN2iCr6e2mUAv1LQt+fA+8xryefCoU9tq/Qd8Zo5wkm3/KDP
         cwhXaFTTZU1xp7vJFJki22lyNIVBr4OX3QPlP8SZOIlJH0xOvo3rcW0p0MIx7oIYF1e0
         RW4fWvzlhBjxhZI2TqInQ4KhE2TlGHjahihqIuKZglv9gtDrAjA8ymTE7AXhYB0sHo8X
         WW2A==
X-Forwarded-Encrypted: i=1; AL+hErECazCcMIpL7QRVKtgy+HjPcfqgmiMTtiA1jDLqugLJvOxju9Z0sW4+7SMfl0HOF5PbTDjpjCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM7+wrfFq0GP+F8o4h2I0zWldBT4IRpxrIoVRYa8B8gGLjgyZH
	z1JlC9zlmn/teRc5u4lnLTNMeldlgbsEaazTbSHRa1SdJIwjwsfJ66WWu7TuhJ5AIAE=
X-Gm-Gg: AZFdTZcRvlzo+R5JdfzWSrJ2sASKEMQKy0cVxoB7en7lmampi2slr84X9LuyHkUVrYA
	Wm/GMLZvIrm8Fwm2D/SQdfu31DlpBaffz5IxylZHqRjrwOYPxNwzTZiL1PWQomWFukkLUXfPvF+
	afVJRkr9GXKdLj1sclah6y4f23KoPZO9F5Q9k2iDvl7dDKRrVd7XyLn3RHhPXpEtxPIjK969VgU
	Xl/goFdxBoha+ze6B1pGJqgeToRojBRipk2yno41BYgHA3tbxfE8ZXL7Sy85RtkPAsftcXNn9g6
	t+78lsQGZAfc4045xpu0YAfhlM6RaMwLUievK+G6hZi2zSZ8nhVSE3oYX470pjhHKbzFZENzYDd
	6CXUh/nXKdvYOeTBvfbLmSM9wMlsi7Ah+sP8QKg5f4io3Nm3yKVbswMz7Fo4cSj2pn8Xk90F8bE
	HvLa6M2U6w410jvsxzWz0eYhPjdRal7Md/GBQTdDsLld/rJXFjS0RWMUzNxrQvy5HV5qmgCJrDj
	vttUF8a9hL1mA9325s82KAfZmh2/g/mn7j79TfGlHHmCFGAmDiRp2453jj/bqqLF0wGd67Z66UF
	M32XOjN06xOI3q0czyoC9nq998gMAN4xymVVFMzZ0namPfc2/0XlIi8QNEK7fQN95DW7zuiG0Z5
	9EvxHFWh8gHUiDtlEZMZHYxv1zGGbA7TIm73KrYY3ZdhTaun671TMH4qDBYS0ue8S7smlN2mV
X-Received: by 2002:a05:701b:2304:b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c9b8b325f9mr8768222c88.25.1798124637116;
        Thu, 24 Dec 2026 07:03:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm49501053c88.3.2026.12.24.07.03.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:03:56 -0800 (PST)
Message-ID: <f37b4994-9b6a-4367-b7c6-3118d1ae5c34@kernel.dk>
Date: Thu, 24 Dec 2026 08:03:55 -0700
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
Subject: Re: [PATCH 6.12.y 1/2] io_uring: avoid normal tw intermediate
 fallback
To: Cygnus Qiu <eritque-arcus@ikuyo.dev>, stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, sashal@kernel.org, asml.silence@gmail.com,
 io-uring@vger.kernel.org
References: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261224082720.40000-1-eritque-arcus@ikuyo.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Thanks, I added both of these to my 6.12-stable queue.

-- 
Jens Axboe

