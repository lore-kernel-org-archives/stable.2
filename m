Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532218;
	b=f4gGEGuyV5pT039/nNR1ieVWsumtLyo4ivFI7+ckEjLh4iR1PKByCVUKbiC6B3CMeYZU
	 431ZMmGtL82U1CrmVvQ63xo3DiF+dn8RUjdZvch6RZOTLs9sRgphNfqViC1ZrqtGE9SVL
	 Zrt+yVsz6aF8A5OXb/GTAnexBOIcyiAi2b2kxwrESs/vovAKvys7xrw93xb8Yi96ZAB49
	 KOYWnhHKX/5FJTwMTs7NqtyP5h6t1gBr6Z0FXNxv6owOrqtzhAB8nGSwdvnl9uF7elfhN
	 F7XZofR52ihXRjX96fzjiSHt7jtLxkT7aUpbIJdBoQ1CvcIP9JYwEgvRZJc74RLG/Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
	b=JlxiKULDrjPPsSfgkSY8w+DSQBx+Z4iBRRy+Cev8fhTG+99+q25XW61uLcpt7N1+D0Dj
	 PLdXSI0vLc3wG+YsSnDm9TN02bhO1b2VSGad9MYL1aXXLaJAAkcKnWhn9IbMsj8k7zyUo
	 DJfGsqfGbP0P05HaoCMouStxOO+6ButsJoC8g6+RcKN8In0QSBKiul7HsFxL5l4wzvCKk
	 dhh0YH9m+EeJGArvBeWYEEo9TWsOS9Mv/Mv0CS2INnosB2hAFjRsynwPwzQUGHH3FhdBr
	 kOMvqhNt11YLaU7gZGc2eH4sVkN/3PIJp+z+5eWay0a8ua4GLSV+dcz+53Unm1OZT+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=Gig4CSn0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892E3606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=Gig4CSn0
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5271065a12.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:43:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532217; cv=none;
        d=google.com; s=arc-20260327;
        b=cEeudW3E9W9gG0+YGw8XimcFDrQOvU68egY7DIZt9xGUPW7lC7ZPaPbxhIjyPrDIIq
         q6n5hs2Gm9bCOJWiFBEVwcwjkFA4bFp4oPkBjVX2PIV8Na2hsPrJVWNfGPRvGUfKbA2p
         Qh9pNfohxOjTA2pcQmlTOdr85C2uVr3nqB/y9SJEbjzH6Rg+dD1w8EB5RiZ5ibBBmrrW
         pkUtqFQFb8PEBD8573OC/GveKD5FsFl0kKm3dXsm0lF2QQB34LkXLkjJ5FVFLZ0BoG9I
         xYI03a3fiSZwrmD/EsheFuUSgXqsD/crWKndIO1vsZ0FZaTbmKoTSWw7YIqFkZ0p2db1
         OF5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        fh=Wz8J5UEBOCqQDV8EGy7SaS7auVxYFAJQ5oaobiGaD9E=;
        b=eNCimwMV0bdYdbXytwBWlDJdozS9GCvdybS/sOgjC60iTBXkQlLbysOR3WUHSNIkiO
         +YJ7v+Wf7kg1yflvCKHmiJTSWv7PvVHjxnjd7ZpPLNJKJBhb3Ss0Gei3Q1G/bIRTyjEh
         CuWDlUT2QCurwWfOanTXXnv05xyaHOHXBP0JfOwROce2q+698R9+txG3/dg1YJ8kM4+J
         aAjxaZq12O7h4Tf5ueC7m4+kQd9wlCbAzxIDnwzVFw+2kJFc8eiH0qdtBWoKK8pi7mb8
         ftANwvHCtqA2X7lC4865uVNn1jCt1DrLYl/BB72XCQZKFtDKt83mWTHhyrjmkCEgLNJN
         W+Ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796532217; x=1797137017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=Gig4CSn0erCK3VenQWEWmHMD4b4HR/pYoC80KGUqJmX1uQZN5Jx+Has8/pDWky49cc
         aitAP/Z0dAIKFMLV6J5d5+jIfWInzInCjiCVN+U+IRXbvOPZ3ojUd0KkOeTzg8koDfDL
         WBvw1rnwOt7ELMUKQCKLuTZFCtles95wOR+OHqq0eNEyT+XTOrR7JsYt/2u4lcpm12lv
         rmwIZqlJbg69nKXlDXcsHyffdElGW5tB8kw7UgQb62mrkpJ7KAtncCjhjHx4GusTruQD
         ZB46nrEdCtiowdmYpqpASzvqP0zKfshUOlw9OOr4pqg+k8bsrGR6+owFLVtRY1u4vZ/P
         D0rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532217; x=1797137017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=avEe+FMKD2i3AFCr07vVt2XiJ5ggkfUsLLbCgBgH/SK74jWtdrLalP3CplF44U+4eb
         ESOyjp4riUtFp27BCLBfRnEELx6y/brO9n82GAfOhpOXTyKfMYYrmM2qJO+KHLdbs5zj
         Md1fBibuEXP/huR5rB6y/g0uZNw1lvZ9upuFlxbO7iv2yVJMbCXyh2RnurzBQ109U70s
         KpfOqdkjD1nVfofHCOO+Sr+bjI0PFHLXxcLbNptISYgx8jCxPhCsLZRTQoMQovqecG9I
         99jhepHZcm6oVDlZpdeIcELW8WDfapE8ZwN3lLEPaI4gS+5fT5omD6vVU8hqueMeR16D
         DXTQ==
X-Gm-Message-State: APuU4Z84YUeoxYOdcdpZ0gAJ0k8wy4A8mkUetIV33VN0shrxQvbdYTcu
	raRhXYf6ws88K5lvAxAbZ1Fr+LOMczg5wIIof+QAtIWCKoL/hZibSurkTzpn2ax+rx11RQoG01A
	83hzbNePWnAGkdRrx7Yj3Y6wl60NFzLpq2LQ7ukWpjA==
X-Gm-Gg: AZFdTZfXe8m6xiCmR1wJyopkCA/nw2gIcj8MyWOWllspsDfEIP4LE8or/TsHnFCt6Xi
	xGQJPGwI/ylAiDnU3vTeEYn/Uuc/U0wfXducC8wZFlcaDtO38Ve6eDD4rnCLTCd3K0AWExN+HV8
	H+P8+J1D8ZY1W6KanUXQsMBbiUWjsI3n0+kwDiTlwOf2rJorNWTE3w8sPo0cgdcIQSdrdDDUYfC
	0EtxS/r6izymFniUP75i590ksrGUO6IYhUIt9yC1afBNscrad4HEMn5B8OFZq16R1ovm+Lyw9Ac
	roPbottN2g1gRq3eJxOnO+ccIdY8slLUC3nyqjLxPeV5uTDKjQXofT6SxkziJU1CFXUU7jibj5I
	acul6Ng6o3dgyDUmNrK/RA2sj0bRikKmP6iI8hRLLlHe8Iup0DZwzIqLEqw==
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr147934966b.15.1796532216612; Sat, 05 Dec 2026
 20:43:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204100635.034361255@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Sun, 6 Dec 2026 13:43:20 +0900
X-Gm-Features: Aa3M54rrc1KgRXDGn7glx3M3sulfgqwJx6xaiLbW_itJ-0dGx2MVED1X3wQJqhw
Message-ID: <CAKL4bV60-xF-vDXjyrzu=xOjroncQSJyq51omwg7qO6oOqFOpQ@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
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

On Fri, Dec 4, 2026 at 7:11=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.8-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.8-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] Linux version 7.3.8-rc1rv-gc85c34bac7e3
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Sun Dec  6 12:54:43 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
