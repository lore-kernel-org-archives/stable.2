Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592273;
	b=YCG4biLEpjKI/3rZq+dWAffubJRdHOzxbW5WbE3Mzti/WkbHC3mXVtliLWwXlSoW/47c
	 WAPzMOJNF4tBJgoP/Yxn1IvWJqg00yxdifiedE/PjBqRzW9oYcd/Vx4ujmxr3s0cMCOqB
	 naUgTb75RD9Voj6NGTm2MGsJqooeHAl9KYZ6yKMPOdIAA/+bxiNplVcO5kIl08WltnlDh
	 oXjWd0N3OMTRTCGxAuO0g7U1CZF4VfAVRiO5IOjtxzQ3Rkd2Z0K3C0ETXU5aMnxCODaKK
	 Ffic/YwSPt90kJZoXmGbC3bCnguGJnp6OJ1tpHmv/M9h0ZSvqLdJx9A1wx2EsMAQEcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
	b=ITeX7ONwD4yCC+M03pxgaowBLJDg+g2KC3iNWbA5gjF0jc2Do5p8Ln3Og0wDH6C1yvnc
	 vPDhd2Z5hqHgz5yXIUCErokY5OwsS7O0C5sJhgZqdoSWtSZiSOb8izMK0Q1ytIxDP+fqQ
	 AixQnit5cuFvuG+U7ZG8bb/+PooKV3nGq4k2iT9amgXY25Rs8FmqpxGF0u+cKb/qOvXp9
	 MsZz9eOiY1B4Fr/efIiaR53DAFJOg9cqfTFOVkDtYh+aMKdN4ErumlB5xbni8o6nlO3pE
	 mmFNkO5XqPiDClFnYSnaLCGBGwyLqCZJM+ynbdRaRH6yRZ0dQbujsbzm3qO+ZvqxBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB1E606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB1E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so13308115e9.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592272; x=1798197072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=yG94XJkLPPnL9NjYqK4NLPxYrejlgq1LGXU5iQNvouk86hZ+u8judnZtpW6oDwNrTl
         Qdwr2S8dz0QU4GJ3SKE57jfseoA18PvQ6u9lwTIkQAbJ2BKpcoeo2J35mtCxgoBwEg8C
         nfuvh53q/m/AvV0iuvB6Jw2jdyRcTZhhdjL31otm58qU6nGQtw4pFUfIciTG4Ujy1vPc
         QvdwgQ9lUhXXft+AaA/ulkGkb2179mZH1UnIyj5/9FR9UDn2056kL4Kr/p7rOJ/jft6f
         0io0KbSCZ4VKFWxA+q3lwmvuKrDgxTcagbDqCZdE9lFA2do7OAbephNxL23slMEE+a0k
         pAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592272; x=1798197072;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=LudMM2WzfFqr2romaPABjfRT3A0N571iKVnmTuqynG9n25xWqZ1OWi8suUElvso+xo
         w+8eURSW0aZ7UygiE161pcEUu5NSUmkAXlZiyISnexZZCuTFyXMj3XS12GDQfXgCNHW2
         q+UVGxjyTUolgyff17OV+Jn9f4+k2CHZWJlv7sW9sOMOEoZP1+5kDyTfLjIHt5VeAPo8
         XUUiOnzpJL6ZItq2zppy4IL0Jfml0WLC0Luo7j0LigombCdP7JHXPM7RxBkbcCVCDChz
         6oGjCzMb3bBEISvUaBQ7c+NOS59qwzyQK6dJaFNXvx5Ht4bhBxto9x73TZn3ncin5gXK
         Sg9Q==
X-Forwarded-Encrypted: i=1; AL+hErENDvmTTXIJeZmMpkcA/CMPEhaSHrXrMFVIIPpD5rjq7p8HcDeNPiEYxyUWJe9rPXDtXkGkNZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM98HI8wVVtUFuN7pD3+L+UNPep8gzWMYp2EJktbb4ps/62jJt
	VI4k4RxLB01jNpeUDaFXDoGctIt/HhIuf0unHtjgcOdxgQiL33T2Q+W4ETPFu1CEBUw=
X-Gm-Gg: AZFdTZdIiFfgdnRbXX+vdm1/IWJiL9HR165Edw4QE28rEq6a4UgzKbSKHsheazmFaNG
	YwQp8534QAdJl56gDb3ygEaHpwwg+NlVGPZr9Z39NihFJnFPFSHb3E4mK4dUEEIz2nFCguEuRLE
	Z43f+vMUpneVajjczVqI/GjdKSjv2O9GN3CxdtPsnOk0DYlZtvGay5JDVqXZR2jeqq/tFx4Bx1w
	SBS2YNtarbWqxhNzi0DYtHPLqggt3WK9vlA2smnQfQJCaGmWMAx5fXm5YebWOHOBYdWOG7dFr8F
	n/46cOTTehMOwR+closJYc/Xx4l2bzuW+Dxb5NtQJa0bTjIz/BUAX0aY0Z4zsmJhVS66RGsXAjf
	Lv4M9eZHboOCZH4TfKlj8XbbTsSoSpi9fYDFClkEHoLZJPjoNWaMC1KnEoVtUqcIzXjHOGXOA8U
	2U5NrUr5dONCVNPUXhLFeR16W1AEIpRYZ7n0isuOVdBTc9WHbSUGeoqSM0DYk55XLgnyUT/xZkC
	sKJhD3/msYG5DFssT3PXaZIsADS6L6gxHPFSMlHRIuwGrAixx7qwa9QfMA33BZV9NqVh5W3pti3
	KSbDOVopuRnMkPDsuY0OLOOt0MlTVereCfvqgWgl4shvSj8L6/0ozPnUmRTg3w==
X-Received: by 2002:a05:600c:a46:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bd9e0ad8bbmr84073835e9.5.1797592271518;
        Fri, 18 Dec 2026 03:11:11 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm14897079f8f.15.2026.12.18.03.11.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:11:09 -0800 (PST)
Message-ID: <7459fb78-5e65-4316-bc62-2d327763190e@linaro.org>
Date: Fri, 18 Dec 2026 11:11:08 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Depeng Shao <quic_depengs@quicinc.com>,
 Robert Foss <rfoss@kernel.org>,
 Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> Hit the following crash during stream-off:
> 
> Call trace:
>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>   camss_buf_done+0x48/0x60 [qcom_camss]
>   csid_isr+0x230/0x4e8 [qcom_camss]
>   __handle_irq_event_percpu+0x68/0x2a0
>   handle_irq_event+0x4c/0xc0
>   handle_fasteoi_irq+0xfc/0x1a8
>   handle_irq_desc+0x3c/0x68
>   generic_handle_domain_irq+0x24/0x40
>   gic_handle_irq+0x54/0x140
>   call_on_irq_stack+0x30/0x48
>   do_interrupt_handler+0x88/0x98
>   el1_interrupt+0x38/0x60
>   el1h_64_irq_handler+0x18/0x30
>   el1h_64_irq+0x70/0x78
>   cpuidle_enter_state+0x294/0x518 (P)
>   cpuidle_enter+0x3c/0x60
>   do_idle+0x158/0x2c0
>   cpu_startup_entry+0x3c/0x50
>   rest_init+0xf0/0x100
>   start_kernel+0x7c4/0x7d0
>   __primary_switched+0x88/0x98
> 
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Good work.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
