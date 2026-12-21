Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889846;
	b=rtGmi2LJG5dLRXhr2onfG+b9ubPb7d2FHRYHhgircrnpmDi53dwTXjZfZu2uQ3ucRBYU
	 ivc3V//bR0nOIpK428kJtFN2NiNQK2yjURuzX0xGWUeNzAfQjBVmSkeY+Bm+FkOlsbBC5
	 jaj+S1qYQ1JjCgfhQKaKdGa55AJGczwbEkwp/8XzMiFu/kE/JelUM2leEyJOp9RfAFLaN
	 dCCLEgtCrR85kC/+HaurKOkVRRrLoJ74tr2VVnzMrbHZVY2dzA+DdA/KmKz8OTqAMCmZ4
	 aTK26cLBTU/DialH0aFaa8pSwml0Qwey5XaDvItOCFtp+ndKOvT7s5bLdeL4DvLPH4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
	b=fDDXNPS+IkLpi8MGoEpLg+BULC7/jSKAMmfgx36/qGSV2Y7hufVnZC44XVFn2OTY8ESI
	 k5LYDXQ0f2EyrQUbNMIkdFt7V88v/g+JWZ+LIYO7FBZfsQwNU5flR0HWhloaTM6wmKhQ6
	 YytWFdSfsStjVDBimQn39q5xCjf63XeCXa5tcLuvUiTvjhGlcSUVJ71B86WvQ+4dE5OKT
	 DMrDFiqNbXLMTgKN7KZ4QsZICIFTMIpliKLg1/he7x7YBb5QzNeEQkCxXVFT7JffY7kYb
	 +9gEt6H2jU0KLyWqY+vOKIg3nEMcKbZCAzu4nmUSjHovhDhV1f19GJltVl1rt/2WAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/9Ozw+s";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D075606A330
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D075606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/9Ozw+s
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso75919f8f.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889844; x=1798494644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=x/9Ozw+s536pqp7czZ8VF+C2e9EJJd0adTNr3cJgA6MobjY+v7LodQuv4Wwlg8HW6o
         qDMmO0/lvYa3XHq6rzdHS+qfyzKpB3xy/Csq60zYlYN0I4YgKgGIbV8nDDiqee2JGOjl
         c0UrC698iKRqyb/x90j6QCeksUFVdwdB5R7vCOez7ASapMIW2ORT3rLGPaAsC7uUvAKe
         do7ojXSbI84w8RQoz7ScVOYJ7w2DZmnsf+s5uaFWDkaYC2+OEtG1K9T/93eN3c3BlNIa
         XGhnDB8huGZi+bDf3u0Ko/EI7j4MU3CFU+QtZHT2POZr15YeH2oAhdXZeMXHsqx6MSqt
         bqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889844; x=1798494644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=ba3XvLhJ3tpFLJPkqULSAErFQETqulrhYgptCQg+X5j4F+dAV+yQeVF3tyx5LYZcbE
         nSA9gf1F93Cy4HQedgFndx10sUGYemwS6AOBOOiRJ1EZr/iGrLrPgsSMwAbrH8nlGG+U
         sAr6dr+fmHcEIjsXu8EAWQWrIFkOVTa6bmRC1uYQkDnnOm9wp8kDDePZX+xzDR9N1YLW
         LJsmQWSIV8GRqNFUKsPsKx3l8TSf8hS4ryE+iRmrGT5eL+8trr0tFEyQEDU0iyTdVxj0
         bP90JQrTEg1h5oS4g33R/aHqF1ZnO/U6CwFJy6hZ5QSenA6Re8DBg6wPX5xWiX0ZnQy1
         EDrw==
X-Forwarded-Encrypted: i=1; AL+hErE8yikgvHbz1rrSB2cnlriIcgeS5XaD7A14qzZI4qsDF1RDH5AJfcd/gXihB5yF58ifT/ocQhY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa5dR8FO2Ad3WsqVlkrXMVTd9SfjrXcYDkevh4Uank8+rnxRMg
	l9ZwFQG5Q1jwhd7CAdluqIehZGs43GQNySvQYfJ89S/Bg9C2gxoCKUkR
X-Gm-Gg: AZFdTZefvQb24pfR23OHDmH/+CNpjHk4CrfHHw65orYgJr+/lUZJEJxpNcOzZQN+Vt+
	HEMiVWNil7KIob752ftUNM8ZRDYFKYBxaoeE2yrLjtp6IBrzFFvPPHwOI/4gxhExtrCOzx/Z2Lv
	UKhBkRFJ0d3ChEeAX0KJKguB21h4DwS2BrWaEs8eIPk1wsoQCpIp6YQtF+FLZHrwGjIixV2gGgx
	WpyyJC6Bb4SXfZQhf2++lPxJDim3EGyH/RADCTgslPVOQnza64VlJU1NbjdrgG3Rf6O0toI1qbX
	dge3bIi/hPVyNNduN8IfPeaVCiJkfMBx5Vyks3oY7kGxUvjPZ3qGJt6VOgW1xdMaFfaqe8+CTfM
	oMLvYC0iRb7O2A8Evm310/JJnlFeyPTqGhFYTK/rWFffbPq2QPgQZpug+CsY4k1aQwUZMCL+GY8
	l0lRqEe1i4SdiAm22t/vaPDd3kdv0xc398oTVDGmDiY6OCOENmFzG3oICtbr8RkudXO7HulZJx1
	qELk+iCpn9ZAgJUKwFgy5rRVLEegxkfuAHA2ct3YJXntUCmIZ9+3314t9gc+teO7Gidvt1hH76W
	P/0VAFqiKo53ZFHxhfE8WIyYppVdcCXC3NlIHRo1cPDzo8FAvu8yEK7L6AV1+EplX5C7jQrEnzb
	xGzOL/jjOYNmyLEXT3wzdupnLpDvGd6f/o2OWMBPHAMdO8/Oi6UA1rP9kMp/+QcSRrSDz7o7evP
	cgvd1W9TfwZ/6PdAT4cGXhSYfi
X-Received: by 2002:a5d:5f92:0:b0:4ee:f7d9:359d with SMTP id ffacd0b85a97d-4f005e12132mr21616f8f.18.1797889844348;
        Mon, 21 Dec 2026 13:50:44 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm21191102f8f.53.2026.12.21.13.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:50:43 -0800 (PST)
Message-ID: <1f8c6890-9a36-4458-833e-2cacea58c30f@gmail.com>
Date: Mon, 21 Dec 2026 21:50:41 +0000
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
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
 <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
 <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Juanlu,

On 12/15/26 02:02, Juanlu Herrero wrote:
> On Fri, Dec 11, 2026 at 01:16:20PM +0000, Pavel Begunkov wrote:
>> On 12/7/26 17:29, Jens Axboe wrote:
>>> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>>>> Hi Jens, Pavel,
>>>>
>>>> A gentle ping on this patch. Is there any additional testing or info I
>>>> can give to help with the review?
>>>
>>> Queued up now! Fixes looked wrong to me, I changed it to:
>>>
>>> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
>>
>> Let's not change user behaviour without properly assessing it first,
>> please. It doesn't fix 825f2764919f, the very same commit explicitly
>> says that it's a user's responsibility to kick the queue.
>>
>> Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
>> enhancement? I had plans to improve NODEV, but for now it's a testing
>> feature, and it's better to avoid changing it in a way that might
>> complicate optimisations for the zero-copy path. I'm not strictly
>> against the change, but I wonder what's your use case or issue.
>>
>> -- 
>> Pavel Begunkov
>>
> 
> Hi Pavel,
> 
> Yeah we have seen this in the wild. We have an application that has a
> fast and slow paths. The fast path uses zero-copy for large payloads and
> the slow ones for smaller ones leverages the copy-fallback case. On the

Hmm, so the traffic / sockets with small payloads are not steered to the zcrx
queue? I wonder, why not use non-zcrx requests for them? And have you
tried pushing buffers with ZCRX_CTRL_FLUSH_RQ? E.g. opportunistically or
after ENOMEM?

> way back from the delivery, every buff handed back, ends in the refill
> queue and nothing is promoting said queues to the freelist so the
> enomems keep coming. I used NODEV as a testing vehicle primarily.

Gotcha

> Happy
> to re-work the solution to leave things in a better state!

My main concern is that the request path is stricter compared to the "register"
syscall in terms of sleeping, and it might be helpful to be able to synchronise
the refill queue access in a smarter way than blocking napi on a spin lock.
I'd say copy-fallback is a bad match for this scenario, whether refilling is
worked around or not. We can probably find a nicer solution with designated
areas / queues, which would be helpful for other cases as well, but it
might depend on the questions above.

-- 
Pavel Begunkov

