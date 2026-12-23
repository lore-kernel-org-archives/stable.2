Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004024;
	b=FskRIt8MYRrXQpWZ1EEv85KUzBACUrAzY17m7kitNLiYTIXt6rmPzIX12qby4Dv8qTJm
	 OFuIIuh+4CKzuoFxlUQ79sGN+3DyqGMZCBP6L5iUKF61VizhtKMI+DxZk7tmlvBBXhegt
	 BM2n+/io0PWUY0Nhnl81ejUnb1fRvn+ZXBoVXa2Uhn5gbimFX5cNyvGT1DFxXKCLwbbEc
	 qtjTyrUqjjMnSy6klJQjQJ/tTmtgYdEndQvmt9p7UoxfxIAqMVmN4BJp77dErICE0pbf7
	 OW/uFw2Q+d/0ORnI1dRc389h+UqO9E7o3FW3Y+G2I+2e8CQcYIkhKyqWWunQKtOaHDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004024;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uHHYHr5SEUsus9XEnXXzxL97jBdHqt/9mVe0hnQT0Hg=;
	b=EmkJUJckgG+Zpb0jf9qO2SAdmGgR2+NyQYIeLhzpJJaF/j+HqYfNiTO7EFfUnKefPCaG
	 LgsRzCMb1PS5/t0nfrgkFnIt/XIMTSDxE9/Udb6AQo/SiwA4AZaXmrhXxzcHhDrkeT6+9
	 cU02RhZxOBCOZf/2jiBpr6b+9T7U6u/PgEgY+hJBUUZIG5bLL8fEPcSViUTGHAjSN0S7v
	 MHeAq1WMoA54r8myyw4NmqhYz1YqyBVnNTQPWK85Mhfo/KcPUBtsQa4+B7vz1imvLNHhw
	 byIDb5R6T3cnksNzfPdJ85u1mM0ielHpjf9rGGqBfceG4CvrdZBH1fHwVknbKrUjZhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="XDeBJl/b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CEA606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XDeBJl/b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C121F000DB;
	Wed, 23 Dec 2026 05:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798004023;
	bh=uHHYHr5SEUsus9XEnXXzxL97jBdHqt/9mVe0hnQT0Hg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XDeBJl/bYeRIGLQXIc9AkCSdDRZ0+cXLQmFyQaEuP/AiMQra6D1I5jq9LwN9EzpR8
	 xDd6MkoE2lBZpgskahcHpvLOh0F5+RBtHV/9XBKA64ssXeOfVI4tZ4yrCQ/+9vKnlf
	 dx+zIOve0KFomKvdIvBCAdV4Quy3QAXcS0WuEi0I=
Date: Wed, 23 Dec 2026 06:23:01 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: MatiuX <matiux@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 6.12.y] wifi: mt76: mt7921: add MBSSID support
Message-ID: <2026122342-overlabor-upbeat-6ce1@gregkh>
References: <20261221193400.10913-1-matiux@gmail.com>
 <2026-12-22-1-daily-reply-0009@kernel.org>
 <CAM3NU6rz8Vrj+1wb-WovnkeX+oYrb-eqHAEeb3Gwfg+XZdbCeA@mail.gmail.com>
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
In-Reply-To: <CAM3NU6rz8Vrj+1wb-WovnkeX+oYrb-eqHAEeb3Gwfg+XZdbCeA@mail.gmail.com>

On Tue, Dec 22, 2026 at 07:32:18PM +0100, MatiuX wrote:
> Hi Sasha,
> 
> Thank you for taking the time to review my patch.
> 
> The issue is that MT7922 on 6.12 can already associate with a
> non-transmitted 6 GHz BSSID, but reports continuous beacon loss and
> disconnects during scans.
> 
> With the unpatched driver, I reproduced the following:
> 
> - MBSSID enabled: 132 beacon losses in 131 seconds.
> - MBSSID disabled: no beacon losses in 92 seconds.
> - MBSSID re-enabled: 59 beacon losses in 60 seconds.
> 
> The backport, combined with updated firmware, resolves these symptoms
> in my testing.
> 
> Would this qualify as fixing an existing connectivity issue rather
> than simply adding a new feature?

Why not just move to a newer kernel version instead?  What prevents you
from doing that?

thanks,

greg k-h
