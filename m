Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=99.33.87.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533212;
	b=G18oYSwdckqFI45u59639F8Ijcmjbk3ySMmNmPIa4L6q5y6aSAwfmGZJDXl5VoaOaY+x
	 aNUhgPaaF9qnT4hSdzdet/hAp3gDWnRZb9FEVDqTwv301TuQ3rDzhWOTW/LVW0YhXfhg8
	 OyQGTSq1X47Ywkk3LR0PPj2hABP3vb3iP4tZO71dL++ncmms/4j3TeHrZd/8ATs8WyCm6
	 O1H7P5VdPRHmtSARHHwYFtIY+UBth54AElbHcrCM2p4rXNnValbW1MjRTRcrirYBe43b8
	 8nErMJhpq9307aJ6DTLfb3JR1zUQp9eooBcZ4pjFsk2WubQkLQnl1ETmyR97SzxbtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533212;
	h=DMARC-Filter:Received:Date:From:X-X-Sender:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=003JSvALuw7ME7XdZzywLQTos3r+s+C0Jl2XZJ9iVNM=;
	b=yXB4+YnDHSx62Bu8/ooFJPY6wui74tB5Attj8oqD6e4w5qztoGkb+MAZNr0nrzh902/S
	 ZRGHJjBRBsn7H0U/bn5fgMEr2CMWPJhLrZQ+zmKl7bw6vIBPezeLGcZ0HiqK7+iw+aMci
	 EzEjIufgvZ7DzTyxJ92Tr9eS6A4WJPVuxtI1VV+5ExFk1YgdjkSzAuO9MjHNhgzNCAKP6
	 C1yiz1pkZPhG6aLsVxlkRc2So2hMc9YQrdr1A6ZYilgI2NvEtiYzRQftJvELPNPBY1yYv
	 DPKxgUFB+SQU9hxB2C/FuY+Jn4INXag+UuGez1b0vHWt4GkqeI1mW0Jh8Ornpt7JdAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aaazen.com;
	spf=pass smtp.mailfrom=aaazen.com;
	arc=none smtp.remote-ip=99.33.87.210
Received: from mail.aaazen.com (99-33-87-210.lightspeed.sntcca.sbcglobal.net [99.33.87.210])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C389606A323;
	Thu, 17 Dec 2026 18:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C389606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aaazen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aaazen.com
Received: from localhost (localhost [127.0.0.1])
	by thursday.test (OpenSMTPD) with ESMTP id b538d82b;
	Thu, 17 Dec 2026 10:46:45 -0800 (PST)
Date: Thu, 17 Dec 2026 10:46:45 -0800 (PST)
From: Richard Narron <richard@aaazen.com>
X-X-Sender: richard@thursday.test
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
cc: stable@vger.kernel.org, patches@lists.linux.dev, 
    linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
    akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
    patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
    jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
    rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
    achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Message-ID: <7fbae113-5c90-209e-a243-b091cd91724@aaazen.com>
References: <20261216145305.510565757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 16 Dec 2026, Greg Kroah-Hartman wrote:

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
>

Tested on   AMD  amd64 12-core and 4-core                systems
and    on Intel x86-64             4-core and x86 1-core systems

Tested-by: Richard Narron <richard@aaazen.com>

