Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224518;
	b=G9+v01yaKzb7N5rIUlp7cjlzUzXX3S7llTYk4SwIIPZ+MIyz//JGWUMnmL5wLXsXJ8n8
	 Zkva0r6XPMbtDK9GXFMME83gtuyBOobH/bpMx8Q+T1Bxkpgo9Y03cvHVCLsg47lWRbpF9
	 VPI/iX4e2Lm7wrJc9PrFe6CjQza1YdmmVMPvFnF/hVnobPxlm9aDr5MVIxCgWzpKu8mR9
	 PNBF5qOvckuBxYIHfRTYb3VeYLCr69j72m7n4xWJiHwJz/MuXTpPGJ2SwSjo8gSd0QzHY
	 h9zfQEq9LCy132tiiqTc4sR/In+TFTMkK/sLFL9eRnyWNF3pdpiFDIoxBlMQj7Fx03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224518;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q1sj770ZiezE5eIMBIgrbYxePqew7ya5vOkK9hQMXfY=;
	b=K5p99qOAC068r3Bf16wv7f8NEnaool0o0BvUs4+mnexGlgZWMvF1afzF/OfV2Hy6LiTL
	 eVq5LI/G58s4shP8qR3BpC73aWSycF/PFWstUBGIW5feCF2cxfTjbkpojIAKB3vbHgoLx
	 aCE8cs3waI2ysMm6KK5fnkqfI1RbmZiF+Gv0DW9vRPNqCr4amycQAYpe1KVE30Jbgori9
	 l0YBv9vFx3zNQ9z4K6ZNi/pldY6zbzvKeLi65ooNoGp/QNvFWJsFtFeiXBl9t4FgiOOcG
	 9vfr0xa7x3gkvqwOJeJg+Mp7jATXdDUx/19Nn+LMIY/cKOvNfUmZ7rgh/YhDEuWYa4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJtPFP4P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0EA606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJtPFP4P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAB51F00896;
	Wed,  2 Dec 2026 15:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224518;
	bh=q1sj770ZiezE5eIMBIgrbYxePqew7ya5vOkK9hQMXfY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iJtPFP4PTt8CIn+MMebbjdxZd4QyQ4FdIvQDmBfGsNAmZUnJ1trYxNqNGwNIOcFGW
	 ODmotPIMZXwwFfNIxHkm1m2kz34iJ6MJdRBZmRWVnRzD2QrOTTyin+bHyWUvN5sKiJ
	 lruGbEvuPqscqXDGuHZWX+A57QPJSQnEm576V+XLqYV4ednfE9oLQULUy656PmeIze
	 tRPnTHBVXSKiu1MqNDHobLO0hkLAgbkXl7iTmQXLi5O7xUGVPa64MxJSkjiZpk3uxZ
	 WdfNfZYcVy4hWGAlRoa53v5+05X3A4LVs2a7Yy7PFZpnIbNb938auZebFerD6IT6Ef
	 4QJ7sRQcAP/BA==
Message-ID: <e088d36a-c052-4c8b-8070-8e7d938c3e79@kernel.org>
Date: Wed, 2 Dec 2026 16:15:12 +0100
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
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
 "vbabka@kernel.org" <vbabka@kernel.org>,
 "liam@infradead.org" <liam@infradead.org>, "mhocko@suse.com"
 <mhocko@suse.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
 "rppt@kernel.org" <rppt@kernel.org>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
 <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
 <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
 <e71d7f218084f3db77881856740a7b2186ed0520.camel@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <e71d7f218084f3db77881856740a7b2186ed0520.camel@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

>>> Now it probably doesn't make sense to address this issue as -stable
>>> patch only, because these macros would probably cause issues again
>>> and again until converted, that's why "master" commit. 
>>
>> If no build in mainline is broken, why should we care and why would it "cause
>> issues again"?
> 
> Because a macro disguised as a function ignores most of its arguments
> and causes warnings at perfectly valid call-sites and even worse, not
> when original developers build with CONFIG_MMU_NOTIFIER, but after
> the code has been merged and being built elsewhere without
> CONFIG_MMU_NOTIFIER?

We do that all of the time, and we fix it when it's a real problem upstream.

I'm happy with having this as a cleanup (if you switch to two-tab indent ons
econd parameter line etc).

But it will neither carry a Fixes: or stable.

Because that's a stable-only issue.

You can then send a backport request for that commit once it's upstream.

-- 
Cheers,

David
