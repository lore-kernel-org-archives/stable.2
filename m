Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008017;
	b=Uh8YO+JYDZZ8PpEqARHoupRkgRgKIU78JH/9fJNcGlZEMROlIoNHRiLuvCQ23bOsWWCq
	 9R545LdH0TYsf+csjAK2MkIxAZ9rjo71LbBw0i19zhi7cEQ64DLhv5ByLlvAEZuUjdf9C
	 g1BJdTC/QBmC6vEkFl1wSf3ZW9Pzot588eXoQ7noLx+9Vz3KBdZYYG8y/nN6UzyNS+SiJ
	 tSpgwhNh54kS3v8Rjv7jcbUulWghoTojXRfVr1A+fdiGUEWvrnBnxIb+RL8WS0/bcUdl7
	 E7RrVLjV50JygKx3/niywWnCWY1I4alraWG7GVGlKyhfanahbl2SDSDEGJayJPcRP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008017;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-META:X-MBO-RS-ID;
	bh=KaxpJT7u7wsGnFqopK7Pz9fClaCMAubzNC1dKzO8Pj4=;
	b=GuLYgkN2sK2WsGlzqVpi6QyXsNWm9UFE2Y/zLLgi1uHQwJh+9gkBsRWYQrRfBLv485fQ
	 UqoeiryUp5WoiGbnpJNtSKKzKNhunnVJSlwUM30KdihM4I72Du+xTeZBeo3xGugXsqJ/3
	 TSw5/smUMtE9t+1+eERmbh+785ERuNGgVRyHqk/XPPzHSDD0naZVia5FL9S9OuCOLOz9k
	 7fSC4lL/eDe2tLsZNSW0voABUVoQvpKtidG1Eh9tO/dKK5uvej9L6v7ux+O5Qm0kQfzBd
	 BqKkNyaW24xkPZ7JZaeVqbMcJkYMTCHc69B1gKfIkExHJsvhL9GBRht74ZcFjk6YZvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="ua/okh7Q";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7CF606A31A;
	Wed, 23 Dec 2026 06:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ua/okh7Q
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jvMn84C62z8vjL;
	Wed, 23 Dec 2026 07:40:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798008012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KaxpJT7u7wsGnFqopK7Pz9fClaCMAubzNC1dKzO8Pj4=;
	b=ua/okh7Q2rJfDSzo4jbwjofK5/QLmk/iVAWCh8rYeZWOC7M3sQpQ41QhTIMUZYsMW1QPga
	+midxOmsrswZuB43OYhU0H9LvuICwGWzrZ9RcSghBr/FReo4k4t/aoPWHYNtHXBgGFKKal
	SofQozUIBXWPuPOaxxqTNlE5a5VOMyNtcimFFPLFuQRA2L04WOShMK40bPNvlgtgVS5C2V
	KYw36yreGO7EHCgf/iA4Tyqkuxi5PQyZ3Vdxl9afAx17Bep3PT7QX+QX51KcKXKWooSRX1
	mxQJK6qyurtJf25SkX9dguvUssVm2VZ5gQdbGLKblKWFlh1hIfx8s6doWK8m7g==
Date: Wed, 23 Dec 2026 07:40:07 +0100
From: Benjamin Boortz <bennib@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <aytstZdJM7AttUQG@bb-82jq>
References: <20261221155105.993400613@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
X-MBO-RS-META: dhjsw9yfpfqthuwusacxnp9bp58wz9gk
X-MBO-RS-ID: f2d3909db01234490f2

On Mon, Dec 21, 2026 at 04:48:20PM +0100, Greg Kroah-Hartman wrote:

>This is the start of the stable review cycle for the 7.3.11 release.
>There are 359 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Build and boot tested with QEMU for x86_64, i386, arm64, and riscv
across multiple configurations, and boots on AMD Ryzen 7 5800H.
No regressions observed.

Tested-by: Benjamin Boortz <bennib@mailbox.org>
