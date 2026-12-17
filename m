Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480778;
	b=FwVWRsm95Xd4UHc6i87e/Xt0BJ9risnGdF9a92j+EbrlyCkXDLSpcK2Aus5Nta5CaPIO
	 R+p9vPl7V/4yNehDigYv5+N0fGlnv67BF8MRYkLveG1Yg5PZJFba0O7f93facBVruPE0z
	 DXVC95csxUuEdaKWNsh2qFmasBxRl22jw0o8g7UNrxCNg+pFpLgqEoGbHW43eCAdGnn7d
	 R3sv/twz9/uF2L9TMonWk9GkYfvxydBYJyzaENW5Mhhdb1tkZ/RKd42c7PHox1OHM0H57
	 rFMmHFMXyGuGKuH2uEgnwt29QM+bRem6H/dEERBv69Y1V+BfX2bPHLw0qKBTfSo59fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
	b=uasc75le4HPGWIzrUpaWuz0yq7PZoqC4mLCCfScAWsjeeTyUTu/0b+6NGWT9+JqG4ckY
	 ARAqzeii5w/K6cYJMTdK5EsvFi5dshiCDi6qca+hG7/feA7zdMJEoAoQ0QplvaeFmTUw9
	 tnT3QMf10fM1fOiyi7c/Lhsno+dsbiviF4Q1elXfYBIZmfRxxIqGsVISkLE3OhEzX9kgK
	 grbfKmiVh8kPA9QinF2SsuVQafOuTOoF5h+OkI//9eS/C99+rOIDJuQ5nAvKwNAtNR8BR
	 omLslEbyA1pwI2kM4QGnc9oWfT/6Ezmq8YW73MobCfFCG/L/1HkhVwio3qmR9gjmLMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=I12yIzwU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA49D606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA49D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=I12yIzwU
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so336917a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:12:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480776; cv=none;
        d=google.com; s=arc-20260327;
        b=c7pnhR2ZAwYwQyMtTl8dQbPgyttZuATARxXrFqOFQ8UOJI0SwUHlUqtfz+KQHiiw6S
         REfc0prNQ8qY97Ag36T7yPkWQiPEZb9QEdDkUg5USuZhiZMymJBClfiPUAEqsZh6iPUn
         Fqdtvk2rkqiki26it+ZouDjeMiAV1wMf3yb+nwd8uOyunZ3LWgIORPwoEtUczAYCpqsC
         x3Rv9XdCXtsZHAVjZI/y8NlScQZbmH2x0U0s6reTDno2qN4FuTMD5lDtp2OhVALmUAEg
         zyDLiGDRNExdqPI2cVG4s/LSs+PQrFAaMsz4VVSSUtWGWBYWyXwQcz2nW3mtK0RO7Ri0
         xEJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        fh=Wz8J5UEBOCqQDV8EGy7SaS7auVxYFAJQ5oaobiGaD9E=;
        b=mq2IRysWfuFA/9N4XqvYz/C7CaI/rsg6UWuwYF0FUssX0dCOX1dhsxbYpCIcYKHj/L
         f+mWps9ss4KrBzFXivJd9dDmpfKzl42PcNzdTR4vQqAJUxtETH06KNJzMaqwU2c2ly9g
         tXamGKwVGceKWur0uEvxvh+9QQdGi7HE5GkdOimWX5wqsQpgBLy0ujA1D+BqnE1VhyP7
         qfNV8xXwAdv6v2ZMJa/KDq0zpVet2Xz/c/9sv5wdnFi85F13UGUsNoPnzF0lABjHXWFK
         VBU87YVlvC9mbuE55NFHRyEkcQaTttNpqg+KzV3eQ6nDiZsb2C0AiIr92g51+C6J6qL+
         RXgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797480776; x=1798085576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=I12yIzwU41a2MA+gPO3P/BTJkWMG7GrV2j407CeYRQEpongMvEa0PkMgRvnqMj2/cz
         bT1ATCjENcrPtt7DQYvIle8wn31mJ6sOabJJm1zmRM9NK0mFBPE2dMDqeqGRQeu3Y4oq
         lIglIsnvO65UxdWwyzm+ONTWpuwr9OCsV5d2xUaPh7GC3iJCLJWlJW/O8l54iL79lyOy
         xT+koa8+wTcI/BLRIgrqoo1BViw3zsgC8cI6JIsnD6n7E8FIaOYIhT7I/VtKgUyEHdaW
         Icc6L63pjT4CDLfXhsPWr8Xyh4E37KA6TMU+TMonhmS0aHJQVv4cPaDxoZQ+ws/2IAzK
         AD5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480776; x=1798085576;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=Q3Gwbe7twyY7fbryTBnBC9AbMe7KhAWVGHSsY4pZcoz+c9nrUC96FziIeQbyyzAPB8
         ZUlOqsCEdOzSXHxrzHupoeMztC5px+sqFUNGg8v7Bxt87yZq5H3bSuobQnNP3J7xbnJs
         a9b8j5J6K9BTS5w8jeF1tWHiSgtQoGHL3s4sii32U7eSlZSyXC/mzXMpfWYE20UAuySK
         0cA41oP7qmiTfKvJIUqA7IA1I+a+xIbFsEIbu3a9JeUsWQO1zoIcHT7vgi05QrR3rdaY
         ZD1ZvvcxwhhdX3SJGg8dxzuAQnSsOyhiEKcw2Z51tdEi5aWQo+78iE/cIniUPXySEtpQ
         6hTw==
X-Gm-Message-State: AB4q+uEcnVncvzC5/1siX1G/acyHURoIq6jjFnXrz1tVfC87jwsB2Oa+
	yaUtFARyb/ALhCrdoBLydtDM6GGtkkZhuyC4p5EMX4hG5NuBdJ6XBMGPYdhUrXixwVnGaDffu+J
	GqjRzv+YM9k1oEN5Nbv2rL23q2r04x04USansDCsnyg==
X-Gm-Gg: AZFdTZcN/Nbvmi9cBnSsMTpvhL7DJG88FKVT7wzv8ALngxefhLHGhzxb5Ys822J656f
	DLBIaeFLb6M97HQzSlLw2gwRjpuBVjLUSLHiRBd5MEIyT6tI4JNPlmF3O2BL1r2Bgxx0Y2YDFDQ
	PKSXfZU6aamnj+PxlY0D636BCkppGp5V3s4YGrkzV7R7jam3Rgk3J2tbk8TBDvKzulIrX5Yyku6
	Jnv6Lvz5jTcftS9uabWaEJC5otX+vGcUQuQ3dhqPMZ7jnl55pafHc6ADZydigcuFxNtUS0Y0BOa
	C4QVRjMUQG+OAaRhrmAhkrFf2TH8VQm7Sdws5gKrgYuC2u7Ngk8VrRGM4AevNywSFvclM7ALqgp
	7MLTJW2kA2e4CxEHr/TVMDS273p2Fkqep/vS9F9331vU8C7AnJHo8AaryCG8=
X-Received: by 2002:a05:6402:a0cb:b0:6c9:1b63:eff0 with SMTP id
 4fb4d7f45d1cf-6cb3557d473mr248389a12.39.1797480776095; Wed, 16 Dec 2026
 20:12:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Thu, 17 Dec 2026 13:12:39 +0900
X-Gm-Features: Aa3M54rTo6KNOKG2BS-X2bNnMprfYCJ5bCseTqc1jgPxODbVPCV8o64KaRDXpzE
Message-ID: <CAKL4bV54HQY3pCb3jN29CCeSpkBo5n4Q7-1UyXaeucQMAKU03Q@mail.gmail.com>
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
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

On Wed, Dec 16, 2026 at 11:54=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.10-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.10-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.10-rc1rv-g8542642e70b9
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 12:15:34 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
