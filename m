Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944573;
	b=D6UAZdObn/7ZwbG6pAz8qd9oPihO3Bzuk80QtlNJ2G7DVBGkuE3NBOne92h5wg1YruGE
	 9REBkoWMK1JwBHA19j5KpcCW5cBn2dh+x+ix8YM87/Z+SZiS/lW7y4wh6NVKYCqUJlqNu
	 CRYkLtk8s9nMRS3i61NzUtClbfLLRsiSS9T780O+2N/12hOU2YwH7keJ/5Ry8qFF0ISPE
	 hQIR3Zu+0Nf+DcxVml8HAGK1AdX7jtVSmZDJWLOlrsvlCKFRkZRybHmiMKmZsy6l7RMq+
	 lLe8vrjoHjKrNDsa4CSoPL6gv4aMlzOpiQ+v0KnLbu5SNEG9+3VVXvPVPCdeHBKDpcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
	b=Nnv9GsT4m09d41EeusajxtxPVbHDvaagWQf9MxLE/wcZIt3jCfBDIqZqyDK/LpBF7hPs
	 4tJ1qenK8pSHxJw09TA/C8ecY9pBQjvGeg4Vo1DWAabwNCzGZPfDNeLIZCKvBRF+i62Yo
	 NGZ9EzMxBTJtendGHiWemlLR6fWtDpAvkWiue6fB8vOaq/57wdqTMJ0nWORwVvgTSQqml
	 AIhYCZlp4czESS5xGP03qkejdTinEcbSnPAy5/dzIoSI2xQ7OY4bdeYXLhKFBqyCOQDBF
	 OokzhIIxqK8OQCmOsV0B/OX0jFj8ETgSu4RNRSmzTlMz+gOTxp5pBf7AlrHShTog4Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=rif3gP++;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D8E606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=rif3gP++
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so810095d50.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944572; cv=none;
        d=google.com; s=arc-20260327;
        b=OVL2IFCLkv+7zHlSuIt47sCPLrBx4233QgFw8caW0CE7oyU+iibHmWvWZdvrBhXgxl
         tXOAfGdjLSAvLCSY6gI3tGpYa8w02zGP7E1NhramZjK6ByjsuqNaXZfJ0UrIZujgQPj6
         M7FzW6RghbjghUmwjng4/dx4uusLHa/Kpe+DOpPyYghX2YrXrcenOKryvyMUC4lLGAs3
         rKB8PeFOTl2C0RRU2u/wrw1l4sESkv0g/hS8NLdHlY3AiaSlQvKvcM66n89CGCpt6t1v
         YtEBqcKcQSXBg6+By5sCSRcZ4D/b5qlewndcXBiNDG7n3nNNzrIRjo3OS/TnuFLsPNkr
         quPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        fh=Wz8J5UEBOCqQDV8EGy7SaS7auVxYFAJQ5oaobiGaD9E=;
        b=dRp+i15NIUbrM5EmI4UjegWCHDDq76dkQEkU8bziMi3CXrT1AQoZWD/2VQEPbHkaAj
         QrKkfzmBYEFY0g4PQ3+TJ5G6poWPB0DGG01s1/hSYRBHGghcNf75A1hpTVV0q85BkcQP
         EjFB7iuxNFc1wENHeCO3v9ZJwV5ejAL6VvclP/OZNVWKhgdE6gvNG81RUDgdv/fU66wN
         K9To2nBA7HXUPFQPuOARONwmFclzr53YBuOtspFTMBCeCLQX+dBidDFsEESKS+fMawL0
         TmaAGII531R9vl2ps09E6cVDfa7LvHU0J64NUJN/iTCNgUOSFbEiOU4x3+/WtAdxoIBL
         6eMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797944572; x=1798549372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=rif3gP++Koqng5EAtJVM2GGqvzSXfA5cLsZKcbAfkF/JbJDlo+71iO3yVKt/BdG8Cg
         4tbai7wQG3+KgWbUJ/FWzD7WDgOZh+26KfXW74DxAcX5SvPX2Lml0FFEZwpnf4+Y6NO0
         M0hW97tergYCugrvqd+tOmHn+W9jwqoqpcbdhWp+NcSYvQ6TlfGTKJh5jQdMiqotm2jD
         oYKW3W0SHGT52s/0b2H//L4e4sU4sC9u3XoZ4y7RPmYHSEwSc55MTQMQn9l5Ot1MVcsu
         dgcj5GQMg9C0J39OFfD9vcw9ecbVoOZaLodvTqrtILT9PvguWANh05JtOTMAywWO+ut7
         Ur+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944572; x=1798549372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=hRpZ41mCbY3tlS4muPr00dwQUu69L7l4PF6KkKPyIRUWMUcbisuCDUpkWIOC066dkP
         lKCalCJOg8B/Cn6B+3vHGKccg8qLljHf5NbUYqc+A+c5+O01JTY2u0nETdmowV/+zaIV
         AiFVUWh1GyXpyqyL82lQz9iY0RxAd5iXbvhMJopF8E7A18gosUQ6MGFA8NSToE5We5NG
         nsQYfhSDMgnHf8PYlkCH/tttJqcDVl9fT+zifIoVT/lkhpfAJI7nuJuV97xXU69itb3E
         ZADXhI10JDsNbDaHIH8KVXPP8L7K4/JOit7jXq+bBaA+T5zI+TyK4dFkSHYkHbCFerrx
         6H8Q==
X-Gm-Message-State: AB4q+uHpJqLYxWr3Y6hfto26IAdD8abxCgQbOIo/yA+B9xNQbE53IHQQ
	KHVgLeBxbQ2M/xPEgjOqwkbyPXPOx0JG+FCm2eqGGxV8mikN8vxdW6uiOGXyoqE5f2pblFJe2Mr
	ei6JKPHq0fd80PMpgRTCZu3JneuMab3gv8vVFP1fOaA==
X-Gm-Gg: AZFdTZfRQXK+7mQ8SUarLMvraruDviszpyGCCNrahgzWpCqEINMDbC9fx8Jj8FGy2ji
	72b1WGHCcJ5CaBfDjk7oJkXcKaRWjtRTbwMH1TGfbImVzdxyOw54voYRaJjkpHoV2saTuRbw9Ks
	477LcHEH4EvZ2jTA1psgKUzRuag7CTl2D5t0niKVSgBlDK5vTrqsW9nr9c6nUlFpi5aHEJJSZkc
	hS8wZzJUkQL6frYRnXvMYBZMPkxu4L1iwSineZ73cPZSLoK03Hqoi21cANEkCP3blTe+G/1wqiC
	7XCE2SQynMWz+X4IyhINmRPP78CIw1wsHZY9ltxX+XsgwCpqEoVHgmSkoOixbfM/gprXPzyEUFw
	auhoLzEmejrdL1TMWaNMWuhglcxPXdX5rIahgQz9+f84=
X-Received: by 2002:a05:690e:138e:b0:679:a65c:5a98 with SMTP id
 956f58d0204a3-6820eb902c9mr591734d50.59.1797944571998; Tue, 22 Dec 2026
 05:02:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221155105.993400613@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Tue, 22 Dec 2026 22:02:33 +0900
X-Gm-Features: Aa3M54rkUFav7uL6k-5Rr4QhyTBGWsCZQQ0KjCyRKGopmNIUIBQIhDKTm91JXVA
Message-ID: <CAKL4bV48oi2pFHP8vD6G=0_UDofxca6Y+3BzKjmwgOPS-zhrQA@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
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

On Tue, Dec 22, 2026 at 12:55=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.11-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.11-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.11-rc1rv-gf81e55b84457
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:37:49 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
