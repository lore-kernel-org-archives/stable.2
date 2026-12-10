Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917362;
	b=hY0nPjipwCLbez1oXA9gqs+ZyRnnoTmIXMskIPpRAvyPosvedQg4XGDfUvuTovH6VQdh
	 lhv0S9qfx+o13823dwbWny3U67TE4Unpc9Mf1PF39fPLKacjEHMKJGg/lPJa3uH23w0Uf
	 4PW20cACXmU9ySA+Loq2t+6brT9arP8Ye5Fm5Jx1qAJWfNcM8cxCox1WizKq1KP/JhfJO
	 CvlWuP56zFrpd7EN/p4PumYo89TN1vvr6bWKBoD9wO1V/R5BbOoBeJdWFfRx6diWx+RZ8
	 wYQilHTxg/pTOFy9FLVu4kBQClIt7pcOoCuC37Vtq3HQeTgc7wctjcGX6SBCnBS1eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917362;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8orSEr1MAgzqnyGstddpa3ks64BVnt2GCmkECYEfPjw=;
	b=B/D55WLcyBb6B+U+9aJUfgMik3YDUde16HbrfMl78ysyTGl+5B9A9jFUY8TZrt1T+hrZ
	 l9hdkK0Iz4vDcktQ/oXh/nNWObNGgkIvKTBapRxWASd4TzYYWTGSxpJ1k3obUfPKuDA/H
	 5oduX8SSDWvTRi57G2KxSKpZ11goMwvPNbHf5wZE9juxSqcaiQIs/DeBmIOcOekQL1MpL
	 dyLZhn3zX9UCwHZr0SkeJgW/qAnl+iz8PdkEMgMMbhC7erZliLuwL+8FlGzMMPVjjwuv1
	 /U6yI1B6IaTC5LmvwE0b3hq9nqPePHTiLLkWKFboAWlMZ8B9h7GS7FPP5H2/f/9Ei+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=dBf3WKt0;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CE5606A32F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CE5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=dBf3WKt0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=8orSEr1MAgzqnyGstddpa3ks64BVnt2GCmkECYEfPjw=; t=1796917361; x=2112277361; 
	b=dBf3WKt0HQiolrCCFT0908hWMrN1P1XQvg3rIi91ihyzEoovJs8sZl7xTPQ35RMN8RSGbelaP7R
	pcXW3HvM3gZwdwAtVqTZ9NqJjEQ25P9MNlDXoR73GTRHX+dKEi7ZqlPbWa7F0h2d2TJiDblWeW/lx
	AoCjzKTdMUkbkFcTjNXhTRY2YpDO8/dDw4weKmDexmkP6LsMHIbtTh68CVTT5jGx2AoUxsQkjZnk6
	Iy2fXqVNixlWA97oqdMZ8VbN3jSCKd87SZVVQVBBMj2ALaiA9gBnLabgCSP1eQCg3oEAxqDHBCOOM
	PEBuqbFxf1KH0zW+9Qih1el+FGEHuFrg5GQA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xbgHw-00000004Tfc-2xkP;
	Thu, 10 Dec 2026 16:42:32 +0100
Message-ID: <65160cd4-005e-462b-940c-49c9a78d9d60@igalia.com>
Date: Thu, 10 Dec 2026 15:42:31 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com,
 Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, etnaviv@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
 <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
 <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 09/12/2026 20:24, Christian Gmeiner wrote:
>>> Gentle reminder if anyone is anyone on the entaviv side would be able to
>>> give these fixes a smoke test and r-b.
>>>
>>
>> Sure, I will start with the smoke test.
>>
> 
> Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

Thanks a lot, pushed to drm-misc-fixes!

Regards,

Tvrtko




