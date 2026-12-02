Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223156;
	b=hAYs692R8WwzHpU2oIWJ8xfdZtd3E8MaMStd9XoZt0DqCPDmGahFpTVrsIWyjoWVmEsu
	 cOPh57ZvH2v3BLWot5ufkwghoC0aEODqMV8tO1KduvX1GlLdtADVkLhvzW7X1CGrVoRWy
	 WQY94YCsHI6vtwBZ+r2loidm3CLbflbdyElQmdloZo0cY4C13/cwkNGVu53BfW0DUMJkw
	 SM2RlsVYhKiSRnoJWr5WAStPAbQD1oxwoWTUyWPtJ2xi5gCnFp7fHp1k7FZiYb9fLJ8Pv
	 y1SxGFATYavCTopbLI+yMG2gg4iaFTN0/Csi0HTMZ5uvVXo5Ucwwq33ewDxtUr/WEQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
	b=uQl/8q0JlxcIPMle92AKt5hJ1sygoHLSFwJVFKJ/KMGekrywjXNWZY4ZPkdcIjxyRUmz
	 AVUfYqUM8A2hPEu6LTiXP8hsuV4oBYSkDCQ/CuoB2H9XEbDA9CtExi1F0gQIi6L8+0CkB
	 QI9PkYVvyaBOrt06zFXKEVd7vU2vHI2G8UBNkTj9A2gIg6nqRiKt9GdOZbakf8AOuFqDA
	 ZGyJnTMFZEZZbFsfTZEF8i0Bw4wWXwiHNWTuQRO10E+tNd2TeGpLSzAYiL3EB8scdZwMA
	 aS+3Otqv1Kv8fHxlVL503LFmfcM+ylKk2FqlDTWJfXCtZDRuAAolRqHqZqhegedfBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xfy6jCdi;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D2F606A329
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D2F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xfy6jCdi
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c511c0e2826so1536421066b.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796223155; x=1796827955; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
        b=Xfy6jCdiy4cTmm9FGUqg5zJuh4MvUl1mEsLNeHebz9kBv3357nvOqLQOtKygGhx6ma
         uaM0KIIkSTUAbrGPhAqH9aUd2d4Bk3s0is9fAL3x08wh4r4/Ci3HAJDez/cECnqvIjhH
         sD1qOxDQORg1VDRvDljKaGgMScdjK8qyXM+vcgUjTZ+w1pvgAi6aCxExWbODwqJS90xf
         Z5s4Q2oC5k9ezISgxIfr6iUmIDCNYizx9IriAk53nn647AF/Xugj6utRw5wBzonIScSs
         hDfz9FrAJF2W0aArB3Wn1Gdgd5kY87oNB9okwB4wZkXSaKDCbUoK+YlMshK+Fl9PK+9z
         LHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223155; x=1796827955;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SIvzkzKkXUl1DrN7Pj5Y3w81BdVbz9lcMEMWJtZ6Ln0=;
        b=CifATFxrymL4KnD7XD00UE2SlciXobchsd3t9KQnqn46mCWkX6RK7NNW0EbWZZtsdb
         yvS4fIslxyzoavciARAn81sAqkBo1e/ck8tlvxcd9EXGafuODsrWpneYYGkoDJ/t0NLX
         cC0vn8+CjWta4SM2Gfukyu/O4fpn1vp73peaSqsuySPVi7emT2nwyqqbWojGYv09phG+
         WqCj+3nSpwVOb+JeLyI61ISUAji+L0J3DxNJCjL3rq7Y71fvCihvPoIPOsfcFLN9UCvn
         GNt4BhetlGMrJE7v5A8bfUQNVGd2OD2ulL3PQtsYZooCaiw9Fsvp5p3mg6GAxuaG5y7h
         aWAA==
X-Forwarded-Encrypted: i=1; AL+hErEDp9x3N4pc3p7hMwYWNX5sMmEFxqWMcyxge46Du8TExYbpuDKNtROW43m+ET5NYlVsj/Y4Quc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zGAVzVrMbdblEYA+UGrdK160vZmO9zvRa1ARpzEiPSFgmRa3V
	IjezhnvCv84rOkMCdrWxY8Svwohrg3cHbl6dkH2UqqFYw06bTZUY+/qQ
X-Gm-Gg: AZFdTZe/9E7Aj1gEBfVenE1N/5le035yPufysZpXycCA81ArZl5jtZ5XIgVenDrt/+b
	fUIOP2n13xWoxHejU1GAVITyzsJ9jKl4rHjOyzF99yKBnXF7sL2UZrw8psve+DHMMrU0UahzB+q
	ZWBFVwXmN6JcypjH7vR+5L0TuqS2L2ZD5Udx9ecugSitGpUzyAHYiJiC7gx4tp2R2Hz1Yy6xNpd
	53Z8uSdxsYL7mGLMwNDn8TsUBNEjYjaSv8kZ0KabGqBCAEd1P2MHCNIAZwyfT4dt+z1QkkBl0ZI
	TnD/cHcsuZyTclKezmp21OBmue5BWpy/VAkaeTgpeqY3lysL53knlrZEuWPP9IoFY1YJdPT3wzK
	WzlraWoX4juD0lJHXqIri37dp598Ghea7DnYIrLZRHahIkJeJW7ROzSLG7UxsF3tQfnj96OLaX+
	eDeFccPQT+hmBrreOf8QPrZJw+Q1viYwwNiTFOtV1wGztW257XB1YdttBxpBdPot50bpov5K+7f
	iHTgt1W6haVLYkGeoPC+zyilW3kJO+Zqx2xmqaBZRof8xaVOwg6UC+3Z9Pju6HMuddKDD8PCsrK
	U448jZY2v8MnJ3Py/TCTDXqI57H8QGkDJuZnudboTaQ6Q98m+Zo=
X-Received: by 2002:a17:907:6024:b0:c41:1e13:8891 with SMTP id a640c23a62f3a-c513a88b0e5mr2212553966b.9.1796223154681;
        Wed, 02 Dec 2026 06:52:34 -0800 (PST)
Received: from [10.10.0.155] ([85.105.252.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1385114366b.75.2026.12.02.06.52.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:52:34 -0800 (PST)
Message-ID: <8c60927c-ba8a-4994-b121-7e259acd5362@gmail.com>
Date: Wed, 2 Dec 2026 17:52:29 +0300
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
Subject: Re: [PATCH 1/3] platform/asus: asus-wmi: Fix NULL deref and integer
 handling in asus_wmi_evaluate_method_buf()
To: Denis Benato <denis.benato@linux.dev>,
 Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones"
 <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261202-asus-wmi-eval-buf-v1-0-640c12d437dc@gmail.com>
 <20261202-asus-wmi-eval-buf-v1-1-640c12d437dc@gmail.com>
 <37360523-462d-42f0-98e0-cf45d4646398@linux.dev>
Content-Language: en-US
From: bartu alev <bartualev@gmail.com>
In-Reply-To: <37360523-462d-42f0-98e0-cf45d4646398@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/2/26 5:40 AM, Denis Benato wrote:
> Hi and thanks for improving this code! I leave my review below.
>
>
> This code, after applying the patch reads as this:
>
> if obj is null and no memory is allocated go to deallocate memory of obj.
>
> I understand that you are preparing for patch 2 and the __free conversion
> here... but probably converting it into __free right away would have been
> better.
>
> You can still split it up, but patches need to have coherent code, if you
> really think the dual patch is the way to go rename out_free into
> asus_wmi_evaluate_method_err and move it below the kfree and
> that way the will be coherent again.

|Hi Denis, thanks for the review! Good point, jumping to out_free when
obj is NULL reads oddly. Patch 1/3 is meant for -stable (back to v5.17,
where cleanup.h and the -Wdeclaration-after-statement drop from 6.5 do
not exist yet, so 6.1 LTS would fail to build with __free()), and patch
2/3 is the -next cleanup. I did spell that out in the cover letter,
though I know u rarely get read :-) Even cleaner than moving the label
below kfree(): since no cleanup is needed when obj is NULL, if (!obj)
can log and return -ENODATA directly (matching the ACPI_FAILURE check
right above it). That removes the goto entirely from 1/3 and keeps 2/3
from touching those lines again. also see Ilpo suggestion|


