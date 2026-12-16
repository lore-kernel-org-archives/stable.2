Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463171;
	b=vfV5QxKHkShsDASXNzuvWURB+zUjopFVGbw+w9K8jhfPigE38sAHMMK2V8nNzETZ2Jv+
	 6bf7nYItBz1EyPyRW1WuI+1xhkCynF3YeAkBXefAXrYGBRNOwH9Tt7kut3YrhxsTKX226
	 jBkZtg4iXlkdJ2/IrDk4oX3xuV64fkmb6UpWeRrRPFbcdpd/bsu5XBrouvGfGWpUCrauu
	 UriAswCWEdZHMgyhKpNvwxEk3EdvpWpX4Yn+4iCFJrovrz3K8mY9tXHS6ukDqIWgLNhw+
	 7BPab0zGFqWdoz195VZAzprPl1MhPm7RGJoRRzgss7AJiWlyccmkPx50JNOtEGCJAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
	b=cE6sDR9oL4+7WDOxPtjqOWTIpXRVZwvpw7/5lPm+NhvaCV5GxcMBLND95z44xcb5Dmro
	 6IFlnA4onbvIFmk0Mt3551hJLLcQhfmTcu6Wnal7NEWIFAQY2mVMzX3z7cWcEubfEDN+S
	 stlLttYVGn+4o7gDtfCZkGhA4bHGxMMeTaCEYrK3ENv/ZNdGFrGgb/es3oN6zKrlq+Iqd
	 4SCku4FkqzNgthO6z61wCjcoX4OR36Mw2CzQhmYf7huJQGBtmGTVLh3WfNsMGKdXV9pdh
	 0Lsgc8DE3u10MOKnb42aXz9B/5k/8waDuMwtKcf+q9zZlJq5XIBk5AV7tLFRr9YrWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="H3vadMz/";
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D18606A33D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D18606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=H3vadMz/
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-50a3033c316so92240fac.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797463168; x=1798067968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=H3vadMz/cmrgxcCctqOpQ0OFNKGXcHQJpQUSc1pVvoYN/njueyzF9e0VJEhJgWzSvH
         GVsT+olGW3tZx2kZ0VXhRs/QgMnxoxi1gAMXo+VYnRZMDO9tex0mlQXbQzlqEi4PozBF
         33PvToZstG49vSVU1KJnMemBCQn9d9TXqFD8M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463168; x=1798067968;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JEsbg0yTRCFAKpb4Yt45ykzUA76uT8nmkmLh/U+nHEg=;
        b=H4/NXlO6hY9tf5DlOa+aRm/ukfRhVX6+sGMfJ+AaCPsN2oOUEOjjHT2iwobFEVF17U
         18eS48RFSWPrd6cwqJ58iH83YciEgUNGlSqXe8q5bZVWB+9qx3e39/bz8mjxpzuhoAjA
         GHMOD6ewYX7BCbE68H4T3Q8PJ6JTE6Yh3C5wKW2PUfefe5VlX6GopJF1yA7nFW3daL+d
         pkqih68e+JUGzylqjYxzIJO64ViSdkbt0/yBA+iSfQle7tJP1Axt/G964djXwwawmXz9
         K+81hL3FU4XgeP877ObowJM2mCO5EgzxBUWroRRcthZ8XuYUKeyOjJXk7GqAl8/B81AC
         5nQA==
X-Forwarded-Encrypted: i=1; AL+hErGbHpOLR9CsGGYeSIJbbuSbEHNV28bcd4ctXuoIK/cERHUvvGBfsmRnfHITjDlX8y0rbNDu9HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuWRtHN1Rh/n/SdjtUmi/xX5TNOTbdh0s9o8XGZ05Q2BnrHn9x
	xPEvW2A6fvT3Bvpt6JSADA5aOUWTKqwsYtFTrKwaUFMVMu05Y7oWRrLfybOLO3TcqdM=
X-Gm-Gg: AZFdTZeJThyTEorKpfzXWPqCtjf+Ss1I2hkCwWBw4PidNTATEtZAzOVpPUIgP41B1bu
	TQineM7ExoofvZy1gN4lgvz0uXglzsNe6uLVIJla85nA+Q69lcunXfIYgygKklFFxtJv893FHaH
	WtyAy61X895iNv6/DcO7PxEhDD/+BdLVsFCTbq9+ssZuEXlR7CQfevxRGicVpA54UJM5hjATcmV
	Zxzijg0AHPPn3TQfCPDpOSXC9xY/euhuVUsJcepjI14wS2HSxwOT/1DkDqoC8C/a5ABtVxU2Rzl
	gl2XNc4F5ZnSVjCMK/1ypzm1et1M+egeI2RxaTpx/xlgia1De/8rjelsMwKO28lYGzT/2yb6UmN
	7CcD1Rv7bwcPFmxMyjD4EGihgf1WHQHtm5EDAjpBSiCIzxCnaJlhbPwx/EcgF4IlNoQa1CdfUWD
	WrODQQvMs+iky4dgc/KlZ/OtV3m42RvnHYBeZ2c/t3dktjotQhZF0sPV3W/S2xu38DaNDCYp4On
	f+dYJDvKdaMAISVA3qh17VuHF2GLsWjpkoVKBzSAEtvj+vytVDe3zTFsaNAhIB5ZGX6DHD0by1V
	sYtJod5Q9AbyzENxc9x6lMMa32P7iSpmd8K4yBMPNsvlJq4x6HdkTPxuI2OW
X-Received: by 2002:a05:6808:180e:b0:4d6:9252:48c9 with SMTP id 5614622812f47-581f1f6674fmr4099079b6e.53.1797463168146;
        Wed, 16 Dec 2026 15:19:28 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5364641b6e.12.2026.12.16.15.19.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:19:27 -0800 (PST)
Message-ID: <82f65cce-b10d-4ec0-a3cb-897361d64227@linuxfoundation.org>
Date: Wed, 16 Dec 2026 16:19:25 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 07:41, Greg Kroah-Hartman wrote:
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
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
