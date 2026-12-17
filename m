Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536729;
	b=VmbQQmKxGQnBJ1Uq7Nv3QqyYKMEo31IglNA8JD9knOb7Sgx/XldOWp7/k/ZNTa418nal
	 dGpzgY2/WYj4x1mEUhSyJUFEurOJmC3zDLTrKtNB/415x8kAMDalntzh7pEjDAhd2I+pl
	 mwmfAd4pyakixLUsZrYQv1uK5YpKy3S4sX5FaXwfYWjuKtMVwc1ww8xbO+J8aOH+ZY0lU
	 T2WeZV1CUdItL5u03HpVJB6Kq6vXbVxxuh5dhfZAiOt1BfvUIsX/rYZPp2uPXAL8liUb+
	 iZDtofKwmHyKKByqkGf/csFjPmGjGmrAOpbFsWy6kdCFGDXT2DR1lJHWTar6Rsve7tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
	b=WN9kkkuIr2UCgZYMRbIiEuch3b+B7e39E7oEteECQdk+9yaQTPE9N7snqTsqccWLsjto
	 Tdo/6l6B0M6yH/xmj8oNEBPk9IDk8yTRJWxpVK531fx4T0+CnEj0m4bLjFRP9xB8tPIsV
	 kyvOjmkgIAnxIMVmUMtaswrkrlSx5uJaFWPeyCCXkIHPLEFl5WXjV3bP9LwGNlqDT1f2e
	 G2HMmgRh8XHoxyQVqczntQfgWxt3gMaSM3tsWezbG69LpQj0fTs9fMKfbQ5iwBS/iHO+g
	 GXxKUwUN5WAJsyoz4lTA09EP2r0lA/Wpl9YzhaeFVcU3q20YOnqZ/yp07XqfpZNAFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6Xj6AC;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCD4606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCD4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6Xj6AC
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-89d6bd67045so551532b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536728; x=1798141528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=NP6Xj6ACbfpDJzKBv40qRPjSIyXRu4rNWAkgpnEmfWgUywk6/+ljWP0u1A7d1xLUjm
         RvfBRJMvTkfeA/EEaBnXTuTG+/z2OApMAyZ63m10bvQlhNn1V6VXiU4oLmzInMRW7P92
         4nL6xG2o3jx758AsQt8c+MZ/hOvQY0eKkHQ6hIAQX7tF79WPYLtlJiJ5TaapG5CGV8U+
         bexgoJAOSc5z1jrQndMelEEentv3EimVn5mHpcvPbcOvekvORSaaWomQpWYwj4j9ydIJ
         Ivargdgse06Io3x9calq80t7BotJMGWFH1se+mk5iTDipcJ9z2cPYV1L5z07yO6hKUWS
         iInw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536728; x=1798141528;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIC5m7u1QBDfFKD+T5b8uTwDBUDu6DtGIaqBJgWsNV8=;
        b=jYQci2BIWKGlhIrcbGTzuD0s3SDcGaz63UokAstKbdUViTNGOANvooPcYdzeypkacI
         rgilfTIoHGevWADbka+rynC9krBnI0T0q9C6RfxdFyQDUyg3Zlb2R+94vTntX7LXmI/B
         PLFhdUcXDuLNESZLJzZPrDU4+J7mqaiqO4CgShYmMgCF5B3/TDoUuV7Hz46wB6/N4fbY
         k9VK/X/ujEAoF39HrhG2iQH1jQbl5Ig3MTlIcvqBadqKDLJQZlKVloEzAtfr8i2mssxa
         Ufxo7OI25dfOYQEiaR6lcdrsOq5QBYDPiZb+LQG2diaZLTkNAI7RYAjXwgwIg8hUy91e
         Cvqg==
X-Forwarded-Encrypted: i=1; AL+hErGs8Z+1sBmBw7YhGFLEwU895QtxLTkFTCF1U3gTMgbITR+Sv4LattJRkbbVytIOlHNS6C2jNKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmx/u2bKIUenrrmetLNWjI5+CCbF1JeplPme5LEOHd2t3Ctqrf
	4YfBk1ksHgJBViUwajxilXSB1mWcycLBVnFL8uTtZgX56ibuuBGPorno
X-Gm-Gg: AZFdTZef32iELhjToEqIVb8+KbSGMIzTtUb+GtmY5Hp+RAVAOYL/ZzLRdmK6CzbPVZw
	qJUnMXbXeCuTu3Fy97Qn3QD8DL/d+/6TYOmEcRTDdWw7J/KEGIfjdJNMsF48D7r8JHHyMXfHUsN
	Tr0uQXUl51C9pwS3+oRfWB2mBZOCj6UKAio5YUA1LafM5kmaYNrbuWBRkDNr7BjKMrU01lIdBvn
	VtKnDzGT0gimIavCHMGdF6JrSRt4qgL24KCHjeo8JvxtDopl8JkfZSkptN2oawzVohUHQzRzXmo
	J5GG25UjqWbRUo8cE1edi2XL0nnPb7PPIFERvOnfFgKTwjTG2UdRtm01Tk5CMY2/YNvyc6Cz3Pj
	DRVXO1Z/B0P878OfrS/bmBuWllJgvCEHjo+Vc9Rwmz9PAuCdsYUFpCnx4P+77AnuKQlWoSvDAx0
	B+KKRB3ZV72grlZRfpRem/LXGSe0PzReL9g6oXXSMrmpRyTesEqY95P3hHS2d86+xcsfDtxGStT
	AwqSJTxNyfYqEY1MilwZ8LJ27oFNoWjdd+ti6S1h94NYTni3ELiUIlwjxhmWJtG9bKM26HmL3Dr
	tfUI2llc3E5AdXOH58Zu9U6vvWskexKXrKtz8rO5NjL9glAY/YcoA2Z0eMnvnv3TD33UjXAa4gu
	msw==
X-Received: by 2002:a05:6a00:6c9e:b0:8b7:6ffa:f201 with SMTP id d2e1a72fcca58-8f1888e8842mr2965011b3a.29.1797536728005;
        Thu, 17 Dec 2026 11:45:28 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f1d20c3750sm3219336b3a.27.2026.12.17.11.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:45:27 -0800 (PST)
Message-ID: <85a02a75-58c5-4d8b-8270-d0bdbbe6948a@gmail.com>
Date: Thu, 17 Dec 2026 11:45:25 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US, fr-FR
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:41, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
