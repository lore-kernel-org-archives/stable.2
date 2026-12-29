Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583318;
	b=z3tthXRI0OyHMt8YAC8iuPdLax/Fop94kXZnxyXKee/royF43p1U72iIgvInActOLeFY
	 I5l3MkKD6qBxaUf/CaEQCVqC9MKExIOYwG85IAY3sKEMHLK5QOfMv4UcWMjW5MnxyKsow
	 4l5ToKZLg//elra7l/3SkzsxyCYiaWIVcbNoZV8wxPAdg4yDJwBAFvERc9ifQq+wazv3Z
	 1HpKguEjHg26TUj1429ZwMQ0s+m+HPt2oS1Z6refciIs8BzPfUsUZmLcqkQgfxWItTP1V
	 edAdBPFe3ZJS8ad374MWNJxiBpwayAaqt09nuv2vupVq3GHyjWIXr1C2s93z+pTQ8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
	b=hTn7A9UTGCB1y2WUHnOwI3Jk1wCit3EscentgcpDGBxraVGQ0K9Casl9+pQU4sIO9zfp
	 xq+O6V6SNXO9n0BpKt6JQfodazSDJkvLPPqDDTqZ9vkWhbahNYMumBesoq5YzcFTCE4Q9
	 d/YYoXGNdwifC2idkrCiRgExxU+1qRDYRDm0a7TpnTUSMS97ez8cAsAUTNaIDbGStcNBV
	 l3qYbHmPUyL2Z9+pZBBMWzrwwgd9yjZq7LZlxaJCX9ppN5v9NZufdnd0I8izwaO9IzRJ+
	 0wyUlhgA6cMtx1/pVv7eK2ZluqGjvUl4cp23rv8zDZtIy+qjb+krEY8JpHerP72iTmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MtQFJiPD;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22126606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22126606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MtQFJiPD
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so11158329eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798583317; x=1799188117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
        b=MtQFJiPDzinATowh28ofQWEzCshHKXa2lqUsqluk7Tt1FgptsO9wB8/qiAvmhpenhS
         iS1HPOST3SGjwbvRXTwRdo/Rp+lkLba11U/yVWXUOONwBbkha8Hbx7wZEDOPPXNarmZt
         Rn/NUwDTWaEqoRBl5sRYh2ZxN340B73W1Q+nZ87RGjzGgxkjtA499fAnVa7GG4UcihPN
         /zVLjPKJ5g4gBR5kwiFjs0on0ywEdhlsvfqq5+rnogHjznSOQxTREVDkDn0X13K9IwcL
         gV2vzEd6Kxi75+/Q6b1Bv1pV7xx7J8vE6FHn/QO4d7Tni7rABGbEoaqjiBtx9WNfgGss
         IABQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583317; x=1799188117;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hESRcpuEcmmYGDZWiwyA247bZXFGCIn/K03lRPhs5g=;
        b=P3d012PAwartvMgg9Rlz1VHlL1wYru3hgaQUNcTI7xOi7/4diLdrbgNWZabV5+5jg9
         GyytCVMNx1MWruLhVUQZN4w5vfoPi/3B92dGIzi/P5wD99iwRF+jLjoLuD4UIsB3adoj
         cMrKO2ILr9yWJf+NeOU8XG+eAk7Mh4zewVbczHrlvduj5F6/7YYGOwg7r/c7MrQQuRPQ
         p4gBvi2HEt086ALyWUtpPO21u8XAJE1YA/S7XShkPH6K6OAhmbPKXtBdc6naav5YS8Ad
         R5kVU4/EfinYt+mXK/Etj+s62w9bukykov0erqUqfCxY+H5Dqvyyhxc5Ncyq+FSowRL2
         Si7A==
X-Forwarded-Encrypted: i=1; AL+hErFo7VlBoMoqn1C4gg408YLGw+w1xLZ2zdthoP3SK4jOVMjaJeZyzKW77tfYSFE4fKZMJ85Qpo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEii1UmyAQ+itLkG8tMGo9tTqlP2icQynPToCf9r64AxLmnD46c
	QgrhPnMWlHM5NqGP21k74EXAOBH2RMXPmb9InjF4fHYo/pGevFzOStCZmMcqCpiRPO1bnQ+69BH
	6kSTMuq4=
X-Gm-Gg: AZFdTZe1iVzvhmyPtDbSSI5/O9KXb9ZRAUfiSvzw0xIXFl6fEPRhQ/Q1+Ry88FL0dKU
	A3yFsUcrfjnwrteFXXLXQgPoJZMkvyVjp2DpXigCnaO6bOqLbvhuBP4TBfIuzeDc67PcP93UUBk
	79MA/qHvv/9VlHqZrF8VVRSspGDaaLTvOC3ubhwRtkRa/d55iP7ccoXYgnwh9PY5t8RPqTjIGC3
	qwmjT6H9BLSuFuqDcfWblzCa98vpY9NMesCzuCHoUAeWVDXsYk1UN1sKE1bI3wykOhTs3lraMnS
	pvgd7ArGh8RCv/uT3dRAWq09REzvSKRx7g+QEePCUeCDwTb8Ew4YghdlP2f3rXB0Ym9pl+GbPYY
	bY/M6utvKTZtPeXby2Ib2AYWM0MC0PTU4AzNDWAbtuVDpKUpNnscANEZS9UkmTNA/xydylqWIMl
	6C79x8q8dsHnvN7ddBZszpkizyxBjhw+NVJB9TDSOGmmw4bJKZSnympLFM8ooowGrAFpFZnDYUM
	R6tGYr8KN5TKeVF1rOXlWQVHh0piz2rspYf/qLLQvc9/ElreZOEMFW8ivu9sVYNcN5gsSDTMzlN
	QDZsOrcYUr8vOQJA+lEG15E2ZDBwCYZjz6Kes7V+G1v0nKDu/AFXrksuwpSBDW/lo4oG0pZC2yo
	X5Z1SExuQ7uXcp1H7sF13i2eEX9EbDSAKXfvqqXylzHk54iW7xpnqsM9hI1QeMY25RXQEGyf8
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr37898676eec.32.1798583317168;
        Tue, 29 Dec 2026 14:28:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm49241576eec.14.2026.12.29.14.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 14:28:36 -0800 (PST)
Message-ID: <77c0739f-8cd5-45ea-ae88-65b778966f18@kernel.dk>
Date: Tue, 29 Dec 2026 15:28:35 -0700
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
Subject: Re: [PATCH 0/2] io_uring/net: fix MSG_WAITALL receives with MSG_PEEK
 or MSG_TRUNC
To: i@dz.ax
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
References: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261228-iouring-waitall-v1-0-102f3c6ab40c@dz.ax>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Various sashiko findings:

https://sashiko.dev/#/patchset/20261228-iouring-waitall-v1-0-102f3c6ab40c%40dz.ax

-- 
Jens Axboe

