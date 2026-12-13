Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151783;
	b=aGpzNCCVsrq2Ua51rGKFVMWJg897f/E0sO0h38YqbO9OmXz2q3wjvYS9CLZ392Rarfzj
	 7CL2iLVHJfKXDdbJmL8wrATWIc8uJQ7a+YKf/8XswbWPuoEs42oe9kRlnWMuTc6FlTL15
	 ULyKdeYawSKdaOHDMs4tEvMU63qlkkeYDjQMob6EJfRxhS1QNE2QY3feblMP0k2bUHFMM
	 LWIINoesWDusoTB4YCkKMRb3Ig2TNHyjCTL60uLsnwTEp1jXLtQNdytD01348in9aRLPH
	 lst6WKbgj/tr9Ny+8RQ/Y4rMbDMkZdygjQTCNMl8h6KOR6qgQmTzl9brWPM8dUagDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151783;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+AH4OtSbzhZ8gUm9IC/2rXQR/Uy5M1TaoPntlnLJfS0=;
	b=K9b6FN/iA5UG6uimxn1uOTYwrEOB1BUbvijaXiMA+dUvnZ+4MiZZZkujSackeDocRKLi
	 RlR/z2+Vgj3vx37f4PKXcdcK+DV51S7xlCbD3J38H9N+3H0A0vahhNO0CqCewkQNxx7Jj
	 GhWV/ltnpqQPaOrsZfzPnHDWYleKN6C3kus9eRKzPCUmXpcnL6jy97qnlGs4cHAb3COxX
	 tdOLVxUWCr6Qn5AGcqK1l5oFHE4yzaYmj+jUup1WhWnjQc2qcRQCONTgL/Bg04Gh2/7g4
	 ozBXib5p5O54I6P/TD6eELNJfHqA0C8VPxTCgbhEXbKEn8OnprCKESvdFtmqsmigdnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G9EFdNrJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zlBA45Xp;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EF1606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 08:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=G9EFdNrJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zlBA45Xp
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 60FE67A01B3
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:49:41 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 03:49:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797151781;
	 x=1797238181; bh=+AH4OtSbzhZ8gUm9IC/2rXQR/Uy5M1TaoPntlnLJfS0=; b=
	G9EFdNrJtoTNmzJzJy7YZmO1H4Cf84KBnjTnujb1wLvKm5KuO9SgxTfvib3ozQEA
	Dj7SXIHAfE6Y8GMMNlvyTOtSmiteKsRQ2Ux20Z85wYUIHLy6H7OC/wm+602cdz0J
	fe+39VP42UB/T9PF52nhtP9Z+Jex6oHRY1pcOszukuZqKPLfgnIE0o4dNoVSC/AX
	C+TADmZ7RS0gTtmpP1buutOT8Ims3esyEt7zo61BQBipvsQZ5AvfDYfPCdEUwHCr
	ST9pxpgLtirk1ysO006pSE0gdG6ogoRVcmjPYFhwf4wG6IP8gWPe43SbB+TLdClS
	maqnXuKVOSi82mM+5Yzs0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797151781; x=
	1797238181; bh=+AH4OtSbzhZ8gUm9IC/2rXQR/Uy5M1TaoPntlnLJfS0=; b=z
	lBA45Xpf/QMqAwhwu/RwvhLcw1k2jh+4MKFzbNaJe8uDH9Yj0rzBowdja2Os78UT
	HTVoJ4ixvql8FqxvL/ERhFGedpqJ6EPWewI4nov6wv3uHv7i94Opsas4fl8qCos7
	tBb10XqDs9ZI0vt8P5aoGz6XJkwRKi9oaK1yc+nziMmqntt/OU1NRT6hMJNdg1Y9
	NN+RDKFXzA9CD1ZN+kYF0q3OiLjnFoQbTBnkoSxK3cbugSH5iA2h54kO5NY5GF73
	V1PBBzN2ujkEAnTX4H1HGyXAmMriN8/WbM+VPKlKtbrwi2ZHzCElQNLT6A6OEIT0
	r2Ymx6Pl1pT3QpmH0n29A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797151781; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PLPpQPAMdCqBZLR77i7dg/hGC2FSvUIQriFwDKYhSABisCi
	3QU65sMbcyH7c8vGjiOV73VEbLdMxM5VBQsRwLgD8tO/cFFErgOVo5fK0xR9botm
	7cBmmgAbD3IP9VvLuuUjiCqgoDIjeaE6/aX1pbzImiVnxLQ6FcRpJXNDjLzhCAtO
	LyKcb2swPBbjhZ/FdmianPvHYU4jJuBYlRibswX+PZqlSl6cUsz+hFc11AmqJsgi
	aoqOGivjiFV32RLYuKumCLCNnQ9KMIpqycBQEW9PL0rS8kUQ8EPrS0XgmzY1uSwF
	5QIsOQYz0SjEPDoo2SVYn8AUuKU5xbIqSks88GQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:DwkmCwMGZwRxEZKfaF80gi7s14hb2dVNEM6vOhudw6M=:cRvTk5Dw6bI/aKsAxj3Bp+0QkkW+blmv8jnbRw8qqyQ=;
X-ME-Sender: <xms:JFwea5v4F1lBAlyBH2hLknJt70wyGZdow454QxJu61_ZxAt7HjmeRg>
    <xme:JFwea-Vqd-3PXFd7E1xcyZNqLt_YFkO5KJt5vgABFRFy47ty62chGam4rafSAz11N
    9Tv30HmEWIFbZIjHagQReqgoPujR5ZsezH-g1tvp1awSuMEXL8Qo_U_>
X-ME-Received: <xmr:JFwea4QoEpCz5WFF4zcQTL1trr18QV68eukrLP2FjfjVnK7w8kXzkabEgPw4NQKSdHiTszLf-9jFEn--JWOiXhHQN38ItetU>
X-ME-Proxy-Cause: dmFkZTEZpTpuY6cGrOIyhUGUsYU46REmuwzddEFU+TCMiimOGa0ynGg4S1gPzqH1kvAb2c
    eE8gc5cCyklmk6I5Rv9FgZ8AKQSjOShaxwmfAZ3GLhcFXrq6D6oHxVD6H7GfIxgkGJ0kzz
    mKIxJtrC+l2+p8ui3EXPFyPFQTmUJiEqilHvnqcPLYcrCtWz2JOcLy3nFg6y14BGHbI1My
    eZeoaNffqKR7zgZsFO6+AP1QlyEes+kpMDscjCaZfCcaTlqov4HZjQyk7UfxuLVmGbx55t
    u9CqTE7jd6lpyXqKrbh4RKdcgcP5g/WI9d/YxabBd5M3wVQva0P6Hns5qiuATflPAFOlpP
    1acX2wLdNS0j63ttS2JywJ8YtxAy8a0D5nGr0ZQtQ5XUr+L/EGh9pJEkFngaxoew+pvpQ1
    MoKeM2Xhf0WHiR2lQh3Rot6pJwnp6OMeF/ZX8AJr/cmftCEV7kUAbwSgMb9ltk20kXcym1
    9XXqOVhbyghnbvqqqnPe8GVe3q2Mg8fmOqOyYJey7nT44exiDl7ZIMo34mIIw3ntSTLkLY
    EK+0zasHCFvko7xv1raL6tG6RXNIv3DBZDHCA8REaLnnicWrSy1DokM9yCiwUjZcIbqavN
    3wvTQUHexW82Zu5FovCAYeer8NqMM8Lix8k7ArruRvih6S7xf8ndYVfIxU1g
X-ME-Proxy: <xmx:JFwea0LCRM2ZFvn95qgI5S1bliwhq_f5QlBqMKZh8swQpE2gcuQgVQ>
    <xmx:JFweax27EflTWj7wTioix99vR2sl0q7NQmdBELoBb0CHmNgrDCT81g>
    <xmx:JFwea_JPwF9xGVbCOasevaqI5VhE0853UL_KmfgPBlhBlD1zAKvfdw>
    <xmx:JFwea5mXlyXDr5YscFzlBz6oCohvH7hiVW5yu0CvwY7iLLq4YU4SLA>
    <xmx:JVwea0Ce4Pb8W22xg1jm7algCRbEvRkTdgKIPqKvd_gkfN5VQ-Xz47aW>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 03:49:38 -0500 (EST)
Message-ID: <1f5090b2-05b2-4717-979e-be654b16045c@pobox.com>
Date: Sun, 13 Dec 2026 00:49:36 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 3:06 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.18.67 + stable-queue as of commit
9b23eebc5a2dcc7b14acaec93002e5f32512064f ("Fixes for all trees"),
the latest as of this writing. This includes the changes that
have been made (so far) post-rc2.

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
