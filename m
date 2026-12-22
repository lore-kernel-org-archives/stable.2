Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950695;
	b=t3ZKWHSyCmQI6O4eDivTBr02mFIUilNlQi1XAte5bRV2ad32DhWUN8O6kgpDTqQ1YvFH
	 bYIXIjH56RY2dTYodeblC/Tn2w3hTQPMQxMzpm6AoCZXVMsUR5SKweV9dGtNPLbRXsdZR
	 jGF79aRJ2vOInaAJ8W5cEU7usfx2XTplC7n9S1X3U8cAoghsx0lQfLbrziPfK40zcpA9D
	 LoeNz/li1pEFlTCYbCDuXst/XqT6G4jViHMrtenwpAwiprSOKMTMe2r7I0mDuCzmAPMqm
	 l5gSsB5JhbGqwEe0pUNBRf0fPhnS/t4vaPLWKOKTMeaB5qzdRAyv9sDreHBp8jr+qpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=;
	b=GDNuydGxcAtyUzk2e/CYNPTZOWF5HP/jNeIIOTPtHGzg9UfTqdmPl+Wrpk/sBYi2vvca
	 CaubGq/wy/vF/V3cisIq3l5+UZh/cv5lXrGamfIHoUGvazzqD4fBTOABq8zpsQit4nWMY
	 9MJcGC4si0gu+6nmSK25HLyC+0FHvkGaRtEquarhCdtIVwrnSpzmXjNlZjqV0vM0VikvV
	 CgyBG0t/E01mhQ7S6pFJzq8rGyGB8emcq0UXtJ1LnwzBO8+5sCRn3XtrbrBAPmmDfecE5
	 x2/vr7q+vEhk83oleoLERFQTKGX9P60WrPlN/sLm4+CkkhGIOVGU4XTJNXlvyZnSPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h6FgDNai;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YO3b5FxH;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B720C606A680
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B720C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h6FgDNai;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YO3b5FxH
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id DBC6EEC02C2
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:44:53 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 09:44:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797950693;
	 x=1798037093; bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=; b=
	h6FgDNaiNyPc6QP/38s5fcD7C9Hbna6WsNX9T57K38OU8ExjNyRjnrErxYhTenAr
	7T/gEgBnq70LKJKjXXowm+TxpnGT2df5wfGD60mZ2raGTYR1HZ4aRfMZ/EPFC3zH
	Xb342+FjMOl2HuYqggtNy0QU22YESnWr2EMaRu96iNYK73JcMhU4VIOcKlWswWP0
	zqAlOq2keUaE3YZiuZLqUHhPiDFBamM9nSKN2qH91pOriZxxv90BC1o2KVE+zn5D
	ixu2KsSIivdaghiGnOs9excDwQ2t34KSYJvj7CTjvNYm4hnfhnOy8pEf7wzVl3Vb
	s7bCbr91jlYVWzC4wwcIzg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797950693; x=
	1798037093; bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=; b=Y
	O3b5FxHED+RPUTQE0wFrKrcwdHYteKRByzBPOPMRswRtyXt+hLoNMkx9o/Xn+n0N
	Gwp8sOYsdSNUXMXEnpAaIM3V2pmIAUesTN8mCdTcRaHNIMnj/uhWv21e3jC8OHpX
	U4YBJIrR+ll7p79UiaOejPDCCGRj/r7JEhn/0el7XWYw1A1p3BYbt4OgEDfFzQoN
	XewZCbKhT23QiWF3StAy+7uS25cyklsKgXGauTpl2/6mEhuJLflVVANluTq4fGC5
	3xXw5F7KPqT4w0ld+I23tMmM/eaRNJ9EhOVIxUQ6ecJBsXiScHaW/PRaz+Kl1U33
	w9oVWEaHA7waSIWsMrdtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797950693; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HGn48Ym7/wOg6Zf5H/hWcXcaERoRGO3s8HTNRflZR8nOkLf
	SCDrIfqm6uh048dVx+6nMo2srWkc9iSurCoctHo8wKDNYlfmTeG5PcaD7RfwvRKC
	syOHhDjUoi2Fu8pHW1iFLwI3qVNOtdzP4/BFxsZP1D3z4Zrjx5nGNvk04evfZaIj
	5oQcczWSLkCfay4vecSROQEWIlAEas/6Mzy1a8tftspZHZArbeNr00nm/gyD8tm+
	1Yx7y+XoCGcvSRp9fZPGInkJ4/J0NrU6rgRf644g5UDxA9KtWuetIfZ5ba5n2vZR
	JTJ56RpUdqbrxp3oTfY1Wu5NXuxes0bIP31SECg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KVXgkr9bmkDjXkee+VX9vyZ1uBEvCzAwqb9Z5Ou0UwQ=:Fi/fV5fpShOl3tfSTMb9IW8+NOQGJImyb/Mzb8jiWmY=;
X-ME-Sender: <xms:5Ywqa_lYuhBt5JZHS-CdvDTEnkVazn_JuudkvDEQK-A_uQCbbwigXg>
    <xme:5Ywqa-vm1lplfRHGUVIHaLnr5QWgJzV3QVjfXKFCfFAUIdtmNaJIBrz72uRXRejer
    XaaxZeBMc6Xa_qNDQeXES83CXfMIWZK-BAYIdJv3F2v_agEXXIFtIoz>
X-ME-Received: <xmr:5YwqaxJbr3QNuIxU8vTscwoT1MhUbOa9enDFUsRffINvWG9pbRdgl2soiRVKpNY_5qrJpkatXQtxLOm6X3_TWyizkE4dL3_N>
X-ME-Proxy-Cause: dmFkZTFcB2gJQlnQrOzMR1JDXRghzLmfTAcI0Ec2oRvwmJ/WBBqAbhtwjWiyo+ZA4Tv+/j
    v9aCRPMlIuOwa/or/3cDkMt6qz7TeNnLi6Mp0vOz0NP9AFnYDuHdfZU2Mt0Tsn4xQQeUr6
    omiQ6FXxuR8ZwzLmWYFR3dWbkf6mrL02t2iCWjhKOCdjSIYY57I22YgNGvaxeZR35+h9sJ
    Dd5RTI0rb4JOtBWNA96F1hKd+TvYWn1dpfxqYUuZB9zRCE62g/PAJ7si2fyrh/W/IjjKg9
    XOJRY9/onFH2uFXSgAtcPCDC+lyXM0AYEj7Dn+BkLLwgwALnw5KYRXYyntPC8u1qtcb4EZ
    9KK23XyyaL/vTVa0OxPTCj2T/Sufzdihs8LpjCriqFhhEPhrRzKzotVVHPoWvACusrIIeA
    U/2IIKmtA0HZg4L9+q6pxXbc5yJTRyWMUdv09g7FIQereV6JONrWtoQ6rvww8mTwTmuCe4
    eax82NgsobIJwrAV43s17Y6AQ2cfb8WIEKn3CwIZ0GK3aD9VXiaCPQ86pqePZxH+lg6YXt
    xOgBgBT6Y4rv8SF5O+Q35X+WQEO/Nybn14Z/r4Orp/OT2H3zLIGZICxZvMbhywghShr9x7
    x6BLKcn959G3XfNkSm0nSW/1xBaK2q/88hS/WyEVyxAs8bi3lYvTF/APn+SQ
X-ME-Proxy: <xmx:5Ywqa7jchh74goSf3uqJWPKKBWn0r-5_d6W6vZDsAr8wdDpWoKjS7Q>
    <xmx:5Ywqa1sDxa6FKFbG-Fxl7sa5FQ_onHPRVX5ON_r1QAfGkDszwSihUA>
    <xmx:5Ywqa1jGJS2aG2RGYYtgUZy-G_iMq6EoTRP3nzwekyV-u-Nys9fXRQ>
    <xmx:5YwqawelMlzwxuYyeSJfKLJ3ik-DsfwZDBJq-wKubRB_xWIc9bGOaA>
    <xmx:5Ywqa34n-k8YYMjZS_IVIzYICop7Zb0gZMRucG-QA5b_GnU52sXMg7ls>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 09:44:51 -0500 (EST)
Message-ID: <5dd5d2d7-a627-4ace-b32f-99509a572302@pobox.com>
Date: Tue, 22 Dec 2026 06:44:50 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 7:49 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1, an Apple MacBook Air 2017, and
an arm64 virtual machine. Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
