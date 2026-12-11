Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008094;
	b=TlkTw9g16fY8+Jg/C/9ldiKiBDLlPDWQMmL/uArSbeBWgQ3KI83AX86bFOc/iNqnBMv0
	 6JLktLPsb8Vxsu8Jf4NED4Lnb23U2V4sdGZCSDnWjDtn7KR0d8CChvSQKwy0TKm3KwyMa
	 JtPSReN+ZPXBJFUFeVslGOznLd/0XQ5wV/00kqI7Bc8X/J1Xpe2lkGhDAJo9rs57ql197
	 87Bl3cX3Qa4S67/TaQbIDdHsPgvHV8DsCbSw+pHMWy89aazSn8CZUKSMWQttDpa6nSWvt
	 T0MoRHTAGGMkD4Yovb6HcuC9YyGvJ1iyd0Z490j1Wy8kohp6hq0zhwGl/YMOlqsan4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
	b=kmU0aa8hLiY2H8CCkKbNomzq04TfatwDBX+nJSD43MtWDPC/Ov62i2yMphK8cWcSgpU2
	 im9lqUVWMk9+zCRHij1X8qULFOCzACE5Pp7Wm04MEUg3G/ys+BGQogoMNSWTyETCl9gl6
	 L1TR6/FPOwSlk72Q8AvRYPYSohsYSyP2qVlug2Mr9SuDahWMRR7EL84KggPGHmS1iqn6M
	 XERkbiVDs7I33Ap+yhyAV0AjGgfK4gN87MNKiIzfjGDtekmQ4QOuXYMt279QLhuWdqPCb
	 ElvxXDHudK5jwC1I2zmBoq03VuJDlfrBFVNUyPDSdQw6qzwLlNBGcGqzOp5U2gUGKzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=M6qgMmhx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9366A606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9366A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=M6qgMmhx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so870506f8f.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797008092; x=1797612892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=M6qgMmhxrWADYpSz1yiud0rTiSNDQA7/X+JPhpkctOUQ1HA9HbKADRfBrWS5e515bq
         K5tQbJM7CtY4PneJ+WvmvjN7OpJpuXDJmKwonEI8oQGEWROucWSzAozJq0ZwFsIAxrIp
         fu+5Adcnm6I+2Jyse64ZVWl/sGags0Rwm1B5o8yy8yAQQTTO4nyX9tvy2B8/CfMe0Oh7
         mwdfQMR1gT8FV7FK1tTmQYa2knUSPPje0yr5SEP1OHyp3Hg8TA+Qz53KNiNkfcLXQczH
         D6g3bL+QGqMI3Fmf42UuPi1bGTYOpbuCvVi7QiPkMPfe/rBNVc9DaWszALfxCk2T6uLo
         tUUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008092; x=1797612892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTr23pHMxl7Rglc1r5bhYbHWbQKLhyX1V5xW/88lSgc=;
        b=fBrexJCQ2gzbsw09fU011cVFHJ8uPJZzh4T01tl0GZ1UViVn9rtZTw2syoz5wFTEwL
         OkonseArXABNy3v11jokpR66PNahw/27Dk5LcbnzVjRGPbZcfdLrez0SE/801pksPRhu
         6V6vrPtBRFAofYS444XGYo2iOCJSu3edsqUOMgVKeX8BEQ/+Jpm2EPEuYvXeuvjjuvKX
         boG6BJyGYDL9nJ7v4qterC94xOD2Z4nyVl/CGomjFFa1Y2QeE682OpVXR44XsY3hCIfL
         14JGpPSlvW4gf8t+0nttamfQPzIFqmY2RTLC+Wz9R7SPZCCs2RwC0a9s1g6Woea/nCvh
         Oncg==
X-Forwarded-Encrypted: i=1; AL+hErFsbK3A//q+oJLNq1G8xwrSsY6HypEQW1BvbXlTQRIV7B3xjSp30acAeKyiBfDJchnPa4o0750=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOsYfmY7YVreP5c1YT/gkKf3wppv78Jhfzw6EG81L/WZhS8uhi
	RByANNA8+S3P93GqU4/08ka27xKUll9hxvB18WBxkD6b35G7LGyX6Gc=
X-Gm-Gg: AZFdTZc44FyBpGKtY7j2Cb8HutDxIWXB/PwYCAUUg9YPi77tL2PXtWrAMFwvW/lcHzI
	OwCvg3KqpBjXUgt4vyiHwnjvOsILSRnlM7CfQg6c6B0LCnPVan78IUBV0cwY/3nc0eWj/zA8PmV
	Qs2Gi41hJwNBFv/S5JAxGA0C1PECma9bZHMtNCq5b19JUm3xDAz517bvnhBpIpmk96r/+dbaqdg
	ljAnalT3Gi9xry110G3Lj6Cq62NWdsFY/uy5Y1v61h0I+93wnZjS7thePVLFMRrw5zmb9T5jNW3
	63BVJ4u9365RfEshOHOXVeODP85D6arGyZ0imB1AMl7oh5WHrG6W4O0UZZJyVCtsHOYrWHu98OI
	tfg/c0rFAjYCVuT/KpbuKu9mJLEEwG0nFB8IjP/gT9+s/nZGXz+Zd2b8mxgdSYGP6qI2B+d3NDk
	JvxEk1ga5JO7ycfZ10erVhdZImycLxqGYyeSlwedstL9tTtNekxQGcLFHPldOe21tV5WSsI/VFY
	pkjxfDcff57KYiNiS925uyqLH2tiOrxB6Kwyb+3qrnEujRuPqnQwMIkX0wTHD1wLBPGTZruE+kr
	UHmqIbBVbPvKxlYoYL8uJxaQrLY3Zak0roxsXsdHn2ClLEqK2i7c8LpOVAOhNt666njvwZIf8ws
	jXUud
X-Received: by 2002:a05:6000:984:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4e33f031f82mr6067906f8f.42.1797008091859;
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm7198762f8f.51.2026.12.11.08.54.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:54:51 -0800 (PST)
Message-ID: <ef364fcf-0f0a-43d7-a140-02a19ec73be0@googlemail.com>
Date: Fri, 11 Dec 2026 17:54:50 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: de-DE
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
