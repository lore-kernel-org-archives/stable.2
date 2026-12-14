Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257172;
	b=KOdeYqKsUOEvOEd2NjnZnFLomEd1ve5cdmmh8ialvSKTwXIMF7bh4GiXVVOUWOE/quef
	 tHtyrJruJA0MY+jPmnR3V2aAnVCunJiiqVcqldtzgnC/LGcfiHAAdSD2dAkL/tgu6KpEZ
	 kpEUQLFLnYBYle3xRKOpUIYmvuU5D59vwkk+oP6b3VCTEI0ELhInQspN7beTaXaGBDMbQ
	 hK2kRJaDEEzcjFNL3zZQ6CkrgMltmoiHWnRTjv8JnFMbmWJa8vhjITIlGLtgZZ2zQn0J4
	 BaH2uGh8Y6DI1ctSCrPGzIzEMwlOsBxJAu2gg9QOukJIAtZlTXj2AOhSU+3MkYwfFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
	b=GqzaebHBgfes1EtZv2tIVdSkITPrAdK+OIPCgw53bG0tNUj3abfYujtYEuw3rA60ROOe
	 Hpk9ZPun9v111CZjWfxUn6/sBx398aAFrhQe9VMysM0mxRCAkyjV29lz9UOPC4d69asYa
	 8WTtnwQA1Qeby1o3qDNG44PewkX+fH9sMR+o21VNMVnp0EcTEOXEFGHT2DxlRo99tsDX1
	 TeOOtGK9zuED4RtGupV2kKPHE6EAOvO6ck5izoXjURIp6A8xb7ecpY/L9AlA1r6d9n6NY
	 h+Lt6R2gcJ1nToZXiOBcBGmbufEPPMJh6Hf/9+TVC0tAJYHVdismnIaqLp3S492evXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OAq87Ya1;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBAC606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OAq87Ya1
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1533924eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797257169; x=1797861969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
        b=OAq87Ya1iQlaYCdv+TFQqRYWdKjKnyQrXKrBnriFzm5269G1Yh9OABTE0XV7is4Nkl
         wCsB4p52/QebgY4UANl963FdxgLkqRmOW9Hg4p9WJJC0T8IIg/D50rZuj9OdBc35wz7t
         eSt1JLvpDLpxSVmXyDoJq67knNdgbgIDFEnF+OdpBVux27Ie9OPkY4GlYjnUlsc4mGnv
         GHr4ZRIAH3o3sOZDrGfXZaEJVKDHrriKAg+2P9IAC7Z2MwKcnlO8LHsFmcedA22Im5EF
         9ZfpChSm+uUJ1dyoudNJ4UPq1gumihTppNr7IKNHfRPqcTE4xiBFawejcGSBpLx4fnLX
         /Q5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257169; x=1797861969;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6M8HjGx0C0vLEXKe9lCzjhljbvigd7wAm8CcX3GMdo=;
        b=oLFwkbJ8mHcjAUyySHsaP/WWp8Y0OXBSIBnp1jEzqfy5i0y02NI22UJLa4AxA4v7ff
         TbEgjcY4yz6RNyXA0hh+l68eAC+laDMvOgl3BDJtpBcCy9D7DTUZCTbYHWAgLWnkOyS7
         XzaH8gcyCETHBADbAWZn0jPfHfLrzXkHt6Bo9PZQ4lIXCNFvdFXdRf3UDsuXcVJdtmX8
         83VK8GhiaZenfGVYqsT2+8pGQra2Z/9yqGP1PEJquZXv50s+y4/KHlgCGWb5mQhFZrRJ
         dl8GBHFjMqmkTjgEAWQIQQYnQv6XNjiVlZpe+VX+09HeuSeqJxtZBkE44ORU6A4w9N5x
         Ep4w==
X-Gm-Message-State: AB4q+uHPSXyj+rf/TctGAZnt4s7R0joM6zZaegllVskh8ceohJNICghw
	zPmWmpUV3CALa9nF6OTDKNFVwPmRD4vJlmmIvtxgshviy1SVXmQchIP3dTEGHpCoR04=
X-Gm-Gg: AZFdTZct9+RoAMjqCeWIwvVYSB/qNVMy3/79gpgSqnxwLvBVzS2zZcXenTeA4ojR4+O
	SUYIRnNJSlYE4Q1O2rpKBalpkz2gMDSxg6r2xwXjYfP8e7uSnvAJxCG/JDmddwPBeB2o32lvnOQ
	dIBiXgb2epbNmuLVWX5w2Nj9flsyL4XRVaL0yITtZ3/EGv8opqW5iblujdL5iG6HXf+LluCbS2V
	pnp0dz458xOX9OHhbbXTBeOtT43ukNzn+WMNR+AeH2JsV/cV5hJH9SdVQuZcRzEXLkNe2R+0vBw
	yoTlGSaeIwePHwG/ceXctrOBj1IXvADBlyDf8vQdTfJR2ujfpUxkhkQiDELTn/hA5+iAfD4EzEc
	m8pyY/pZ7U9AVpRSUC0zzRIqddXZ2w2q33QMVcaesS9wZDMwQBrIfSt6A/2efQT9/J/SC6OCLun
	dPBNCT8ud5hn5Hb2Vlxj9xtK5xftNqjHNhJMod/D9dKuFkNDc41wVwUTy6D9w0uxRKAgSeNBg1B
	QZmdLrCUhz0bECo/ZtsYfRWvFIh+laUv1bpcpjxbQ1SstuW9s2/GdO9nBnyYMFAEOCYIKBOqNO1
	mCDNXWYDOOVLPzr2Xa9MctSfe/ZfUMHewhoRc843oG3CvQiv0gNX3MUvXzOXzQebg4mMJWcZghz
	ehP8QN4f/DH21f1vov+lEl2KG3xAYOnV9AqMIAke483sFNN62
X-Received: by 2002:a05:7300:fd03:b0:386:95e7:8497 with SMTP id 5a478bee46e88-389f644dcb5mr8813900eec.28.1797257169125;
        Mon, 14 Dec 2026 06:06:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aaae1sm30870019eec.10.2026.12.14.06.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:06:08 -0800 (PST)
Message-ID: <06ab693c-9446-4699-a7ad-5b101cfdffbc@kernel.dk>
Date: Mon, 14 Dec 2026 07:06:07 -0700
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
Subject: Re: [PATCH 6.1.y 0/1] io_uring fixes for 6.1-stable
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
References: <20261213220318.2619562-1-axboe@kernel.dk>
 <2026121432-herald-maker-bb31@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121432-herald-maker-bb31@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 4:06 AM, Greg KH wrote:
> On Sun, Dec 13, 2026 at 10:03:17PM +0000, Jens Axboe wrote:
>> Hi Greg,
>>
>> Here is 1 io_uring fix for 6.1-stable. It went to Linus in
>> io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
>> 'io_uring-7.4-20261210' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
>>
>> The patch applies on top of v6.1.194 plus queue-6.1 at stable-queue
>> commit 9b23eebc5a2d. It also applies to v6.1.194 alone.
>>
>> The patch needed no changes, it is the upstream commit as it is.
>>
>> Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
>> in KVM guests with PROVE_LOCKING on two kernels: v6.1.194, and v6.1.194
>> plus this patch and the io_uring patches in queue-6.1, except
>> "io_uring/io-wq: apply the current cpuset to new workers", which the
>> tested tree did not have. The patched kernel fails exactly the tests
>> that v6.1.194 fails (napi-test times out; cancel-fd-userdata,
>> io-wq-unused-exit, poll, poll-mshot-wake, send-zerocopy and timestamp
>> fail), all from the test environment. No WARNING, BUG, lockdep or KASAN
>> report in dmesg on either kernel. io_uring/ builds without warnings on
>> v6.1.194 plus all of queue-6.1 plus this patch.
>>
>> CVE assessment, by the io_uring maintainer:
>>
>> Should get a CVE:
>>   1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
>>       the SQPOLL loop
>>
>> Jens Axboe (1):
>>   io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
>>     loop
>>
>>  io_uring/sqpoll.c | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> -- 
>> 2.55.0
>>
>>
> 
> All patch queues now applied, thanks!

Thanks Greg!

-- 
Jens Axboe

