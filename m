Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022252;
	b=iCQXJhNNVC3n4f8kWVr37n/fWKvb5RurJ1Kb87ralb+lzW3jH9dk8et7QPjE54EXrqqx
	 mTzy+wmnkrDs9y0+KWCc56i0sDABiwH4IyraZz/DU4rHLRcLPbJgr3TpHr3hmhLzFFw2Z
	 NGdqMDiipYpkaJbRB2VrCrwzLkq/oNLkJJPJ7HiDr4Gk71bp/hmP1ZFKhL813HKobkYYz
	 ApQSEsu94+cno4SSisXVDYV6jasAgmJjqi5S4gzLsdzZwfrDcJr+wzgyPCzGMKyxduk9p
	 0/zjfAYYzeuSgyzgumIP6e7C40fbgzYHSMRXqoAcTjdg+DKneCS4FY6Pvd5FTzlMzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
	b=ULr5FrFWiyEU6OOjASh8gfgig4IjirXPIpF6zqjQkNH75DTG5V7Wa/l4Qf60mLGZ1NJ2
	 Rs1DmagLVBDEPyhSffNbjV1fRL8JiNJtbACaOXgf+cNaiTO6RzWbzrAQM9oGHi5Y64bkv
	 A9r3Jlh3NRqC+l/dU3Mq8kM55EMu1K0VAJlGWxYrX6sFVKVjQa6WuZtvLY/llo5RlrnDH
	 rjuNsdBo9ZzazvLDP5UyDMBgFYHcpwcuz8qKeZaaS1JLVAS1bdxueOXUpOEws8ParkxUf
	 5Gjes6WY9yNX62yWuY73e1yYcYlUBL58HZBM0RQdF0/D74nhT9bEC64/OgLOi+Zu1BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6YvgGrT;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1475606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1475606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6YvgGrT
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55b8cd4e2abso12496411cf.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022251; x=1797627051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=F6YvgGrTQsO9LxI4EBy/NjqdXPXEE6rg3E8a4IW9UoQsnV+xHfobWWuyeIDYV+0mK/
         sT1rKRq+Xh2ncTFZ5Eil3ngPkRDGaOFRi1Ea0ZRoSUXBfTmN3yT9XONotgOKolFcmaeP
         DujiptQGIf+i+C2d9XWtNabA4toEoZf9gTZEVouBgdPH9p4bG7/D4PuI8jMjsrEapoFG
         H1O0zRLE4i8JouvlpQ/0wwSiritBVV0IbWipCWxTVwZiMJ+yXGw+upw7XaqkFH/AcNQC
         nZHSJshgzFhpezLqm5f8Sp7l93leGP2CPi5UAlqI44KJ5MXuLmPwOFGLrduunL5I+7nR
         6NYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022251; x=1797627051;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yP/B87pheVXEr2XCUwVK+u3Rq/84GGLcJk0H2KU/OM=;
        b=xMukGONr9XJIPnny4TC8H+H0wZX/NUW1J6Gzc30C2BIxD4RRkbf4GH3lDG2+xuKpTr
         a9ArQIYi1SSWTk6xLB7BEsVi5snPz1yuGMHScqjvexy0AH5cWUUvRxobC73dUPYCOvhG
         f7eoV7dOwF49ikdljcwokvnYU3cp2x60RgtWYBsDLzXc7ABa0hQSdS7nJt9gybf5Mj7E
         itaP2qlSfLcvIJdnbs+9NbLrnGUmzBu/HHlg+YQrfRBlPvCwz/8kl1loSAHpj3tszYbk
         NQtM1+bgLtkho4Bp8+J87H/1cvtS04KjGOJZGXvtg30HoWHnpuCNzuvCs9Z47UQwA126
         JVtg==
X-Forwarded-Encrypted: i=1; AL+hErHVgnDue1Q8jkEH6tkm3MycBVvvTNACs0cok9FDo3wGGB4ugtUMuueSlXWSBnVmfVCRzx+GFHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PSe9UtB5uwYzamyd1UisP00cDYl5GcGWgTqXqLbh8bPfCl6Hh
	hgFuE2nyAMVISzXJO2PR8ydyIUvGMlVIimkXZKjTGD5TNqhHl/zgEyWK
X-Gm-Gg: AZFdTZd0FdnxA+BAGW0dgKq6ssVmHjcoO7EOx5zNujOCCQU80DcMsl7MA1D/Oqt4NVo
	iiWeRek9jo/Zyvegzeu1hcf1o78NduKuH1FqZ2m2ycI3OsgQp59GCwW21tXYioVkBJom6iWikB6
	aoMk1j2AKVrYi+wsLQxPp8uUhdMqpf/0ObwbHxSRN8gt5hauRJwVFprn7aYiKf2GaoJzmhFR7yV
	HhtEFQX3zy+01tS/j9SaGTYLd+NgGCSyfv9204XmWtfmyhHMDdrn6pu+WrOSzU49AbWcdstSz2k
	31Rs5vs0cVbF1TSmQMHrTFr+AMwQ1hsgbWW4pk7pxVn0/zJSPTICmXiJeeHD/m4gWS0M5vnBvZV
	yRWmzuXRBLUazvGGsPCVZA/odC8bqW5VQtHc7uK0uSzqNV+18wdD2P2VtDV4aRstHHFFpdPhiAC
	bPlWoas1q5b+0MmTnhunlZEpq2xcdR+luT5Bn/rRX8s/b7z38Hx57TCzcDTorE5q/OJoKhHWptq
	IQGOU2K4zW0T5EY7RN8sKZj5eIZ9kAk+RxZEv0PmuHEAin+8E8GyZQjg7fOmg+ldJFEZPTPjnWV
	sxEPcD046cWUOQ6YcTh6XLRvEOhXSSILVjW7cvotmG9hIAI6iH/B92cT
X-Received: by 2002:a05:622a:1a85:b0:55c:d707:5993 with SMTP id d75a77b69052e-55e991f058bmr62412721cf.55.1797022250779;
        Fri, 11 Dec 2026 12:50:50 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761e15sm24165781cf.13.2026.12.11.12.50.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 12:50:49 -0800 (PST)
Message-ID: <b169fa75-3862-4e63-9db5-703e8ce3d0ce@gmail.com>
Date: Fri, 11 Dec 2026 12:50:47 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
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
