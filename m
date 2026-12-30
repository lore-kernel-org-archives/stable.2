Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623953;
	b=UjS6E9ouJaGrKKxSbUy7jLD2XyW0B4pa/fJawWZE8VVJR3LAK5BzanH/Bb+BuzrHKyFQ
	 LQU4/axUNsI1dqEEt0CDFuzz+K1spN9yjGr0kxPppprSTHRTNL5o2mhfNRa2mz45vv3ij
	 Ky+rgUCCbL9Fh8SWDBjt1D2Eq5IhVyukIlpndzA+Tsu+dQ13VhpEH6QuEaMHdSajnEriI
	 NS034KP+TvcegXDI24F6JgD9EWE9UY0trPB6K27C164r4MV+MonfR0psDn8+Np/JIb0li
	 a3e+iTfwrYcDY63Wk6lAzg83ZcuVDqPCzonh1LReoiDOT9WQh7JimP0cgC7txdsZgVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
	b=X/7IvbOWPer1uE/xNtrHQv5fhnzBeiOAfK5ovxelnFbQIhlawpqqheUfRwjvIMsDn6Ss
	 sNGXf0hzL8ThatvgmsvHf9RUU5V8iKZiZbWCWgBIndoEyTOiK56SDsLKcQw1t/KLtwxub
	 +f4BXH/nf6a7rGHUPmChotzYnHHNg15YSJN8e6To7wQ+WTFfHqkL9I878PD7HiPz5c5py
	 7b1Vez1xi3in8LIFRyun+fm4WAefcwxT4vJED9oEtmTaqkCC6XAHnyoes8oE+ecSGrzIw
	 rG/inEF0pjIMgNTEpL13S/7MYnP7NMkb/fx/wgoX/MxalZ912fhsBXa7C/ayX8FzVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72939606A6B8
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72939606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbePta2r
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso4657204b3a.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623953; x=1799228753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=dbePta2rXQos0zoA/YKnFMLdl0PAfgVNoHDlMsOy0k/2R3EniMCodGuHLmH0P/TW2q
         Ggoe+1++xrVFobipGdk/8TWrMuvjpsG9hOO3BmFCj+rkd5X88gkz3rG8glPK1CUZsDwV
         VkPFczhBT7G6JnDEkr6a/B+gr6TS+Sm2wie8M/MR6EUIWgPOOWwzx6rvhPemd4YbsfGj
         RkEBIqZKJrwz87HkPx00tkHZ0fjpaNNbx6Qk24V6Mv1ptUP/uV/8UPuTt30FkOHZveRw
         +foP4mC+VMyW/cb19HQHaws7+tOQZJEgvP7KOQwwgix8a9ReqMH3URHtLLIpj5+vNt/Q
         UVNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623953; x=1799228753;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PazINiac9ft4sCwHSibp34EhAU4SKBRxURGAMVNeh4=;
        b=FEe+pnJt/R0I+VRXApj2dh1qWRHJywDVCKANBH0ktfX3yibuHPjbs9hyixY+zHwVp4
         mGVilO45QgNdgcle7q6V1Q/nq32Nvs6d5GOzA0T7iFZu180NlgBmc1i+BJRTA1rRYld2
         wU2J1hjQ3VzV3OqPcw0TuPSLDOL1YYi5rh1QqsrOAdym0Os1XKrdwnq1QkvItAtTe+C7
         SFWkPok8x3ytOt1R5M2faDpofvHQB3ehravf5UCISutih7R80QBRNepRHfTiD8bqA2pm
         YSc21nbzDgp2YqzC7UKKB07UhUCIN6KboB8zf/Ho9RX+M5M35YdU8RqoofQW5kLfHjVW
         CGIg==
X-Forwarded-Encrypted: i=1; AL+hErH1TmLJOCEaKPVbU7enT4Q/+N2V4rARoTgdxbkj4WiM/9qjz/rRpeN+4b9Tg8K5FN4OkZbdgGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaS27UmB4/u6EfWVLNnYg47Yh1ChgjqdohphG+7f9RtlGMTXSK
	1j+2mmtbmBH8XSsbFrJneQMcIycZNspRHmqupw+RCx7X1X5bcOwV4YwR
X-Gm-Gg: AZFdTZelS8WYHFeKnCsK/F7XLMumW59SvV0AXUgW/z01rifchnNdQW9T4djXpfpmWrD
	Sh4eZ+ZPQafc+kXU59UBh+tjAlc298oVq5pYBZ/yJElh7SPAR/7rHi8xjkb2Zfv8sqvTYNH56MH
	eQ4xweC2Au8/bazF2sdAOM0VTLZWJCBFsogsgC4jkLr5x6Ha/arxMVMS8IZ1/NmmxS0HW2tVRCT
	jMMXKUkJXWp/Nu2w6M6CXoapbCP5utOsUHIT/w2FpM3biCrDoCNAnSqGQIsYoObWeL2o+sBRLaF
	9qeRMQa/rcbeKn3oEpZrNc1w505rKwEc376Ilb7344TdfLT/5BNDefe5Wwlkka8OmKj3isTBX78
	qvu5I6H/wGQgaygOiJcQDj9klO5FZo2RS6CrMk2ixiIbpJx+5e+6aEch+jj/MrBTt7mMWvk3GBW
	Arq8Y7L9PcVuXpD2OBZwiKPWvkpD+CiiqdrVlWS5cul4uQ94MA2VywheC4XL+v0eBpOS9jH2jCB
	siQSpM9DKdBOXbWEPS05a0JH1w4bIvQFVBv4HZt6mK1mBOQ/bmr7jRZ51wxUyDh4iVXyGYqNcCt
	kv7P8BeMRX7lufeglkkANEqI71NdISj9m1s=
X-Received: by 2002:a17:90b:2d47:b0:3bc:95c6:af4d with SMTP id 98e67ed59e1d1-3bc95c6afabmr6037491a91.42.1798623952699;
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm29904640a91.3.2026.12.30.01.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:45:52 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Joshua Crofts <crofts@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed, 30 Dec 2026 17:45:46 +0800
Message-ID: <20261230094546.1519645-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
References: <20261230062749.1388607-1-0xbeac@gmail.com> <20261230062749.1388607-3-0xbeac@gmail.com> <347d97d3-6658-4c67-9b33-d7072307d9e9@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 09:13:18AM +0100, Joshua Crofts wrote:
> On 30-Dec-26 7:27, Yuansheng Yang wrote:
> >  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
> >  {
> > -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> > +	struct iio_loop_info *loop_trig;
> > +	struct task_struct *task;
> > +
> > +	guard(mutex)(&iio_loop_lock);
> >
> > +	loop_trig = iio_trigger_get_drvdata(trig);
> >  	if (state) {
> > -		loop_trig->task = kthread_run(iio_loop_thread,
> > -					      trig, trig->name);
> > -		if (IS_ERR(loop_trig->task)) {
> > +		if (!loop_trig)
> > +			return -ENODEV;
>
> -ENODATA is better.

Thanks for the review. I used -ENODEV because a NULL drvdata here only
means the loop trigger has already been removed via configfs, which
matches how the IIO core reports access after unregistration
(indio_dev->info == NULL -> -ENODEV), whereas -ENODATA is usually for
missing match data or unavailable readings. I'm happy to switch if
Jonathan prefers -ENODATA, either in v5 or when applying.

Thanks,
Yuansheng
