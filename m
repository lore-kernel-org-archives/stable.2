Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513182;
	b=haEYBe5KweU4YF2m+J5lX3ckI7S1QoTZeb2sUe7g0jepPm+OZ69eQjgjO4zpCzKzVGAs
	 uSUqSIHPRKhTJNDNriEaEuI/xNUEKqUNvu+Ip2aHWEby6VXbHO2eDzt0uTHa3GRrXqiz/
	 byOxCltA6wcNKVRId+zi5lLucODfyUMz8dH8oRHXbsGT2/PQVY1o4GQuYs2y0HaZUYYeT
	 cvDcBhk9+vZ4sEM83ssnSJvYSplco//z22TOqCIXOjQOz8yUMYDGyfOtDc4d69wGLOaSV
	 QIp0Luwgq0eqjGPG8GCaZWeD07+E/tiJBfOScF0mwv78sMaAIhg0vrTRY1NmXVv63EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513182;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zCHzLAtxJ/A/+WcfdYLyZlvFa04yRWuATVq/b7W2+eM=;
	b=41/hb25xItkqckd+4eFk5SCrZvETD5iNDWk4GXWzBjRAgYUAbwIciXnKrbuZtPmw5isd
	 N0tZj5AmUe9Ote4ZGy7XzYA3RO/tlFXI1luibjYFUHelOmADs2Dbo19dzPkzxCN7Fl8y9
	 JqeG99FNCcBfdd91fOCsStvy3QUfVmpDnHRBtI2tu9ZJXoYY4BazRy6LZxU56f0TxJooT
	 rKzAEHRrjr2lb125KUsaS/UuhRmmUO3tWEjKVBiCRAa0bwugnBuwsYT9/q5qRpDmLidnm
	 eg+bYgw0jHB2Gdl3R6bzHF1JOboGv1QBwj4fuDwRQqsoz9wyP7hi6KOAG8aIQQTqXcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="phZGp5/c";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fYLDxaFY;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F16606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=phZGp5/c;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fYLDxaFY
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 857AD1D000E6
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:13:00 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 08:13:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797513180;
	 x=1797599580; bh=zCHzLAtxJ/A/+WcfdYLyZlvFa04yRWuATVq/b7W2+eM=; b=
	phZGp5/cF5/f4bODY7h9sBaA1KdXKa6dSNJnYYyO0zcRw4/iMA0oqTP3bLpsHLcW
	xUZWSvYuut8NOZ7mgWbE+atEfSjuiMXzSF1QVsxNaprhjsyIY430VEA2hO+ko0vB
	46AixFVzrrmwHHshaKN3RXgEh+pmYRrCk0HtbbCDyfhHIVq9dwU/caYUAlyUwsT4
	kwUM5eJoHCctwxWD49EvmgplonA5hmwjgDDFhT/nz+BNSGgKsDtSVtlXggBWUCYh
	1ndk9mmsVJ/hHxoupnEwPZZ1QlGObgzY1TJammeevW/amHx5fZ58o1yOoupkaLhR
	GvDYQ3S0UimGni6LnUUUig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797513180; x=
	1797599580; bh=zCHzLAtxJ/A/+WcfdYLyZlvFa04yRWuATVq/b7W2+eM=; b=f
	YLDxaFYilqQaCKtc3knioE8ErxCW1LF2MNeYsZUxhaN5WMIyiStbsd19p+FJIVtW
	SMJOa66dDB48/8U/E9a3ArkiACcY0r4gTLwJkceSvnWwYclkTqo38RcTNOm6YSjT
	OV1FBb8TKnQop3HezliiYzp0ZrODUOGlRDLlpsv8uRCNapCwqL8o+3cqIeRCsZmd
	fjZvFhCNvJ3bnmWAnq16JYAylo4y7vplhNm8425QMc7rigaPcDUd4J4FjGyv3q19
	BWctKjtwp3gB9atOnt8QF+ojColNYndwWyzE5hyDYGRRibhhUoLT7P/XY1ESLqhD
	LCCyR0daiZ7+u4pORIjhg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797513180; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BCq3la0IUKiw4WP0insL3Di139ZD/iYQ5xz01mxR6w41XUO
	ktSzJKDj+qJyBLFsVcQXBnT2ttwdqlwkFQORCeu6APUq+uye0eMxiKsycwh1ymjX
	W43Xb/wd6G6hclPD3fV2PMRGnjoyNDTKbN6pjk87JJLoBJfmB/x+wHiqnnaJ6OEe
	tkxcNem6WX3r4af/H/SfGimWmzrM96T1VcRNam5iuf5fPQtAAAtMPEnJf57pgAt8
	PXC8CzIyhCEA772Gs/22rYFKHMYg5J96UEyS4WoB5/IulEk3vh0sjpzEjFxyynuO
	Axm8416jpI3UWKm4yQ3/dN29x/BDjmt5U9WZOAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:dLX7RQCPEmBHZE6RkCCq+IZCzAbFFdBDgh9FBNtqMaQ=:7xFKlIHRzffpdNT0zpYCdVQYtpzav+J/y0Zv+N1ustM=;
X-ME-Sender: <xms:298ja24G4uuO7WZm7LEK_k_kVxK8oDo-vA_wyK2T0mPZLDR0T81IHA>
    <xme:298ja7zfbq7xAVns8fIbHSs5GSzp5NoQALG_GnZJCFH-nLEbFeaFTur-20Sz8Gr-1
    PZB-ji-a-Nrnk7G_4chdFy4Hncuh6UE1nRzip-ZgzptsCxlEVwKTvww>
X-ME-Received: <xmr:298jaw8SnDSjtz3mpANFf1qnnScbQYPU1DRYIJHCLOK-x08gS8Gb2RQIXYjpl9RNNLVUzL04CphvoWI8lgvQzlqMblV18h63>
X-ME-Proxy-Cause: dmFkZTFCkj9PFS90+Z4XzrZdiHpdgd43T4Iu9K/m/WGxB+B9nYZam480VvLz+mD5YCf8GB
    JO6ggtFG/0OHfY7M5zaDsw5bo9xR0c1T/yuXbl5dglmZOdzmH2xFh3HUEpgWNFbIp7v/qa
    oJFz2F1olVUL6RqWzjfCjG78yIi4ufjzdCYgx7kddqtYRc7BAxxLjCCXucGecf13kaG/WU
    Dtce+X8Szb1F2hRAz8aQtXYmQLMFlaaigfhoXe97ATKvaHvHaSsy2KnjMwYas2GY9k4EWk
    QssAZbOVh+utNKW1FL27c1ar+wtqJwBbyJ/6FA9c9ck5d6iUwHrbdYxKNbQUoSKNX0Idb1
    9HIMvC+PD3YoXFFSJdq94noGqdSjXWy0C1ZOSlB4Kzg9Mr8Y+pmtszmERKfj9p47AsSxGL
    zckeWLFcV3PMLw4TdXhbqlDjHq1Pc81n01OiXoYUC6rhKmbZEt3+2Ec5RwVOJo3dPk2Bih
    /hlPv1mkwvED+7MG564/TvSno/CLluzXHxh70YoQX5x5ijj/cXmISubK3cWi9Q4Kd0iWJP
    FbTUmG00hrPQF8lk/yYQzGCi5pbH29Ye4gjmJaWi9W4r7VhvzbuihaFt2qewb40qIolCrg
    N2iwd4XcTz4zOO6P/gJdgzW5wHGQ/ud1YPb0M63Fii7emrobEDeiiCtiSgzQ
X-ME-Proxy: <xmx:298ja3EU9Jl-apACfoyzajeCH26MyL4GLVy6g_NwMq_kCV3QFQPm5w>
    <xmx:298jayDz4SjGYEmmqd7jA5lId5y-pb14SiFW-Qn2SbzuOqXUHXJ0wg>
    <xmx:298jaznbfgr_5ASF4oL0rRrt1yMKNETifz9yglZuU2X4xcOU0zrDgA>
    <xmx:298ja9SuTgGNAioTjaZ1pMGHVO1T4AZ5gbetrcSWzX2I9CyLKOMR6w>
    <xmx:3N8ja_N5CkV8_tyRXuCVIE8mBOrDEhGFD4cD9tSCo-miBEGd71udw-1F>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:12:57 -0500 (EST)
Message-ID: <ccd1c97e-17d3-4f5d-a882-26d4aacf1021@pobox.com>
Date: Thu, 17 Dec 2026 05:12:56 -0800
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 6:41 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.12.122 + stable-queue as of commit
07859b74e53236b6364d6d210db8794dacc63c49 ("fix up xhci patches in 6.18").
This includes all of the changes after 6.12.123-rc1, as of this writing.

Tested on a Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
