Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989597;
	b=F6b5EDoMxtdUr4qfjq5Dn3uHPn6nGv+KKRmRrpVcjcokgkjCPH+C6lgM6ftsiNiAvqWr
	 GExT6sTiLClTbPqZcngmbva1eLAZOiXhqTKEeH9/bGKo/9ebaTwflf9QBWxD8tp5xEmP1
	 8QigYdwZbOmW/C5Otug/L/0qJ/05ZUqnug88SEVHgKBZnOHk+CxUo9qt6zjLwqwSHeZGF
	 FozJGoRc0peQLlotlgw9Tg1seg9OtNiDMJXQYXmJeLlOpfWyr4XpC9XNeMvvK0Ye2dwrf
	 FxIZDr48iVkHctD/RD4Kc1o4NolkuJNBWIJs7IpqXtIWy0zhAJCMiNlcYPG0fr+tELw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
	b=kmRkNT4h/gJ5v95OVycVoi9eu4wx7qxyCmHP+3ALsRLtIaByTFBVos4G7VhuCZnLvi1t
	 lrzLlZcuhhROwugYJj27/4VkucXjaoE38if57DvibjN1r/DuJnT1+u0D2cmPVOdSuncTG
	 vtDMeIsOO2Ke+l5fC5fQPbIyNUP6PmwDTVZpQeZuvFpNqsv9yjjhL0kj/dv7K8R3lWxrG
	 arbxvI5NIIRsCWC+WoWSQjb6JEumcP9OLe66HcHBuUVP+GFXrD9eGM3fOs/xlbBuEHcPT
	 ljk88rJGSmimciPXrfPBkl52punBXo3yAph/6NqYKGijBpTWtszZQVQWrbK3YUMhzkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=KQbF9kyh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5AD606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=KQbF9kyh
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so138644666b.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:46:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989595; cv=none;
        d=google.com; s=arc-20260327;
        b=oDIknN0vjowjrujvgaZb+vMw8gWaI7bVMmR2f4RYDGOI5dVmn8LhRX2SvXmYQqXD+X
         qq1m2q26W5ToF5kbDeykiH9dH/dnp7/m1quSxZc1JKgTI/SPdgISTHZ72Ax5ZitgX7OF
         XNLDtcLcww14b4s7asqxOtOD/m7cPLBPVLnTPkcryTuCaG9wKsDtr0g7ttwyIAuGdsp1
         iwEDwsoKOsoPfn+6qoxUYTs8gH07k14BjatCnn1Xx3/CbnGT6m91qF1dTe9IhyZNLbbU
         bzSMj6bhUbHRw4L7Jf9cne0hsKPKGPSzu3QW6FMirvLm4IqDio37hSW4URoXBxej5LaR
         4R6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        fh=Wz8J5UEBOCqQDV8EGy7SaS7auVxYFAJQ5oaobiGaD9E=;
        b=Mmy8EkJoX7TLGDp5eqHmz/miEggOokxNcvbBXHFRFpkS46WtwyN+rU56PQqkyiv7OS
         awfVYaeoRTrsn49f73l5FaXA+fWlPjxAmvO/+wy9bM5aEZ5K6V6elEmghoZ1xMuLzRlN
         4pfDEw0Jeaj7bSkPWrUjTfcuyR4eu2MaGYUkmbmjLuh+uQJ8zVEXwLrIQehi9VxNRoYp
         Nj1/v2PIzMtZNmhCqw5eyOTix1Amcdub7f7C4sGsYqZvVPDOvfJ82eFbaVNkA5YhKqgX
         faE/paAD52XUl5NA6lVAAORYSXT4Th3iXTw0CB6fbj8SJzDswjOH8SiGIc1ee2uhNa1y
         39vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796989595; x=1797594395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=KQbF9kyhF5lG4TPUnpB9M+GGB8Ot7FuDT7q9vB2W+4v0t+bfCTiis3ITsGCMBgocQd
         xoTG1LjdjXzQrYlHBP460Zbl1MP16VbNeNIE4IEuEDufGy5m84qL0WQtL3wmknzjDVzh
         TTIhYKt1LCPa/QQwBteJI0mPxVNi/sqHuP4YIr0Slwdl3UeyPChgQTPbAiF8HWXq/Oce
         IlbnkMLpJ5U6pQgzfCMkjIEDOmtU5LZTVCpWqY55znfcR1mCNHCeXV7wDpX6pEwbhZBs
         ZQ8oTd6XikT/2u2bY6JZwWVyGH2HERqHzRpdDTr8W8Mcu+t7tEe8ndzD3SmN9L8eWRjc
         P8wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989595; x=1797594395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUOwBIWqQu5p9d632fCuEalzP7QdbmXtsL5CUN3yeFA=;
        b=IEhlK2OoJEmN/nT6sfx3L8qV6U2pYO1EmW4oqjXBJ1RP5NXKG0xKcoIsP2C9A44x79
         jTiyfgtuwzly5SZQlTAEUAUVjWFlCcZAL11Jh2rBkdi8dSnRDrxLzYwL/Vaw3+toElSU
         8tYY/LtjvUeW67qFfh5GEggoYoNbhNnXMCa76bYWlPyH9ZvEHSaBWIfjxsULbJUk5Svx
         m28zjr3MNDbu/JDlB+IldjAjjgJMFcKv2hYGwQ0n2Xaq4X8Rnw23y3sMK1vW0q5zIvTa
         WJt/pkzGG5znaiSePodO9mAUaStEgJ+Lj0CiStAzI1iRH2eYFM8yLxbUq/ZNLchc3f1g
         Znig==
X-Gm-Message-State: AB4q+uFkQw3fQ9lGxMqKeyxyxs4JBNg/s0yPUVUYguG4ELAlHfUt+bms
	GINjLUV2RGKp46PV4SQCCm99fBZ8Cf6ObwQFurJ3BZt+/sShzh7cJtDZ0/F11RRWV+xdDMMoeU8
	fy5SN1KylhpXlOHMjXC0oDSb0IhVK53wRk4rKXM1Vrg==
X-Gm-Gg: AZFdTZeCeZn+jprSgvYXbRFFycR+3Kvs5KzcIDe17R4bMWVttB/tYfnyESzhXKi8ujc
	RNr6W0ypUk4kHZw97SOdzwpSQndewJGuDgxVY1Y7d+rN68moWrTBuITS362dIiDZbgRNUVi/LSb
	jPC4ftrC1p2xtxrl9nSFA0duKvIeyMn58j6ucvZhClL9auyjs80VOmGI6eynW5faoEIrufwhWso
	CVVdMMI3LObxePtUmTWqGipUNu3ODFpkYZgecLVbOtenRy+9RmVh8pFl/e3vFYZI0jvIYr2pX9k
	PMqjz9DMHuoLwo7jYEF9X5TscXyr7LS5tBofY7Nbxd0b++jKdkNiPKQ+SCTu0aJHq/A4F+OjyvR
	VSSVkCdRkO1jVZ4UEOQqUPUneMSubm5be85mv
X-Received: by 2002:a17:907:cd0d:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55d150c6b1mr151767166b.41.1796989594810; Fri, 11 Dec 2026
 03:46:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134023.226654407@linuxfoundation.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Fri, 11 Dec 2026 20:46:17 +0900
X-Gm-Features: Aa3M54qVOraRAvpi34tALJ7YZH82ddo5k9iLV398F8aaN5l1Rq4rgN57VFDSnFM
Message-ID: <CAKL4bV7OJ1TuQuAhiY1LxJpqgWaEDEEDnvioFAC7vFppnagh0w@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
	patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
	jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
	rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
	achill@achill.org, sr@sladewatkins.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg

On Thu, Dec 10, 2026 at 10:42=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.9-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.9-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.9-rc1rv-g3bb2a594139b
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Fri Dec 11 19:24:54 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
