Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580965;
	b=om8d+Ntze+Den5a76Oh07VMdkTc/PJkPDRHq0tSG+Sq8r5KJ3N98vH9G4+gcCWxHLI9e
	 gBbHqJfkmuXOUoFOIp/l+20Jm7JTYxgO1KqoDr6Q80MBgJbYfRETLBky7cY+X3Y2u/rn3
	 KsH1cIPFdxXLdcEbmELpGwxRW75/vH9bWW6XrQUDzZ2khgE58J5mYij3EJB+bJ5zSjVoy
	 aOPGguC17egCGRO4AKr39qWNYZCQZOrzImuBk6eCiCLQkSQeXBKHAxOKlvnBJQNgw348I
	 J9hJUCxMpykeuxG7FNKbF94x7mmQpzJpreMjzcS/j39GyoFjNF2Wakc59bF7PSYPwXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
	b=vgsLFyqEWTX+YCz0BacguNEq/SLusc8KXRgs4f4SnuG9Wro6/9t555wVFF9ERVZvXGhE
	 HphIxC0VEJhaxO1A0SSjLWw2IAWV4392UbePlNhALuwR7e7Y06Yc2Iqa2NOe3KmXP9qB/
	 fOKtGeu0pUsbNQ5DxG/MdzhFjH5PtxdpEUbJvm8AYKGHG+jKoqy7dmwEfQKyXIna1L3A9
	 YwJwg52rIP5xQeilnEI/RfEPoXa4uqnAawY4UkyeCIpOsAgD5euZrGTT/AOe/+pJhyqUF
	 1/TQN+GqxxKlKag31JXVpAoUmoCut5X63vT1sByDKV+xqvvwrYHaXnw8leWLdAxCnxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6023C606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6023C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YavJU2Os
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1239616e87.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:02:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580963; cv=none;
        d=google.com; s=arc-20260327;
        b=mS3e3jATF/Hh8jDGgHvqLSzt0lfmeTu2ZYrCydwRY7iF569FWGKHemo8OgyNNa3+9B
         Nkrm7IMeTZwByOiuY3fagt3ndF5m3Bn8M6RSIzRzzwTZQ9rA2tQJgrEdcLL9mnvkTTyz
         LhUdsjp/RQouOQDOIaKrbjx5kDG+lfpqf9QSStjfGkdPTnJ0uzInV13jpBNNgjK9/3mS
         6sKlG13srAlg6hAnGuvS1gf4RaKNICr0JMDQOzOKK77XHdI72TbibPtNLinJNaUx7KKy
         q0vXjJa8YmqWVy1sgCLzOkgiCHPnL0fA1eYt71vs31qCXeThweM28LXqwf3lU4Vo1WYg
         htpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        fh=SmnScrDvkRwHN3Tw9FOHsh9qvOm1gKNI5Ke3tMn3QaU=;
        b=U3uOBqkOZGzdDrElEPvZ8eL44nKTztuDPyfdABUy1eeRkGVEqBorxs4tHfoivNxb95
         EsAB5KDHT3ubcMiKsyufr9pdnVKR/OvdVFkA3O3VLW9MnBYR26gYUF0wJu1oEFjfNTQm
         MWxw1/MYs8prZvpQr6b1M5Q/U7jRcIgMjVxffW21CAM5TsUU2VnLumUGEDnwfn4688KF
         uOMtnLJXoo3shqFZCp3BGETYVzt9K+2T9mGELZA/lCFRp78omdp1F/3nLmikDYyY4bbR
         gBrQE2UXPhtwcc4JIhna+23Vro2fG2H0D8wjFyAzO6UaFyrpiQVZ6tDlzQNH0PsrX7KN
         o33Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580963; x=1798185763; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=YavJU2OsRw8MfipaB4b35DP60TrypmTeTacMhDtJWweH5L7Z0y55MpTdOQZtppzx3I
         2Z1HPKZ3nLwnyDKAThCxZwmf6gPd7lcokzZw0LVhOdFzOXXR0oVfeSY3qg3wWfLZqT0v
         NyhjgC9odZ5jf4OqZC1LUNX7xI6uacg1nT+vvAAvvNvUOZlUZWLTxu73+ASFzrRn4s2C
         3TEGarNGnvtvLi1gNxFRSjeHH+eUhkx5AT8RdA+khINh5pL2ksqMmmb7T9skH31BNAXe
         IL1EKnu1TGOAsN1evWPIb+h8XTPM8SZXoMN9Vpa5IWRJiyimRljLHPoMPoqhPAGrRIlF
         9XRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580963; x=1798185763;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DooOFti9n7w42L2Z4Bqm33lMhb2ZHI+NMhYR2gwDxZg=;
        b=XowWwm6u3yuKo+QrBsj6krOpctTFS5bJBnifY7qZYwjzFFhBmp94SCFUeH3CQN2ArF
         mA42qaGe/YO+Wk4nl8FFUs0Wp3/sJG/BUs7pHJXbHJzHhHAxmZ3OyVr0L/DeHUtgU1qu
         eY2g5TGzsTISMwEZWbesvopz327nEqqa2JDJvTlP9PM/YVpnM3XqmJpXzwr3a+xgBYen
         1zbYJEEwnP0GxAfrPk08uyfPrBw2cl4moEmxYKaH0ndRCb06VJUb+Aa0UIoKQUrBL0Qw
         B3bL5WOeFbOUEopHDvwtQ/uk4AYyIRUnxYvaKFeSjgNXlzVmZKt52Za7hOjHYZkNDymc
         d5VA==
X-Forwarded-Encrypted: i=1; AL+hErG5PKarH3RixBh4LDO+in3Ijspda2szhrzjHs1SS9B5WcozBPHkb6w4FV3WmdMNWl9QOodAZKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7jRCHc/WzTgnSKaMrF3hWBkdB4vtgL9cD8a9vXMD/vD/uMQyA
	9R5vcOOhIey4GB/HIJugP+2I+ir+LxN95dDLfM+A3FPT/d+wUz0U9zWx0d88zAc4h7FiJY14OZ/
	6yEA8FBUhqyXPIgJrO8RIpmJqmjccP7c=
X-Gm-Gg: AZFdTZfBMqgJO8tvBHKoRI4S1stykflTwNcbcefPadl4LKVAnA2skc64UkAch36/5H2
	2jIiEcuEvAcUs518b9QMx9NEledNepVDPT1o6Zll3lbpPFak88Jsto6E9CLYdMxPDFJMHU8doq3
	Aq+fdDlwlijTsLoF68P7bs5+KBb3e5JFXSbOq/vWlwksRjB8uzNOu/WjhslJw9YsP7WhCMO1eqO
	vmZ5rhGNSqRPOXXm0asEbILTOyXzNj7LYnYSYnPFdMCc62/1fE8AtuB+3ZrGmDnltjFBbaWtnEV
	F6vrwbHSaNsUKKvz8BtmeaIqBaPZLAY6lunhCMgU6Puz16oex9+ebhEIagQ1iAP6x9NAY9mou1L
	D1XA/Le7tGAc6p1ei5Wpzl3SWuzyEFIQJiLoifQDMV9HslTWTN8wr0iqfQxfxH2vcMd8MQgT6wT
	QWyUZnms2T374jNNMw6XUizW+7jE/xlYGX4WAXZg==
X-Received: by 2002:a05:6512:3e1d:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c55af13b52mr1475075e87.37.1797580963109; Fri, 18 Dec 2026
 00:02:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <ayRpm13gXXt7GPmk@google.com> <2026121856-landed-rubbing-0f34@gregkh> <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
In-Reply-To: <CAGdLfDck6686sAXzTn=3WDFQx04VdQy=yVB9zEH41cAYafTn6w@mail.gmail.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 16:02:20 +0800
X-Gm-Features: Aa3M54q2gHpFdv5M5qRLrUpsUzQ6pWKVo-c7SB4JzWMqe42OTddyOr2lzyZ8tJw
Message-ID: <CAGdLfDdN6Pv3minZ4=xJ3gzGsBqvs+nD4xBan=JLC=hwqMiuQw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Carlos Llamas <cmllamas@google.com>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Paul Moore <paul@paul-moore.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 07:49:08AM +0100, Greg KH wrote:
> Clean respin please.

I agree with Carlos that EFAULT is the right error for failed user
copies. I'll drop patch 2 and send the other three as v3 with his
Acked-by.

Thanks,
Shengqiang Zeng
