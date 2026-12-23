Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997194;
	b=fg3He4sWQs5c1Ah3TSP2OKektpcCaZ6lXrZGO1zKdFf/hezl+UMi1fgrrfVuYij1iMD3
	 Mm/ZfjdFravkJaOW2quTpCOGh+gWrrG4eyHcE4fkqUYle2SNrYRCfAuotjPIafA7sPTgs
	 ROAFPzEN5TVMk7rvltGSuw9NARa6A4CRHeELg6fLQ02uDRPpIWr1Pv5IECZrIa7AFhfly
	 8mhuA+/H3F5zuVk2gV+5yogOHbAyMaj4YTkbOU9XAGz28Hpy3rxGCv66W7ETxcNrmJiey
	 QPdaPsYOJvNcKIJo0cT53pwOaIG5tRj0XIdTv2VNJuG3xBQgtutgjYzcc+xjDZGc3xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
	b=OHxAW4uqrXKIK8+/CIHuCDcISJWjmkUb3NOMV51Y5cmhzVdSuU6e/mx2J3V0JD0WrDFT
	 c+17UVG9Oua00eGgdCWd9tRvN9FyD4IsFUu+2Ui9EhyvTHdNce2ZXOdwo48/sSf79JUkF
	 Hykj9fSWbxhRD0BS4zQwrJ/0kRJyAoGvDf36PCA6N26Cn43iQ+6sxAQjNtw973DYyKeOc
	 BX9G45w/UfJ1TwDiQX4GlyXX9e/LeH1m94hxjNTFSQM2F573q0vwAm88Q6G+uUYYThIfi
	 agaFounieLhV2AoHy+/X3QYA5KE8Jb7MHR84PE8IDJhKr2y7Z0r5u6tW+ZIRZvNfbFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c6MY8akP;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BAB606A33A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38BAB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c6MY8akP
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso2691264eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997193; x=1798601993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
        b=c6MY8akPkaHsi6wLaCWoF/LOskI6evQZ1H2jPmjQtDPqvB0S6vvv4REDCzI3tK3z9N
         1QQ6CD/RkvRimOYoQZoi/ZTPsb3zNEfYr0MChrhZ8QFlh1MnLPkj2gst3YRM/JSjCkLV
         IDv5r4EG9J56JP++uu9n9ar3iZwdXVsSY9ng/mspr1M8Ja2NvJdUw0xPq7eKj7AEyVXj
         Au3LddbGvfzGKl2YYQGLVKlYODTibXuuWuuGyfYzH54C/WuMEoEFyDrJBgoSntifpgNU
         JlbIxSAdVmpCzIOAdzJfW0be77ruE/NkUihg8t8FFo0+oWWyUAsJZtoPgXmfx5m/NFEa
         pCqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997193; x=1798601993;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tjmRPRpEe6FOezvguj8qeFULT4Ac7L3aC9tGc/tu+m4=;
        b=PwOjWpS8ZeJc4LTLoYve24co7yeL+x3/1Q4YDeawTNM/HUsz3HpY6Ur7oyTSzXcnou
         F12IqeytW4Z3XE7MgLUHYbnDQ38EydjIpUOF168BksSpQEuJCul3m6uMjxM46DsorV08
         ICdQEvvZQUugYzOcorJ13gfnlNmiSYBBYBhqM5Ia9kXorpliI3RZblfQgbMlof1AOt+g
         +dx6pLMElW+OjZHm+FXZQrhrcVTts03OTAikh9CoWVPOv4tQgPyngbfnCyA9ISP1zxAm
         bY72Xt0W9ElXExKnBHoZXTyIxDxM+kSc05idd08QO88777WCoF14W7gulgu9mz8nt5NZ
         zOnQ==
X-Forwarded-Encrypted: i=1; AL+hErG2M+Jd7HICA7klO41/8m8nHUe+T5GaeRDnzcJu6pzfMDY4wNa9rpx7pSYf5S8wPvAGLpD9Fv0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkhStYSDUScydFAVoGYKFXGyLXL4dTgd5MVLKVolIybSfe5EAR
	yqjEglMzTXoSgQ/hdmE1s9UCFFKX3taCO3APgIIlzstMjK3c9cu0M8pEaqvzbA/izEek7PT3M4Q
	EPll1wj0=
X-Gm-Gg: AZFdTZfTLYm1z75KAYrdKE7YZza8Po89mNf6R4xlPLOlC2d67kKBXKwgGALmpNelCdQ
	QMILweF8UZ7J4ieFS9ka+w8I6R26qmA1Uldjxbckcd/m/kjXKBB1KgQSqhaIg4OdrReqtATm/Vr
	eqQjibUdAQLgXHyXbUbj3XDWhad0GBoLQWWwur6rkaJm2r4A2b08BIG7rKT+kxC363j8E1ymr4L
	yVoKh9+QPxn0LqWoE94TACZIP1GA4VKbrbsO+k8wo6VU1+p7u8JbAVCOipS6BI5vINqNr7Ariof
	xnhp2l+zAaSKIpfpbF+Qc0I+B+j2I4enbsHIBpfsFH08+etyV1T5PeVYjgoFrxoASWSRMMfTULX
	CRZfLIXFHtC9Z4yrOX56CBBrGK5Eid8DSpTvb/S/Em9B9pX8X03mbmISXMczhQR++827MPFZYNa
	buRKN0f5JmnRMRlOI0GSsMEBzV2rGNdHrs8GntfawdJbY6hwG0p3FTKfiL3yqqQ1X2o9wDBHdqZ
	NvqkGQw6LGYABwWKVpliER3ntbC1PQAi7+WLns1/rWDvQ1b5+v7nrKgLXiPyAP0f8uBhx+n/33x
	bTJt8p17uXr3YidTQ/5ArSAJc2v7feGB+hfGWOns3oZbJw66GSFKGzLLO7Lb/1knQCeX43lwqV9
	/oWZJQEptl8tvDDpb2Jn2dDJUVnaIMsDm5xVkzUFiVOwOTEBC2BRVcYu56LRVDOdvcXWwjMuk
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38b1487af2bmr5941925eec.3.1797997193338;
        Tue, 22 Dec 2026 19:39:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm38377940eec.1.2026.12.22.19.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Kavish Sathia <kavishwer2301@gmail.com>
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, 
 stable@vger.kernel.org
In-Reply-To: <20261219122836.62140-1-kavishwer2301@gmail.com>
References: <20261219122836.62140-1-kavishwer2301@gmail.com>
Subject: Re: [PATCH] io_uring/poll: don't claim a wakeup without getting
 ownership
Message-Id: <179799719269.13269.9719641066697871674.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:52 -0700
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

On Sat, 19 Dec 2026 20:28:36 +0800, Kavish Sathia wrote:
> io_poll_wake() returns 1 even if it didn't get ownership of the request.
> That tells the wait queue that an exclusive waiter was woken, so it
> doesn't wake another one. But the owner may be about to end the request
> without handling the event, and then the wakeup is lost.
> 
> With two accepts on one socket, this happens if a client connects after
> one is cancelled, but before the task work for the cancel has run. It
> also happens if a multishot accept ends with -EMFILE while a second
> client connects. The other accept is never woken, even though a
> connection is waiting.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring/poll: don't claim a wakeup without getting ownership
      commit: e7b9098db8b18fb4371855c8917f11a6a042a2d6

Best regards,
-- 
Jens Axboe



