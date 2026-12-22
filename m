Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958963;
	b=MhDKjeiXVdF6DzcE1N7OBt5tRiaC/i7MWwA2BO7xAcFf430RhZAudc6RhhzcnHjqcGnv
	 KlGMFqE35Xa5oah4FRPYrs36D3+UrSLt/kjde1ZXf1zuA6FtoFeESuDLeCk7HmETwTLh0
	 DSlagGmKTS6rPqom5ckDUWeIyUhtMNqaVNpzBtGGBytJaJHtGFUT8wmDPNQRy5xKjfjsu
	 Ek6Zvjrh5lZI7cOOU+IDT3ckuAhRuEtjBROBejrGIJi8h0kz54QGcWxvhfZoaXyfzvW+A
	 NCDqjpARGoAJ8omQ6/lSfdcO94kOI2aLLtQvFs/NxgMPGSPaUPALo8CqJFTU9LtjYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
	b=qh3yDmktUokKsUVL5G6HDA+uVbMqQ/O7Mvn03UCyrcitgZIgp6CClDvyxW5kkCDCc8Wl
	 2RLmnjyLgAbCVjosjVX5t9tpjI/vL95lBnoSKqoP9VsAvXM0P8hFuyPtVy6jvhTaGn4OK
	 Ec+iTUncVWK51x/KZQs/rHEOR+guXV1LTt3pb+7xL4xoZ6ul5avdVeige48T1Bt0uqrdh
	 R0CRUUuNyuWU8Poe1KayuqOd/7hPGp8CvK8/I6xEX6dcrSYQi7XgsnAEbx+3Pt3QWwXtL
	 RlK0A349aMQhPR/4hM4E58yMzqeXaMOZk5rijToByrCA6qnCaE20wHdCSVV+a3EyHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="krisVxP/";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7FB606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=krisVxP/
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f262056765so517064b3a.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958963; x=1798563763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=krisVxP/QSSJzIY9hS0VYOt2P/ApWkJyQ+pAx5c1T77gVqWcsLZZpQ+efnta26lWYC
         vyWrRVB0Y63vFbHHHfQqH13225vVKShPG4j2gtvSL/M0GQm+r7lYdOWWb+EMwUTCSiUo
         UzCKP7Q9LJ56PUaYzj436MO1zfz5k3vnB1g3CjIl38axNOQwtVl76lLf0+bXkavuzvR0
         2DRbmFiRWG0M7NQCJh68oi7ACI7ye+AGZ/h5i93sJ9ZhPlA2bU5Pf0WLx86+38Uf16V8
         M713f07jlSXV3J1gMo/n51Dcg0NsKlavwZtTBBiZpr0N/CE4/4snpLhJxykXzBjZsq4p
         nY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958963; x=1798563763;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IDnqAdTdeUWSSpEQi+AIkST5iIKvcpm2rz4LXdj7Q10=;
        b=D/4+fiV4mBTvXzv7+vpCy5KvuYlAXPcRfJEVvedsBL98pI5hft4lCUx+NdcF757N+Y
         4u0YRdNcuv7IZ/p9NKtS1cgueUSO5oZmTI6A13FGe9BraWJWHEHzPAHHLafJRxZFchtW
         V939sywooXgfvHoc8Pu/nWpCb52ZMLi5rRYyJGYJ5X/G/O1QBUKB2DquwGCIkvzVkxKd
         YbHaWFxoA5hT1u5l024lBcC6V8AoFRpVsdPEgmnk6DZbh7oS+Fb3Wj1VYkKtg8z5Ruko
         vIk1WYD2mviqTtYDd7lupVvcMWei3kQTR0M2TffduvchkBpNuUAqZicr0OvUDIGennA+
         Lrqw==
X-Forwarded-Encrypted: i=1; AL+hErFNOFrUAjYmE1656zW+cUixMxkB7B/cm5MMifbfBG/CJoegzlNFGNCrFfpimfbylxDAexNtwy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm3WLGRndWxGFzhtX1epl/ryhDz4JoZbYq6KSU9m1IWC95KETP
	CF2oaY0rd7YkUEsWuZ87dE4c9Ya8hliDjO1AAeOmI10mYZE2GoJc0oot
X-Gm-Gg: AZFdTZePQRSE3Khw0H1BgARbKQudwHrUeTE1M5StsBHG3GlSLLHaFVCwRAVPtivVxiJ
	QbIxSoi3dugYf5W9xVKBwbRFhKztxlUertGp27MlIP+fAv26PAIiiQ3P9qOPAPwO1fAPUtk6Xiv
	1Uf4SpcUc1jWTvlO/oNQtcpLlXT0+O/QhRe/Z82GUrWNLbiCuRBmFuKgeOttBV/BlukpdZM8lRa
	9zPeI3iNZ6NtKngqvkxJHPRj6aEbW9l9Y2lze33GgqIXq42h4yZmqt2vYLED5c1sOR6KiLOxrk8
	PTBqIxwCZyZrQojL0Qmjt6GgKCmUHG1t+mVXND5ClhiZo1l5mrBZz72xQpMeMniZUBqlQtpLp7u
	f5HrlgDcdKZqSu9Wywp+8nSpe9uc7Ux9H4Qxqme606OBrTooJPBAo0j6g5EPlDmDRFte6ojU3rr
	4EPb9K1iPHjy52U0gMcrqPnBkPzyHe8/iabQyUeyby08sAWndwWNxXGACJA3JFH3clV+IvSXIXQ
	S7y6BjY5FJrQ41Q+IMr7D6q+BYR5J0obKP4J+cNnIGLybZRIlEyXWLgGme+Z3PhjA8UF/oFW5+P
	hzXd4bcQl5d52OPTxvx/AsI0Nt/qaucqPeB475sZkGAcYCEqeKiqgy0Udm4u/eadp90DwObofO6
	log==
X-Received: by 2002:a05:6a00:4396:b0:8f2:3cd9:c30e with SMTP id d2e1a72fcca58-8f274e1df6bmr2088854b3a.45.1797958961369;
        Tue, 22 Dec 2026 09:02:41 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987basm8684023b3a.3.2026.12.22.09.02.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:02:39 -0800 (PST)
Message-ID: <c35dc3c6-1252-46d0-84df-30b8f052504b@gmail.com>
Date: Tue, 22 Dec 2026 09:02:38 -0800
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 07:48, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
