Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455085;
	b=4jHrgiJUOP1SM5+OepaSFbNnw8tHCkods6uxJfEWE00Its2gphkNfz5Hz6ROAE/OuWx/
	 mKvASpXHLLDT9rguyoU74LN4QUsqKqABpaCglVF3GyTT1OvDllcbEdi/6ZJ1ATaY9iJc5
	 8s3nXbsAu2UwiTL1pUSs4hxe90X/hmZ52JBtKXqg0QmhC7QW+mOUMcOzcAk1AioSauak/
	 YbLArE45Z7ZOTxXHQuDFBbMd+Z+Y1qTp7QVQWGCVMn9Kk9x4pHesp20qOWgqJYSfApRl7
	 mH6C4hli2AYUOq1MCWAmGRu3TmbdkOFf0T6ic5osW0ynT+bWCel7OlluKSwivSQVYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455085;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pj67geNwhMphSmGch0iEQI7L0pmtfWgHzWHPRYAlLUY=;
	b=jZw47mSBGTxRlrUNdZJuALqbmyRShkEH8ha7oYrswJ3TRd33irZhfOtfR+LKUvihb2Ht
	 I2wxsC9aoqadBblXcvLCfbspLvK5FtCWx5ymdyQoHUI4nT0JcHjywCDhJHUCQ0m1joRyB
	 Lb232q2QDXGJoUBa7CEu6iQZKBsdizTNWCcBS/QcWDSzbBBJbLMaxIrdPmGlifFOli/uh
	 jwtokX96YPiEbPuBSUJunn7jwsSyKzExT03DrI1kFDvSZKpf6lyhIWVeZsP7kmzZ0Eqpu
	 XRKP7S/cnGSwep3eUdN/JzpaeaIKidY9eIC8IvcjtaZ9SBatPHHi5qocEp6UFwHVe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UF9nfxqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F36606A685;
	Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UF9nfxqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5112B1F000D9;
	Mon, 28 Dec 2026 10:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798455084;
	bh=Pj67geNwhMphSmGch0iEQI7L0pmtfWgHzWHPRYAlLUY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UF9nfxqSebZpY2EYkLs4jdofbtHJskMDtIg/uA03Ha9+IXkxLNIwJ0w3jpoeTyslA
	 5qyBp+L2unB3+iuzbi+Fbf4VqCbaDJ2l+l6FjQTK251tHQt5RYm7s0Lk+0oByEr5Db
	 /t2nMvcRUt0CTb8ytlqjORosFG/tw0Y1Jyx54bMM=
Date: Mon, 28 Dec 2026 11:51:58 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Saranya R <saranya.r@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: dwc3: gadget: Fix spurious suspend event during
 HS link training
Message-ID: <2026122850-placard-wreath-eaad@gregkh>
References: <20261207095840.3960284-1-saranya.r@oss.qualcomm.com>
 <20261228100827.1165696-1-saranya.r@oss.qualcomm.com>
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
In-Reply-To: <20261228100827.1165696-1-saranya.r@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 03:38:27PM +0530, Saranya R wrote:
> Greg, 
> added cc stable on patch v3,
> Please help to merge this change into mainline kernel.

There is no context here at all :(
