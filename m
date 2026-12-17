Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517814;
	b=YPuU/K09GbePjA3hD+Z/IRYFtCt8At6MXtLscXzIRGxxSxVp1XrlmoHQTs1VXh1tWm/5
	 8DNdDqn0KfkNfNecRNwWa0FCCSoz3yEpFg+s4T42yKJOtMTySsA+pi4bLwgJLTyMCHnek
	 xj4c9C/LDGkzesVj92PutatxYUGmkMjoGBQ51IEjh9vWQKkPFhjk0uTSPfDKa4EKQ04uR
	 V9ohDxI5UEEvneWF1sRGFM+tTJfhEfoVYXyLM3WPHo3tV6o1GnajqDzHShwJ1Ki8Vhe5v
	 4Qhzfv0InMuMecmcQv8F4gjs/H5rce9hQ2QHaipGfhOE2Hz9qWrxCfhv9bnsP0YDFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517814;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IUviXtod8XL3ZFHYVlmrkKq0hvtOKmwgOVzj39sywqA=;
	b=5Cflk058GqMMP19AiNnKQD8PBa6kBZ1JTalYFXsLI8zdKE/pvfB1+Dd4dnhLWmYTsBVZ
	 IZno4eLAtH96EoYOms/jJ80LLs92jHp7slD6jcV5u6BtLLZYfTOtIV5jjw7AFKnSzMDhh
	 /NB4lQKUPIuQCt/i5O01deojF5R4/+neuA+7XAEZX7NF3liCN0NAwUtF4zIy5r7oTePLM
	 OE4IFgU5p/U7puv4ZjfvdzGVL/8m9SFkqgaRVyv00t/xP7kltrtJMKAKzfKWKaWkC7Xnd
	 TEscbaeAhIZOkUep55BcO8G446zcqRD9oWTkkJ+XfpmjxI1OpxbcbEXNlvfQyGLxPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKolN+cM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1FF606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKolN+cM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF201F00936;
	Thu, 17 Dec 2026 14:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517814;
	bh=IUviXtod8XL3ZFHYVlmrkKq0hvtOKmwgOVzj39sywqA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=qKolN+cMJa1ciNmSs/5T1LLtP+RDZUlsmcqUz9o8Mmu29Wa9V/+icZskgLZ02dvY4
	 v+M2osmh9Hd0h0iI2JY2TOi1ljnPJpmyylmg3+qeqA60wSC7+uE63xlBNkdsMXEQkM
	 LazzvjG815dG3h+pmT5hpzJ/catHlDFMQ88/PxEk=
Date: Thu, 17 Dec 2026 15:25:25 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
Cc: stable@vger.kernel.org, brauner@kernel.org
Subject: Re: [PATCH 6.6.y 6.1.y 1/4] proc: add proc_splice_unmountable()
Message-ID: <2026121707-gumminess-tubular-4bce@gregkh>
References: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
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
In-Reply-To: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>

On Thu, Dec 17, 2026 at 03:58:03PM +0300, Nazar Kalashnikov wrote:
> From: Christian Brauner <brauner@kernel.org>
> 
> commit 32a0a965b8a5b7b505babae2ee10c513ede376d8 upstream.
> 
> Add a tiny procfs helper to splice a dentry that cannot be mounted upon.
> 
> Link: https://lore.kernel.org/r/20240806-work-procfs-v1-3-fb04e1d09f0c@kernel.org
> Reviewed-by: Josef Bacik <josef@toxicpanda.com>
> Signed-off-by: Christian Brauner <brauner@kernel.org>
> Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
> ---
> Allowing bind mounts over /proc/<pid>/fd/<n> magic links can leak
> mounts until the process exits if the corresponding file descriptor
> is closed.
> 
> This also causes LTP's mount08 to fail on v6.6.165 and v6.1.195.
> With this series applied, mount() fails with ENOENT and the test passes
> on both kernels.


So this is a new feature?  If you need/want it, why not just use a new
kernel release?

thanks,

greg k-h
