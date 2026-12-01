Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105959;
	b=gf1oB/47bae6DAzX86dZ0S/B7M0kmCiKAiOSpL/dxH7xgADy+7WBmE9B2363gIL5dQes
	 iMdELcczSkUI3hSiobql6sAISEOrEl3yw7CVvo6+jsOL3tqUlgEYB2wM3h2fj3kzyIAlH
	 EUBR8I1auLtsy/EVhAqQZyR0IbJLpxr/CF14mgDDdofM6WojtwHvxvc5BFzRGDfzX0q4K
	 yWNfEvFJ/kl+RmUzi7m9GVVtiENxOJR2fp82TECtEoBYX1WZVaWuuFGe4q/+w4X34MaE1
	 zSvA9VPFcPuRHWnwpu0LWsxneDMjiPseSU8Mn7/GHPDgtEm0WRabTesDf8YRgF4zuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105959;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y4EKA3Q9KUi1WAunYuJ2CaGoYPYK/9eJNq7D/q1OM8c=;
	b=KVXmuhrV+ocIwLYOnStEJeQoUbjR/8LQeULf99djgtdA+wAPTS/EYkAt8Nl+rhxekUNQ
	 RdBf450BwPCqAf6c1adSf4Spi0LgRCZH38U+XCpQBcLxPU7VC/jjpzCesWFL7yO3gZlSk
	 4EdF6rEZVMIIw+7e0Mky2WYYRt4Z50ptK94F5b6XXv3BW4oFFTATbisW+2P8FFdnKjcoo
	 xJi0/TMBcNu5RuN77/OU/LgmfH91O02rCLVdAQz+gzHMoBUY/5Z6/KIKrD2N/iIjgeuJK
	 mbFO6n9XyPluoh0va4qqfg+0SmfFasdWA2Fyy54f6PNVE/x+gIWXRbpyrr9q1fWVa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KdPy9Cbn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAD8606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KdPy9Cbn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7557A1F000C1;
	Tue,  1 Dec 2026 06:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796105959;
	bh=Y4EKA3Q9KUi1WAunYuJ2CaGoYPYK/9eJNq7D/q1OM8c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KdPy9Cbn8lqF5+uCcj30gZNoaa1GSfgSYmPYSVvVo1c1Lp0jCprShAJtvSNdi6T2k
	 IngpBczD8Uh/wFyi4PD28RmPbGo9af22Utk2OG0tdPSnNql1cRawH9vNVCv/ZYN8ZW
	 eScgp9+3IdI10tgTZRO1FRQ4qAjYm0/bZYjU2eTA=
Date: Tue, 1 Dec 2026 07:19:15 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mario Limonciello <superm1@kernel.org>
Cc: stable@vger.kernel.org, "Lin, Leo" <Leo.Lin@amd.com>,
	"Gong, Richard" <Richard.Gong@amd.com>
Subject: Re: Backport TPM fix
Message-ID: <2026120106-twitch-exploit-229e@gregkh>
References: <3830d260-fc55-416d-9a61-c70d4ee1e271@kernel.org>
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
In-Reply-To: <3830d260-fc55-416d-9a61-c70d4ee1e271@kernel.org>

On Mon, Nov 30, 2026 at 10:25:31AM -0600, Mario Limonciello wrote:
> Hi,
> 
> This TPM fix from 7.4 should be backported to the stable trees.
> 
> commit 313acd594a799 ("tpm: Call cmd_ready/go_idle for each command
> transmission")
> 
> Please bring to 7.3.y and 6.18.y.

Now queued up, thanks.

greg k-h
