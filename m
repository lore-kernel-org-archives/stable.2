Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168632;
	b=rfKYJUDLjmiRDEEWSfK0MOPfVrRC8uAA/IGD4OK067hec5JjQS4pU6QJDGDsmi8xwRcQ
	 Vy7ha/WG/GsiOItvEjAL7C26UKFv2DOeIiuzNVbJ0x8tb8Dyqh8Mvd5VTIrU+4TxBf7dG
	 qLTRJoZP1HGgK6DCbDgVaFSYp8zocEXzEvOvquHLilQNtrWIPpNgqxxOP8ZefBNGOkEJ+
	 faOJa1GP6a0llL74XB6fNFUdzXPELtpNcCqiBxPr1DeASGDzl0FHAxeEcTZcluKcRrpgL
	 00BuK63NOJxucBG3UlGLd0cN0/QPi2MgQTv6U0mFK+phdkiGaAkrkXRj2R9GVJBj8SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168632;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=;
	b=MkbXniQq39NKtveFNOkzraBbjIB4fqzmGsZ5NayOv+4CWS1fIH91jDQGwkSx3Nce5lp5
	 TzqTQISPP058bzNird1gBkts1vG1r/SnXaaZQCMglfH3OjvAJPXu3ISo657KsLhTTqnGG
	 rxeR/a4peV0GnmqFNaWs3DB65pf5IH+pW+z13+AMwSFWmowBXYVQJGxZKbqfVaFd8RaQQ
	 3T+NqeFcVRvk15q2e7mmfkA0Fgqm4ZpKDibrCfjzc2sWy0yoR/+4hVoKRzP5K14mg0exO
	 w7yDueBWDr1LLikP07VPyI0Qhz78TjsaCMj22VSuJi4WhYaMAUnEUKyBRx6EZXqjV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iJNynGnY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki0GOPhG;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D094B606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D094B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iJNynGnY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki0GOPhG
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id E865F1D001E8
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:30:29 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 08:30:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797168629;
	 x=1797255029; bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=; b=
	iJNynGnYkYiNav4GVO9UfEzwBEDuisiSttlW0EunmLvXeDATDwzu4CV9fD/sJ58n
	BWZJpnxBegDueGeCkYNVN7mUv5PFI1amQER0eEtp80h/MyMTvYsFUzfvh+rfpo9S
	BENjnqJogPFKGUTqGRPhHNS0LbzSK9XjwvdHsg6cY6AGvot72ZTB/smRINm8MNEC
	GxT5rk1uLiglazEpCpsfkCbJR2kObwM22nZgEpU5wkgvL0uCoYdVmZD37fKTXSKc
	drsbX2wocBCSxupuqN70Rz4Klm123nEPA0UH+BZty+QboG/rkjA+ArVlagrwbnSO
	5y47YBXe/5zG7kN8fuk6Wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797168629; x=
	1797255029; bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=; b=K
	i0GOPhGdhXn1tpGnFpiphZ7Zr/khWmd2xjgsTfgLKH/ZBD+G7AtkNksKNjQ/Gb+5
	fdZKUDk8EhfGNW+NcELZxNKAQPIrmKgPdERF/EVupX47FNdk5kui4hfZY3XLwG4f
	Z0fwmQUGW9g3oc7UW0Voo8wSOOv7dsXgvZNCZI3OhY8QRfQQroriWrQOfJms4B+k
	0RSz/IvkcZM6iSH5FUmzH0Lx8imsi0B6IzBQhoAdSrrI9rjJC4nuqgKAMsmBCXct
	4fyg0zWdyz5lmve7cOzgUPvH7YtTi8Sv9Me8x7yIuKq6ujBP9drG0frg9VWpSYsq
	koAdRVOMzdQt9TkoFVeLg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797168629; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eHSAifSeTN5Xids1k7IJJcZ1zDR1RIpWK7K3pA6uc+IAB0D
	AMgvHGVEne5Z6Zq5A4ecIaTpKanUXFy1FxZ8HEcApZghrM/xMjoR8aEqhL1Oedl5
	s6DdfRoA5SeckaKa+uhBTZ6YhJWNdxppyB+OGdaVaJJYre3hXQ2MaIenoMOBMeTa
	zzQcf5dbdgNrFLT6pO3w7tcY+0PujrVI6ei2sDm8Cj4k+22QR5wsd7b56Uj7MNty
	dIsfNlQ+vHrCuMrBPCP2IeGajyl4+zcDQ7eGhooUBcVUaA+vz0wOrpPOkyiCg/TN
	5qi/G/wqlElFtaPWHamkS/FZLhWChi+H/T55JNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:r9AKVbe1nQCXAo8NGhyvzkwgUdvtHgvsFS6seoabmiI=:LdW4yCXEO11EeVzFuhhR/cGTGoqRWzH74pdrxG1IyPw=;
X-ME-Sender: <xms:9J0ea6MtaxDiQw_cZw5y3zHY8DxbwnTRBuqtfMtoGUygs4JVFtztsA>
    <xme:9J0ea00v6pDBYrx9NN2cDigd4KQfZgsOXVlUI8OR7ytog15ulinSQOP8qooqNSWOs
    Yt5uemGLnuT8njP2F715HE0tBH080IaNxYEN06DsXMN2_Xiy5nqhzRX>
X-ME-Received: <xmr:9J0ea8w4RYR-rAvnkHTt0ACNXx5qAeccWeoNWqzrfTBkJlY3fGn487siQ56g_to-A8JJY-WH7prco2J8QsUpbz0VQ89t9ieZ>
X-ME-Proxy-Cause: dmFkZTGz+c3uEbCXbqO1daDMUbbg4aujHckZZ5r2LGHmgyIb88a4wOjU5AwGxKzSUli7cb
    kDk1tu7LkuoMYTnkuj9I/meOyDg1S4NhnD0HxFSuhnSI2ojaG3pHIaR2oPes3KSR+ydBqj
    ZucoRhu7Xu3xrfmKVBZ8bkBX9ZyTkIaVjIz6wBsGc8A72yoMda0xV9PsKAITJluyVrv2BF
    WBZGH6GJK6F2LUdVykNRyIFyG9DNaZHE0swV3ZK2L/zjFBQfE+CYl4btA9IoUwmzUvT1Re
    YesPFRT6Bf6g/by6ONIkFgfmeuePyKXOFO942lY5CTQjtidChPvOY9+qopKNWPZGvt2km2
    K7q4e2pI+RcMfi1IzdhY+2eShn7YxqnqnlszpbTIj1EhoIqwblwhv63f+Ik8hTUJqBqjAj
    D9l8clNYECJZ83Ubl3wi8DkUWUGhurg3/AOVWxJZeL+ysg2cvftZ9uzBwssKgUyocUbiOc
    Z67U2V675jGmf4OlZEqJIqmlOkVkZSnSUYwbfZEFNwzJMgqPiQqg2rcAoTFxMwYlIwCrgY
    NTYlFwX6iun3vuXvIsgxU5sbEZ96f0n8QX73vjue/qaamJOZQuHNDPvHAupY/2lJYE1WS7
    YlXeXEcdtv+bu3kHMQ5HE8BAk4sY4lJSSn+kGumsWRxzACHabjGXgAvOyRiA
X-ME-Proxy: <xmx:9J0ea-pgAxpQ2VlSg27QW0oVIJIOzH1ebQEaP0DXhKTuAyR74C8_6A>
    <xmx:9J0ea6U4ptvQ1LoDn7cvpPha_8bmHfCvUa73tNOJZeISEdpPMpb08w>
    <xmx:9J0ea9ryIeuV-35DNO5SrIDslPIEAKoo3YDlw9yHW9E51u4ad9Gdkg>
    <xmx:9J0ea2FkZpQ1VRszURUikjasqRfNWJ1EvPD00FSEPLJRiyw_I-unBA>
    <xmx:9Z0ea8jX1G2usZz3G7pVbMPTolLzq9kzfT4dqmXiE9f8GY0vr4WS1j59>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 08:30:26 -0500 (EST)
Message-ID: <1995db5f-4311-4f27-aa8b-1ff1b234a9fe@pobox.com>
Date: Sun, 13 Dec 2026 05:30:25 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 3:06 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.12.121 + stable-queue as of commit
9b23eebc5a2dcc7b14acaec93002e5f32512064f ("Fixes for all trees"),
the latest as of this writing. This includes the changes that
have been made (so far) post-rc2.

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
