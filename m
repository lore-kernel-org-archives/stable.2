Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888419;
	b=MFWNiv5DFi5VjzrKbd2tPWWpFyxS6bNNeSBYXsc6qasJ6mqKEEfwBvADkIx1mVN32YeB
	 7P3xRcC4NizbUVZFoBGrbtYDQjVTMqqtML6+aWtpk+XBsRLy0buAwlMQdqTNV6BlwkMZo
	 OMovq5sLdW0kkMe1fDuTVwhGrbbubXzv7jsq0+CxqhMQQT8MlDhXcQxFEq6tSW3gQFIcu
	 wX/tben67s417MAZQO0YqLDhiqIFjEwt6lT5CAv3XaOi5p1RAUYA1QcQvThbsX/dyI50f
	 dBCeNOuhzQ/ddvKtYPvEPKgzxcTMufVA83IAvn3UjBFHagSymlxE319uM9z2PRAmcAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
	b=ghsspIecyd+qzd/5zh+4FTesZ1XcSPpge0YntvtX3WzeXbnSLLvdvMog6RNiYsOjG+bD
	 ZC1wXeTFsup4wsSTbq48dnZJ/8aMgZhJQswz7ECZRYagJI1i+4Dn+vCXgQoCvsSe/fPzN
	 6Nunfc2QvmNtZwMdRejAsqwWekMp2Tn+dVAXmjcFSeM+SDNo/zCr9lN6lCD/PB3vYsdey
	 zi41cjUGCudkKL/XzR6Q9VXjuPq2z26CZWf2gZfy5yLWrekN/+bBLHNaMUVn+LLnkDdha
	 hRQ93uuql881Ustpyh6aYqLuTGnh0sNIXLktFCsqQB3VvIGeLX9+9FhBsWWs4n34m6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b="SpHq/AQx";
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9240D606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9240D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=SpHq/AQx
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86448194350so107031a34.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797888417; x=1798493217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=SpHq/AQxzJPTsyycpRVEPbXHcmPzcydE2MYx8w81iMiedlmT5ZPHnY65TKZYZGeTiC
         q3Ylvx76LsqTAS1VN6EyU/hdWw1MjboT/OSW18WWoTXI4uKV/gpob9Gcu5GSRDKgVQex
         ITzVj+qOeUhvuIrSRlM/lPrcdeZhq1qjlJm2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888417; x=1798493217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zxv40AMBfS5OsWOYAenjX4vD+JmH7ZefN6JPDMwt0Cc=;
        b=rF9OzseWFCMh2JdLpFCyvIFzX7l/NL/Yl6GhAq2DWjqfDMnGgLGjEkndOVFl1Y/yGi
         CyGA/Tn83P6TDdk5xMpEQURQRXzFXjl1EMh1/B9FPXpXxFYSAvVpWB4ZEfdILwkpmevp
         dXFIaB8DpDQ9dFs9wjJcZO4jkZJi5CovjJSw531AqOPGGlZIr8FLF7Oigwz5c28kC6Da
         xcBS2oZQHsDm10Q4EFJJlhLbyTvlpXzbVjPZfJo10p7DclcNt0rpHkBaS6+Mzm/1qfNc
         M0oJfoncB63xeHlGlb/GzrNB30GLDx8HoPAU39sfFpvv70w56X9w3xKp496tw6FmhHjN
         DC5g==
X-Forwarded-Encrypted: i=1; AL+hErGPUDM+hu3LOYBmpJEcR9oFOwKz71LcZoGU+OmJPRoQAkbERMltV+mL22flYXJnYhcLTnZdopc=@vger.kernel.org
X-Gm-Message-State: AB4q+uErWwEfhm7SJA7FTIU+TnE2xI13i4bnNJG3r2p5nKVASn7bmZmS
	LfHcEoQMQ2mU2ffiF17HHQ+ZZJNRpV7fE9paXlitfr4IUt/iegrwwOYu+rNbdmtJPe8=
X-Gm-Gg: AZFdTZfpSNmYjv2H91z7XkUGa40pS55TfLJGA0Z1ucMD798++p+K7lyZq1kCjtLogo6
	1sHZKO09LkomQhoISfcrDZ9S3UDjnJFXoIgIbg8/m+NWxGabQY5O/K3DFs7rsvyVFN9W2UlD4q5
	IDoO0iemDjMI0vq0X5XiFZdktCuZl41u8xlYpcUTsjtfWxKUq//vf3p8QSziLxUOVlbYoIPwGvR
	P2h7K5LZWXkXQVyFKmbzGn9v0UoNdA+riq3ShoLTdFbRp4935do07S2RN1jAaRtJOcQwAZ6s6bb
	ikIw7YwNOn/K4A7to82saBhap7YMe+HjyQbLAhwKfdazxhH899qMBwZ+penuC1RViffH+JVc55e
	QoVFj1SMx8qWQBInFis/Nx1/5FobcwdcTxJc87i2mnntWvm9RVZI+6RivF3icT5jSGpsU6ckQN4
	aWwoPvYdCaJ42wqiCv6A5O7UWFPJfo9X4+zWHW5/1XjnimNO13LqtOO8YTHb1DzjUCFU5NYRbBh
	aDIaCRObh1VR0S6gLEFP04M485FXYaqsrSHkFVquAE9oa5Ih8nZLDiFUOoBNQHCOqf7MWvPpE/e
	Qdf7Uj0ZWboNn5IF10g4RkrKnlHaWQHriKMWiktW3IbNWUqcvUweTussgt1d
X-Received: by 2002:a05:6808:3084:b0:574:54c:4dfb with SMTP id 5614622812f47-5899d7b3ff0mr50600b6e.15.1797888417502;
        Mon, 21 Dec 2026 13:26:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2181295b6e.16.2026.12.21.13.26.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:26:56 -0800 (PST)
Message-ID: <71a0e463-458d-499f-9c23-8b4c964c8da0@linuxfoundation.org>
Date: Mon, 21 Dec 2026 14:26:51 -0700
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
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 08:49, Greg Kroah-Hartman wrote:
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
> 
Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
