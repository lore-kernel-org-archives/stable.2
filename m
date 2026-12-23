Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025039;
	b=oYvG3/3u9sZJ5PwdsnBH/+tVU0QK3nKXVF08sgzVw1UyQWIB4paMHZ6h1SxhxR2PGwvK
	 GKDX6jG9DIGTGJIe4U9C6f1P3XUnBnV0K7O1Qjuf3jygJDdK+MzMBZQH6VdJ8VgacIF9H
	 5GK3ioqr/IY8ZVIjrLj2CKgvPIpXFysh2rcSVd4yyNOB8WHv6E0uqROojbHW6FS8BslGJ
	 VpWIF3GumRqSCgk7g1CS1/a4yNYQvNhcBb9eUKXO+4asaVfH1x1EnAaIYCnxJ0KRy6yMt
	 BaeX3wwBDBn4BARM7AAbSGVEgHnLTHGZMD2lYy5FemW0qOcD/4fUiVgwkNWPWnqJvVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
	b=N5IzgcYwHPaHdTkKKdk8Cp01wbuWr7HPxUhyyUGt4UwIlxrS4VVUFcF4P7at+KDdC5Lo
	 q9ZmHrcmyIC8rDtilp1gAjeKeoHtdvNAOCG7n6qfXWD7H7zDOv2VmIELFSKjqRu/rVN6Y
	 tjbkrdPapIZF3yb1YdhdUX4LZFZai8lA5TEYmrd6tmFmSswvPtoPI9JrFsPy/IUH0FNfW
	 61s2xsuFYGwFXssy22je6//wmWxJtK0lcDF9tuDbjK6jY6z2CLZCbw5jg35rOSNs1ATLW
	 4U3QiSM0sQ6C+dzqlcwp22k7A3hP0YMIy97Z5QGg1Tg96QRvPUAAWlfaTPudOpRjEsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CAB606A686
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CAB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OEUtMtu5
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fc7740fcso16124007b3.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025037; cv=none;
        d=google.com; s=arc-20260327;
        b=j0ygP6ghIUhsEbPcY8AAjLC0IZ6CrjY1m66vqddIoNEP3eAmmWQ2XF44ltdoolq0ye
         bwGzRxN1wN684EWvcPC8GwDJ646tL63kgJqoZf+PQmB1L0QxdzpEr1P5jvd1brOw1orj
         CJA4VeO2ArFO7QOgNzfUcccPfTziXRgYlTWO7yVNwfU04tTolmHnEvKXGQiMs8TrjCYJ
         fSZxzUjxyaPUSGDuiy4C7hJCbeLxX9RI683FvHsKQ6riMw2qawxDu6xUH3Uk7EAmypNB
         B2qYWLvTNpZx6P8SVG1MP4xNswyctiwsyxMU5CxJR+djy6a8hU23v1PhC6eL8l5SjRKL
         gl/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        fh=IvMwQ9CN5a2EbuNN7XpVEwp15Lfm6QSF0nna45jgC+g=;
        b=VRe5HeT3rzHWfLYAkZnEAAdj1UAyIjsyaKSlyhnnpn6DNVsxAVkJndDRVJ8iXxiOpk
         ruowMFWaRJs1IihyjIdrVnwNtiaH+i3WCVW50QLo/DzHTFLv6WupVIg9YAdjOrYBc19D
         S6C5/4TFTBVgEJm0YHDZbv3/0r8XOIQxeMpCFtbJUxNUnr6lnj57yofW/HB5FhRxR5Yx
         okgNbzCEQ9fEgCAz8BITFGjgcQqSn1FjzDGMzWt7Lp8A7fUO9393Y7qN8xrmyjEHmxR4
         X+lsQv622QzF5VIU7kPjQ46EPiUGZUuQp8pkA4T6693hvkJdrRSMEGQEHH199tzT3MSw
         gJvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=OEUtMtu5zoFWM88TjWEZk9Q8lyvPm3rQt2s8Vl+CtfpRhWPhcAEFWwMOK0Ck+hPHws
         KW6GD+2wX+zCOMPdDI3iz39fnDCk2J+4X2+XMUQcArlDHK6hKRL8qpP0VV+aL1Trngn8
         HTkuVB1Hvy6uVRjkfchjfBcgEJ51TJwGddOon6H0rT8ngHyqA4B0RGzppXq/6FN0LK2+
         oT1BlwRjOe+tg2PUwttNaBlTB9aV5kL3n+cqfGesw1QK9676JErrl833MoL21OfOrCVa
         aKEfHbGoptD5VW1tfaljVa6zYIyilywpQ32uppgEX3ya4f+O0EgPtIyvLw/s3MQJHaxD
         zmuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rmLlNrsvQpm+oNMQ3/ZFMjPJxsj7OFZTmbsScEOQfL8=;
        b=seKIN8197qYJNN+AgLgVy/OmFSIqwRVqsX8YabfGfq6VWIj5+airDfOxq0f9AjaN1c
         HFY2A8zkmfpqfHMgZy6KacjbMKO5FlXE1ZZSWDD4FrutpCLlR/ZQ9aFCBNglKqiYaoy8
         CWQh/hJFxKrYGWUZ4sFmi8OwlACvvXjGVgwP3W+BejlqGqncqEt+0+IZmeQwb8lcKzDX
         HbNiahG1cedUfL/vxfaBz4PTSNWgM09bpu19MCZZie/99qnkxKA4vEaWXcC/46Cw9/wr
         TfNSezwnw+GWpUwLqhxtMz75qeGOv9eeHsNSQOiMH1Lm/OluC3/ep7qu3kJ0RsPU1btj
         qOMg==
X-Forwarded-Encrypted: i=1; AL+hErEhkmV8+aRk0L8nKFQjHswjLPUR3fSawiHYIhIsEh/379fRmpDI02R+B09pDSyCgaDD5ptRuyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFusO1B9S1GfdrM46TPVnsBo8ARBAoFcDDdt53lZ3Zew5VrUtRE
	qbMr8PIcXpUIu7P4O4f3Lnkr0ttQVQ+hSUU5HmBhmRnffnkzy0RfyHavQWQosMe/335tVoEn1Hf
	hPa+o9cFmRkQd/4dbAM4dd+d+7YRJRd8=
X-Gm-Gg: AZFdTZctNmUqJWb5R4cs+qx6x1J7wmWL0phOFTKmTy+v5F0KuQzm5DVuekmWXrwO9Zw
	rrTdYp0kEKfXR7kcMhLHoEIH4/RthxKgR1/rQbDhDM9rEF55Ik5WoUG1fmE7cRl7Cs9onnEKNpc
	IFxq/hJwsbByP/IcJ7NsqtLXIgHpZ+Zy3ovvGKBv/QjY7ls+6F7akTqXbJtZmFQBhqJyzN0bsGm
	ZFpC3Cf2QBmWAqICTq7uxOJM0/CrjU/z3xWDb2e8oupM0QjEvWfE3NYfRqZWDgf+ZF4mFrOpynv
	99j48kU1UH6fpcamFEZPw+G8xTxtuHGpgcEFlx13S47Nw8yS4zc9E4cSKlROA+ypSTBJBVCbq1g
	SGopqORQRtM7AoWJocsGBnmr7DFxJPBKTM27OH4wTC/AktSesFz6emFuwnLkZR3K6lbz7DNg/jJ
	FVXYi8S/u/E+RPbcbMCK8b1pcQZFdL/GPAhVHOKCi18CXaq6oyV2eeqCVrXbkSz8oT
X-Received: by 2002:a05:690e:1407:b0:682:242b:afe1 with SMTP id
 956f58d0204a3-682242bb101mr367669d50.5.1798025037646; Wed, 23 Dec 2026
 03:23:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
In-Reply-To: <9ad39d69-5e3e-40af-bd47-3173dd44a993@bmak.me>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:46 +0100
X-Gm-Features: Aa3M54oFTzfd3zyU-qm0bifcSm9u4V1nziXyfjupzFnFfBDIpXEgZFsH1ZKAkrI
Message-ID: <CAP-OWdpoN9yaCEfjpBfOZ-FNRQw1YC03bHeKcU62btA4zF0U1A@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Brian Mak <brian@bmak.me>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, jerome.tollet@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I don't think this is quite correct. Coreboot's superiotool says that
> for this chip (according to the non-public spec), the bank selection
> mask should only be for bits 5-6 [1] (0x60). If that works for you, I
> would change to that.

Thanks, you are right. I don't have the datasheet, so I took bits 7:5
from the out-of-tree driver.

I tested 0x60 here and it works, so I will use it in v2.

Vegard
