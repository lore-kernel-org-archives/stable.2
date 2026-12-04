Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414590;
	b=N2f12qhkstm2HeLse5X3Oh+ygzX7g6EB1sR1YhtZfK9ETU6kjGjMmPVdXllVG11lKYYh
	 Onjf1EKUu5CyFSt5vPyqBQze1wp4valG65oPEfbsW2rftEEpWsGeiqf1OaRDPvDhnc8QH
	 FZca4IxVdikR+jmbyVuC2svIy23P/dptuAeAeM0bD+z3d9eJv+qInJFlnYlHL+K81okjR
	 DdsOmtJBNXx35c0FVtKYChlNSSr1ywfqU1BZM2TNDwtatFNMk42Yn0BwPhMq37+VqAlJE
	 Et1VUHnUpM3HxciXsLCR6noohRqPYpwG5Pqi5iSVsomEuBlfpuzrNOmBvVUnvWGTOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
	b=v8GEWtSydMdDErjzAYZBn+WXaSs/nihN0TtAxOWxqpVVCJZqCOkH+tWv0l92iQXVqgGm
	 lmfOXEjE3meulwDzq3G4fFeo2rVjYfcoSTNITJ2Nj+qp3o308STqBLCgSd1o5l37mPqBO
	 oF90o5hcjhtgl+VIbuDPpnSjHG5mJnP6chRaR7RzDN7Vf8UD6X26cVyIfx9qZYd7KsVDF
	 jJYvVk78hAd0zromZ5LTzZugA8u8TFqO6LFjhtGCL5V8U6k/S1T8sWkjolYxVHxWH7Zy4
	 4skRwXGflHYhsmRX/y/bhfigTvYaHF/+YinziJRBHZMXrE5c8Rtk8oTm3clBE57RjXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=IVtqq080;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704E3606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 20:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=IVtqq080
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso888263f8f.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 12:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796414589; x=1797019389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=IVtqq080bwuy7v5w9z4sIanL1WHln42LniaN3K/xATmatqbN67m5foUdxexL/eEXLW
         S9kgDcKHE3csmRRoFbdoNRHo70R0WwqjcyJmjQXIofUODzzCRl5I33G3uPhEnpGYxbz7
         AyXB/KNnIu1zKKC+0nnPQBGl9NSuDy3CWZBaYnRosz2RQBHdGGUo27s4sJY27hOeZvKz
         e/WfCQHuXMKKpTpVIm8PXimVg8jvih9KdJSCCjCaLZiR2aLMhcKHInT70mzkdmGPrFrC
         zTdGyQ2nUI7CmaDwzudTU0LBlGJ8XT+ndknJaCc/MgZqFEtq8htCVTPiN3sad7RlyVd3
         fu2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414589; x=1797019389;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLv4k2DPUhXyttilPMS/7nKvNray96ezbQPz2lq72Kw=;
        b=FviQWJv2Toa8n9NKifGhqEeuNpDdvZY8BCrYd4OK67OdyA/wElMThDo/vXBP535b3t
         Aq3yi//O+4UD9tDGvYtH30iGCVHqGap+1Zk7AUPAvVCRLThtHQauw8wj69FczjYtuxeV
         WYKrBay2HRUcE/IoDEsKmWFE+S7z5EWR6sMvahn8sDOmFeZv3eBZCSAsW1rCcj59oFbL
         FZ3B4l1Y/U33C1AAcLXCQXVHU0a4l3FhdVo3N9OMV4seqlOJIwvx6w8KH4btwDSrBXA7
         QbW8UTchF8JP5TPqHxYSJxyWPEL7ag06z3CJw4qVQBU5h5hH1oRUp+KShJmzJqoiUjfz
         q2eA==
X-Forwarded-Encrypted: i=1; AL+hErFY1WfH5lWwWHUzBeRATkZh+zRYDKRF5zNRTQwfMLSypq4pmAFemdrto/+LnfJbH6AD+SYA5aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFppk/zgr+Nx+d8qqzRDWSVvTB9ROEp/kLKx+/vNuMMVHIN38cb
	kLC5QPkdLQ7nE5GH0ytnxSl7YK0KVZk8/oCm3jQvGFnHaqBMWQQfj74=
X-Gm-Gg: AZFdTZfDw9ipxNt3w+h/U7kU7s73038WLgogfGlSL1DcEexFcjrjzfmwyFE+T+uZAyj
	Tsa9WzYCmI6YKxtjMdAgE1RV0wNZ4nP7RTCUQ+eJSP6yj/hnA605KkJw8Ln0hL6K+1aP8N6LPlH
	dxKD7HWytYxkKUunn2HXHC7QLH7paX9RTXqBLB+d2Zk9hLEC/cKqmLYEOnVAiaVjxMYC4ebDo1x
	hSIv/M9QhyR6qeks3/pBhCtju0tM9wUIhu7AMbiZnemMB0Hcjo66WCpB0JqxnOafwdUODS/Qhch
	/qehIgJgDWaDwFegQg/9lPprM+Rh++HusiBZ8sm4KjB4IFH/s9AxIXuKIc4rq669t2hnJcbXXzL
	DeG+wLYHs52nVQrgp2riL32G0CYthw5aSTsTOYjgu9riNMVR5hlu7qq1xBRPeCIV1FyMJV4739K
	Wo3e2SXYP40awHNwbs33MkYYDZCDpRfnYQcmZa5BqO63bVgxs64BDyIFsDuAVlxtrqJaipci2O/
	evUm4WscAgZ8LI6tiQfrTWuPWoWOumMMr+DMUkQmqsbzKogCUiseUGaUc+/uZ3hNFku90EkpGM3
	ceiOFgQEYrYgfJubf1e9qK07uB0RCXU6I9jah90JvZdDKPh2uEqqz/ogY8PirDo76nxkzgEmFcn
	nEyE=
X-Received: by 2002:a5d:5946:0:b0:4d0:3569:698e with SMTP id ffacd0b85a97d-4d1e8dbd243mr4988666f8f.7.1796414588736;
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm6911762f8f.19.2026.12.04.12.03.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:03:08 -0800 (PST)
Message-ID: <cf4b651d-0885-46a5-99ee-c20e0b4fadda@googlemail.com>
Date: Fri, 4 Dec 2026 21:03:07 +0100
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:57 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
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
