Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591109;
	b=C7aOgzGSQcia05tIPGfZPlw2sY5sd2JkU8f1WJaZ7yiPJOQqBVrYK/8Lmjg6g9MoaiAK
	 4Mj/Ybh6hYSra5vSSMn06l+qYZwUJcmqOhLUAI0QzlkzN6MouBxzf14lxBQnWmz9hhS8p
	 VWlAoHe8HsGhZKvxTpYPBf8PrOT+J7hcFd1iOiCjfgdiEsO6jPPKsSie3i/4Bq/VS+wgM
	 6JH+4baZFBfYjSvytpvim6T70nvnEZtEpDq4RYSoWTzgmBWi54UsqNOptz+G6dst0qndI
	 La9e8r6QDnEK93GG/CuGCw/Uxretyw++jL0TnF0DJzVn4buM0Z0p9OTHK/x3Xab0iCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eKHZYYNARtnVKvWpjfJqJyetxypaXQBKXFSf1vaxFLo=;
	b=uX5E51R0+YP92DQdnU1DuOBRJoAITdFR7OTZ99UQIm8is+mK4poVR8FrKV6q2MvoH6Df
	 KjKMahWY7CYFinQqkGspzfjlkZAO/1MtLBxAn2BQEya9mgI0B2+X6hq8IdJYpk3rTVuvU
	 kN1wyRDKbkabeaes2c0c3JQvIu4ix9uaAmABDYFXVaPhQxLnobjIS09EGbjv949Mwkdka
	 a6E9XUKvCbcmjn6nONsC+uW0rhdgEdCVP6QxYLDKl9Q5l0J0Hh9VTl9ZaFXIM+c89lvkt
	 ninFF3I89AqrLU2fAYZrk2gUcrLq05DrpGn6C5q0wGNw9Eg2Bmv0uDi0y/WXfb5ArXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XxPCj5zR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE63C606A31F;
	Sun,  6 Dec 2026 21:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XxPCj5zR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32051F00A07;
	Sun,  6 Dec 2026 21:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796591109;
	bh=eKHZYYNARtnVKvWpjfJqJyetxypaXQBKXFSf1vaxFLo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XxPCj5zRYO5r7phWLnmZq4wQpYHGhUYOZ/ojtXxZGLJI7pfqQ22SgVU4QDYHnQi8A
	 7d8B5u6B+SrqmAFVokVUdudefOqX+W0OuUL0mTo1Cb3v37WQiS0B3FAU3nZz5Hv9yK
	 k3Xz4jAML0V+C9CObEq2B47AbHcIPhHwucm2pJEY=
Date: Mon, 7 Dec 2026 06:05:04 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] char: lp: fix use-after-free when a port is removed
 while open
Message-ID: <2026120701-jacket-overarch-4d01@gregkh>
References: <20261206162659.2950-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261206162659.2950-1-25031212351@stu.xidian.edu.cn>

On Mon, Dec 07, 2026 at 12:26:59AM +0800, YuanZhe Liu wrote:
> lp registers one pardevice per port when a parallel port is announced
> and keeps it in the static lp_table[] array.  The character device is
> destroyed when the port goes away, but a file that was already open
> keeps using the same entry.
> 
> lp_detach() unregisters the pardevice, and device_unregister() frees it,
> leaving lp_table[n].dev dangling.  Closing the still-open file then runs
> lp_release(), which calls lp_claim_parport_or_block() and writes
> dev->waiting in parport_claim_or_block(), touching freed memory:
> 
>   BUG: KASAN: slab-use-after-free in parport_claim_or_block
>   Write of size 8 at addr ...
>   parport_claim_or_block
>   lp_claim_parport_or_block
>   lp_release
>   __fput
> 
> The same dangling pointer is used by lp_write(), lp_read() and the ioctl
> paths.
> 
> Keep the port device registered until the file is closed: lp_detach()
> clears LP_EXIST and, when the minor is busy, leaves the unregistration
> to lp_release(), which is what ppdev does for the same problem.  The
> port and the low-level driver stay referenced until then, and
> parport_remove_port() installs dead_ops, so a file that outlives the
> port only reaches no-op operations.  lp_wait_ready() and lp_read()
> return -ENODEV instead of spinning on a detached port.
> 
> lp_release() drops the port claim before taking lp_mutex, and lp_detach()
> takes the same lock, so a close cannot block behind an open that is
> waiting for the port this close is about to release.  lp_attach() skips
> a minor that still owns a deferred port device, otherwise re-plugging
> the adapter before the old file is closed would overwrite
> lp_table[n].dev and alias the state of the old and the new open.
> 
> ---
> v2:
>  - Do not hold lp_mutex across the port claim in lp_release(), so it
>    cannot deadlock with lp_open() waiting for the same port.
>  - Drop LP_PARPORT_CLAIMED when the port is gone, so it cannot leak into
>    the next open of the same minor.
>  - Release the low-level driver's module reference when the deferred
>    unregister happens; port->ops->owner is already NULL by then.
>  - Report -ENODEV from a read or write that outlives the port instead of
>    spinning on it.

No, please slow down, and really, just stop for a while.  You are
flooding us with obviously untested, and broken, patches.  I've now
added you to my "do not take any patches from" list, and odds are other
maintainers are about to do the same thing.

Please learn how to do kernel programming well first, don't rely on a
LLM to do this for you.

greg k-h
