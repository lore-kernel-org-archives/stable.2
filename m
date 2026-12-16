Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426663;
	b=iYBaP1KuBlSI4UuSveFTL3bAG27U30+pSDhpQ0m6Ck7E3ED4YOerN5JJeSyzNHOAtmhb
	 vGYUiTGb9NiNY/wUAhQDrjYeR3YJRRSmFbNwg1HFDZSmMpzHeREVsvEI8k3OW6GXpJ2Vl
	 4gGCRqwMIN5wvTNhmvekdrhGKE4Ipip1UwkyWELFH47it6IPatWie3zVtvSk7zTjdvUJZ
	 xiuI44PF6zL1Drnku8vMcfCCtHDLVuBobFA28Uz8YKo5sOtlbF2qLoXuZdGyTYfrGUqTG
	 JfvT2ytJc6c21qy8b1IvF6WmW5Cm1ckT8+5cXK1tfp7SVfA9T7ShA4HxcnUvhBvPXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426663;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jhB+UmGcqJndvDVTQlK3q4rFheBxy/i6q4px9mrMyhQ=;
	b=lcXQaOSkgGVWeod8ZcugNLUEmPPJK7WMZsoyb2w7mXknmTDD/LPigM+1KD4vw91e6XIU
	 B2dufPchyMl7sJ9rbDBOEY7mVaw792ymM8CTIkrUahOVfT4/S6EGO+qEtR0zUr37LTa1V
	 KuYUgM2w4mJasqxvJUZLxSQnMdqVBwf4zkKW9IoB4dQs2S6os9inAuQWL/kE0i4nLjDW/
	 nCbgToDmUTf3/KDcf+njT78HQ407WvBm3tDDuRi5GazvHkUfLxW4rMCAbOoYNkYZWdsPu
	 SJYWs+8AbCvqMq2iB3A8XQ9k164aMSR9ijRnxAWvMLQ6Ob+NSkFZcr39pbgJD8lzHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kCYV6qVY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E85C606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kCYV6qVY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 801461F01565;
	Wed, 16 Dec 2026 13:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426663;
	bh=jhB+UmGcqJndvDVTQlK3q4rFheBxy/i6q4px9mrMyhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kCYV6qVYUtXk6s0uCbP+p3dKajACdOn9hv8l7vxBSht0qhqrBHZ0r8RczCXjHgN7L
	 qLLg6c+dzCU9tJ5CGsmojZdNX+JpdU9j8J2eqjaT2TDAyz87rMndObAeXvdE/waNqc
	 JSj4UPMlWRChIj57rvmtp3NiZ7MzS+nwIl7ZY2o4=
Date: Wed, 16 Dec 2026 14:07:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.12 6.18] idpf: avoid double-free of rx_ptype_lkup on
 vport dealloc
Message-ID: <2026121626-barricade-hamburger-6abe@gregkh>
References: <20261215193751.1607768-1-rkolchmeyer@google.com>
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
In-Reply-To: <20261215193751.1607768-1-rkolchmeyer@google.com>

On Tue, Dec 15, 2026 at 11:37:51AM -0800, Robert Kolchmeyer wrote:
> Commit f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()") added
> kfree(vport->rx_ptype_lkup) to idpf_vport_rel() to fix a memory leak
> during reset, but left the earlier kfree(vport->rx_ptype_lkup) in
> idpf_decfg_netdev() before unregister_netdev().
> 
> Because idpf_decfg_netdev() runs without holding rtnl_lock(), it can
> race with a concurrent idpf_initiate_soft_reset() holding rtnl_lock():
> 
>   CPU A (soft reset, rtnl_lock held)       CPU B (PCI unbind / remove)
>   ----------------------------------       ---------------------------
>   idpf_initiate_soft_reset():
>     memcpy(new_vport, vport, ...)
>       // snapshots vport->rx_ptype_lkup
>     idpf_send_add_queues_msg() // sleeps
>                                            idpf_vport_dealloc():
>                                              idpf_decfg_netdev():
>                                                kfree(vport->rx_ptype_lkup)
>                                                vport->rx_ptype_lkup = NULL
>                                                unregister_netdev() // blocks on rtnl_lock
>     memcpy(vport, new_vport, ...)
>       // restores stale freed rx_ptype_lkup
>     rtnl_unlock()
>                                              unregister_netdev() returns
>                                              idpf_vport_rel():
>                                                kfree(vport->rx_ptype_lkup) // double-free!
> 
> This causes either an immediate SLUB freelist double-free BUG_ON in
> idpf_vport_dealloc() or silent kmalloc-4k freelist corruption leading to
> delayed GPFs in unrelated callers.
> 
> Remove the premature kfree(vport->rx_ptype_lkup) from
> idpf_decfg_netdev(). idpf_decfg_netdev() is only called from
> idpf_vport_dealloc(), which unconditionally calls idpf_vport_rel() after
> unregister_netdev() has serialized and drained all netdev operations.
> 
> Mainline is not affected because commit 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport") moved rx_ptype_lkup out of
> struct idpf_vport to the adapter level and removed both kfree() sites.
> 
> Fixes: f6242b354605 ("idpf: fix memory leak in idpf_vport_rel()")
> Signed-off-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> ---
> Note for stable maintainers:
> Applies cleanly to both linux-6.12.y and linux-6.18.y. Mainline fixed
> this incidentally via the larger refactor in 822cd0923344 ("idpf: avoid
> calling get_rx_ptypes for each vport"), which is not appropriate for
> stable backporting.


Not true, send the refactoring if it fixes a problem, don't do one-off
patches as that makes it impossible to apply future fixes as well.

thanks,

greg k-h
