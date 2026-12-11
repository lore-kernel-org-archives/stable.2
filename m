Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971106;
	b=zpgKE7XZVGZTu/nCQHlFyciH/7aE1NV2nzTeuepyxKs/0Pxi1QY3Wu12M5wRclA9ELWh
	 PbVURhpnw9BuUk1CwXw/LDY6NVl9hR7tDVfU/rabQj9GoQO3H9NpeUDI3G8SXrqcF9t1K
	 +sIo4rZOcNGkC5TA/oSWpe/jmpLC3ab+x38fUoBLtnrWSdPev+f3HBg+fpuB18HeqORK1
	 ZWZcdI0zNd+omJCTHhMqHJ39iV0hjdxO/Yy1tJied8o+bZ5IECKwgwd+378m60RUPqgx5
	 yULo3CNYYDbwDBThBW13qS6aIQ2ZbcYbpUlbGPbbyaMu2AWdBgObtfgE54plx8Vk59Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
	b=Cg6g5Zm0TLzt7FnPibw9TDMlUVFWPtmNG/v/y6jSsW9bwQdCwoiFY3dpFzz3wele8dVg
	 0QmyUxRJUeTHAuK1KhWYh4oODrNqFKxOEiCpsFpooWNwKOs1/LKVHgsbXhxG9cFjP/n1n
	 /JeoP6jZiJT8xoHscuxcLlIevd0RzoBHjcHXutyxtrk1k7q18gDAaMvXuCgUObn38TUpA
	 d5YiwdK1UwP1PFwaAAYymE3TLErwoVo23wMnixNoEPLuFtSzUG+5TOSrcNHl7OfE6C2+N
	 hiRdcdPoPRaDpHcHPFggZnDPkTfSmV0dIf4LpdlUM320HS2GtjsWmHcldwq2K+XRJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GpPm1Z;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE36606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GpPm1Z
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so166766a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 22:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971106; x=1797575906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
        b=y4GpPm1ZvX2+EiiRq8Yj747Wk49pxoAoeXuJbU3+DbSPT22V4alMvobrD99GlBgz6w
         vdjYmr9WwQRXtcgifK+rTf9Tp/Eu6S1VEWs1E5LlUoLTHZD4nesqFmqIngqjjc9xXne7
         9AwpeZhMKZq8CIh1Qq8ULsiFfwzbnotnuOFSxZtn46ilZ3EMYtQgkt4p8FwnR9R7bHvj
         qQRYp6YivFdiZhQyM+iD2WyhgroBepoHaBEyYbCY6VQGL8p2O4bYxBDVkkGR7O6t/6WX
         9GI6e0Knxf95fsyKly+NOhtHPEOWwtHUhUHXTQLXaguW6ovdAyTeSpJVklV0FBMXu0gP
         CDnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971106; x=1797575906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFcUJfIMH8E4AyTlehM5AjrohMw4Gc2stedU9kDtVeM=;
        b=VqnFzzCwQTeL2tuDNBwd2RZr41Frteb4f6p/Ld4T51ARgTXEDpXmwqNz/U+PFWCyWz
         yN4NfM5wr3WoB4Pq/4qGGrYgNehj3nz4OOZFNvjZ0cdUr0lCXpfdf4gl/kBUP54luD2l
         9dQPoPV2eWss+2s5re5/UouXJj6G18+BHOLViKpWjs981CUYuE6KhK91RDEquNVPkqxO
         Iq8c/QtWvGq90AKQfUKSHg6+SIFsYzMGTgj8rhSGBV+1keei1Oa3zU9V0nrWuR/6deeU
         +d68Ou7dZgDDYCpgbxFbs1rBVaMeau6p3SUpqgVB1lK4y3IVUZ7gQmyU7x+8dITkyEAv
         l9qA==
X-Forwarded-Encrypted: i=1; AL+hErFZStswvLqtoHv1yCvRURpn1D8ce4NKx9l9qYniZv1dxLTnaIRygH+a+76cZHYFbGoO0SF9jXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMYm/VPKFUZiBkxCqLBR4+2/aNSCBFc0bbSxgipGlDaHDg8gAM
	8WRZAIpNKlb3KWLgrD2J/8FaMfTGU26tr7Mr9leatZ7a2FqqEFgaaebG
X-Gm-Gg: AZFdTZeULXl/5PvrzUaeK7+di9GjFu3gSFiLJhzEgaOpleoKeD3JMLI9cgv4FcWMQy2
	vtsmx4j9mWxKErm72NeXpzzy0TPSpBowh6Juz8GvV+lSWDpo5rJXZ0i5QRTj3J6yL1ehsf+SAHZ
	6faN2pYgKweaiMY57HoyQ7E7T8uc/b82WdIPoe6zpF941MMHLw7iFbwV0cJrucilpJ36dpn9mcR
	mH/fFwmpZdK7tzRB2CM8I4eeW7rBjDmSRqQCGohzKyNLfZd7JjgATW6DQhiAC+tYrSA1DCoJEFg
	5/2VchdoTKu8zJ2tY085Z6bKw/M2EavTubtx5dfqU6zUr8eA926uFE+YtmpBQSQPwxXxuQAGDq6
	oMNgBCEcHfLMV+Twsal7MJPXgfl4RMMafzzniUzHDiVQPaGxSprpCGSkBs7WWV0GBHYtGOyA4lJ
	VZMM0qc0ll0akIM8LPdhE3l7Jb4tldOsJ7WuOAjv9D94+wqkC+LMnNN++d+oJXJH10cwiviEMt6
	vzG1v7hHjUOqCZBdm+BV4pt5qSLgF3RH8Xpd1WSKXMhfXZ0tb7rxkZ6MXBMBfgCcsUbLAAfXxEi
	fcFTxIoXTN3Jt3piyuDhcFTJNeQfL746r8iSSNdrHLHKAkctrpcrDGQVBf09//R6R5BOK8vQn3Q
	WQ6s7
X-Received: by 2002:a17:90b:2e46:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b8ba82bf30mr1397649a91.41.1796971105609;
        Thu, 10 Dec 2026 22:38:25 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm1558972a91.1.2026.12.10.22.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 22:38:25 -0800 (PST)
Message-ID: <fc6c2b92-4389-4342-accf-f9a50acd5ae9@gmail.com>
Date: Fri, 11 Dec 2026 14:38:22 +0800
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
Subject: Re: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
To: Siratul Islam <siratul.islam@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com, benato.denis96@gmail.com, linux-iio@vger.kernel.org,
 cwweng@nuvoton.com, stable@vger.kernel.org
References: <20261211000816.2455201-1-cwweng.linux@gmail.com>
 <179697023644.4241.1093094121794209048.b4-review@b4>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <179697023644.4241.1093094121794209048.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On Fri, Dec 11, 2026, Siratul Islam wrote:
 > Following the lifecycle of pf->irq, I found another instance if it where
 > it does not clear its value to 0 in "iio_trigger_attach_poll_func" after
 > attach failure. But I won't ask you to change it in this patch. I'll
 > send another.

Thanks for the review!

I noticed that issue too. I originally planned to fix both in the
same patch.

However, the triggered-event path ignores the return value of
iio_trigger_attach_poll_func(). Clearing pf->irq on attach failure
could therefore cause a subsequent detach to pass IRQ 0 to
iio_trigger_put_irq().

I think we need to fix the triggered-event error handling first.
That's why I left the attach error path out of this patch.

Thanks,
Chi-Wen

