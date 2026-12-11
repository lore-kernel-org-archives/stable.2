Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982815;
	b=oJZ5Mf8EKWubxAWzd5LdM1skgHFAHnxKTpbQnp1sCDk6DBwHHYCMYUag/2WpALvUPyqz
	 O32MV6iJEXLVlI1Au/LPHGAxezng3vKvZjUH8r47NqwKN93mN0zkEB175IYyZAhe0Gka5
	 I9WoDWzyM/Rum624qNP32ggAGMofjPBw0HKHeidQawAE3BjJGRwhP0fR06BdIGQgIUt7t
	 hMz6m7f4IuDAxlez3Kt5yyMj0o1KH4wSJKfhGqvLMvFLvZCFOHtMy1FPDsEdRYT3EQqHq
	 ODXyLdKfYyWpFkbfVC8YnCjfhWWGT+Z0tvVIHi9O2CccqspXbvCnzRETfWn0OJIIZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982815;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rU7rzbN+mfLFtFPN04fPRP2CdBd8aO+4S++doJLP6LA=;
	b=tH2GY/U6TDIwBTOfu2r3ISDjsuudpeQF0uwvdwhxbMnpIaAMf1xYud3HIpMq0DaldeMh
	 w/h4RFKxzt8TBk4kPFHvlamBRLQrvNshSQBaaUQkWljxPQ2spwLEQ8BCftiTMVjMEnnWK
	 mz9K4YrkrMMEYYVlCG9Wrd3d/lnErJoKglRxLZ5hYX/JYCHwE3ujUeW8190/5jugRsYJt
	 IkyGGGk0BAxo29+EHPOcCgtTxUqv11/crVuLr2WEajepG0v/cRttdYfgmr3eoIBItLzxM
	 9cjVc/Oo/YtSoJchJGRpx9BetgRBIDLKGnvf9+Nsr+i3feRItSU/UPbYxt62yI6A+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ey503ZUo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AoCqShRw;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79477606A682
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79477606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ey503ZUo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AoCqShRw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id C47E01D00089
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:53:30 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 04:53:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796982810;
	 x=1797069210; bh=rU7rzbN+mfLFtFPN04fPRP2CdBd8aO+4S++doJLP6LA=; b=
	ey503ZUoqj4+gDFfrw3nEymi63kZU7r2Hfa/4HHxIeIFmP4jpJf7Mt/PHyieu8Xw
	E7Pl4Jh+okvjcnSSnNQQFV2CJ8Ek9rkmkAAQg2QHjAUAZ/l882N73Juh99+R/1B2
	oHRNvwF1Xu7rhb8U+DKPnm1VBKndPkBUH5tZHKcw/LDEV1vISnC+wzQ9j2v4fFf/
	o+48yV1K4vCXfrXhnn8trBF3ibPHN7y1h07r0HOby8pVZdVjFsIIVv/3gYdHg7Ck
	ua1fF7HyQjQr5K+U4EZlZ1I4+EqbkjIpCrNuNF+6Vz9pNc9KjFYtXGF09M6C438S
	aZVgjJ52f2nLy7b8UK8uVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796982810; x=
	1797069210; bh=rU7rzbN+mfLFtFPN04fPRP2CdBd8aO+4S++doJLP6LA=; b=A
	oCqShRwSRELpStiGDqkg3w3skv4xkrIbq2yM7OtS6GM5ToCPAFuI6RkNBwLxNreM
	Y+vb0gke6Hd9R/ueZwsfcm20wGdI5uwXEnjkc3k+6NxAiV/TSNvpjWmUlwMjwuyw
	T/v4eqMOwIppYQWVQtqRfox/5IVSv2+Yo14taEG7Z+AoXX4FiB63aOcP6nzH2QE9
	qTakgySDPWhnWjxfhlOF34PrruUvte+Lwm8SVTpQt36preDNLXsNn99pMjeJNd0x
	G9jTVclI7rA2X3tccRAhA4GD6ZwYWY+C0Y2kE5CUopic4Wc8vE/1e6URyM6Ddm3V
	iFi7wGH2/9FDUSgFp7Dxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796982810; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mkN6R3VALF/M/vzaffC9uJbWKoxyUGBATclhGLAgoWyUGfl
	IW1m/kyymotbIWZ9NNmuemUDHXcvaranxOwKt74nDI/mK9e2uKxjidx2wHHYl+Pe
	uhCqKu5GNkTZE2df2HHWVy23HQj+dbcBzQmYpozeuoy+84U82oOybGsehLKUtQeK
	PdpHPlyek9o+cgq/IsGA9XTyfSzPjbxTJUHztK44uYp5zsniffEJmSNmKZQP0x6u
	rm7zOU2XV9El+2M6qcciLdVG++iB/SPgGQ5ImCKObkJsMTE1P6gT7/m4UKucg5Ss
	Aug8ATCJdbt7arfoNBKLQAylfkEGDGGH0rmMNhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:PU3nYFbGrigZ6kaX7k2CwpHip/TOj9rLKUBoZ15wkqc=:K9hOF1catZe/719ShHD3cK+XHPP3yjvXnVM1YLu6yJE=;
X-ME-Sender: <xms:Gcgba8sB1bNqNATkttiphlyf4s8FXWWOSTaPmsiJx6Tzoa1RxIkjtA>
    <xme:Gcgba3IMhqucZ2pnD0F5PBqqML4dg1PPJRICw1P1gnhPNNaimasYFWhgp9CikblMf
    fdnIKFUKdfGHE-45rIFIcC0LezOmeCkm9bCf-2Onu_ChAWyBrRa50wx>
X-ME-Received: <xmr:Gcgba5iizB_jqBqDCiIP4cHAPe9h3xWPETK5huqudta4ymKLqAFjeqzOuM7W1HNCppqjxAwSp3uTFKBtyevWQUv8vuk-gc63>
X-ME-Proxy-Cause: dmFkZTF1XUZSmW7E9XXgEHrenGyjVgbKG0Mbqc4WJ4m9UiIAIM+DFZvLfFH42FCFWtqV4L
    zUuqBHeWJKvNv44oB0UijgdPxAhfix5tReD8wCJ2k/20AhXxIWxDBQ6beL7LAWp10TXsPN
    qD0iJQJJWxrOUq3LdLQgulohYd6J+jc0fSHi4acB9JkSwamzDk+iWWGB8U3/Tl2zYCFkW9
    Xk1yJ0nEkLKZTcZr9eefUuKGtw5FVlYmRNgbR3jP0rBwYda2DIN+fb1bjOzQ9njN4p6lI2
    0D7am7g/yIRrfBPB2fcXq3OmFUpuh5SaAwmdlqIbkuEc7cJKEa9PY7KINnhhb4ovmDbVqR
    y9+DNPm5n7KuxnQpcNlA1kkcbqS+YcMdf2HFZYNBHFhzzxNeooFc4a+r1QMEDjco0vwZQK
    l9u84vqOIoZxfV6XHZraDWiYrUzVogBZUPLCKw7Fhu9yRL/fQbKhvuMo4qi5T9deenPeTB
    r8PbZgmse/S9utMA7yItSvk9iO07ETIFRmcc9Y50rz/xfnfJF5MgcQONJKcsQg+bbeu51T
    Cyi7mgaD1poWQfB5T6EV4RNvXjfez5rKnufL5mIudqye8/I9rK7YnTs/FmAMr3JaUmn+zU
    2lA5MtAi+Jdlbfg2Md+BYqk+7JCciGZAgLk2f2lqIIx+SE+2zwfYYy/iiPhA
X-ME-Proxy: <xmx:Gcgba7uDwZNK4_7oLysbGEuvvI8Tin0qmTC9AOASOM9HeFkM_jE_zg>
    <xmx:GcgbazivfiAfdRxZEMEenSC0tYFZqoaXKdOxm7Tn1XEehhJC_aCH8Q>
    <xmx:Gcgba2cMx8hZxcCWZEs1uxlBDm6Hp8-9JhZqYJqeIDeyJLQ-D77ZCQ>
    <xmx:GcgbawmG59xdBisCzzihIWQxhxBXiXcnmuQxG6lYVPnHPbNYvXEC2g>
    <xmx:Gsgba3J-C7YdlXLGVrwiv7JhAh8ICLCzFzqwQOPjdtbvtkqt-n7sl602>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 04:53:27 -0500 (EST)
Message-ID: <755d2426-dd60-4924-b6aa-238a19017566@pobox.com>
Date: Fri, 11 Dec 2026 01:53:26 -0800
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134019.829754986@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 5:33 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed. (I somehow did not have the
build failures that others experienced.)

Tested-by: Barry K. Nathan <barryn@pobox.com>
-- 
-Barry K. Nathan  <barryn@pobox.com>
