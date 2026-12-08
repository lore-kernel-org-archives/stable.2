Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690817;
	b=eTpvs+amSWvdojGGEwj3RYHZY90Uj3FfR1EmLBKnE3TUTkhM1VVW9r9knZQaSY9E+/ep
	 3vCpm4UmdgjjGq+WissJ6WGAxj+dGRAdNmbFpEzIYteW10pnMrBnKZ8UqFC+XAateC9gs
	 ViIDmJt458d4dqL/qJsqCfTEKdAA/jlCAukSLLH68OfS8wdgCoLbBHgFw1i1JRJgpHdRV
	 mm289aSHzYmDA1mjlvyLXSUdARD/31j8jj4hbtNi65uKeYrpsaoDcI6h6yGljnF4BoXqt
	 8YT94hgiAt6AoVs0I4qhJIv4zVcsXbv3UQyG85jwNJVDnQvNSo5bwItXM+hUEKEwemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690817;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8qV8eRKZCpWvdwdz2rgIIDeMgNkQZsRxxi5ECTBDu5A=;
	b=kkzH61wz8K2dIWCysJUWuOJWLujxzq9866/dI//EyfDQtVGE4rjPbJSpuBXNMmkz+iIw
	 5CyZ5Ommthl9ismya7gzK0JP9xjOKsWpBqycMPftwHkx4ZXMgjD8Ii6vqGWHQvSv4m7Fe
	 X0W2rGypjiLUM+ktB+QPHIIiq1/R+m9qVi7mjW4QiIO/kTGAlvgPSTVtv1t7roCLEKa/e
	 UBGT7c2N4BvVkcbeHa5KnNGONjn+Fau3fDhUoiaDkHJM4vjdATzbJLrJVjQmD/phialJv
	 nsM8Rye1mGLZwFqQqP6ovpDElu2h8hlP0hG3rsgORP3OK1IHNBa68+1s8pG4APVlBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WFNtZZcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F40E606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 00:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WFNtZZcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547F71F0092B;
	Tue,  8 Dec 2026 00:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796690816;
	bh=8qV8eRKZCpWvdwdz2rgIIDeMgNkQZsRxxi5ECTBDu5A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WFNtZZcgrw06TITF2/kX7Yp35NM4sdk0YPV6CjntbIxLr1zXvhjsIr2tsFloBcGPM
	 wfjVw4SyWvzg4nJVAdXGXqSKDCSKc3ruGMWrcFID64+xijOllgFWpjgdanWcU8nVyB
	 LJZulvEhxl3Z2ZRVquJwOf1IbSChCwCd/uMMKytA=
Date: Tue, 8 Dec 2026 09:46:54 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: stable@vger.kernel.org
Subject: Re: missing backports for 6.12.y
Message-ID: <2026120829-crowd-starving-e247@gregkh>
References: <8d53eecb-7ca4-45e5-aa7b-9a9c5d4e3cd8@app.fastmail.com>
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
In-Reply-To: <8d53eecb-7ca4-45e5-aa7b-9a9c5d4e3cd8@app.fastmail.com>

On Mon, Dec 07, 2026 at 02:46:23PM +0100, Ard Biesheuvel wrote:
> The following patches were backported all the way back to 5.10.y but were
> omitted from 6.12.y inadvertently. Please add them there as well.
> 
> aaf3ed0f4629 efi/libstub: Don't replace an existing LINUX_EFI_MEMRESERVE table

This was missing, now queued up.

> 4c86b5f3fa78 efi/libstub: arm64: Don't use the platform register x18

This was in 6.12.118, so all should be ok.

thanksm,

greg k-h
