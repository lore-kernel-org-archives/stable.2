Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702904;
	b=ZWKmMMNUcfTpCqmubPWa3FLM2eoaCnkvL7WsjQWj6n668Q8RbbvoacPEN/vXH3TJntsK
	 Qu1iJcq+giYoaqpNf5qg1BZQBUBSeQ7EVSiwS6hiaPZXZpYRfQtTxjKKyJf/K9+EFT0ut
	 bPzAK37ydV5q3VqfKIUOX0ulwZSoNa96m2uXb+knFlvpBcmMHpDLMyRiJzNiKSPSZS7l0
	 C5A+PGIChUGIcFTOtIuFD9zFHdTJuuVXCHy63RFabXGO8+FC450rdfc7/7A+hAVCng4Xm
	 F/EQLoy92251irM2V0Ustsypq+WM4NxDiEU2e9kqWBfjq3IvM+4p8OaPDYOEB4AI/Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702904;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gVnnJM8v0LP4mQc+7fBF/9DL8qwe3gpeSJJhDCZqewg=;
	b=PCNSK8hj2AKHBZ3CqiiQVK4uKn8flQAeaVeDzf4ya9h/X/sk/AX1Ujmvo0RnOacikpPk
	 l42zBfSXJ58NNMy5awH24OFP/JQ7OnYBzhYr0Ev/DKBpwlGJYc9HJSg3HiJSrOUfczyCp
	 dTyKcmsj/Kng9AovI5oPZBwVMqhMjGPtymAVBh7cy0uQ8XQNk1CqW1Wk3zmaRlzEI2QxW
	 g5+WUnDdKbIkkDrY5K1gPIvSHjbdGyeuraxq4ioDefpsc/mCDF5hwCO9bO1tr9ErBMTuC
	 ulygn3yruLgnxCv+kAK0+qxWFnSFoHKHK4n2IWAPrJoLalaaN6beptBGKO0SoslFx1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vi+UyaFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49328606A31F;
	Thu, 31 Dec 2026 07:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vi+UyaFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552DF1F000DB;
	Thu, 31 Dec 2026 07:41:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798702903;
	bh=gVnnJM8v0LP4mQc+7fBF/9DL8qwe3gpeSJJhDCZqewg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vi+UyaFwY8JriBVvEk2b79BQ2pliFITc4ZlPbBJu1iEHuTJIaBnPiwtvQ+6a9D7yr
	 7WDPXhrKO4igvO0S0IUcjbVjUnyCG+gaXdEc9j+uCTK/wjQRtQsTCJhz+2AmnM/bSJ
	 uWQOOb/4Y6QF4Ji4DgwTXQdoS8OFA7KY9rkOojYM=
Date: Thu, 31 Dec 2026 08:41:17 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Chinmay Singhania <chinmay.singhania@gmail.com>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind
 RX error cooldown
Message-ID: <2026123140-overheat-ludicrous-17d8@gregkh>
References: <20261215152210.31489-1-chinmay.singhania@gmail.com>
 <20261230224943.24900-1-chinmay.singhania@gmail.com>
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
In-Reply-To: <20261230224943.24900-1-chinmay.singhania@gmail.com>

On Wed, Dec 30, 2026 at 05:49:43PM -0500, Chinmay Singhania wrote:
> Hi Oliver, Greg,
> 
> Gentle ping on v4 now that the holidays are wrapping up -- this drops
> the EVENT_TTY_WAKEUP check in acm_suspend() as requested on v3.

there is no context here at all.  Please don't use a LLM to write
emails.
