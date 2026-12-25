Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229951;
	b=TPGIz6c+dmoxbpZv+iQWVef2pNQYfCGEVlwkjFzX02xHuVw8n81jnzOMcf3h8fsL1Glk
	 8SZcv0Mc47t3q520h3zAMoP0uofx+VCS21PA4cI4wXjOugLpsDpZ7I4PY4HLjHwlvbjGl
	 xslJbN1sVLXOSg9WUMEEvYy8IfvcmHDXme4hwQnSeOPyOk8kYflUD0lGDbvChKERkvXqJ
	 HjVEu41DOCPNy22j+BUMKS2NYLNxBYm8f+GEnaev4znD404oqJ7/vS0lo5Tk6rvN+66dK
	 edvjAVrNwIcDQDOsWQ4czE5JcVC/X6DpcEoFrxcBNiGOjFDGWLmb3GcJg4OxmzF8D4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
	b=R1IyWa81GkZGpEtPE2q0OxKF597qHHkP6CNqo62KmCfwCuCevKPft5VWE+bPp+OV6kpV
	 aMuFCjT5Odb0MdrELxbnGtdBms8er/VeHoRW9Gx3pvr76M6c5hVW955UrQJCrI6XznweK
	 thnGb15p6NffYEi0DyREpZXalTl2uDBIN49jyYoTSgcdgEDiE+wRWg56XcJiRm9xkYw1H
	 jWnAUwQzTmvIW6KKKndAgkKaUPbmw4EgpqTuQ5Ta/JGluEX6PfgXdvB7O9eJpo4TS96AJ
	 m3h1gJVn+oAPdT7MW7+YgAONNMk5Itbqh8fPhZvQd5kqwjTmapikfuDTd4qi1HZD7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDA5606A321
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDA5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d1f92f073so1132563eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798229949; x=1798834749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=tx9+UZ1Y44L+5H682gn5sbPI7f87nkxECGJhNRN5pFplzNbAs//AxP+0jAAJ4mdeDB
         cBshuwSWWhqiQqFD2XeikuqfzhfKRgQgYC9eGDhyOnKuU+3K1OT2XMtZwjToQdlR4jfF
         kPv934h24CQPcIu/h1nizR8rzPzd0irRRb/DtXLlqc9w+txsIUJDzaI3Y6Ky4FVMy0UH
         0C2Ah0TSjBPfx7r6ecGM6vLLZpNTUpRzXuY7jFHL6igfZPf2vajN7fa/OMJDO2kI2TUk
         mUnn3DjDbvv2sAesc/okVDKjVgf0fqnZkb2pl7RWyyEAG6MCPMTzkFaPZVaTF9a9FrjL
         3/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229949; x=1798834749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=W4Iaud/vV0eTBmeTDgIKh+xGeb7/8O6fEbCo98yqyyWPX9VgXcc7wxvyHTtiqXSiB2
         iEWfJ2ag3V8xDmFn24pxTrcSiv8Gl14y+2LN8eQzgbg0usXhEMtl2yyduiYNFHH9x0v6
         B3teO94k2bx4pk1Mo5ZEzR0drnzX+rYnxRjrzkC09m9kXT5/kDKEmAkuqyPHS3CrwxPH
         3bPtT4DCKAtLHhNq6NbpFpi+viQ339dsqNkPqORy972cPhTbs8mfPnWAXT32/rE6EmI7
         pD86k8iMgnPtCvddVJcSWKSREGKy7emLkfOCmn6nOxB/Zf2bpfyfjtpogFMVZlEYcBQZ
         9rrw==
X-Forwarded-Encrypted: i=1; AL+hErGJ6Lg3zrxhIQ0RWbq03qrKNmPgWKDCpDCqZYNC1yTyMGj1NBtsxlQhDsT75Z3JOC6gfnWTnvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGLz3wnD5VsEr2DN6QeuHVtwUCaq3VkLnBwswGB3IeOPD1TTgm
	vASsERnpVAzq5Lsmc5qvdxN9eC85VZXY3dsd5Rbh2xEGj2nY16BMCzNUwBlMmPSmAnk=
X-Gm-Gg: AZFdTZdMTyByww5zuv9y2JD4VQPsy2wKeCjMmgXTDmbUlI2tQ7zP6AkI3e/yaUcQDU1
	tuHkyelXwcqybyh5YV+oYrKT8ucMxQJgTUm2YXHFCM10ky3TQzQmpxUCFBSNV9F4UE8b7K5Xk4J
	0EVQ1Wy4EM7BCCT4rq+XSr8GIb0PJqrJAkRfYRalFNxXPyapF/H8ybAott4E3GBGvNQairCq4Kj
	cXqJBBgklGoe3i3nD1Kcyv/oQ6HKdDjc0UQjBYY5ySZKU4DmfuZVJqxwQHW1dl0U7uFsU+3hmRN
	7SMeqiJ87BkZm70izZb2hI1PS3wchiCRYFSbK/YyyP5QMsjjqpN6IMTG6zlytdT67d7op4BWxRG
	VGLM9G5x0wdOrzASGzhVf51U+QiEQMhMqSS5UGgilMLZciakY+d4SuqlRxVF6f1XW2suNlnQt6y
	cPoRxoYEcPPSXsBGugp9TsjnXpmZW1B7U/J4Lmm0ZNF8pRQlo1Uas/dhV790FiFYRz1x99WHFT4
	TwTZ//FWiGRMhl50Yd8LlWfwyRN5Emzb6qfTNwP3OeXLPRS85D7Cfbn9rvuFvvYW1K6DB1MfIEb
	V02ID0p9MtRjaa1vawKr2WvZVfv298nk5WfyTmUwTJoSxlWpg31njKCPN1E/4dB6Wkzz+5PP+0j
	H6G7HvdLteoSG1h+Mj2udMjFpUafvwSgFxZZDaX8QHZlbbWgCtc7kjGftwU9JA7stLKbDSzTr9e
	Ht/P2lvLjd59QpSB/vJA==
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr13595402eec.0.1798229949157;
        Fri, 25 Dec 2026 12:19:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm12166616eec.14.2026.12.25.12.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:19:08 -0800 (PST)
Message-ID: <04c2b2f2-5120-4b92-8b7d-e63b3184009e@kernel.dk>
Date: Fri, 25 Dec 2026 13:19:07 -0700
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
Subject: Re: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>, Bart Van Assche <bvanassche@acm.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I keep telling people this, DO NOT respin and repost so soon. Let it
simmer for a day in case other people have commits, don't knee jerk
react to a review and repost.

-- 
Jens Axboe
