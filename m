Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444547;
	b=IV4TO2Ec2sDTpMyT93EZKXhYDI6brsXTpn44BhomHZP8Fj9/6ZjwfPpS5ZKQQUkhwHwi
	 6lOQd6LM2FGBPqIEok2Bt0U1mcAjK/bVjkowTKP9hVM5d/4NJ5LkXsY42Tc2AGdK7WRjm
	 J+R2LThGluNGJhABrDhWbdBJ3luCUa1qUbnDE1ll+xXcuiR0fOpOa1dXiKLeN9bSeyXqK
	 Px04gTflrB/K/FoGi1iUuHhXr5qN84AWng3JHW7yAZh1pCdSrvBpIZOhcjG48c+GbnjAR
	 KnnENioCWs0P7x1psAWF/bhI2PiSKwIdA96MXGokHsj/2MEt1mI1MfRUUcBefSsQcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444547;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZA402CqnFoNERC47hNEULBRJdCemw1HxezqA2HXhOPY=;
	b=Oynu7J0PTUTkcHEJzy/uCfnZtQ8jphhF0MfQg44ef9buM3Uho3U3CTEIZ27ZZ3ki/0Pe
	 rqTgphZ7GTaCeUajIJSEgJD3ycls0xkTsRZ/VRv2fmCUKqCCiCWJ1RkY+MKhEIMpP/j1C
	 UctIuquQH2LxqVmNFHEnq7ZhDMYSvrm+pHXe4IAnjX6d9vyfYcl4ZeZvDHiKC1CGWaxNQ
	 aWo2sX1eLPu+i9nQeGsNNHbLZ24lmBJRnBk09BdbLU8yPJgIIx4i6AIOA3T+ZQz/cKBfy
	 yXspABHJ8eg1iupzDyeIhGDG7tGyrEbOuKRYXvUwXgi+P3VDOVxnw5/uwLDLsdEzc4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fulFxJ2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F36606A334;
	Wed, 16 Dec 2026 18:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fulFxJ2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CBC1F01562;
	Wed, 16 Dec 2026 18:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444547;
	bh=ZA402CqnFoNERC47hNEULBRJdCemw1HxezqA2HXhOPY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fulFxJ2b7wsQMVzwPuQYA7y6bjQnDL/5tXioLJ9pkHm+IjaPyx+oOizei+/EXJi5N
	 Y0/MALU+AmIq2a37/S9An65nTRWFbaqWlZgD4g/nnbaG1ly6MGQresUVrJDdmBTjtF
	 zcl8Qs2pXrjMQpwUxVGaS8WAWCPNyntSX/OUiIe5NF5Iamtxy/lTfKHS/eeTNwUygy
	 jbuh7mLl68w9k6xitNMU1K/meqwcaLFKuQIKANK4kb7pabzMPhEnR8tD5nsUjctdIS
	 Gi9pADE8PlQJn6VTMnSGBWE2KV7gw5vUOzNkxjZpgZtGQf+N79zkk+BF3eJIqxldsY
	 oG4KWsE1+sNSA==
Date: Wed, 16 Dec 2026 10:09:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Hongyu Guo <guohongyu@cmss.chinamobile.com>, <netdev@vger.kernel.org>,
 <pabeni@redhat.com>, <anthony.l.nguyen@intel.com>, <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <stable@vger.kernel.org>, <13057616121@163.com>
Subject: Re: [PATCH v2] idpf: fix vport_id used as array index in MAC filter
 async handler
Message-ID: <20261216100906.41a083a8@kernel.org>
In-Reply-To: <43e42e0e-d099-47f0-a4ab-965b6e936a75@intel.com>
References: <20261126020854.233971-1-guohongyu@cmss.chinamobile.com>
	<20261126092627.255454-1-guohongyu@cmss.chinamobile.com>
	<43e42e0e-d099-47f0-a4ab-965b6e936a75@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 27 Nov 2026 09:44:52 +0100 Przemek Kitszel wrote:
> no need to repost for any of that (as long as Paolo will merge this :))
> Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

Looks still relevant, applied..
