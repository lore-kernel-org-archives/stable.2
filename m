Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551220;
	b=eZELRDQ1uTjsJIBlUPtbZWh6D2Pl1UrJQOk1uTMUynUqfQb6OrlICGZxaBOelmEcaGq9
	 k61d+RMpuN0lyx3cSmLFYP/P6dLOd5LQFgi5YM45uPqMvUufkgasoWVdETz1Iz5teeyC5
	 sW4qBHhQaikgmmJ87vzgVdqSnixepVFneZqnvNLMGgJlxE6+vfXxT3oPcrQqwkavqpIuz
	 7U2M44ioTy9SXoMCnEvt1l2nKYwS0l1CeG1+xptPZSFwSTni4WBhqZQ42xm2RuFznOb+W
	 plpwSzBMLf4PQJsSajyKTRfZ/Eqsr5O1PBAd9iDyfdTC6REpbzCeBmrucbaRsVgnR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
	b=V96TKhtLxsQtbwscuQWT9IXWP2X2mTRrO2jhl0YzQSMTBFYQQS9quRymwT+8FUpE23aU
	 Vamf3BKZD+1KRfcpP0V9hcgbpYPNFEgMmKjfwkIaogNfkMGFrfHsjyBoJskJ2YZQ3k1CA
	 6kVP9cLLx1YoI+S4AXkmnI+Vq9/xXiNsQAqbiFxD8lXan7sHuiX4uxyHD6ybcSl1Y/o+X
	 HNpKQQ35T5EoXV2aUXoqiWTy4w+I5S4jHiXKeagCEOqLT/i00NCT2gq/lApdgc7C1Lrc0
	 8/5UQHw2d7cAoZvxXzIcWa7j9QHzCmFEOv1JFaOV98JHGHeJxjpFmwmILhG4eA3sTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=REtumgDo;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4575D606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4575D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=REtumgDo
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so11709440eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551219; x=1799156019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=REtumgDowEp0XM9gkHLI+ec5sQhLw1EwX4MAfbhuAoN5f3ke2Ei1tyR69V0aWtZ5qX
         7Mfy/7NHMZBbbEp7hu7NpMs8gKfLSp81lfIK/NbwR6owxBJGjlHASOQDk7uYRtqpqM8s
         IdVxXyj4T1JZs1HHzdm66+tGA9cL3x5wZ7lZB3zxCt+MESSPqaUCGPcYhrODuEE4Lx0R
         MhaCBvRDhYS98fLHMVi6BSV/oiU/kvQ1JVBWz8d3bPlvWrUpHWiiAawUHNDjgK+Pjqv4
         xubqpW+3dCep3w2641+3li4Q+n5SkJNIxou5L6zNjPNvk6y1d0Ey7OkrubxNtK08lrsD
         6jUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551219; x=1799156019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=mp+3r9ZUM7kqnP/ixx1x91skHW/Fcgidhjp0FTzitwJVSyEcYfDy4NP6+XI+dugnSV
         PMEHPk61KhnRRXdVBC52xDUGUauA06ZsJRSxtzY9gJK/Ar7qI4JF0t0XOn8dy/Qko/WL
         uAnmQMVStrVbEEW56tW9odixUkndzTGuG1pOJ4DI7pZhKpJW8gWVztvjQAHhavof4xcq
         ulnvyOTsvORYggca2q7v1Eyw6iw20JhtejwRHu9oq0+TY+5xHkkurYjTufv2pqPdaHgv
         zLq1o7d7ezewLdcs26BVC0d1AJiGVfsLctN+IEmG2RvR8at6cFqvxYykKSZSA0o1YTRa
         +akg==
X-Forwarded-Encrypted: i=1; AL+hErGzCI9VH/Ion9fGdIAmZB4fEcPMAgjR9DwNpGc7kQO10t/sajCEA+zAoM6d2tz92jF+koxlJ6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLEYUnNzHpemNP5X6o9Xn0dUn4nJP5R79qIKx0UNHST3L200xn
	Sz5BtXkryxW8bhh1EZkw6JrrpBaTNNy6wu0M/nS+3H8rVT3RIsk9Ma7EP+lYvsf6AgU=
X-Gm-Gg: AZFdTZdN0Zkz+D0i0kyXsCnuVP5FwqIcCeW3mAxnnPJvgK0k+ubPDBUr2TTYbmAfzHw
	lSD3ZHSD59jHDEA1sJgcDWNbldVT6nh4ki03o5/zXy4uwhcZImmXn3XMjP11vG7fUI4TrNo6cki
	wKjFMJdZKWC6GsM6KWaaALMc98JQTvajqQcPVnR3K+oSVRIOjMqLbizaBvqmLCrx7FLlwdoSgSh
	9xHNDs6etX7qn3GfSq6Mh78MqsirPymog6RICNycDQJ3Vyw1vLeif5P5s1yanpizXeslS4GDZBY
	cdVKdCgPFO2YvGASmFBLCY0T5U+ukUvLiwtso2qZ4THVSGOi2sfVUbyGwxnwek0G/qcTyQoe13a
	R1cAZvQYX38J8mjpMajqvcpPyR2zINjoJCaFqqLDiJ3keQMDLk7eKpaN9sMecXQZOeN+ZUedsmq
	3+FuMSpFEtW6HMfg0e81Y4hNlj4weJaBFFuOpalFEpCmG7R0QPuSkd6Q26ZPljgw5MmFTgxJC/J
	XQqn12MCBVM5zOFVdIMtpEeDAe0Q5KD+W5+yKrIMq44sN5lCO+zhaH7j301N7+Qg84AL0TE2qRD
	Gm5vJmrgSGR0ek4l6TD8QZE0yLuklytbtL8mipUPw3Uh33cscEfXcq4deHI770JK1lWCzcyyBk/
	72dNHMdQv7QJI4UX+HLNZCeGsLD+jElqiPaKTavx7Mz7MbMC+dj4AmnfTC0NwvsZKo3MNg0/3
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr22271596eec.31.1798551219188;
        Tue, 29 Dec 2026 05:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm77603179eec.15.2026.12.29.05.33.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:33:38 -0800 (PST)
Message-ID: <a7783d5f-d462-429c-9ec3-98d6bd3d0548@kernel.dk>
Date: Tue, 29 Dec 2026 06:33:36 -0700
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
Subject: Re: [PATCH] io_uring/sqpoll: fix unused SQPOLL thread spinning on
 32-bit
To: a.dulemata@endian.com
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> NOTICE : I used AI to help with the patch.

Drop this, useless in a commit message as it's obvious.

> Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")

Not related

> diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
> index 4e31474121..8a3a6c5dc0 100644
> --- a/io_uring/sqpoll.c
> +++ b/io_uring/sqpoll.c
> @@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
>  {
>  	struct io_sq_data *sqd = data;
>  	struct io_ring_ctx *ctx;
> -	unsigned long timeout = 0;
> +	unsigned long timeout = jiffies;

This now causes 64-bit systems to spin for a jiffy on creation, which is
arguably worse. jiffies - 1 would work.

If you resend a v2, cut that commit message down to a single concise
paragraph, something like this does NOT warrant pages of text to explain
the issue.

-- 
Jens Axboe
