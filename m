Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046097;
	b=hGRh/1ky0EoFwvy6FAqy/w+xQr+x5SEs1KPU2K/CkWScO14fe9Yi2bKrbl+Fv8sAxmTk
	 8BTUCEzwOEWS71hm6RJNJ0Fc9syI51K3foYLdXstyorl0Xj9F47T4bY9hz9bxQ1J9rlUc
	 Mf2zcCXJJxyv5g6PTY/ZHeUSM/yXV0KfSe/+Ym61kUALMJvoRdpEk3uaEZtZTFoYjWw4e
	 +I5WFIfyilYc/MkaUvtPUHeLtdK5ptiKUxgBHf1fAbYOZ3yj2pDsStl+bZ17OomfRCrLW
	 2RxMLjM8VHPcXzrep7Z/4hhXysKNubPnLRNXUH2W1muOfiQ/0MKadSP3oLsPQKJPLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046097;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wi6ISB7lp+ZFP62WKl1VeGzc928VFlLr3jLPjBBqyzw=;
	b=eA2E+hBImXlsOiT/UZLjfKsRgXuLhtjIVi6Zx2IT6NuMe8+ZQ8S6jYnZX9yzr8ct4YpL
	 QXAqSfe3y+R01qlv1+0zOMxur4dcDpv7/Wl7escx8eaJ9xv19WaK5Z8vrVs52n1gUO9Nb
	 bjo1s+9foltVmFGbnfOhV25apPXiguwP1o/dfkJtfYoO9KewhXH6qft7aHqPmHg+4jrk6
	 Eovkzfr8qQDkVHV6oz7edsFrMP4EM72oWUbOnVHq/v+P+03LlkNlNlIF1wh3jq3q4iq0J
	 scEJgF18/wayi5GQzQIwYZkX2Wn3pmaKRHb11Hgv4bwlUrWQea6F/f5BYAGFOOkEDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jmD/F+BX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E1C606A320;
	Mon, 30 Nov 2026 13:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmD/F+BX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F781F0089A;
	Mon, 30 Nov 2026 13:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046096;
	bh=wi6ISB7lp+ZFP62WKl1VeGzc928VFlLr3jLPjBBqyzw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jmD/F+BX+AiZzbnZBJCOeVaX2CkiXjo5WKgRcPCordexgdG1kjpKIzPPLSgNQq7Vz
	 GLv+/ZcHLJ7Noolt860iAcXxap+IfsyxPrzl47fw6m49qJQryQiBmaP+bHEASr5k78
	 eIYxBhyFYk9DIAyXt4+PlY9CPyJ3n53rTzAlBOAIAtmstpsaTnu0sffdtdY0S6omqj
	 8TaW7IwftA5xwQO0BLyLM+XqQaZFMdby+gAoROtR9ty6vsZN9myBYvBG+ns59Zw2+5
	 NQivASQCbv5t41GmP6D2dt64XoX8P8Kd7EGNLRkBJyz3kXilL3eqgIr3+tAuBrh0Fb
	 F3HYXY8KgMUdA==
Message-ID: <61c93bae-3888-46a5-a101-8bc613ca88c1@kernel.org>
Date: Mon, 30 Nov 2026 14:41:32 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] pwm: img: stop using autosuspend on remove
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: ed.blake@sondrel.com, lgs201920130244@gmail.com,
 linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org, rafael@kernel.org,
 stable@vger.kernel.org, thierry.reding@gmail.com
References: <aw1glnQQMZoul459@monoceros>
 <f9b77868-64ed-4dc9-a0ac-17dae43d4041@kernel.org>
 <aw16bD19cfr4Z2Ch@monoceros>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <aw16bD19cfr4Z2Ch@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30-Nov-26 14:31, Uwe Kleine-König wrote: 
>> >  	pm_runtime_disable(&pdev->dev);
>> > +	pm_runtime_dont_use_autosuspend(&pdev->dev);
>> 
>> No need to add this as I added a change [1] that causes dont_use_autosuspend() to
>> be called on driver exit.
>> 
>> [1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=d1706f9da9f40dffe8621cc0ee03b847f41f1d6d
> 
> That sounds like the right thing to do. So I guess this patch can be
> replaced by one that drops pm_runtime_dont_use_autosuspend() from
> img_pwm_probe() then.
Correct. I've been sending series gradually to different subsystems but the
process has been slow; there are a few non-trivial cases of dont_use_autosuspend()
use that make it harder to remove.

I can send a quick patch to PWM removing it though, this is a trivial case.

-- 
Kind regards,
Joshua Crofts
