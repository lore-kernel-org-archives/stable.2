Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404308;
	b=mW2b51EYaky1mOdfv2PPLTYCaiD1XyMtCowqNSkV3sGnZYxlfvK2unEh4Iu+Y3gRFDln
	 AR2U+3tv70uEK5kq625cPsjba0P8XKMb4ApftF+PTgj4LNb5UMKGZbh4rNuFrjT0jIAIJ
	 7UBEfwl7QREwRubkkzz+7BALzC89pyR9gTOQCR0pcRJI/6g87qmcImxwExWpnntMg49LF
	 K/GwCdCUl7Nw2KGLOTjMbttQIo15CSDNa4NEYH0YcWZldqGmPTDLdc+invXiD5YJ2oxST
	 hmlT5gcurKtalcqw4/lQq+qGF60w0Yv9xAb9ITAig/CrdxkmAO/PsNVhEb1JbsMqnng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404308;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iJnDCYidpeLfVsFbZlZ0+yQ4ZYWUNGQp7Nc5+3zjTeE=;
	b=CXml0mjYn26C9s34Jwt1Duiwox2Q4IoX0v3G8ztwhN1jQDRddqFSrKYmwFCU5hT4+ku6
	 j39hekAIZChDA0NOj+OsJcM6wdbT7eqKGI04u/s+W26GkbILPGMHkdABGRk+ps6y+aQvD
	 1Xjp8sl24nBeHzEMIlgwTn81LfnIRYgleUnojdqXZmFNm7yA/Syw8OU4EKGF+0m1hhUdl
	 dQh9fcCWMqSnMTn9LBOM0xielRhePthCbkp4/N7nypP2wXaDmganirzjbuovBS0N6xv+J
	 9ntvBLIUJJ+7jAqWeXF8Scv0P6TH3DIkfEa4Pmaw9yB3KhpSveWdkSi5tYVR3O5BBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QPrHZCSt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="hcB/YKR+";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91C2606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E91C2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QPrHZCSt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hcB/YKR+
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 3FFF61D000D1
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:11:47 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Fri, 04 Dec 2026 12:11:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796404306;
	 x=1796490706; bh=iJnDCYidpeLfVsFbZlZ0+yQ4ZYWUNGQp7Nc5+3zjTeE=; b=
	QPrHZCStjj/5QVydE2+IvRNaDssXW+DXy6l1iIXKcIq9GbOsXGVYB9yiA5sIIYsP
	Ehzl4cI3ZweEXWLcXcWERzlbfDH+zCvUAh6+2Hf6j8I75FFozAeeda4d/nGWyiv+
	GzMArYMk1Gtj5RWPErWX5N0u3Z8+rT6w02EX61aRM6iOy/sLSLXPFFQD0B2Dc7ZT
	1D6YEEGD59uzH7kTwcXRudBuyqVRzBAJH/wypgxpvvH4nj3nISd7WFrCicybX5q6
	GwIIc09WflGbn5uDNWGZbcOndLMjVGxnY8iuJFcoJjZOMZ+VSEOSTgwNMD3FcO/l
	8ORFSj/Khn/GUGXptxDvqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796404306; x=
	1796490706; bh=iJnDCYidpeLfVsFbZlZ0+yQ4ZYWUNGQp7Nc5+3zjTeE=; b=h
	cB/YKR+0oR7TCxBVqmD+tY2KHTQXg4dP5HJJNngLRCypt7E1UMbjJEpATbJY326k
	I4/DYHnCffFDQPso3ToiDqTrHBDQICg+646j5N99BtF19RPS2Y91B1/TT4nXLgYB
	EIvg6Z+Yr+gvPDNZsPyFBIkCKDKKF8wTepivdq9V9Ea/UnpqPkcq7B2YIiZPWIF9
	XpjYik8FszQpUYPj3d+XmlBNqhgxvigvHGg/42NUXWaDmHUjcsKsg4bI2eXWSToe
	NvhPevrLm06H/w0B24kzEUsGUWuDjAm/WekXAAUJsk7q7/UefYJJ1vSqIIGuhyUX
	egxACXwj9bCgL6ftd+SdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796404306; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:np4Yba5OFFmZSSmfGxUmwFBnCBOeAf/NNfPVcvbuwhQEjSF
	eb48sevkVYXLLVDjIaoIDSzjeGIeSpRPDKm5yFOYYwWNb/COKr1DpC0W7YD6mEVF
	MNbnPU2N5uJ1GTVMEYvX+UHpwxOz8XtsMST8E6OKhijKmjFGNWismuz9wfVPGFbg
	2o+t3r3cp6uJkeT6Ro5f4+gh9dtUKZ4R7D9QNrTPLWJwxWdZHhI/EK+LwC2DcYI8
	VTnuDENjEBI7e0LMc8MKM/57cdiQvUlOGhYLxpE8GUX1JoO/OFprnebgo4MPjafS
	aWCaRNR38Hdfx0T055QSnU4wlNFg+UCZXuZrVPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:o39pzvmgoeNBHc9M9HxrfMCE6cnj38DbL38neds4LBM=:/iAvW74XEMJJmHcoxiM4g6a3DWVGZUQ6WCxt+g7N6SY=;
X-ME-Sender: <xms:UvQSa5mmTP6b42W_Ab5RdJRnpDdPundwZT5S1k7LRZz_qtx1-nvgzA>
    <xme:UvQSawu0X0PKYqv_J37j9NjkpdI3U5pNO_ju2OAuHXkjMbkjSsHIMuv_hWUkqNDa9
    sXDwb3mDFgFldAA010wnyYSBE-0YdqT3GLKPPcOwLfj3CukspqKg9vG>
X-ME-Received: <xmr:UvQSa7JxuTjaGo6AKSzRlQPI1FUQ9GvA3Q3Fu4JFcvZ-2tnJ_OlJhsnBmAxQcwa9nlR-_lAUAv4P2cHfX4KOIEBsgQl4fNp7>
X-ME-Proxy-Cause: dmFkZTFyN0f+pBSycltHjOkZ446XUO9OVN/xOp4td6/duup5Tk0fwJNVNE6IJNb1R9rakS
    MEuWloO18H/wHDFhYjpFaBqVfrG0CmQBaL2X/5mj2fbb6gqxgZsux8lGxW3h9edQKHqfmW
    hyM5uGuhHGyN+ql/nL2LOXlWjNi0CkxPlXX8VIVMxR0tX6pFFoSVCjWC16p1SHvHU1tzJM
    lYCt3sCzMh6ygT77+0umdAhkhPf8AO7RZS5cnyrl8zsHyT46oIZhp3l3iZN2gJxdoDPS8t
    gA0fNPF4WqL+hNGGysz1dDzKzYigdTzSudsrRgXqc31icbQhqxx4ly6Ms8aVTd7Mt26CK2
    cQF0EQ9Ut0/MEK4ZGbBNCiQvzAGozISY1JyslINpC0cnc8FpjbK3kebOZfPKW/TI+H6std
    Gd+/3kWH0lISVGyoT+aXKi8Up82hX8sBdCg6/2msSoL4qY4MG2rDTGj1VVNfctAY0qoQYH
    bDa3yRQ0I1XM6g1sBT2MJGOna4xghA9bkcef92afsHpUDCTVtk2quR72LpnH/mlfi8Dic8
    2T34UOfzK2wq4E6SnHQO98hEefsUn5hE7xZ5Lj3Z2/lzUZE5/5GIvj0CRPa4ThoDPkAszC
    lTgnrEjPFhTHKwCW/CMrmO0NzYNF3i8op4Jd1GBDsqPZp8lN2u9fGBfFO5gQ
X-ME-Proxy: <xmx:UvQSa9g-pkKynAOFFuj5myRl1htEet3eE0vAy_xxkTDaSfmr_k1oQA>
    <xmx:UvQSa_uKynf9NE9oCv1mJ1yX8cRdXQ-cRLeAhEpt8Nb7_iCPYezaWg>
    <xmx:UvQSa3hF2oMC3fj2bvXjtauATYPaXMXpCq3cvN3nfiBdOSVhWc9tTg>
    <xmx:UvQSa6eFw2Kp0-XiEbvbdX5Kfk4ZdjO-NDrX7LpW1lFV3bgy9qP-_A>
    <xmx:UvQSax7f7TT55r67Uz__-WxUyC9s5jpjGtARaZMwGeaG2X2klJWDcb1Y>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 12:11:43 -0500 (EST)
Message-ID: <461d7c03-8419-4fb6-973e-a591452197dd@pobox.com>
Date: Fri, 4 Dec 2026 09:11:41 -0800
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 1:50 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
