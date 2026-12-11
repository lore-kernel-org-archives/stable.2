Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025346;
	b=CtSRhME6FxUMqVERxipI1GWdJAeOeeQRkJ5F0oC6ERuuQ7FcoGNFG36hmwzwwp9dcQYP
	 DSLhkFYPdUBYIE+WF4OVPyiM4mpAt0w+ty5yb9w3behy0IpUD2kUmc/7O+8rzldCzE+FL
	 FUhv6ZySGvbUaTKo5uDtF8IbjExTjSQKm4DLdwRcbvoe+2PX2Z9UpBHoqck6SRxdVklh9
	 8Ncev3dThX924FFTiOF7tgKcC/11M1SJs44zVzP+H4nOyk8qy+N/N3amd8G5Ax6/E69FY
	 pTeS7UtLuT4wDTQr1SqtEESaDoanhu/QAgGmvxOscG/VZ78Cpdx62U+9opuj+V+x8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
	b=bZ55mMCjPCwmH5ttqmWEpandS8hET4mIglB/wH2LGwK0SjmToNd1N5uUQs1WVWoE8Ykw
	 JXtzYTGZRL0I0vRzEFAwycqOPZf3hQI/4pfjy4NDU+ybgzVI3WDps/ueQcPjNSv13eB8N
	 yyyqzKul/eqKbIc9KTAHB3486+Rz1LY+o1sW8Pww/TpHgwqIhxDkmY9CccRkqzzYx8PvV
	 rSY4WNFtbBGOhBvIjSxTixhP76H3cncwSXdPSITnhBaVeohw2PykAeZZxYl11U6wVhsWD
	 iWq97GHtFV1xCr5HfTwEb7rm7L/2zoznkwqkG0pgSXkR9fTT6fSHIzi9sIXFiFAGZeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnBvbnOZ;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7764D606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 21:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7764D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnBvbnOZ
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949b0d32315so118716485a.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025345; x=1797630145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=QnBvbnOZ2tW9jhZktSpryZYcFe7G7CerSmK1PoliSeXgGalx0lVIyu4AxO1rYu0yiB
         3nS8qd+lbP3Grc9xX6W10fHKcvAACcxd+TXr9yuW0Csz0gyiSL5nWPThj8YByivDT8ye
         7WLzrDm+4pshRRkfJDCiHI+hCSjZQR4vyY+M3OUrUWOzIuTNGCHD93bBaBllXDK8E/0p
         d/NcxT8UcYL34dnBAWKF1ePdrpgKxdJWJ+fVYPK/h+ATqcFDti3OwOH/BBYSJyyLLTnc
         8nj/be7y+i1eYSHI1lDnNYuXHcEFbgisQtW9Ul3eZTBoui3bR57U7HkT3h6R93U/QzX0
         F6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025345; x=1797630145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1U/iTT6ggzfv/9EpmVfk1FPpFepe+IyHAyl79ncXPk=;
        b=bOkykHAAbT3TRDPFhcpzfrXP7rSxUHY5ryUHSao3fhSHtd06Ae7kf2XhlQZKXryn0a
         fYl+jc4oxG67gkEyUtfzlKZQQHeO4xJEHPofRJ2dcKLqHW2oj3pIvcu4g1EJDiCkbuDW
         k8YznD7bExLA/h2XI7qLRJwyGOarH8AiWKJ5lRp+7brcaTr+3WeNh5P9KkfFTb80Opmq
         PuUW0G70QKass63FySrCCXLoZRbe+b4/t16GG/pUpAqGDC5zEGJ32ms3kVy19rZsIuho
         7re/QSCYOwfebjWZ7Vi8IbcHSw1T2ED9L9POJ+x7NnueNsgoKLuv8+YFK1mHYASQfbzK
         25xA==
X-Forwarded-Encrypted: i=1; AL+hErHT3r8Kv57DXcdKnJB/mu3hHkwYw4IzkbC8QnoHJ0fczjQ5MH/GixaV8VhVJaNdhEmldQWBP3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7j+wk8qyTEPE2wLkhsgSuxqu3j8IYacJrQJQPEYOt5P49bihf
	WJpe8AvihG029LXfjX8yeIB3uxzHzXXHh0t55mgh+CyRa1k9EmEjYILo
X-Gm-Gg: AZFdTZcWJgDTTVDCBsxcB0UGuxQSea87FsEdPrtCU/tU+0OFM3waxSADQXAg1MPcpDS
	zUVO9hfXFEYx2q0fSAchSAmkSeKiUgpCCZtChotb20OchtXcIXH+EXRLC54gtx+QS/C+0E+7xKq
	Zzi+VR5jPIwMGqM+aQb1UZmMxomYlJT5LaZllEZN70IfR+XFIFj1P224L5IDz1b6Z0cJJhKDFKz
	R99LQPTn+kio+t65wfceIOoCuyxuVFqOHIzB+UgdUrNKnN7DwVa7g+M1rZqEMkfRBgXyqFuN99W
	FE2r0U0FIuM4FUi5Up5nZFzHQehzHUC2/5HWJhHhWcpQVjIedZYXxrS+MQo23QwseBdZsqTmtP3
	crZDsG7EeM8DQ+foHPD9n4CWGItQRj+Kwn/F3DsQXSlnZOvduI9ve9/1oLLkxAXORU4h1gip+bb
	ffgYKNCiFPVksvM3t67lL7bzRkhkiUj1nVPLOfYbLR1PI0icJmgiENcZ62K+NIRLfmcHX6bRPdU
	MoIDm2A+518ufZb5XT36CmZ8pybzMIR5bq6K7PIqFaFHkyLxBu0ttc46rJyzHrBJn9ikLeAhv/9
	qPUxF98oHfSt4DSkiIXO/XqHUANoZOGxHw8cNp6wq9ao4kJafzl8jnLY
X-Received: by 2002:a05:620a:3912:b0:949:7502:69f with SMTP id af79cd13be357-94ae6e8df1cmr606478385a.78.1797025345347;
        Fri, 11 Dec 2026 13:42:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm325900585a.23.2026.12.11.13.42.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 13:42:24 -0800 (PST)
Message-ID: <ef787975-fd96-473a-bc7b-a3aacb38000e@gmail.com>
Date: Fri, 11 Dec 2026 13:42:22 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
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

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
