Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300188;
	b=orT68nQXnvH9q2MWmp6prSSZ+HQSV9vlmAQM9SQEAK9RyKML3YUt2USyBlAbcV+5o1RG
	 vn7UfMCmIjDL10SKhM4BETKVX1TTEn4JG2vfz3WqnnQOGXyBM94mS/+VCfT9pWiGuDmG6
	 w3vw76pGlO/klIZ3bbG2aYWn2ep9qgVuWocVwd9T1v/WzO4fuLNdb/Msydbc8Y4/ZLjge
	 LP0TSefIiQIXnf8Nb+0o13SSEQ7WJig7+gOKmizJhwLL8qoZvQxB/QyXgoSSvgC1TtQCZ
	 RkObMyxbd8Z3gqIdxcNBWrfxcb+CG1+TgawHROHiDg3N4jvB31hHg0lnvW0Zi6FhIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300188;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E/bvWb41wxfSuaIfLM2OuH8QATyJWjCS7ZAlILPNZiA=;
	b=a6wybM0JJI8LTOM8p1vJljnxJIhfTYMy88twP8RUgfRqUBYEbhsREw/kmpWmt05xZ3eJ
	 CnAJ0KT3x2OQeg3sSCIOK1JSBzfoti8A3puEXvKjW07Q0OPpa1ene3WCEF52zUanvMBH5
	 5pAeeOWF1sPrPdBwlDuwVYnLdTIenqXShwPtrcTqHSISBFnmYFv83GNo0NQp11/vWVWh2
	 uutHCNP1/h2MG48HznqaI7eWcw9EIp4gULjIVrylRHyCNP/mTN7XLDnFql828DCjtO6T8
	 c733pWyMWRlbGXYDduGHyHjABQk3cWX9PoET6Xm072CtQRuhWMZS+A2ro2SOW6P+veQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=temperror header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=Eq7cIbS6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lixinTAX;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AEB606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=Eq7cIbS6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lixinTAX
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1B7AB7A0424
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:02:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 14 Dec 2026 21:02:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797300176; x=1797386576; bh=E/bvWb41wx
	fSuaIfLM2OuH8QATyJWjCS7ZAlILPNZiA=; b=Eq7cIbS6kR69kSMt4Y4lNT9bJM
	oc5lYOZbdm1hL9WcS0s7m9ys420yOWltS54mUxVAyhxoapgs56etQxCLbOJxWpBS
	XOUlFtsJqZ+9NsBuOoeH9H69lm1UFhnLF/nKfJfHKRvWYTr/Ljd12ByJE05MV/Cb
	zYC+eJIrkRjoXBELrpim0hQM3yHCrbTUboybBHx519xGGbmQ0YMHrDP0PzopI5vM
	StsBzukbkXVqutPwYuCewjE+srW9F88ht4mW84PbbOJXoXnvnvaViY6v27leVlxG
	TJb+i8srbdyc19kWuJKjYiPHCwtheS/kfTAo0SyIxpeRG614JYgIlrwhNx1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797300176; x=1797386576; bh=E/bvWb41wxfSuaIfLM2OuH8QATyJWjCS7ZA
	lILPNZiA=; b=lixinTAXlwsmTjAoim2ZUu8vMLvO3pbIGMFSFPadtPK10GaOg6W
	pan62PgT8nmxuiV/VQ16DxvR9XM8/fB92T6HxRx8ClV5/692aDqpAjk0sD64N4u5
	XayKKkxbx2AeTUE8B2yjVmnUBvQ5yTzzfNaLwZ5UfXLDj1NpIMHv/6aLp6pHTqaI
	n5unXv2QKrl1z9noZSvsZnWw2XGqdcnEGqtgAAZZocBZnyca1aIBG6ESbHVioJ3z
	e08Frd3sNEzg9F72IhAzqkjtx18uY7IIVBGRHSemDnI8mIEyCJ6WQQLjCWLoZtjT
	FxBp1H/IloQgxaRhL6vVhKhHz/PDAGnY8jg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797300176; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:g3C3703WaKjixN9s+yncUjfkkbjARAhKTa6CdxjTCczfMz8
	ZtDGdXPmhGfyGQ9ZMbRZyIDtR18TK/vkodUK22tNCw5yB8cCSkKa/WchaYbDiYiG
	/KJ1ku8xvDWL5WB2V1s+Q3b9K5JTyhHnryqlEH9OLswstICvN5aF8HmW6E4vm98b
	J4axbKcLrnzND0Vjhrd0HFsYEbXL0twKWpaux2nyNviChB0BB6KLaRZolOh8lu0H
	yM757vnB2Thzzru2Izmvxi/BfF+mE7b8JSbrh1YddjQFRYl20mWfJ8LkttPpVi0E
	qwefXspU6R1h5rqn5SJL1CQmM5AeX+GWEum60kA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OYksrVhfnSSDSwypDh9w0vJP8f0FAkBj+OS6AIgOVds=:JLsMQMxTwUIAIjuaGGumlhvkBXa2EOOR0x03bcepBjE=;
X-ME-Sender: <xms:0J8ga7nqT1Gg91JQXkfTzJCo1iG0D5UBeMvSJoidOYIgdxs4BrWOcw>
    <xme:0J8ga94h3srQl2gEeLVHEe5cDQNnQ6gMA3MbSP2OP9xNEuaQIq-1-LHzo29_rTtvH
    MJrjwzDeYyzIac8rHD2YvAKLCEnSvuAQ8tw9eV6yJNESvoDrVrVpBl3>
X-ME-Received: <xmr:0J8ga32dNkOZ7MbfddXHDhZRxCnZo7fH3THIvaNH2WOGKZtrZyvSogMYyahiZyNJH1FOKeAKDsNW429VAwI>
X-ME-Proxy-Cause: dmFkZTEFFrIJoEuJ6wXWB3q2Q1FlVLPsctpshmu5J+LlDHfV67OLC92UwRycjyLsYdoZDH
    9r8QtmcISUSbNVRsEEdDLAyK3phQcRds4NEQssa5Zms3xbSw6ycKtIa5ySFoNEL4lbg//v
    GxSQcioY7VIWfypsuZwCDEL2UccW99slFTMfrEKC/50dMsMeyx9Uu8T+n0Yvi0L8LwVg9J
    xgwK9mJPG1TpSTJyFRbDqzxV49hIA94aaihYUMWLTcI87IELUZSY/JmJlfB37k65VJl1vV
    jrjCGNyuLRRFuBXbQMb2ngjv0tVfItqZzFV7ZqyyiTMb+WQouPr+UkudKlRAec6mKCH+rd
    SKixoG8J+/pzmTRIpSTibPfpI/J0UptvcqkpGoB6ROUbsHT4IIbr2NkXCu6Lm827c6yh1I
    9ZV/W8xGPSw4prA40uvLX9QHxIUp0n9L8vi+5zGlG/9EmlGEd7GovTRB8NaIk5R+P1kAUz
    gJVzwt3ohgXeMmMVvEHBSolMLyN5qCQk2+ZVBhXtX736MhLeBnqQLVuKEBe6UQnoED9qcX
    Fp24X3wt7uv/+5QzLL6lmTgcdW19WS47ry2FL84cwejCjFIVZK08Yn5HbdVBuoyKM6AFpT
    qlDe63yKBeq/ZloQpF9SVWYUglirdlF0nz0+qp/qGRRut7LYsNXnZf/EyNVg
X-ME-Proxy: <xmx:0J8gawF65LmJHIR93-NtYejmGF9h1r5ZqArEynQtTVOvvZPqfbipJg>
    <xmx:0J8ga-hmD-tIwGOM_9_iNsx2TVxeDptkK0D0VapLx3fnIgabxRed_g>
    <xmx:0J8ga7A-m9pbh3HTEwez4TAz1y2Z_yfLLQ4MZZyuVRClOwGziM9qxg>
    <xmx:0J8ga4Qhb3u27jJTc0-KMhhjR75Xw1KKWugCa_k4HwBZj-5Rnxsl-g>
    <xmx:0J8ga8RTO3F_ynol813NnuGai6_KvS4qwtrjtTWuOT7V79DZOpULkh6g>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 21:02:55 -0500 (EST)
Date: Mon, 14 Dec 2026 18:02:55 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yedidya Feldblum <yfeldblum@meta.com>
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
Message-ID: <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
 <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>

On Fri, Dec 11, 2026 at 01:16:20PM +0000, Pavel Begunkov wrote:
> On 12/7/26 17:29, Jens Axboe wrote:
> > On 12/7/26 10:25 AM, Juanlu Herrero wrote:
> > > Hi Jens, Pavel,
> > > 
> > > A gentle ping on this patch. Is there any additional testing or info I
> > > can give to help with the review?
> > 
> > Queued up now! Fixes looked wrong to me, I changed it to:
> > 
> > Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
> 
> Let's not change user behaviour without properly assessing it first,
> please. It doesn't fix 825f2764919f, the very same commit explicitly
> says that it's a user's responsibility to kick the queue.
> 
> Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
> enhancement? I had plans to improve NODEV, but for now it's a testing
> feature, and it's better to avoid changing it in a way that might
> complicate optimisations for the zero-copy path. I'm not strictly
> against the change, but I wonder what's your use case or issue.
> 
> -- 
> Pavel Begunkov
>

Hi Pavel,

Yeah we have seen this in the wild. We have an application that has a
fast and slow paths. The fast path uses zero-copy for large payloads and
the slow ones for smaller ones leverages the copy-fallback case. On the
way back from the delivery, every buff handed back, ends in the refill
queue and nothing is promoting said queues to the freelist so the
enomems keep coming. I used NODEV as a testing vehicle primarily. Happy
to re-work the solution to leave things in a better state!


-- 
Juanlu Herrero
