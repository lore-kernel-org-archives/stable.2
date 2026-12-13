Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169676;
	b=Sb33FGzVTHbF41uVk5v/ylmKKZYXDl6Ir64pRNS5Gc6hkWK9wiVIWb4a5PxYwxCnNeHi
	 EydT+HkdT4kBY9U72DBdWz9Jzn20sVd+/mJ/yxkdeeopfz+JgRHWUf4LQnAbqFV9QzmWq
	 57Zj2j8aLagY+4tkCCtGeLhf9qb/zfFXB9B4mhEZQmIM0M9M4pjxc2aeX9fVm/znc3D8O
	 1ps+q4/HUOJqgMvX6jg6jSQ4UC0TUu9dLlcUNIUpAqnE9Knuy4LZSaXVJspt/cp2B1q3+
	 8saC+qAwVNp2WXSFXp9oY+uVA/Kip0apmJZxom0GA6rHBTL10J7m+Dzbc9v0pZtuA+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169676;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rFpgvE6kh+c6ruUSt+xpetb3ydvI84R34mMRmkLx5XE=;
	b=XwC/4pw5ZqjObPzP4Usb85HwiM3VKk3M9vmtAdoNjw4IItw1MqjPjxHZtOr3arRcnLSQ
	 ujit/BUgGKKlYEwaZ7vFLOd1U9R7fYsiv32DYcss3/AZSmBYPz+zmeLpi7X5Qt0mZxauk
	 yDDjU7bqbfI092d0cFaJeoHtDVtpzMzfUg5e3UgcCZpqCRNbNfgPo/AkysSAJfvZNULcY
	 RETd4DQ99pziC+9Qo1GVhl5ZuFtw5KfO7I/TYyNy2/gTBxkVWLLVAr6wNmFR3EAhSUO1+
	 /4HF1MhU2rW7AeHtYHq+J9Cta6mM7mwMAij/e4ogpNXJ8bzBY31gcmwX0RnIhAXAIsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=1ySzhX7o;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C46606A31D;
	Sun, 13 Dec 2026 13:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=1ySzhX7o
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id E4F1253401EE;
	Sun, 13 Dec 2026 14:47:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797169668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=rFpgvE6kh+c6ruUSt+xpetb3ydvI84R34mMRmkLx5XE=;
	b=1ySzhX7oZDzquRJebjMxc8r1wbl0tfa61CFv8NnN3E5qszWqv53X+smLqkW1wqrGvVEz66
	o1bBvnlVEwyeiEEln33QT2J5gLK7tLeeRp0IXYcwF2cQyxZjybFPeIcu4yezpOXVSqtuhd
	P27FDKbINcqIQFAJCy0nEYmT+fHHZ/o=
Message-ID: <3bb16e58-b636-408f-a546-14613280739d@ixit.cz>
Date: Sun, 13 Dec 2026 14:47:47 +0100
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
Subject: Re: [PATCH] media: qcom: camss: Revert to using sg buffers when IOMMU
 is available
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: bod@kernel.org, Hans de Goede <johannes.goede@oss.qualcomm.com>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Frank Li <Frank.Li@kernel.org>
References: <20261213-contig-buf-fix-v1-1-e9897aa25bad@kernel.org>
 <CAFEp6-27aHtC7JGcx7tp3tOGCuYTTs6DwCRxiQgrRS=gKcfEMA@mail.gmail.com>
 <9cc62b68-e3ad-4997-8e60-a166e1529c68@linaro.org>
 <CAFEp6-0q-gQkvNQDJdG1qmDxRnVCbEwfX5GmCMv4_YoHT0LvTQ@mail.gmail.com>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <CAFEp6-0q-gQkvNQDJdG1qmDxRnVCbEwfX5GmCMv4_YoHT0LvTQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 14:40, Loic Poulain wrote:
[...]>>>
>>> For MMAP buffers iommu_dma_map_sg() happens to produce a
>>> single IOVA range, but nothing enforces it, and for imported DMABUF
>>> there is no contiguity check at all... So a write engine may write in
>>> unassigned memory past the first segment, which I agree is not fatal
>>> for the host in IOMMU case (still a bug from sw perspective).
>>>
>>> So there is a subject here,  rather than switching allocators, we should
>>> keep dma-contig as expected by our hardware, and allow caching.
>>>
>>> My understanding is that we should set q->allow_cache_hints = 1.
>>> This lets userspace request non-coherent (cached) memory at
>>> buf create time with V4L2_MEMORY_FLAG_NON_COHERENT, and
>>> then let it handle the cache maintenance operations.
>>
>> The LLM suggested this to me as it likely did to you but the answer
>> "churn userspace to deal with a bug we introduced in upstream" is wrong.
>>
>> OK reading on a bit I see you don't suggest blocking on that.
> 
> The performance we had was a side effect of relying on an
> unchecked assumption (dma-sg buffers being contiguous), and fixing
> it exposed the cost of coherent buffers. The proper fix is for CAMSS
> to enable allow_cache_hints and for libcamera to request
> non-coherent buffers when the CPU touches the frames.
> 
> But I agree that from the user's perspective this is a real regression,

Hi,

as a user it was very annoying - but not "completely broken" (Snapdragon 845, 
which is 2018 SoC).

Since there isn't a line of people reporting, I would vote for the best 
technical solution with libcamera doing the right thing in userspace, but that's 
just my few cents here.

David

> 
>>
>>>   From a userspace perspective this makes sense, it's up to e.g.
>>> libcamera to know when cache maintenance is needed. For instance,
>>> if the CPU never touches the frame (passed straight to an offline
>>> engine or to the display), there is no point invalidating or
>>> cleaning the cache.
>>
>> Right but landing the change in -next as is requires churning libcamera
>> to unbreak things that work for users right now toda
[...]
