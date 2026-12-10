Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912966;
	b=UHhBB4cWJqCoYKhf5eNiJBgkpOgDvM4ffHNwuZjDtmBMYXd96TOZQahaOjkAbJt4+lT9
	 yqkvoFw6zh6nZVFUvPbXWtl9optIF0xoX1Zy2JVe0w0Tr8wsXemK3g8l2pO/i4jMSZ678
	 nOYEHlMfhw4yfyrB2xomyYbrSTJRAulwOngntHIgJv9IdGZyWuhb3WQVc5Xjn4y4tsuk+
	 SIGJ80YmKIoj0I9AtGuEF7y/Gq0g1IcpCMLgqs7KvlNad0kj98Wc/8Y54mwt+dnjtZiEH
	 R+tMInhDShzp4qhi713zVXBonIc35b9nte9c/VJ/YwpzhlkeSC4Jyi0sXVVTnILd7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
	b=EdLxsg8XCDE6GY4EDiEH3giSwGfr3jn8YJqmiXaTHhY90xNB1+v16yFJTlqIFJ0xuJfQ
	 CI0d8zptj/ubO2XActh5fTJAGPSwVwHLdLMd0F1wmTFZdvicAcLv+Y/oB9350rd2pSpM3
	 0Ua1JAFagGEWDgnP53DIcN/dRD3u9ZDFjk+LGUFhWOJ26cae5p5KufD/D8O4ZVwFda7DK
	 s9NGjYbENAaUcJdbCla1lWp3fkoCXjFFBuhkS2/6p9lIjNRSSt/4ZhDnrw/W8lso6Cm4B
	 yIVayPIsNaBc4NS99/+j2jsLxnUzkHt09ZJH+Y47iVgdySIvuJV5AMQn9OntzLakZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kzCEOFRZ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAD6606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 14:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kzCEOFRZ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so950178c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912965; x=1797517765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
        b=kzCEOFRZwSDePvHtX8b2Rb/6qg2Ob2JyBmob0gBlf4ciQxhtvUXFeEv1HWDQHjtTiZ
         1OXwjwTiqyvXRP5hHNUfwEKXu+pDRA5uoRU8N/UeU+CMjeIIAHUtwZHrmHIqq1eI+Kid
         7+M0dXoFZHoAm4ZfWUlZ7/T2oBS08hnyVUFzvyc2bkDlrtVQ3sYfGlW9gh0341lby3FN
         p34DvnzS2CZnvGLOAr1/mEwH1qXX5kkXcP/fy/4RA+x7yWJsOuvWHx4JwcnAqGYAOUkU
         m6ZdVwRb1wCxkV/9NOZM1IvxUNbMAdFqPO7mTms3AsstNmwtlVvQk3t8Kl5ILjw7Wmg/
         lJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912965; x=1797517765;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K34JaRU4CB+gwiFQaiXlsNjdZF18CwGVfFwgccf295s=;
        b=0XLfmAYbWS93dEkFn5gQDVdenSHKEwd900pNDKpONkZnN+GW/MI0kdI4xhhO+3dwkx
         cexMQsP2gDMWKCZOmKRXdt36AgtnpYQ1maDqQueknS48uK0/nCeZeF0BJTS11jqjTJ2I
         YKHzvvvznUh/lG1FIs8bx5uVtAVKgrKaPqCQmp4W5nzVamNU3773pgArniRHHSqywMGR
         Fgfvyj0b9/9kNt8TO2QswmveyTuq/BqvRlKWzj67Jhljjho9YHMPikze73iYkhz/rG7Y
         npKIXzbdBIgf/hcjuMtSLJZXHj1l9Y+FlWKSTxqHzo2752mZg8sm+v7/s2KRkji1f/UP
         O3BQ==
X-Gm-Message-State: APuU4Z9z7seTQ56hRjzv/e56N6k4QJA0YKIWZUxLQS3AgC6RRAubnwBU
	4O8TXmfDBvmTEpCkh8yyJLsmqI1zmTMPhA8BZLDb5fYaenhhFxvDQQdeJq+tkQJMHcuDUi2cnHy
	6q/h5Wl4=
X-Gm-Gg: AZFdTZfx0bYz/Ys4zbc1UQRCn4NPPnFfO+++q//K+NAt7P3j3ieyQMZ+mVC0+LjU3Ft
	ghDMF9r4OG9Sfuu2vV7Gk3au3+o3tIG06LRmalXhGEYRrsg8F6aF33FoYpOr0TRsJU8cL889wgm
	Trpb7uDPcSKDm1PH8WUMo3qGCLsXZZOf6ogy4OhXCKhG8tztSTm6kLJ9zfUMJJ69hmdfYgzHx4e
	/jLV5T2oGMfTjw90SJuM5dnS+vgLe6YIQPfK9Gl4xdj9B3VgTYi+fEYnam5qab/tUhU916xIfkh
	Y2rqSeQBp3FF2ziS3Wr2uQZYTOLsD29Idd30sgNTtfmp58fH1cfJ7YqHbbtpFPaOozr7xsaqzRy
	aoFulf5VzECkFRljwdsgwi85x3OKHzOI/gyCt1xWOS6lQwqoLizw03keDgnZ4kXoui+r1MHeXMX
	2LsFDxsYyJ/N7hrzmyZ1mlQKVYR2Mco1RAeS8oBe4VnrvsKRiCe1V3gSMOf6FP555rwPvso+INZ
	PttcjmPf2GWTBYSAZgePVF4Y/i9BD5500Bf9kLv/u3zy6KtYiKR7vaNfT8O+ALWXjEitdQ8lb/c
	KhWMsXH9VCy4Hsk6/U+dqw8x2z5Q/8YWficStAQQapc7qweuS7AolPHgkBqLMWTuazK499Q5aAg
	35KpSmDPhQRpOCIkMyqcRvK+bVeULRokP5r0cUW9d/SkmArHP9A==
X-Received: by 2002:a05:701b:2401:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b5fe866202mr6029186c88.32.1796912965362;
        Thu, 10 Dec 2026 06:29:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe684a79sm17664261c88.9.2026.12.10.06.29.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:29:24 -0800 (PST)
Message-ID: <174c5bab-99a8-4577-ae1e-8fef3fafbf95@kernel.dk>
Date: Thu, 10 Dec 2026 07:29:23 -0700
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
Subject: Re: [PATCH 6.18.y 0/2] io_uring fixes for 6.18-stable
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, io-uring@vger.kernel.org
References: <20261210135042.1301374-1-axboe@kernel.dk>
 <2026121002-tutu-thud-748c@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121002-tutu-thud-748c@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 7:26 AM, Greg KH wrote:
> On Thu, Dec 10, 2026 at 01:50:40PM +0000, Jens Axboe wrote:
>> Hi Greg,
>>
>> Here are 2 io_uring patches for 6.18-stable. Patch 2 is the fix. It
>> went to Linus in for-7.4/io_uring-20261021, merge commit fa899d500a0e
>> ("Merge tag 'for-7.4/io_uring-20261021' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
>> Fixes tag but no stable tag, so it was not picked up on its own. Patch 1
>> is a cleanup the fix needs in order to apply. It went in
>> for-6.19/io_uring-20251201, merge commit 0abcfd8983e3 ("Merge tag
>> 'for-6.19/io_uring-20251201' of
>> git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
>>
>> The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
>> commit e962a576858c. It also applies to v6.18.67 alone.
> 
> This, and the 7.3 patches, now snuck into the latest round of -rc
> releases, thanks!

Thanks Greg!

-- 
Jens Axboe

