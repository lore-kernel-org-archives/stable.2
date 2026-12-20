Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778733;
	b=efPVhSziHlz7clu/+yBM+5sKpooVO8oIoPyHA4crA/KCVeGcasXAbAykc3UYvTBLSNlQ
	 oTD7YpVS3r+PraIpwwR1Htau3ipIvykFSQ8zd6+k+QheMPb+XMiDjUvc3Bi6OeFWIujwW
	 iX9J2xKDnXbzL4nvFYMHezt25SdYVHiS2UDi4z5kP9gNZMaVJosB1wNrKJjAlLpjTeSeO
	 bhzY9UM1STJJbu9k7G12Y7v/7vfB0uipO8orzwSdqbQJe4LheC51ZGbPfwfCmfdK9j2EA
	 JwJDqIeApdoFiO77F4SMpaPmg6UnWetbSj+qqvMBAOgyyD9w4qo5vvmp2dGYSy81Fwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778733;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FG36EzTO447EMalUSKwmoqLgxTxwSGTZy2MeJvoEx/g=;
	b=ykm4vVQOSo8MBNtd6BEgJpOASq1FQGRJ1YcYXBVU0puOZbTOmpX/dQYBSqjs+/zSxRmC
	 b4TqViAC0RgeU63KkVeb/z7qB0cMvTncly90xWR3wTQB5RGtNShxNLfxFtdoHq/7w86II
	 P3vhQNw4+Mi+8K++SSRgDx4Yb3w8yAcVWkuqiTJgSjwAMRE5erOTrncJuAcrH88CIV1hy
	 PehjAnoBXFw0bssCxz+VPv2JZK1d8PYe6o2r1FMk72nMSFCRBf6eRScMmJd6g9rL0wzVj
	 UpJVZLwjzYSGh2RMEvYnXj05N6r4cLksDg0P8HIXvGrYy7JaQzF3pv+nAIQRdFH+m+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uzG5r3tC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53E5606A31A;
	Sun, 20 Dec 2026 14:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uzG5r3tC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F831F000DB;
	Sun, 20 Dec 2026 14:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797778733;
	bh=FG36EzTO447EMalUSKwmoqLgxTxwSGTZy2MeJvoEx/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uzG5r3tCIkgzECAeurSLZwc+LY9NP1v7eFSVd/uS+vgzrw5j74j4G6lh/u0xa+YjQ
	 fD/hUyXoOCiKINbKz3gHizhQWlOyM/opgn5U1v//PCTCPzaBO1YCrantEju4ixVwaI
	 R1LrJtxdR51oV2vuxLSyi3VhEX8BzVJpLlh1jD9M=
Date: Sun, 20 Dec 2026 15:52:17 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Steven Royer <seroyer@linux.vnet.ibm.com>,
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] misc: ibmvmc: Copy user data before acquiring
 hmc->lock in ibmvmc_write()
Message-ID: <2026122027-salon-agreeable-86b3@gregkh>
References: <20261220132201.4162990-1-runyu.xiao@seu.edu.cn>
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
In-Reply-To: <20261220132201.4162990-1-runyu.xiao@seu.edu.cn>

On Sun, Dec 20, 2026 at 10:22:01PM +0900, Runyu Xiao wrote:
> ibmvmc_write() acquires hmc->lock with spin_lock_irqsave() and then
> calls copy_from_user() while holding the spinlock with interrupts
> disabled. Because copy_from_user() may page-fault and sleep, calling it
> in atomic context is invalid and triggers a sleeping-in-atomic bug.
> 
> Dropping hmc->lock around a copy directly into vmc_buffer->real_addr_local
> would risk a use-after-free if a concurrent HMC reset frees the DMA
> buffers under hmc->lock. Instead, validate the write size against
> ibmvmc.max_mtu (bounded by MAX_MTU, 16 KiB) and copy the user payload
> into a temporary staging buffer with memdup_user() before acquiring
> hmc->lock, then memcpy() into vmc_buffer->real_addr_local under the
> lock and release the staging buffer with kfree_sensitive() after
> unlocking. Pair READ_ONCE(ibmvmc.max_mtu) in ibmvmc_write() with
> WRITE_ONCE(ibmvmc.max_mtu, ...) in ibmvmc_process_capabilities().
> 
> An LLM assisted with this patch. Our static analysis tool flagged this
> issue.
> 
> Compile-tested only (ARCH=powerpc pseries_defconfig + CONFIG_IBMVMC=m
> W=1 build of drivers/misc/ibmvmc.o with Clang 21.1.8, zero warnings);
> runtime behavior was not tested.

Please actually test with real hardware.  You all _AGAIN_ flooded us
with a ton of untested and incorrect patches.  Please do not, I've now
just added your domain to my "never apply" list, odds are other
maintainers have as well.

greg k-h
