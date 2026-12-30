Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665409;
	b=Tgs7M0a+mHq9kVeocaKZ7wg4+2NxNi6wTbMU6o+O1m8k5+r4+quDCU6PEtPV4CDyk+Cm
	 MZ1lUhoV2bzFQYMt3m+HF6iZl2Mc+bP+0cetK6PEqxIq5MTnbTtNezCnHEEOPaQjNTQmg
	 Ns88cZJ63OhZLp66mYGzYIKIzeGafpIQs+EUnEdQJY0Q02QUPUu2tnh99LfUsACSZFcuY
	 WkXPOAUP4DGvsLBtiS+86HscZ6xXkfR+SuzG3OI68EJlN1EU0k+Pq6cfQBJ7JyDUoPN/M
	 PLfPFdQ92EJW0ssVGmScxu1L1JIUQtS2XU3201aBiAxeVCm6EufQl+z8DbzIqGh90+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bOwXV2UmRH1SGWiG7u5pWdCoTosF4W5nlyxMIZp01Pg=;
	b=SXUYjHxehiZ4WJQHt4sVBIKMyfj3qGEb8MUdCN/T/LeyaqnYa5RNrL1ZuKHyzLny+3jx
	 93GwAM0okINdZpo7T6vrTOrX1gqlumbAX4eArUsywBxvGM2jUwG8/RxYgjiBa7BaWIlpv
	 mq3gPtOhy+TpSgA6fwgDstFib/NAe+zfJ7LaTJMUInQMefIdMeJkTQSMRVRIZymfjdkLU
	 mNtQ06Ji8XxzWz81qd8i59y1G+I3peR6gTP7ALtv3AFZznIHLDKsExx2Ol49C13E/SNn/
	 NganEA79jk8UwLVG4XbFWOX53WKI0tU8sLeSSVMjLg3E2NQSU2o2/LcIi8de8vKKccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZpWe+BT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFD4606A683;
	Wed, 30 Dec 2026 21:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZpWe+BT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C591F000DA;
	Wed, 30 Dec 2026 21:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798665408;
	bh=bOwXV2UmRH1SGWiG7u5pWdCoTosF4W5nlyxMIZp01Pg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PZpWe+BTm7sxqW8HflpxDolr3bPAxDpCo4Zobq1Rq+JOu25H6TZJKcgWlgA+j6I4n
	 hCAy2XFry5Mw9CNQ6EPemZMbknDP1OxtxwLZ7s/QhmaoXouyhGs3PFt7/d5XO5hFB0
	 WhEILN4F7SP+GerXIWJ7YEcUAzwc5TxhTLoQ6N95Bx6OG/rNAOVw91DZU6vMm0dcWo
	 AmzZkesFOdetS0LtgOQDvmCTy1kSPJWx5zusPD2zrQj/BSYdZ5xtBIOhEVjfxAZqEY
	 xYpDZKusOBBos4bxXh5JtRrBbdHKco8/xZQa7gU9oHQbpkxOtbx5tHqCzVJjoCXOlO
	 v/IZNxSF8va/Q==
Date: Wed, 30 Dec 2026 13:16:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: Madalin Bucur <madalin.bucur@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: dpaa: Do not release a channel that was never
 allocated
Message-ID: <20261230131647.1980848f@kernel.org>
In-Reply-To: <20261230203818.2359-1-pepe.schlehofer@gmail.com>
References: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
	<20261230113623.41ef51b4@kernel.org>
	<20261230203818.2359-1-pepe.schlehofer@gmail.com>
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

On Wed, 30 Dec 2026 21:38:18 +0100 Josef Schlehofer wrote:
> Please excuse the brevity in the commit message.
> 
> On Wed, 30 Dec 2026 11:36:23 -0800, Jakub Kicinski wrote:
> > You tested this against the model of the HW? Is that what you're saying?  
> 
> Oh, no, no. I don't have DPAA HW and it was not emulated. I found this
> while digging into the fsl-dpaa1-net [1] package in OpenWrt, which is
> shipped for the generic armsr target (also runnable in QEMU [2]).

Ah, I see! Makes sense now. Weird driver..
