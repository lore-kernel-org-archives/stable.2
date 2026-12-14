Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277033;
	b=paG5AqNf3KjHVaqpRQsKjSUSr27ROAk6V7shB1vvEDn+ZVK13jubJDWzbz8zuF1suBuT
	 /0DTWXMt45ySQ7rGKvcuGwb2c1pK31oeVnu8/n9Avd8Za5RzfI4F1P/m9yG9AW/Ev5JyW
	 /hEjyxf3PlDu3ze2Ya3aLQJJ4fR8oVRiP1Rmi3K+pcuL4bgQm2Ivrb64uAq1G1THT9G9x
	 Gd6Af2hDzRLnbAaBsrEuyebD8qihoABY0fX09vaUb/TreWoKV1LBH/kjH8zT0xRGzxl0u
	 FQ6iGgNuHl8NGsN8Icd5gP+IUVsNFr+AEmQHVikz8Uzn5IaX0uhl5h/vkHKxhKSGABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XFrLafzJRgGhJVFgbRO+4ZhDxBYYrhOUA+d+RAX2I8g=;
	b=zTxhHwbKfW+bGSwJxktN3ElxMRvjWb54MJQADUMCmjaYk3FiUYc/ZN3KgBGKYut8Ar4W
	 x6n9reXWtQsuOvrwzvFc4DIZxYnOUn834siwX3NVbR3a5N1x4B3HJ7uAWQPaYogI7Siqj
	 7fCzxHKSWnNOtUA1YbNrqCZ4OXnxI6pzA5bwwqqsm3f5cyQUGXRbd/AmHBm4+WzkTAvG3
	 j3cWI3y+02jgF0kZfWgHj4gIrwtaVZMs56I6ogIGqsBjPXJENMFlPX+O2d6jumUNtzAGW
	 Pdgzm9pAjUbLFhO4Dwrexen5SGVKL4kiv78osQVP5CZBWbFqVEgX+YVt9ZUlCAls49w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xVMk2i32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5623C606A33A;
	Mon, 14 Dec 2026 19:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xVMk2i32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F2F71F01567;
	Mon, 14 Dec 2026 19:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797277032;
	bh=XFrLafzJRgGhJVFgbRO+4ZhDxBYYrhOUA+d+RAX2I8g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=xVMk2i32iBqGMjML4U1OijUXAmI6juBjJbIcpRB7JMwKVUmoRlSyc7BBE47KrpSOf
	 vULJBifl2+xtNWrKR8sNzAdBb35V8E7TanHxZ10uYJ2gDylp2IFn521YvimMO6Zdhe
	 cBFTFLONzUzb7sqFUHuaY19dzN7NKy5gYb4K8I5I=
Date: Mon, 14 Dec 2026 11:37:11 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: ryncsn@gmail.com, axelrasmussen@google.com,
 baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org,
 hannes@cmpxchg.org, kaleshsingh@google.com, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org,
 qi.zheng@linux.dev, shakeel.butt@linux.dev, stable@vger.kernel.org,
 weixugc@google.com, yuanchu@google.com, yuzhao@google.com
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
Message-Id: <20261214113711.a1d73191ef78d00767b7488a@linux-foundation.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
	<20261214095956.75498-1-baohua@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 17:59:56 +0800 "Barry Song (Xiaomi)" <baohua@kernel.org> wrote:

> > So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> > use cmpxchg() + bitmap_free() for the race instead?
> 
> I actually went back and forth for a while before sending the patch,
> wondering whether to stick with the original code (allocation under
> the lock) or use cmpxchg(). I eventually concluded that `mm && first`
> is rarely true, so the additional spinlock contention should be
> negligible in practice.
> 
> However, the PREEMPT_RT case does seem to be a valid concern.
> 
> So this?
> 
> >From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
> From: Chris Mason <mason@kernel.org>
> Date: Wed, 9 Dec 2026 12:35:13 +0100
> Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
>  reset_bloom_filter()

lgtm (and to $LLM).  I tested a basically-equivalent thing hard and no
probs.

I'll add this for testing but please do a formal send so Sashiko will
check it.
