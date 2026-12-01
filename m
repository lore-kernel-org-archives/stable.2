Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120526;
	b=unlBvBqElEbWYUg9rMHx7ngy3Py1pXuHyl4vCutyEykfeoSFLFIjp2LHyfTMHlmOxtDb
	 16uuPrRGY92ywgk9VvRmjI+KgoImH9WoZLbBU/pF3TFjk46SoA8lKwaq0Rtg4fo0Us1fG
	 bUpPvOZftp8t6YABEVuw1omzPhnFZGXzVQVFr0saGLAXLfc0icffow2gbTNZzmqR1uwXx
	 1bj5F4z8zzIOramHswvUqN7O7YI7y1DpKCm8i5LV9A3gQZwpyNUzBnIKVVb8riInOsJCl
	 5MBmOqAwdFkoEVuwQ6c7M+SB6V76eg/Vl8WGkgwJdhN66KKZCUWLChmSGAdbbfJbJvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
	b=PCfQypgeAV2hHHVyDIOyyMcOQAYGuXQEdm3lu6QHo60OvMZxJbpoosV+l0xphrAU6Bty
	 eSj3Lh5fndHdPAy6Py3f7KsWmsdPAzk9h/d16A5yE+D7z/Knc86VnfE8A8r1q48xlC1za
	 Mla8bhluMA1w0hzZh+LR0d5rj7FJJosVbSNYJ1HQ7fKViZwqHRqGXgNlB6PaOTPIxnkrH
	 WXG8Q1eFO+Yra60mzNJR+Zxwt7mxyQY/oJyM2Ysp7KAHZG63G1VZgkgi7eiAxM91QnMeY
	 Zf6J+lbkXyXRcvtZt7jAteuF0Xk8mFvgtj0srmxFOi7rit57Cjv2T0JSh9rI29YofXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AE606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bwNyPgHG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso142411335e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796120524; x=1796725324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=bwNyPgHGJRFh3Feerxny9GaJjSfPCh7wBZZuE4uq5AX1rI1RG6sk36yOQ3JmpQOgl1
         N5o2cH+CYIes3PXzRezouIXMa6L5f5DSECp3/XdvUaE28bHjvtsTlQOJo933BBQlxor1
         2BLCvJSGMOZh+pdwsgIRUzadzgZAyo53tV6lfexOstILSwl1k+AfWnoF+7WYlbQahhMe
         1bAakA/HTg9wXQLZK2+EklQpUAfo5omFMaCrF8jOp9yrYHWWEiycLEnbo2f4Jgso1nSY
         U7Ykoz7wUbB9fcIxWeSeM1H7vs8ahpJcjoNhtvCtJknhNcYq6vQC0IF4J1qWnjQXyizt
         scew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120524; x=1796725324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMQfDYnG1VddrcDyTtEXiKqqjPB6Vd2RXjG3wRciCiU=;
        b=07Dr9SQBofK5SJboroRLcLCVtkF6c4E2ktWYczjfCgaWc1yD7rLnL1Imu6v0PdZSlM
         1Sn7XpIAcIy4SjJU0fJ75ge3dU3wX/C1I/Umt4GowJhRuNsI56HKJ16QhN/vsQAubhEk
         Q3eX96jHDaJOdIPrZmJmNsJ49c3M40Kp5K407FRc72d1D0s4wLmiIysf7P2nupzXT6lt
         F2NG581ub3Ojyk5uoU82wx1q8TP4qvwYg+j9dinlA3gltYPV1UgiYBBKQbcICIsH6Cwv
         RjfelWjIra6ERrzlmEz80jibWc9RuZ6r4zyEWtMxfCXQZ/WWfYu7jamxNs5Sqs7QmM0x
         HK1Q==
X-Forwarded-Encrypted: i=1; AL+hErEAiuNLpk5Shwu/uadGezGckl+6+uXFlJvnJ6L+R5nLg7MdAuThFUZRUT1kkVu43nHBvv3y+ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m4miU6HDP76j5lOjgP0jsEE63/2O0BBiLVbQZsq/fpzOR6Rlf
	kYkTRcYx3MojrtO3Dg6yvPYF26oaKkaIruC4Kgcwe8lsmV5Q1fphwHL/RZ1+om3+dek=
X-Gm-Gg: AZFdTZe9SJRUO10Kkncw81a5o2XbsKuJwQ5zvxtSTrBRDM3GfPNPA5WQUYEmfyViKh1
	mbzJHrLcYrVlxDLN8JmL/Gl1n4v6Meo5zL+KkKtAJwe2bLTTESrzLyHBS4w8Xys/dGWioe9ApQj
	4sWcwTsZT9DxCzzdEfp+8+aXGbH7MNHY/R+UqT+oxuCOcqijfCZ5Z0AFSSmWoC8Ak0cUQ0dDXop
	C5zAK1aGkhn2S25qZ4nkPfVYjkrT8g0Tlm1yGF3hNlRl5nsJbKHEgCvMpe4f4+MXiFC7M0gPV/b
	9mrCbE1PmFZwa7ca3J9bAYo+SJ3IObXPDb4bSddKAOWZPKeTww5Gq3ZBCMXc62ZITf9CG4/5Lnc
	htYqISslDPNZ6pUnFq4i61TIcePFKKW4xd9H3y047cM2fxWEy/yQG1K8xqPKvAtdgjilQ3g8EcZ
	ji5ndwDd03MDcQuHc1J8FAB0sgpEJllTjtq9PPbzXNawecpoBedW0eukXC5fEHQjBXgVx0d/NVh
	6+/ojkgk2+mM5Xwm2+WlBI56qvqWlLXC908tx0E4VvTuljtyQP/n0yMAD0lpfmP5WoKJUS2ZPAl
	8tQI4eJvmoWzevuuC686t1nfwbd2WDWb5r38LfQHB3qvgStEEtWsNWYriq6LAD/R6aaaBxc=
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr756804635e9.15.1796120524200;
        Tue, 01 Dec 2026 02:22:04 -0800 (PST)
Received: from ?IPV6:2a02:3033:283:5140:36b9:1786:9f13:ae3c? ([2a02:3033:283:5140:36b9:1786:9f13:ae3c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb97e5356sm342149335e9.4.2026.12.01.02.22.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:22:03 -0800 (PST)
Message-ID: <167bad89-c402-488b-af2d-24799cab1c2f@suse.com>
Date: Tue, 1 Dec 2026 11:22:02 +0100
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
Subject: Re: [PATCH v2] USB: cdc-acm: restore the line coding after a
 reset-resume
To: Piotr Kubik <piotr@kubik.pl>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Francesco Lavra <francescolavra@interfree.it>, stable@vger.kernel.org
References: <20261120171809.1494779-1-piotr@kubik.pl>
 <51674f53-673c-4115-af66-c0fae252fcd3@suse.com>
 <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <76f74f5f-11c5-4a25-839e-f3c5f0273c68@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 30.11.26 20:34, Piotr Kubik wrote:

> To keep the driver consistent, I can add a macro next to
> acm_set_line(), something like:
> 
> #define __acm_set_line(acm, line) \
>      __acm_ctrl_msg(acm, USB_CDC_REQ_SET_LINE_CODING, 0, line, sizeof *(line))
> 
> and use it in acm_reset_resume(). Is that fine with you?
Hi,

that is an excellent suggestion. Thank you for keeping the driver
consistent. Could you send a patch?

	Regards
		Oliver

