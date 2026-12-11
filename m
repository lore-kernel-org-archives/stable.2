Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950270;
	b=hikXqkyNRMW/n6lukg3SmCYqlDE7atfQYIiWSGBPiUeXucifundOLayEQIi61RTvm6nE
	 Ywl1bRQ9gmtA7PZUNRYJut4M7VnwNeTaFiVsINgtWIpVOjHIEj+vh1uJWKCJnZSkcsaED
	 eOoVcMaRfzRu8VN8VJWTJl48FxGECtTATWucfmTOt+c2CeSmn6/JMQAcPku5EN/mrS92o
	 HaQ/I5yRvY2AuHKn/pUVY4QNezmcHZla7E6tnHy5phIf/I0Gz7vMxcbPGtYMOKrWC6jNt
	 vwcD36+YCZ/V/jVRUxvbBO8b4r/ByhPn4OwUxwXO7wA2QhqWRJ4cbNy+kbWxjvNydWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
	b=aMfVD5vNjpLKN3mIsWjb4RDqLOUvw2Osd7vTpPXNMtqgajxly9ciOS1bgZ4fFzVp140X
	 M9K2S4MPynkgr5EXQrrOAECGQibqlDS3W+92InIurcCjXeu+c1VUyLF8DNxoSahc8zt5l
	 02HeEPTI5geatRNUyMtIJGqRa+1cQdxYBguHFLayqL/IS7ZL5TTCN/PTIp8s6UiWy7h8H
	 S2Sm63YziKH7FIYVu1k2bdxmV08DjsFGbwoV0o8b7HhQlebrMavVWC8N1dlF+U73EZm87
	 wQtlU0/5yFtU7Dm06X4aWIulssA1hc77cIpyG2gFLMebrRz3oeHOOXOMWKSxSNYojuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BXmYFSs5;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F11606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=BXmYFSs5
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3edaso30366f8f.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796950268; x=1797555068; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
        b=BXmYFSs55NM0HH+LnmbX0xI2BBmnSrn6d7ln+4gIECIDuil6lQWdlcB41NILC8/e3j
         kxdLAsj1yAsbEc87J3eSAGQl4veOElJfWIaMDUCjoSeTw8zkaCVepUXaG3mY0vRn9DX4
         fsnqxzp+Cafgnmky7A+bWwu8dDwleRElvoU1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950268; x=1797555068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BF0fpqTAkkbDY7Dt2DHfNCdYIWFDLkLnuz8u/iBpy/w=;
        b=Ht3IvAEnCcb3ckqStFD+s+4FqJWbKmhXNcLbk0db50ZAfsoUR56mfGnkNJE/4nXsyP
         N5JMMlTbrlEfxHXpDv+6dqkCWEEHOyhnvGyjMCGz1pVroYsMLlsdf0C4fGiect9fnxBR
         6Nxjii1NFanfDIhBWNtKh7o4oI+yh4dcLy0Xv/G6pfXZGumGBAE/MuRF/OvyMsBbeh+p
         RxWo8xmHFjtxD1wxChsFswS0xx6BWzun78oW20GK+VBxOZlAyExlKHQdo9526tN0mNZL
         Wgoa+vqhuIHr6CIgGBqxW9EjuRQON4WWqYIjeAdftJi74N4dLZMvClYQPrxpDh4+o9Uw
         8pfQ==
X-Forwarded-Encrypted: i=1; AL+hErGyO5zGCm8ejtyzeJ7HuUPgAFQ2VQxSmYBQcO57n+ovwR/BPKXtP7Bdk8l4p0mDPTJ5T/nqp+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7utV+7MKEmnITUsw+sF6t148TledRdjDW8j9C85pEjLz5omId
	XRLGq8b0n/+ER+fyiwHf0HerGjHFnUS66uynEZdOTM3BavwAgKym1yDXvbvU2VjeJ5g2XSoWt8E
	tNbjyXG8=
X-Gm-Gg: AZFdTZffDVkahwDSVWzqvgX5qmMiBXjV7bKUO1jnPEk8HDoKOFhFC/NYAkPftDBo9li
	WtgMNhREQMF+4WL0++HAMkcAZEZmpcZFSZ7eDnsTwkhswms5GnV2/dmwP6pkisl2LJ9REbpOZkO
	1/fP3uST/WEDsADl4ptwuS41qp/7xEk5JA4EnNsIVfh3OzueFcoIC6yvdfMewFUPlEKqEZ6NQIE
	1+CRGDHc0V2G9Ac5SBhkyEOoMquNsCXEHAoiHWv960Ze/X83fGJNM+MuYs+iHKijo7ep37Bayxl
	h/rgqELVk5rurGT8NewkLFgeCbYbYmHHxjZkleh2jcVbRnpJoFf8wOrKH7Cl9VcTGzAl4V45N59
	RiIib1uC6yzygPCMo5Pp7AjacWF/mWKmxu4QyT8/PLKDuUJ/oI24IH2/ibFjRSXWf3rrnZhUOr6
	yqlRPw+lEo4RaaTZjH/Ag6RMAYGK7GAAoJVhWV4iYwaRkD5x2xxq7jMZTBUYeQkUDH2KfTwg8m9
	hEBzsk0g/tYy3S7K5SmTJWRvF1xta8937WLwn8RzyCnuC5cI+sEGjRE8mQKij1AeYOGTjm/8DRF
	Io/idhv30siBQwy2j1siQ4vK49jAND95P7+iJtvm04wMSDDZBGz3qssuaLsFVJ0h6vzqBNkxsW1
	Hs2s=
X-Received: by 2002:adf:fd8d:0:b0:4a9:6c58:1794 with SMTP id ffacd0b85a97d-4e39935c035mr104895f8f.10.1796950268341;
        Thu, 10 Dec 2026 16:51:08 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b33eesm1777323f8f.9.2026.12.10.16.51.08
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:51:08 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5578d07096so23191066b.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:51:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMNR8rtwfndErPgzJV7bAK9DbeQaVc2T+jXveY0HCrLcf7W/w3JWBFcBvyzj7r1IHTYVDzkLY=@vger.kernel.org
X-Received: by 2002:a17:907:7ba9:b0:c55:9f2c:c34c with SMTP id
 a640c23a62f3a-c55d7ea7f81mr2349166b.17.1796950267749; Thu, 10 Dec 2026
 16:51:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com>
 <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
 <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com> <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
In-Reply-To: <20261211-staunen-biegen-rangordnung-96cb095ec1b1@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 16:50:51 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>
X-Gm-Features: Aa3M54osLbnu_odt3rQNXoxi_3jPmykAC1Zy6hmTPfjO204RsoOD4u0K9egDDpE
Message-ID: <CAHk-=wg8JvANKnp3fUzAVb0Oixusy6=zdBgyfz9d-VA1H-7Ezg@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 16:22, Christian Brauner <brauner@kernel.org> wrote:
>
> Just letting fuse know the total isn't enough. It can only emit what
> fits into the current ctx and it drops the rest of the reply.

See, the thing is, I'd rather make *FUSE* do the extra work of
allocating a bigger area.

So instead of teaching the core readdir code to allocate differently
sized areas, I'd prefer a model where

 - the core readdir code just always allocates a fixed area

 - the core code adds extra information to the iterator context: the
whole "this is how much I *will* be asking for

 - normal use cases don't care, and do what they always used to do

 - but something like fuse can look at that "oh, I got a 4k area, but
was also told that I *will* get more, so I'll be doing the work for
that full thing, knowing that readdir will call me in a loop,."

And normally, fuse would know that yes, it gets called repeatedly: the
one exception right now is EFAULT. But that could be dealt with either
by just calling the filesystem *anyway* - it's not exactly a
performance-critical situation - or we could have some "cleanup
protocol" in that context too: fuse coudl tell "call this function
when you're done, because I have those extra allocations I need to
free".

Hmm?

I'm handwaving. I haven't actually looked at the fuse code.

          Linus
