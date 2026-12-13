Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130912;
	b=z2sAJddh+scj+nAKjUpBlYacN5p5ysxSYxS8AsO39G/lKc35Fb4y9E4kQNOjDuiDrZzZ
	 EDvhovnEXpVIEoqYlBMPwCSb5UetX40HgVy/NCOgrgUyrs6CkOvAhsaq3J6Wqtdo8xUy/
	 hDQWr6kZTY65bDf9WifHYw8zvk/2oZ1cwfEDImWyUZyGny3e0/ypxgAFecAGUXYHU/Qe4
	 gxhdCnKgjs2rphjdN98jAJ3fVbVwA8XBwBHILC9Nbd1mrIYdg/ZczuprevKYuYtJaAtw5
	 XlxLUKz9Zm5ms3cPm3/jYC05AADBNj6sgPxgjv13LxqV605NgjPwtB0uCfb4BnUMFyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130912;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GNZS5tR9I5VByyD71uALKl5s/VF2n/dIODzrVZcrNW4=;
	b=UdDOhdlk7o/FMxAzbJsXVJVTWB+ti1YRtqY1rRyUonJHvgZyphpP/GmsIBLZHxPjlckl
	 9cU6A7Iya6kquv6zchx225KYD/+stuD7jnAUMeOb7cJbHa1qB17NfIRUvd/oeObsl51Bz
	 tY9uZTqjtaDol9mj+hBfxi32lCwhO7leWl2I/d0ef4rWzR0lgk3bBZbOtGacRHaDMQzi3
	 YiLFv575OOcKSaL33h6dwtd7tMJnCC/kDabtpezyhTcc2Tznx3Y8R1Xuuh/fetZQR9wIb
	 96Ac7QA6QTxtcn2/FLJ9nMv/ug7EGNu6Q7MtCGFWEGL36Q68N/9iIMAIZ/jjnihEofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EPqmDb8k;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HU9w6CNH;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E2D606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EPqmDb8k;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HU9w6CNH
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 07CF41400141
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:01:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sat, 12 Dec 2026 22:01:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797130911;
	 x=1797217311; bh=GNZS5tR9I5VByyD71uALKl5s/VF2n/dIODzrVZcrNW4=; b=
	EPqmDb8kNnxXXIRCbYY7+QFpbAxIBjuDZFH+BdxvlU7/nIgGajZCuGiNbpuq1ock
	N3sEiyOS0icVHj7v/ThRqdYenWbHZJGj/93mAPxyl4goZNIGo8SLBK4PcQywCBWz
	i/5KUqJ6Kvx6Euqfma/NWqQab+VElZjSBuPISvtDk9+PstPBCuZ/jSWW3qlufEVc
	GlmgKMj+6YqTwtlA/E3diHqD4/wb5lpBUpn6D9XbZfTSsCl5+Yy4Ved3Spi4Irgy
	GK3PO2CN7v3iOzjPoJtjweMujb+PpkThXxkNFRDocN34ab0bGCYI8XkPhe1ajnMC
	Y+JbmhdPOTgpVGsIIX3WzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797130911; x=
	1797217311; bh=GNZS5tR9I5VByyD71uALKl5s/VF2n/dIODzrVZcrNW4=; b=H
	U9w6CNHG3P2SfW9pXDBoq5R87ZMnblroGR7gTDWOXdkwv5rF9+y6jaEftBDncE6W
	u9BaLJYCjEXBjtQLUTdPrrI3uDMvv9LC1zQDWQL5Dn4lBfs01PFq/8MswbiTuKl7
	Hlh3BsFrPF8q+1bW5961ihL0rHK5fm+KCWORJ0fRzg1B5CnG5DEXqBu4GGKVvvYx
	meMumH1uHl7xliNqbSgsj7mvoDEp/0/uyx93j5CZqw1Va5cpTGTtNlYxOOwFpref
	KjCidcwelSzXq8Y/WHC9W//CfJcX+0AAdauox7lIPSwS9tnlzmU7sg8sE9715Koq
	jz3ycHOsAJD9p7MGhqLrg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797130911; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cRroI92mPU8i+LBGD7WfdVchfoiJPHb5Lm9+1oP83Q6qrMl
	BGbV3JjrhwqOtZwqFXTrBr+d9Gaw/72Qw8CTL7v6sIrEq4/pT4qcEK6qah5/CCIn
	m/2XF/Me55Ff4Htxjy9cbEM5GXS2FkCxDXFC+YcGKJPmN7kDWPDyC1uNeP9jxabL
	1zBitUD8JyAT2hO0jc2mb8jp7wFzKtbw7tmcUvesM0F+ehq2In9vk1NFnrubQLFN
	ce/UclEPSbDwV/Mh+KL7F83TOQfApirPZhQnYfr95wnPchQHJvKsMgBbE/fV65o0
	Z6WX1GUmEicipc43z0gthR3kFP2bkfB68ddxndw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jzS50a/9+1ILeDnWz/yAFGfcKYT8be3hpUqiPD44XE8=:eRYReEGk/4LIgjVdCmjDTcgkoRToBgTHl9kpXpCPJAk=;
X-ME-Sender: <xms:ngoea1avPlwOBZANe_trcFZN9cuVexQXfwgmAobmrI5TqJzhcyEnYg>
    <xme:ngoea4Q6g6v6Ss9QR33VvTvJFG37hBjry3kRVpSFFsAnMEQFM95CRTyixSN9xcFkM
    hItpP8-1awbmNmgyT6hVhl20kq_8_wq1aNQ7cdtv-fnMzxrK6Fy_miDMQ>
X-ME-Received: <xmr:ngoeazdpNmD-jt_7UeMtZODo9uYZgPOLQ9dKDW8uWirvFOFt72W6xj8xZOcnvHvUhTDyE1Dt0PpjwUnqf4Yoodz-w7zolNiY>
X-ME-Proxy-Cause: dmFkZTF9XUxzFewIyBLGls1FRhZtG1bBRjuwggkGjdmV9L87NEfFNglNw6lYcZjkjWRqwZ
    A/Ljz89CJbYkMOj2NObEIxZStFwufo7RuMDvznDvj3T6I3bOOgd4oa0yWiyqAA70xKW4Tp
    mkqvHAA86Y8jwYTeHopbE7HmvnXcXOoDWPtQnSxeZBKJ12K7IWGFNW3ovkJuFTe2/z8C1I
    0UGgOr3LNIUu8THhX/qmgiccUgx+Y5GXMkhSDgXni8jnxZ3Pc8ptQY7GiZNsS7inQy/AyB
    j3bAy3bZMpY9CRkmIIXYlZ2bUpLm+GyUjqNm2O6T6TQqx9bfLtx6sNMgLTTJ/RYIgNl4Zb
    /mTHcQ2pmWhIuerS6nXIacVgQZ2yYBZAu9vUTWEqABuJLbJqHItLpYELOKe7MPlyz4DHJn
    Ciaqmiyns1dapW2yUFDbMKGr0apkF3uKpRdhW/TUxvEAgB5XUMBEigqdm1RV/fU2YW2OIY
    1GUGtSJOcFGL6b0SHt4OEv9SgPFY6baciHryCOI1E34VTfrpMuFRsBpu88aIdDB6/bXQiM
    UL1gjQsb37AR7oEUYHnLlrvuoXq0Rz3hNh6nkUOYe2or8pzqDN8fV5KMDzeKpwrO2S53B8
    ex+SNhS0YMsG0ZxVii74COHCDJMB/UY0NB6QfojQ2ssAmBr9iXUKf5vBZObw
X-ME-Proxy: <xmx:ngoea3kg2d05xe7RJvx5pjjomFcRWKUiZCHo8R4xNqCEkx214DhwVg>
    <xmx:ngoea4hCl-H66PUlrjGPHcugrajFMUEP_9Xj5sAx14JKtrWD2wTE2g>
    <xmx:ngoea4Ea6fgLvCA_1XgMc2QW_tRMBUTO7508ydCZBl19k059HxC3EA>
    <xmx:ngoea3xQxr-ybNPUUuw6NrNEpoLD_T5mnKJ_zUr2-xHqF-D3O09jjA>
    <xmx:nwoeaytgxaQ-mTKjcUxSKS6xdVqhclXGKXcIJECBIKOm54jD0TjtV6U0>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 22:01:47 -0500 (EST)
Message-ID: <048b06c6-8577-4413-a8d0-e44ad63a9201@pobox.com>
Date: Sat, 12 Dec 2026 19:01:45 -0800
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 3:05 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on an Apple MacBook Air 2017. Working well, no regressions
observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
