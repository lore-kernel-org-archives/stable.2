Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013172;
	b=HAVuQxF5Is9WKn+KJOCxqhVhExOuVXW2UH+kjyPpF6UQUEzR6V8OxoU1EhOVpQVuMDom
	 ZeTZw0WL7wveIZeTKtDVmTDryzK81RZGxHGG/V0KwQLsHdl1G9ngrVRnjmVaYsHmElYPP
	 2kfrjZAy1JpVlei5Iat8m0JiB8vEnK8W8OHsy899XfPueX+pzi124VRzHSS/5dn3VBUZP
	 1AacqTE7LrLKluBFFEmpuOrJYbuSu8R2z33ejQoWh5D1BUclokuyYLgbxCS29aZlVjPUU
	 U8wPocUWO887jF5wuRj4gFEGWQN+SIMZECbReF90N4hohQMQzbTN+UACpXGzomhtnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
	b=f1DI/EPVMYbRkIa+lvIp3MZDWeUSZKDK1ljgXleKpA+IMfsl/9CwLqVOGr5gqvV/Ll3A
	 HZgJweDmMbRgLARip4m463hKjSxSL8LY6km4oLZBe/ryADo18agNbBBNaGfI8WN8pa9en
	 2khN019/PzHvrCs8Aj4si3PoWOfJqGSzoxfOoisXpMrtzLKFl+QIWOqjUjNY6lN7PjjTB
	 +LmMnncJpYXf6L1GVGw1gh7EqpXhV8gd4pMvU0flU3sy1gdObTPPelYn7PdfoiuaTKZxZ
	 C69djR/lxYF9TncJh/UNNl4c9Me6KurdtUJjUI7H4GCEDMdlzRlnTAyFbNld0CR1I8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0xvVN2m;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71391606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71391606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0xvVN2m
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e31e33b00so9511761cf.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013171; x=1797617971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=z0xvVN2mO7IZjUPtZA8ZXYoCVjb7peNq1SeIt0Vp4IGFQZJio4r6WpSMcM/h4CDz/X
         kz+OoldxQCILadAyS7DN7u0ZVNZldQ2Pu6KQCEAN7N9jbH/DCV7L2rlxUVMePuxWIQ4y
         CRY7enQqcmy7AlJ84iRCXudjObXqkQswjngcuTd4yhWxsijpEy9TPi+LGdnhEMcjE+P6
         +fFMvlrYcR3Ads3DZhId+sBqezT+SuIuWQcDHvaQCAwYe+qrqDT0MRgobSyfUCKnUNEz
         Pjghd60T9aHZU/QCA0GVkeC4yNLjWYCgFQaRLbSGHG4H7iKkyKADBTtM9vB90ZlnxSuH
         kmTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013171; x=1797617971;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pkl+3Pa9Q4kmyjyGwxkRrNl7zicetxAtRFjttpfUnOU=;
        b=jKjxgah+1ZJA8pdlce5/QZLmMXiKHOZjEz3x2ieZJeotPnf88pwUZQkyP3dLwO5Qh3
         ydDTBgTU7M43vzRxb6jG1o0C6CmS6nXbjkjNUUQWDW/SEUWSqFf675HaYCSKwlbPN4X9
         nGwSB1RcytYm/qCrtfYHK1RIemSslu4XIPCD+S1lr5mPvOP4VPkD+JWorr5zrTOQAsSV
         ykfd+ib+ANR1+kzGQbX2aHAktoeINrwfx5Q2cfVeCSnK2l5keMZTmtbjrfuXCBnDfJPA
         GAOfZTYXnFFGJGRw/5eOnhJiZG86cXFyPoEIp6/W7xvzDf08/EzbAboq38ZG78826hPw
         AOtg==
X-Forwarded-Encrypted: i=1; AL+hErFOl63oEDWoFcWVyYcS4bhOY6l7eFmEe8141FEuQNCdZ2sFe+Gbs7Y4pA0+bxtaEBO/MrnfZEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0QODYRvk8ZOPqaXjS3DmgOUG4Dw/b0/8rrPNac53xgxVCw3gE
	Wl/Y1SrGZxmpQHiYvcONqJz26dyf8t+cdRg/S9Zk2HYl57ltHkz4Tid13QCs0Q==
X-Gm-Gg: AZFdTZeOZec0A0o6pLOHyQe5U8BY7S01p0dOgoRFacKQIOmT/NbZ3aPjLWClIgw0Qlo
	4/M0FgkM6qu/V0Ar7ftHyAO/0dTjNkznZxzhtIAOyDGtRIfqZvGRRxoGOyhbF4rWCmkA099Wkiu
	Kh768QPzAtAv5XyIOk1SRygAblL0nAIUc9W16Rc3Z7bc4G/isCX8hYSouevFt1rCYEqtA1hIQlh
	jI7Il2XTJHPsmAEP9M7AAmhufE+B7M4iImIlcYFmDzDYfv3egb1q3K6dZlA+NtLlCAYya4s+r4Z
	XZ1/Wo4BGnAvtYMOE3n6F+mIrSE0w5Ng34wpTPENORl2YJTnB0Eh8UbdvvRtR410pDDVvcWffGx
	5ao04AvE+gbP0wA6+TR5icfdejJWW2Iy11Ey14oWhKO1PF1dDrGx4Upx91HMovoVD3a81mUUWlV
	AyEEXYTqrHUUXnDk9a2QPYEQRNegPjV+9gkbuvQ6flCJ8qkWbvZ0+9K1Ql+STABixq7k9twe5yr
	PS1mM0krKhs0rXsPL3brAyZ2qgB1z/8QtkR7Wf+bn2v96p7U90NMlo3LEQtsFaohrJi0yXKOvvU
	OaymuI4y6ZJ3LB0JXQed5ZyElRNT4V4zNcYvItXhrJNA8zJmMpM4mHuM
X-Received: by 2002:a05:622a:1ba4:b0:55b:b0a2:248b with SMTP id d75a77b69052e-55e99117b66mr65559511cf.34.1797013171338;
        Fri, 11 Dec 2026 10:19:31 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5613sm26926386d6.30.2026.12.11.10.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:19:30 -0800 (PST)
Message-ID: <6e4c0e15-ebcf-4310-be18-22e23dd573c0@gmail.com>
Date: Fri, 11 Dec 2026 10:19:27 -0800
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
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
