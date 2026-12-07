Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664600;
	b=4HGwlglqpwgfARGU03mVAD0J68dHd5hnfXA1LmxTUhxbNApdncuaYmEnZN/SHXswxVsg
	 +6lh62FVwiSWfzU7Lrce/sBeGuWe76J0eFVnGvxvsbEbv7aTXooKWpBFRb5RJDNlnXCpG
	 AeiSCOFpv4smvGyoh47zRVwPuO/2ThNrKUMddLc51CytUfbqPhBZvYBFlSWm0/k1fTWwu
	 2puXAkPyfMbQRrWCoU5eV1HNqBgLRXbR6QI/Pe7UxZPjJ8k2Bg9r6GT/XgTi0W+ozaKJz
	 mA0k19bOikF3j8noyLjvkHuaz6TDhH/HeSpTWTG2eaN7psTwG19iYcN585Rg/mdH8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
	b=LlsEErc+OTYPa2+QG+6kTnd/AMCv2MrVkdU+6RMAeGfe2YUWff6d2++yPRj3ai3rGdJV
	 mDxfBMO/LJ566qtgI+BwVa5b1SfRsZA+h/DLoje+A9DR8CaRiw5HAplbCNOPO3Q9HbGcX
	 USkkjGN1cRf0szECrxzw40y//1pZHJCUfkI5pHUZILNI5gp/ajujZ+VATJj9qTwRZAgCX
	 i0ANo8/Q89n+6OUctASJv0vbiawSnTIhbDlHP3esIedbBwgjtftqoMV/2DMYudObNoUaQ
	 dbJ6BkfOblUm54dUYvG1obrC9ja2zDMQ0+b6p0CHWTXrJYV1YKdBaw/wUqs96cQBKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC1E606A33A
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DC1E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=etO7zzUv
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so5721332eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796664599; x=1797269399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=etO7zzUvrX5IZYGSUft2ZbZOqiVJceGpfd+qAi3JFLj5e5kUEy0RdhoxQQAGHGml9I
         gu2ylqfSDAvMT+ViwcaYN5X+d9wNdHmTqru9jHWogmwbY8F7iHw1/tYn7qnT84l9Q8eG
         xF4QEdzVZxOCQRtfizxjmYmu2f1mSQeopn7L9PgSgvIsNJjqxOVQqN6RV1UhwyLat5qz
         ttkux9I1JPG3xylpxFANk9ElPU4IBBSa1902TYOwSH6eSlXbeWHlN7sPjzBffgW7B+xm
         9Gpi00QV1ABb6R2PUseM4F+0jb2YwicZm/yPQ4wropqa7y37OgHm+xnKkFVYlBYALLWZ
         NXBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664599; x=1797269399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sVDSxy8m6CmIg2rsuwjROa2FjasVCEQHKK1tQkP91xE=;
        b=YE8FxoiVPUNYGVX6iN/1cY/k6S36ID5B2jPPvwggNxCN5cmsNJGMUKn4vSRsPOZLhe
         o8km+8a/Q6nmiW2w3PT51JAnUGP+rNdVo62C3az5xKm5DxcAqyNRvkluzfc6gbQ95P05
         7ihFuq6Yqz+IfGDVaKJr5XvDp0oBEkZThP8K8fxEDoLlDPaJy56KWnXxV4k7XmyII4jX
         o//9UFY7L31y6LTWIV6f71ji9RPQztAp2QVSSTew9oIOmDNHdfSC5SbBRylfTqLj2Fdi
         nlD0uDLAKeudAM70jrVk6oWh4/nInlKVPKyB7fi3NgvYy13lVdq0f4YYeOpzUJ8BbWyX
         UDJQ==
X-Forwarded-Encrypted: i=1; AL+hErEUUkA1FhLQiq4CI+ajVKJaub535uBi+nzNjy7OM5XGk6F5rc5NCxc5vkONSIVW3DpB2rc40CQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l/EI1L+I4d8YW6yVl/l43KXexBFsgIhOXAlOvOgp3Uzo2a2lJ
	Ba3I0OVYgWAjK9MyJNG6Xa1zGtL9GqDZqgyvNIH5bEPP+/Rj2tJDljehkfZFVycin08=
X-Gm-Gg: AZFdTZf6QgziH9sW3quyMVTMJQffMZpmWe4cKuRp8IONv6C11KEJsVKg7nxMysMkjT2
	fNmSnpZm0JXyi+aWaBz0m7QhiYobAzlEAGFUlfibiVM2numwlQTJYlmljWL4Tq8qdI+rA6Og5Mq
	K6fZBUGg6Ojf2Pngs17xJ24X1n58nCimtFAxneZvsE4nTnVODfzyaVJF/ASkJEthdHdUGTZ6rwM
	dBHz7mnhiEZiwsb5siyQYwlcnirF3kF3Q8Lz/NGcXnBohcbuq7eaIIBZj5dv/QMwc1Td5FdP1Ly
	Lt65yWl7EHbQ6dHkAyqVxbHrHBN2JpsB6yW/6mka0RdRnnjD1BEIYdOLppxcaSj4q9ofQNEs1mh
	DIEZJKQBgEB0bUUUEj0n5i2zzxcvxsFEdW6eN9qMwUNYqReFLpojvVpBRQ5wIFKcYazKpu6nj8c
	91b6N0NTcwcawv+bnd6WyH2G0WVfmXFuvPk3Mwml2jDNkvKeZ2YeTNt1NU+QppwjBth42q6+7pr
	1TjEwaxJQ0fCj81N8g5kQC6zzJdPk927IQF0RXEqGq1m0k+M30Pr7rhSZP4E5BMWH7f3DLT9Uzq
	hQpfetBxlo0hbbY08df6v8SPRXXwNKLi9ggLmQ+RGQJkxAQKd3hC4bQ2Cg75eRevAXl5aIt4ZJf
	zjIp9+KUH93i3HvgWT8ECTnv7CVEcHD5Tv5vfd9Sv+YpQk3Q=
X-Received: by 2002:a05:7301:d819:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-38752173510mr11774813eec.38.1796664598954;
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm46203745eec.23.2026.12.07.09.29.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:29:58 -0800 (PST)
Message-ID: <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
Date: Mon, 7 Dec 2026 10:29:57 -0700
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Juanlu Herrero <juanlu@fastmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 10:25 AM, Juanlu Herrero wrote:
> Hi Jens, Pavel,
> 
> A gentle ping on this patch. Is there any additional testing or info I
> can give to help with the review?

Queued up now! Fixes looked wrong to me, I changed it to:

Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")

-- 
Jens Axboe
