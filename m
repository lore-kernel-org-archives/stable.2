Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464631;
	b=GhIo4IlkJ5gn5BzUeAeYbX1ImkJiNjxGfGSWmjdFo5v7kEiUGF5qjDpkMWBJP1wneh4n
	 CKJkxLOaVXnuFvH2f6MCAMQolmlGbXOqBpybgUqtzLyz4UuivZLQCZfn/C70pCd86ttn0
	 VOffXEgaPC4SMNUfQYkCMPXLqdoN06Iq2mtXKhZFYycIzEg9FjK7Q7UczvGiEfZXAm41V
	 etq5J0bj/B5p9yNPDzQpY3nXQ7p7KiyfMhmr95zDtBkQEH/y3qbCUZskib364qzt1G/BX
	 70al2IP5V8/5K2F6qmFe7z7Al07WTLbh6saYLi91LVUsMlRpgPVCNrREbeYIZoX2IcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464631;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nsk+YxI3eegh9l5aJ3u8I8GRIcTP1pCotpdbkZ1igQk=;
	b=atBNZZy3iDxetlAPgxsDD/gl+UGlQ3BYlRVtcp7gFvuOTsPqMe8fGcKVCXJ0L/f6jt3t
	 Xd6bAXOfPvKOvWpZ3gX6NutPm2WQnfbkf5erUGk/2Zk3J9x2BktiFfu2QyJvi+2l7HqPe
	 qf3gpCwAfXsUTaMaDw/r2vozYUIH1gbe9uU+LEtOopwTnN2MAr7jhVZElbjcTtmEDD0/1
	 kXedvLMp0SELWK1Fh56y/952wPbonB+lsJY2z/9Mlfj6UIahb4x4cyQbgypbZsQTzAAp2
	 Qhad07gmcCJhiXKt6Qr05oO5UJKGc5PEoz4UOGj+49Un3+REBj0DB+Z/FnN3/A7fnig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FXhuQl9y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XiQZdJuw;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F60606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F60606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FXhuQl9y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XiQZdJuw
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 487C9EC0181
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 04:57:09 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sat, 05 Dec 2026 04:57:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796464629;
	 x=1796551029; bh=Nsk+YxI3eegh9l5aJ3u8I8GRIcTP1pCotpdbkZ1igQk=; b=
	FXhuQl9ysngZH1Nocemj+aSDKocaoDa6rvRRDgKJeT9y/W2g4XrmIy/JuVFLgNkl
	/V6LvVGo/MWfi1dsFHXoJ+lKbSSjlmZ0ZEUyOqcKt4AvcapblTBGyZYvXdEqS+ld
	5dfV7/0cc07HsGxb1ew0rdg6bi6IqiDclB++qKMU10ndK2MTaUX8IHEKG4g4USx9
	0kpJUZzsgbN636m7FrC0amq9+/iFrWB8aL2G/wHW3HyEPnJaP6Snjq5QtFCdLRxT
	Y4/kNe45SptncYHHbIduvxEg7maZ5yS5wN+RIyfYMe5vFynMrEL6sQpDoRBkxkxx
	wzRl9YNibCzlJ083HNUgOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796464629; x=
	1796551029; bh=Nsk+YxI3eegh9l5aJ3u8I8GRIcTP1pCotpdbkZ1igQk=; b=X
	iQZdJuw7PqMKsvIVOm3kvq/SQEIhNM9oSG3tF+ADpvLq0JjFn9TZAoKKqXubDwCW
	RMD8RHthl6U3LG3DqpBNPmR5szKbU7s/n5nQKCabvVScG1aabhGZj8yg2RbRr+7f
	fOMyii6Vn78zJn5Umg6oJabargJixFQJqnxYNPoTRIkoO5MkaF85fPMG6cBaL//s
	GtAIus0myuzYLi0sQyCoxqoIdi+x8xcoqvmaRj1bjugCnHiCTmtDtBUJHLvRG8oU
	+u+8uxjLcuCWvz95e4hMa8uPkMJKfz5peCPME1FwlnO2nwV2ZsKka6ID8bt4mL8l
	XDgwnQOecg3ZbrnaJysow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796464629; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:d1QkJzh22AEZKTAP6s5c/hDoW8s+DeB7+XWbRL9gFBEyiX7
	48IlxgxsgGKByYWM5/UKaXzPXFlbxlK1PdK+HoIcg37ntam6+ucWjtJJVSHR2T/8
	y6KRNDBwOlgd951kz/oZni5upysYs05Q3i1JNV0dViGTDccJofTseIEWb+VsnW7W
	MMZ9ariQI33jz4DoenMa1lM8QRlP47H7vSikMDd35CFWApB0c4ytsQKo3kOowgxl
	iDkA+RXomy3aOMwt1B0CLQwAuTGfbdLzceTu5xJjzIRuk9Zud8HbfvbGVxU7iEhR
	CyUcBdKxvwjPW3uNlkhoT0GzGW23NMN7oJazRFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bUUirt2Nsy0IM+/xvN+Nhbi9ZeY/xqalOI/GpeOQRdg=:2Mk0n69Ec6r2jLgKe30Ut73utifazGkXXWCV/aqsox0=;
X-ME-Sender: <xms:9N8Ta-G76nSNHbYO5CcHpzIddFzRTOZXtvDrFtwJz4yVrCqb5Uiqsw>
    <xme:9N8Ta7NzLdoKemrBCROSTQSDYjUOwFZ68FD3VIXVv68S-ldayBuMnUOv0E2Eu54_S
    hbeXoOCBTIWkKSG6FuBAlxgAmS43BXD95GOJ894NLkqG3v08o4EUxV8Ng>
X-ME-Received: <xmr:9N8Tazr8ZKcuWCJDfVzUiRH8wLC28JON_k-VJajTnsP5MEdYRLNaMI53K0GYF40YZCKnI6zsFy6Enbh6EnZdRulOw4ksgcwz>
X-ME-Proxy-Cause: dmFkZTEMJR7flnQ+19UI3PXToJGWYEM4Bw/HFxyGIJlMtrpAnWLI/Bopk4mlepYuSEdhO/
    E6iazFsz1FXrLuagEZnqeYV5+ziksGLKFVEl/kwU2jMCLn6JI6gjd92w77TZep+vrIAltf
    D48JGKYUOi/71IzUBJ7PPh+OGtqY/NAVMf13FcEiLoIKjcG4B4sY0VLA7qMlOlkkneWh6j
    SNhj8QF0Wk6EpoWODm7U5cqrl07uJVW4ngkhPw4lKb44xjnwr/HL2vycG/r/k8vGkysKpG
    qIWCowXGSS9bkO7rftTxMHUXPsdoNx5EhVTMqpCFbx4WtaYVZA8iKALwQzyo2Rv7Ne8Yie
    kZi1WDd/VDdHAE9FlNyXWsmTXzuN5KbOyBgd3jUbaMpFNMZmMtuFbCgdSq1J+ScLblHijs
    X9szyIioUdGwUVOeYoFGrzJYb0UnHA4MMIbHTCwn/XOJCPe5XyTUqzynF9eS4QyJgIl0to
    NlROJGYFjLeKd9e4SIvGfXvWAD11bzixKkpmsdjC1+JtXgiQnNN8HJ9gK0algduGKbvbXB
    5bLf6qS4UFsY08LcxNQ1K/3HRQ/NXZNAb2KC/tiv+Fe43DPU4Ei26ykkiYndI0P9244RkZ
    Mma7Akc71xeZE1cAjeoie/Td2uw0cB7n5PHiSHGOTA4eDXj1NWrqGFsgXjKw
X-ME-Proxy: <xmx:9N8Ta8BqhiWGSGLDAWKJGlGBcgGcTNcce__xIkT-HMYSVOGzhsGcyw>
    <xmx:9N8Ta8OsjyJrCXWEV9WNI1UJ1oxRtsdALqvelkt--Og522EHXHQRZQ>
    <xmx:9N8Ta6BXg-r9Z4jKbdrnG7GBZgcJ12bk1B-PhqlRE6OtGBC4lvuDKw>
    <xmx:9N8Ta68w8Gvr9veeCqLDF2oBghRCTDzcAjQuCv2Kw8fX3eqtsVzUkQ>
    <xmx:9d8TaylLMYvndVgUxBM7Jj_hhhn2CG0rKqZBd4BMV59pOj6MT4ShddXF>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 04:57:06 -0500 (EST)
Message-ID: <03ee4842-1a32-493c-8ada-4a6e9a45b28a@pobox.com>
Date: Sat, 5 Dec 2026 01:57:04 -0800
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 1:58 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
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
