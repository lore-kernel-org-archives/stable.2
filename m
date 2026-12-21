Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837236;
	b=xEU6Z/G2oxf4LXCLF65wQjBjz9tAVkAjLjhEvinQwplleFz/VLMmduQSZuiMjfYNUkGT
	 wq05ap2nSjeI80stVrNDa1xpS215dm6b/bReyj3G/eW/oA2qoeikrrVfLvBWUHx16MvGw
	 UgPW3MF4VVPsdN8dOQJMCgPK7IlVmL+9eF4HjGKvEfYmyHLpLYASuLGDh9Mm3Kzf0c2Sn
	 dUST2mmGSxO3rjMNRgURfmSpayaRwy9wEZ4Skx8TP7HKLyw7xLEwNhOaFQpFxP5I85Z3v
	 J6cGcpO11seINfVH5JmDmKcRDWm6hv1wMWWysMfJ6w9b8RU7jPm7eVejux9JXboVnzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837236;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mHwHIHxAh4SEK+5tWUplm9Dci07z+N5B4rAGcKqOjdA=;
	b=oxk6ZodEuilDD7oUKW8fmImoRGIjQ00kec1V2i1842MiC/y0h+pkjfgqMvST5Obs69iA
	 xZ09YDd0EyP4bYeqgcF7OtwvSJ9oyHYYJjCCHMh2ChANnsxBjiPfAhc/t/PBGXKyq8oO+
	 c7v+2sWTbmMDzmbjkF6xwSo3opCywfamq8ikuWzc2RIXBKv1Xro0BpM8nfPVMz7ErGYaB
	 5VzBUgd1WchKhJl8cNhvGqC2hk28gcE6/iLJ1SuEhq4G4WVeRZYtTkzRiFyu43ua4LZQx
	 vjgZAyqnvQc6SX/xVv+kA1Bi+167E66R73F6oJOb9fH7jvALSB6tGcfnAWQptddxQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CVyYZ/XX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE284606A31A;
	Mon, 21 Dec 2026 07:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CVyYZ/XX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E491F000D9;
	Mon, 21 Dec 2026 07:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797837236;
	bh=mHwHIHxAh4SEK+5tWUplm9Dci07z+N5B4rAGcKqOjdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CVyYZ/XX0sOT7WIQVQLzGWUploK/KDIlyozb46A7fZ81rgUXWcxX7v7jnybqk0qed
	 b9DEEb9S9rfdXQIl9AlakxcfxDGo0hpM7/jFh+ag0AdoTt1FsOCioS1It05JwfBFGW
	 74Zppjo1k1YDTFdHMizG1DvQ49keMLKeQ7OCByXE=
Date: Mon, 21 Dec 2026 08:13:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Yifei Gao <gyf161023@gmail.com>
Cc: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: ibmvmc: serialize VMC_IOCTL_SETHMCID
Message-ID: <2026122100-elliptic-mandarin-fa67@gregkh>
References: <20261221012315.23719-1-gyf161023@gmail.com>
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
In-Reply-To: <20261221012315.23719-1-gyf161023@gmail.com>

On Mon, Dec 21, 2026 at 01:23:13AM +0000, Yifei Gao wrote:
> ibmvmc_ioctl_sethmcid() reserves an HMC and sends the open message
> without any locking. Two concurrent calls on the same file can both
> see session->hmc == NULL and reserve one HMC each. The first HMC is
> then unreachable from the session, so ibmvmc_close() neither closes
> it nor clears its file_session: the HMC is leaked, and a later CRQ
> reset writes through the stale file_session.
> Both calls can also pass the ibmhmc_state_initial check and send two
> open messages for one HMC.
> 
> Serialize the ioctl with a mutex.
> 
> Found by static analysis.

And obviously not tested at all.  Please don't do this, and send a "do
not apply" to all of your recently sent patches so that maintainers know
to just ignore them.

thanks,

greg k-h
