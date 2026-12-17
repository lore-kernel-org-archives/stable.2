Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518094;
	b=fbrLEWyr2lG7TX9C68AYHVcp2SjY3ONh4RGQk8JqWWsNoY+QjNuYz0ZUrUDb2OnzslrB
	 j5urEaPexy4XjeJCOcwEH3ioqmyWYuJW1kXBzd4nnytdki2pExGDAQFzBS+vY2pFuO/in
	 sghZGDpJdZJmo2j808O4mk6ZV+mk4SagpipAuhXJEbRoAYClYGKDo6CcC+5JkgTR2XPeZ
	 Wv6MxOzHLZWXEEHNX6JDYCrmgJ7rRhsDcbCXBxbGjA/9ItvYrHIfMbB2GLWUT8BVMYhVZ
	 fYIfpi6FGkER5zSXkXpjDvPEZUbD9PkNYJBnQQGmvWNcr/gfGuS5p7nSRgtwThON0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518094;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LJ4vgafYWtrpk3Qm79njoL8287RbVUKDwIQIVgpOVmw=;
	b=ZxCwkLEP3GSCpw1nYNWOy1/aD8YBn7K+JmeIe92WYEhcT4Gb8ZCIfV4tDxrmWH7Ltfks
	 BqnrQ5vZPcYUfTEyUdP5BNgVfOVNmVygQIWuN0haq637ELjjNhyQoTtSJpLjOdttf6rlb
	 JxQzruuIn3CydsMt4PLebX7lMT/o8XWM/cnuSxN6RsvlKo6+wTacitIp1k7nEip0lmGtk
	 5ryfcNFtMV0NfxOdB4k0nLjQGc2Eo4pB3rHGmxO3ijT6Ll6fczsIXbOaEhe67qZwgu0at
	 zCL7HsXWNLKP1ow+XsCQTMOuNJg8Q7hVamz/kswupAhXvewvz8jZpsK6TR7ECueqA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIz9fFML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC36606A31D;
	Thu, 17 Dec 2026 14:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SIz9fFML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABE881F00936;
	Thu, 17 Dec 2026 14:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797518094;
	bh=LJ4vgafYWtrpk3Qm79njoL8287RbVUKDwIQIVgpOVmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SIz9fFMLjdodYascUfaqjcEow4GvchTRzM59Wsmb4PbH/VV1u9Ytw/1/TF60g/xh1
	 nojhywKkvx+E103ymYs+rlhSdNUsoqOA0Q2TkXczbONjNIzvMrcfAGce/roSGU67OG
	 objiUqkIMbmJpmu6G/NqRlgiIuvh1NLQunCU+evs=
Date: Thu, 17 Dec 2026 15:26:14 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Abdifatah Suruur <suruurism@gmail.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] char: uv_mmtimer: prevent read-only mmtimer mapping from
 becoming writable
Message-ID: <2026121704-atop-climate-ce8a@gregkh>
References: <6b23c79b.a80d427c.33aff9.0125@mx.google.com>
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
In-Reply-To: <6b23c79b.a80d427c.33aff9.0125@mx.google.com>

On Thu, Dec 17, 2026 at 03:29:31AM -0800, Abdifatah Suruur wrote:
> uv_mmtimer_mmap() rejects writable mappings of the system-wide mmtimer
> register page, but leaves VM_MAYWRITE set.  Userspace can map the page
> read-only and then upgrade the mapping to writable with mprotect(),
> after which it can write to the shared RTC registers.
> 
> Clear VM_MAYWRITE on the read-only path, as i915 does for its read-only
> objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
> (CVE-2024-53071) and ptp: vmclock (commit
> a5edadbae57e2298a56cf7a4e774a027905a331f).
> 
> Fixes: fbd8ae106850b ("char: add SGI UV mmtimer driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
> 
> ---
> --- a/drivers/char/uv_mmtimer.c b/drivers/char/uv_mmtimer.c
> --- a/drivers/char/uv_mmtimer.c
> +++ b/drivers/char/uv_mmtimer.c
> @@ -154,6 +154,13 @@ static int uv_mmtimer_mmap(struct file *file, struct vm_area_struct *vma)
>  	if (vma->vm_flags & VM_WRITE)
>   		return -EPERM;
>   
> 	/*
> 	 * The mmtimer page is a system-wide read-only register page.
> 	 * Prevent the mapping from being upgraded to writable with
> 	 * mprotect().
> 	 */
> 	vm_flags_clear(vma, VM_MAYWRITE);
> 
> 	if (PAGE_SIZE > (1 << 16))
> 		return -ENOSYS;
> 

You patch does not do anything :(
