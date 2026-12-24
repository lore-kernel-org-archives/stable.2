Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102738;
	b=vWc0yaTZpYGHasndu9Fhax3r60jIFxys5JH94c7Ip6gwK5S3KRBeUWJ2GI48Oq/uWV0g
	 Wv1l7V/V1O0sQVspWv/nNC6JqxoKQJULIgwVqvicKkXuQpzhiaiQF0QhkXq0tXdtETJpI
	 +kPcqs5/PKVb/ID/pjNgHmyALWltBH6D2sdGDEKGXvlzVzMPPkD2N3o0LeXfJwwPXoUDP
	 /9f15Dl+Tx+JReomBRMBbQk4OnYE6F9GuS6xQyI3c+/SL4el9zV+tkFUO57zDEhTlgqrP
	 iIW8fxHF1qeBupCvB06lDAXRH4gpMaX3JL6U/PFqqrItjGu0HMgKAIUvC9kW+ywGFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102738;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cw3jp8TnzowDsUwJeWDYHpmPqdEho8+3i3rQPGNZUWc=;
	b=MB7uJUZ/9msOngqpH0H1HeJvuZi5tBV0Pz9O6xo7MGUnxhybCWa/ZOBURMS05RPl2Sgg
	 /NpXemlrkwhPo0RM1ICBh4/JHVFgpuodoD2H7CKJijvswQ7z46MEeTRtZzKTh5G5udF90
	 ZjUQelt67Wsw48CywQ+JIgGMWLenMPKe6KZkwYQJtjygtOwmQbOpq2wpnVK7y7+HYJPb6
	 DuL9USxRjbjVTRVofOLB/nhuj2dQJylv3/RmopWDJTLI2UQfnC0uLeL9/CIaWMfVT1Fec
	 qi+Ey6r8SCg9RCzudeQO9xJoe/G+Chc3Y9iA8YAjH2b0lOLDc+n0ARvmJuuex+K79bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=foWMzXqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88776606A31A;
	Thu, 24 Dec 2026 08:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=foWMzXqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76D31F000DA;
	Thu, 24 Dec 2026 08:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798102738;
	bh=cw3jp8TnzowDsUwJeWDYHpmPqdEho8+3i3rQPGNZUWc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=foWMzXqFe/ZBEkas6OiPN9ZSwGjljeqkNLGTixVOJUVlAlIhakyS3GIAgrmo01ssX
	 kx/F1EP72H9cuq+nEaXZYExZ9xFvfUo5Ac3UdZBno1ruYIdUBs2qkeYLIUPKS135lx
	 ISFjwayDx+UnU/oX48p/05x0k7ddANxn55HiEtEo=
Date: Thu, 24 Dec 2026 09:56:05 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Sanman Pradhan <psanman@juniper.net>, Chia-I Wu <olvaffe@gmail.com>,
	venkat.yadlapati@yahoo.com, linux-kernel@vger.kernel.org,
	kernel@collabora.com, stable@vger.kernel.org
Subject: Re: [PATCH] nvmem: core: allow reads and writes beyond the device
 size
Message-ID: <2026122413-flavored-hurt-ba39@gregkh>
References: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>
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
In-Reply-To: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>

On Wed, Dec 23, 2026 at 07:01:30PM +0100, Nicolas Frattaroli wrote:
> This reverts Commit ae35ac13e1a5 ("nvmem: core: reject reads
> and writes beyond the device size")
> 
> The device size is not equivalent to the size of the device's
> address space. A 128 byte ROM with the 8th bit of the address
> bus always needing to be high is still a 128 byte ROM, even
> if it has 256 bytes of address space.
> 
> By specifying that nvmem devices aren't allowed to have holes at the
> start of their address space, drivers such as mtk-mfg-pmdomain.c are
> broken.
> 
> The size member is there for sysfs to specify an EEPROM's actual size,
> not to give the kernel an excuse for misguided attempts at memory safety
> fixes.

but without the check, can't you run past the size of the device as
well?  Where should this be checked?

> Revert the change.
> 
> Fixes: ae35ac13e1a5 ("nvmem: core: reject reads and writes beyond the device size")
> Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

No cc: stable?

thanks,

greg k-h
