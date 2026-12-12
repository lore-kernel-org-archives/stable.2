Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065386;
	b=V+l5/3Jaxkjr6SvQocU52IcEr0tydV/m3Cy/B7xDt83eUdNUBptS11FJGQXFOB40Gr36
	 2AxckxcVvtuTj5H0+TTRMtLjyo4eNcs8oKaSxHwQHvOCax2oEtTdEFvqLtnrMjF2+Xo8Q
	 /tYx5J2eXuPSVzgunG1rIYyT7qijz7QHRr2mJIM91xmP+sFcjdRVDtndgEZtnFRSwVV/U
	 7Zb+ivJ9HGLtBBesFWJ3oorP5olsjydIbg0dDj1c+P4YsngAZv7Iyi+XILU1BNzxCTJJN
	 mFEw+cTb4vFipsY7ZlguN9kx6bJ0+ulG4dz0m4IWFVVpOXx+rVxlmH3RMS9+zlnEJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TZWIC18K7UPCxZyh65ePIsNJ73KDNnGY0PBuVN/mPWQ=;
	b=nN0b743KNFKK/J9Bc6eR176CqlBi+7acwsQpEeDg1+e5AdEJuJ3kHU1NKNlyVjqWlbbI
	 1g2ckwoNfnnv/U0EqJ0ROsECjMFlEBN7ufNDweMZaRkuARAaM1Mx1ErnAxWO0NbVShVBv
	 aJqA8ihHH/7agoQhDRgOqxvpvcTg2hx8vl5lBTBfItNXoih7Mlcj/4AGHPAZG6cQmcYtK
	 NrRJyHtzrWIqMon1Hv2RQQfvqmZGoNrIZPMQzdCG7t6QlY3Pkw1EqsJk6gJfqgkFNo9/1
	 hfVIb9tCai0vQaYjHUBW5Vr7CxBjblLVa2lB9JIOdnIZRDgrzkpme4vijU6uKRMZTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keMDcqGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D1F606A31D;
	Sat, 12 Dec 2026 08:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=keMDcqGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0962E1F01562;
	Sat, 12 Dec 2026 08:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797065385;
	bh=TZWIC18K7UPCxZyh65ePIsNJ73KDNnGY0PBuVN/mPWQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=keMDcqGNveqhLFLs5PGuieoEOnJOjoUcMw0pPn5xpRPZqiXIi7rf0PNCzAewu9aeu
	 6Q/TLHS9GQhkJCQDa+1/HgcpPrVEEheK5Sx529jbkQmcv9r5wfDvO9VIfjfcOFfQ4k
	 uLzisf7GluHv2llhkHqXkp6LAfnisQipEqywKmeI=
Date: Sat, 12 Dec 2026 09:49:43 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/3] usbip: vhci: fix request lifetime races
Message-ID: <2026121259-bronze-huntsman-aff2@gregkh>
References: <20261212083057.24-1-shxzhaosr@163.com>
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
In-Reply-To: <20261212083057.24-1-shxzhaosr@163.com>

On Sat, Dec 12, 2026 at 04:30:53PM +0800, Shirong Zhao wrote:
> This is v3 of the USB/IP vhci request lifetime series.
> 
> Previous postings:
>   https://lore.kernel.org/all/20261212021421.35-1-shxzhaosr@163.com/ (v1)
>   https://lore.kernel.org/all/20261212062930.36-1-shxzhaosr@163.com/ (v2)

Please slow down.  At the most, 1 patch series every 24-48 hours.
Try to think about the people on the other end of your emails.  Are you
helping to review other people's patches?  If not, why not?

Now deleted.

greg k-h
