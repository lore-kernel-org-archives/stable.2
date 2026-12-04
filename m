Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399718;
	b=RTgvKmqdStqgkuMtNG92oQTPZ0fYp8HN3UHXH1A/5ZZ1/CRvnf1DwKIxm4Q2AmmzqyMC
	 5lyFlkIDQn+gftj4UhR8s8oDFMA2kIkGY6IXioW9sECf/J5MSPmeVvvKnVZWk7JXKmbWO
	 g6zGl8A4qbE6fke6dR/S1TtPETTlLUUVNHsY/zzjmy9rjO9UVUoDqWz5HarOdjdpHdjfP
	 o3cqDwzoB+AmImHLR+SSGgr0jlfqkfiq/JOTdcy5ODozSrDKtZ4Bp7jlHRplwHds/QyT9
	 sLOBKeGYPzJUvWbF7Hy4AFnUzXaoRz1G7nfN4uBHhOLGT+xYvfjjloYqjdzITHUdLUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
	b=3ZK6QkNfQEaud29iesy4KBzgiNnLJOqwdE9yuXrmORMw6/K/t+MFYtTlrfTXwn5yEv/E
	 xidUDQp7ga8pLMCt1urng/6ACxQPLLITihd+pYq43kb3zU+wrn285at3yd5tRL9MWIByu
	 yyh7pvUzYJOT3lwfYil96bu74tE0hOQgNgfIUEDWZrLPVgfp1VLiELpPqB6dJ4lciQ8Rg
	 ylTtev+k1CsmmGkIQP1Qn6YvZaSFzUb6+ILX3HLD5RvKw/AD2Of9ZO4qxCFKPLptkBnil
	 mIQlxnlB8lvGq4eGS1QjO7JiNaF5MTbOdZ0uBj1WQ0jEcg99DKZ70J5mPOr8NbhLDZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=AYORpfS5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DD1606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=AYORpfS5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1215579f8f.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796399716; x=1797004516; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=AYORpfS5qu0Yu4cVTuiVbjhAHfYEc+AAYoLDUPyUKCgwm6DstGa/wWukw3RL4nNO3M
         aKXsHa8Nhi5xNziE4NHPO0ExuTH5qCw8USz2BU+fPJTHdvLgqCYXVKb0q4/QHRVVgq8r
         MtBNrvZATTIIlpy/a+k5EijrXcRixYNaMh6TqdIV1JVSIAFF8YWvygo1G55BPIsFe8X0
         ztO0bHPn3GFS+1ChoqNihjVdkvUngLdx6mTprI5V7RWgMnvhJwQgPGe8WkUQUqwtbmGO
         25HYNQVnzNjI9UxCm0c2xYKzR+rxLBZBR2aEqYSKaQvC5dHcg1AcyG12M9PLy/0Oly82
         MYCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399716; x=1797004516;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29p+ifAm99N92zl0EG5H95/Q5Z2z+y+B0SXkIF0aRc8=;
        b=Fqs25VLgqJWgrDODsaJ495rcEOUig1wZxlARN6PC+fyQe1Z1NuQCul+T9n9pBa7Rq9
         dweIwxszTkZDGD8ZH5i3KWj/TJiyKflpneeNn7bWgSzYVmC8sg+AuqeIvah66cMK0jsm
         SEVW3qIEScCtbrcXiYjcxAXCKSTY8/P9vakKkKlpNpdwI2nn8rdEEirlALqIwBg22Ry+
         z+pnbGkrSenYgnJtYUDmXXuLF+xnGI9psiXEcyhPfcz14dNTp0Kj+B42A8oR2F4NgtXT
         kVTvmIt+4HjkY8i1Ppv+05GRLoOeyqKTbdj8sSgRYzO5KGG8Ad25SHymB/80h5rpUbTr
         rsGQ==
X-Forwarded-Encrypted: i=1; AL+hErEGg7YlbDOQi4hjKMwm3tESqu42p83m0d1ab6t+/JBrMkNEgGK/dwjS4zNsqb7rc3ds9u5Ws3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6dOVxiegrBg2QFmYtnA9/+cksAGVCYVYCkOfMUUvGdQuEQgKj
	hfZtYv1QjsAFbXh+k4fwpshIA3N1r4cCuYTcZE7NzgcQPMgeyD3dOM8=
X-Gm-Gg: AZFdTZeF6YvOCVgUy/xqHxBqpTbb0R2BxhLkTidy5sJSUfh3hjgIcyThJHFSv5Ld4uM
	jJ/7YsCn3AUwa1yBw7TP9TPtHYGgocYpwhgY5y3ehUw3xzEIyuw7pJiruEv7CpNAJvzUOUJo+7v
	LCwaeUVTgqFMmvViALOteK1zKn1aKZZ+rkkLMVgGw+ZcBEJ34FLR8ufBYb0sxwN21d38aY3eBJL
	e21YwkIPgMLJCyKF8SmJ6ZLiXAe8xpmqVxpwejA0bavz5tiImgALy7MP7hNhPIm/Skou1xjzQKZ
	64z75NpM8qh/R+NQ8YPxb7EZvd0GqN7xwSBlcgi8i/LPfDi2iNVbX/JUrv33yBCLr4LYbIrcuCp
	WAdiOQT18KVr95eNS8UkcrOsnMJLEy0/D9Qq68xgFF1GRS9KzO/1hAsFigHiVm5x0DsZo1GqF0c
	OM0VhU8cKYUNZs2CxlsZx/PZfbuULw8S2I9eTLMBbPf0TfhyT0ma59QgL5avdO6M+4OjXBE66nN
	kxxRRysKbRTKG3NZ+T4Ff2khMxf8xC3M11wHqOE7AmjPw7/XBovxU8hXeZQdGKziW7fTLKxEs20
	M+5VFrK81LebOA7AKM39n0bpK5cyP9eHkFLsH+KK4W1zCbyHKsnirmF2KHLVzvwc83yGII1XpE6
	Mgnw=
X-Received: by 2002:a05:6000:4616:b0:4bc:bd14:2fb6 with SMTP id ffacd0b85a97d-4d1e9b1f33bmr4609057f8f.21.1796399716278;
        Fri, 04 Dec 2026 07:55:16 -0800 (PST)
Received: from [192.168.1.3] (p5b0571f3.dip0.t-ipconnect.de. [91.5.113.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm5656253f8f.21.2026.12.04.07.55.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 07:55:15 -0800 (PST)
Message-ID: <6f9152ae-5146-40e1-9efe-fae68bc9a135@googlemail.com>
Date: Fri, 4 Dec 2026 16:55:15 +0100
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 04.12.2026 um 10:50 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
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
