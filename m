Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619263;
	b=GhZADMnZJmrVt3LaP6vg2dO6UeNxL0/8La6CCAD9UmkV6Nc/SkDiRfL/QbKFq8kpDy9r
	 AjcVYrHk6vVK5WfkFGp+fptI9GaHaAfJ1y5v6X1jOH63fxzEXz+/bIxyQF8Vadopn3XsL
	 lW2PqgF8/dKnPRWZN2NzJWk1q64osHUt7sdeqX6XbErYTGAC82GCujulnajuyvNCnfIy9
	 4QevwrwfGjaTHi4JabgUMhOHMvz1jegb0IYidfZsHORCo67qwBbqBL+MMgHamVtVSVeTt
	 ZN8+RVLCGrmAz+R9WcHswhZIll9/r2GDUPGD823pLxcaxAtHKOYGlwmk8PKDUsVocgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619263;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PMFG3Dlh2MYs/wVFPIRze8Z0vZXGgFLuCxa8UiOpqHc=;
	b=dIWCCmM1aGD9ghFolyBLqn64wA74ypmVjwLEU5Utl5Mpj0sO6URV8ZIgCwlvJK89l1cF
	 I+nkXVYyd1qnRsMNbbCoG8MOuNbVKXTeEVtNfpNgntVNWb8gdAYxCB62rXDs1zylNnujq
	 YQLf20HFvQKoYYr3OSxX8lP9J7+11tzcqWjcG6wTuOSMbBsHUrRsQmWcHvcb5s/onirhj
	 lXwbYT/7TI7hPtkY56MzYcuwsJN5L70r5ciUpmYrX70wxZ4ZPYw0g38e9hmOC6FwNPcx7
	 QyQuoGM+Td1yRIdFMYse620N6TvMTYX1as6qhEudFlpxdpBKMnL5vyJn4SPLuit5k5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sa748v0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92383606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 08:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sa748v0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B871F000D9;
	Wed, 30 Dec 2026 08:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798619263;
	bh=PMFG3Dlh2MYs/wVFPIRze8Z0vZXGgFLuCxa8UiOpqHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sa748v0GuPt15SULZpMkwIN1TJXdgYUavsdBn30OF3GuSRvU7S5WmzrXGgTOxTtZC
	 drZyU17cs6Wy55fSkOwcNbDkEMV//jDONEaPOyY3EOMv+oXrWkV0d3NK0XGA1hG8+h
	 2yIiXFVDYtjCj74Sxt8h8+ZRDEoHYQF1o2UxzWOI=
Date: Wed, 30 Dec 2026 09:28:16 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Daniel Drake <ddrake@baylibre.com>
Cc: stable@vger.kernel.org,
	=?iso-8859-1?B?Suly9G1l?= Brunet <jbrunet@baylibre.com>
Subject: Re: stable kernel inclusion - drm/etnaviv: hold the core in reset
 while runtime suspended
Message-ID: <2026123053-seminar-dingo-bf2c@gregkh>
References: <CAPGwodp_ygJ3g1PEFs9BboWtZN6BdRmhkeheVX+De-uvfASNGw@mail.gmail.com>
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
In-Reply-To: <CAPGwodp_ygJ3g1PEFs9BboWtZN6BdRmhkeheVX+De-uvfASNGw@mail.gmail.com>

On Tue, Dec 29, 2026 at 03:02:48PM -0400, Daniel Drake wrote:
> Hi,
> 
> Please apply this mainline commit to 7.3.y and 6.18.y:
> 
>   38dd616ae9bc2994e75329bd2401c298f8c51257
>   ("drm/etnaviv: hold the core in reset while runtime suspended")
> 
> It was merged in v7.4. The stable tag in the commit has a typo
> (stable@vger.kernel.or), so it may have been missed.

Yeah, that might have caused that :(

Now queued up, thanks.

greg k-h
