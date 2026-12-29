Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555684;
	b=zvZ0FJQwMGYCOxRLBpyGI+xWSTIyFDvKbM/Ceyt3kpJmsoYDVTdHzAvdFR4rdg6G4Pj0
	 RTO0e//+hTR5Jafmu8tXwsJAeQ8VR8FsJIvBxzAmcr2rWXWUIorCSzzUs3OYpuaHUmxbW
	 t8/DhRMOvZjk4kfarGTNmjEywkj9L6eA3v7dhGo9KRSn9F5QNG6MFZ9njZUw146cVDfyB
	 VUXAUNrNxZdv7VLljG1JxgQPqRtqOLke8NMCv2CLSYiTjCJdSFDk3KjAj7XpbYN+KZHSh
	 WT/+6JGXqQfbPsTcCB519UCrqzBH5Gu1nLHW/aU3bkY8HaOih8sEWnnwRiBOAJUoTDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
	b=DTPwXOokM62roNVa2/GK+IwTgIhmpeu7ASq3b+bVNwV8Scnwglw/Ag5EPBWe7V6j4vUa
	 Qd2PtCaAWZgJrzqfv3TM1CSRqxgLKwp9QoAWV66CBUGJV8xpJ8gTRopvsIJhoKW/FaD3G
	 CxB5qCwfVJGMi7PpyG6GSJ+rXmLyyafxJxD3ibhvUaIq27o6nNwfqv8YKot6xLqTZcnu+
	 cCPAJyEp2jFTu8k0ZHkaNSDui9qEQSiQvORjtRusD7YP3Zdbqpj2tKB5Uem1AoFjO7M7d
	 2RsfLPdAPgAWfCtiZWwPLK8BhSICg6OcEVJprkTxl6MK5w2n7B1kgBbapYRKxYVGIGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=EXWOJJFX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D1F606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D1F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=EXWOJJFX
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a3aee48916so2284472241.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798555683; cv=none;
        d=google.com; s=arc-20260327;
        b=FKxbP7NSni4fePNVvp4Z5zYDgcGpN1DoibUKkvmsBvBqLjav4K3XX4yLjkeqG4k/1a
         UUJ2W5XvlivK4r7aFPhffvOxgGluDZUUCiizjTq+AF2x+m1N1ttAJVRVmDhfs7Gc2g1J
         XkdXD0PJ6mzZc0/2FkWQMZcGCBNNvDm+bLrlVKDX2s/MAW82SXrjupczJwpAfhMZ9EZR
         LC58ri4cYh3zOUV89/AT1SUw7cfkI/c8b5sCNUu2wsBu8fhLCFcvlIq+EAyN1C1iP+cn
         laNU0RuaG28CZAd5MpF2xNtnKW5xpQ6ao+cVhnv44rGHvLScxxAkCQECqNdubMCyRQeE
         FBRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        fh=SowBOt2ixz1QM9j8L+QCJ0ktek/G4BeRdJMrT6UFxsk=;
        b=ezyCoXldkMGe2pQMcKACDHG4t8Kac+N0c8eG6y9xDFv12qeKVgw6+2gL++Bpi7woNZ
         Jtmksk09OJhfOzowZmU0xI1C5w+X1s3W195Sb7CRVmVk3wpXqPE+Wh7xDnMb+1x2RsaK
         NKil54g+T1M21a0P2VQ3cxhdcAmSkG/h/7Xxpb48li2rvOiR7uxDte39hXBeoqNeZVkE
         SAI8nSmugd2xf7SBfYD1Kv0/WmKV+7EE2VY8jxsz7YFsUqPLSPCOv/kYqV4qKmA7rWD+
         K2i6vOSiqXMyBnKbfFhpbOMYQODaIxt2OFrG51liWRBDcmn+rawp9xaVKzPbZa03Gmcr
         CkNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798555683; x=1799160483; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        b=EXWOJJFXv5heU/YaPsSRBLZtNBnrxX2IzYcGaHW9amQbAe5/6jahO3yitFY78zxPvQ
         9a8zYu+OlPw/iRk8VSJORnUhvBSJqlxwhmayXRp1YTUUJukbUsBQ1k4ns2NIPXGR0xrX
         U160F+WPO4akQOwHcZo0aAGkaEbg2o8lqWjSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555683; x=1799160483;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVST2e8192XG+I+p1XLqxeTHJxupa/Hz1sTjgZBgarA=;
        b=xgP8t3P2fS/v4v6vyEoqEUj8JzIqGNTx5Dx3xRb0AIruyttYI7UOSyUDkPA6pLGVMW
         Bj9XjSPgbYLBoFAMQ3chZrE7LPAJb2fRBqauCCAjVw6Gg1HnBgcBXjyNjZUwZG23G+Pm
         p6Hl4lG6Ug5EnGYeCrkCP0yH/7RCQevZcAI8A6XdSV4/WlWOySns+mlCQGfD3nDyvbgU
         UGxdOjf/kSk1eZCQMDa0r3CXcYBif7EgJOT0GUz/rFJ3zNV/UiE+KcqnIZMxaqSLSsP/
         fIQP5Uli9r6EJ/gynMO5VHVtICyV0N+m3L+dpQPhuW7znTZfHfXMnUCB+N1p+eNiexnb
         c/Rg==
X-Gm-Message-State: AB4q+uHpnJUMDpWP+64uOyjBesIRKPcc3EsPOuSQaI9/N8yhZDCiq74E
	N8Bz52x5rXV/0X8LT9PhXn48D4+Wt11cXPS+9DsXmSMqBrjHnZynsnMMT6L6yMqZBWJ/Jg2Ijpu
	pVmGCGv1sV2+dNBmA1/NUe2YiTq1URUQsXoTC7Xcybg==
X-Gm-Gg: AZFdTZeOZ915uzQnAGmhaIz9LuPcQSkUk1WAl0uKnV+6u3t6mpX8XNhp3AqrC6H/P3G
	pfnvV0RBxr/QBhAZvu+4Y9ZezaTo5UA1dUcd94R539zI9cuNLUf6wO9PCS3s3FHGkJPSW9fQgE6
	XH8ELNV9luppETHFfln1RcLGRnIGaBCVmcQ8OwcK5PHjI5bV2hxqvZ62Qadm7XqtYK5maFIMgnf
	Syq6fvw6HWiROzmp+SWQMmhP93QXOrJIoLjBT4N9EC9okoEOg+0zSaX6xk9fAvASVVAJC0KWNnI
	wFkKFgtHcYCpfA0yX8udS8kXi2hFxxMUpez54R27aEPkZI0mckMDAXCh2JIk1bsGTF7jHUYRYjG
	WducDa6MsoLfzTtA88J/mDd/+8/wfXTvchKS8QIZ2YyYzPEpSQrZIMDxW+sDELQ39TK8WbieDhG
	GNjy652ut+Wj9Y/E5oBfuzGmI+tL39Km2gpGqoRlXeVPpjcQPNYQ1ArbcBPMi66YarFc28N4COV
	eql+mEZAKmadElmmZw7lhPRcFeJXXVy4PLiu+z1R+A2/rkhcANB48FXSJ8=
X-Received: by 2002:a05:6102:2914:b0:7dd:b2b7:39e with SMTP id
 ada2fe7eead31-7ddc0057937mr6964280137.14.1798555682704; Tue, 29 Dec 2026
 06:48:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 09:48:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 09:47:50 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 09:47:22 -0500
In-Reply-To: <azOmJxDvmbyOFVke@kernel.org>
References: <2026110450-golf-tricolor-c37d@gregkh> <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
 <azOmJxDvmbyOFVke@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 29 Dec 2026 09:48:02 -0500
X-Gm-Features: Aa3M54pelavpjcfW8uJY7-tis1leDsuQpRcxp5Im7BV3i6mxQ5zA39SsVgRJIOw
Message-ID: <CAFaZ9eozobZMQe0S-X5zwdX7_5w1a8wBApy8KpD-P4SrSCHunQ@mail.gmail.com>
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in kmem_cache_destroy()
To: Harry Yoo <harry@kernel.org>
Cc: stable@vger.kernel.org, Imre Kaloz <kaloz@kernel.org>, azpijr@gmail.com, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Harry Yoo wrote:
> What motivated you to backport this to v6.6, did you encounter
> a real issue (without prompting an LLM to reproduce) this backport
> will resolve?

No, I haven't hit it on a real system, and I didn't reproduce the race.
I sent it because of the "FAILED: patch ... failed to apply to
6.6-stable tree" mail for this commit [1]. The only real sighting I
know of is the sparc64 one in Imre's changelog.

> The race has been there for decades and I don't think it's worth
> backporting this proactively unless we could observe this in the real
> world.

Fair enough. It does have a CVE (CVE-2026-142796), so 6.6.y will still
show as affected, but I'm fine leaving it out. Please drop my patch.

Thanks,
Dickson

[1] https://lore.kernel.org/stable/2026110450-golf-tricolor-c37d@gregkh/
