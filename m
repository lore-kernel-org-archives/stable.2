Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565766;
	b=QAzAxs00K2KEMc2cWQjeTSadB/J8O5R/UUpeeSuZrSV+RmmaiNw4mfxfS5jKMaH4I2hX
	 KUXO9/gwsvPA8k9x1Ii0+yZfthW8VmfNJs62RVzWiE55wWaNj+qw4tETpZlVylP0K9ZcU
	 vyqQ8JHLp2ejn9Ln7OJxTmINQMHPUgAusoYFAJOqqcpbWSP0+0wvc2KiEQxB3gu8zaHqo
	 QkyYrd4uroNyi0Vz3Zx8f23+C8C+tK2t6yruw/AdSxHahdKtLBuRBi1qxlud5UQpzp8EW
	 y2SVlNIE2Lik4BswZm/Czhb6EYUtMyXCLrtwzxFjnWf8wl0uPib62wEQ/6bDasgF4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
	b=sQdT13BJSP1EmIbLf6H1Efh4l7q9KmmYiVpfmj9y7c3SLgfzqB5+776X1SYn7wNMW1OQ
	 yMz6ZxD3KtnsJyVCeN5KbDbJVa6igTmxii9re3LXbBWz4jSm40cKOmoWUSXLpURXT8V7C
	 KeeGqw4gyflOrBi88lxp98ZzHFEVlyKJEZCjyhHQlaAztDRe4J7Vbk47BVy2eF3nXeCYv
	 MhWJznAVkzV3iDthDiVT1PfMANBy4yfQH/HbGbOhutfpDluFe+oaN6/O2gD9aDi5llxZ4
	 NYPWkW0nevbU8fzrcfJ0m0xOjrm2YS1M9buPlSYyP8iBs9ZaIwsjzOBnPTbMX6uXXOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2CC606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DuzrmLS7
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so948596a91.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565766; x=1798170566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=DuzrmLS7C3BoJjvIvDE0zHKdCZ42oEIqnsUVnlPbzVeiFQvE3MUYIiBicGfqAsw4yI
         jBkxaIX/rjnFlF9sqteaJocWELG6XqE671vCXP9qgafu8Ht47fvAoeMSJ4DOPU4lcnrX
         dm6WSEjnfp6uErJ1A/ySGY0ftj6utRSVk2TX+vU61hCgjqDDRbS8I8fbzySm0Cxs0OZy
         goP2MkzjDikxnyd4IIxWN/fPiGgX416ooKRXH7wvKKKvHoL832ANVWkYuVs+KyxMC7gm
         PxNvefPW4l+3EFEpRd2WIdWBAk1A1Wb8zl38dTpObqH75BXq/sYAqQSrGRvaYbdl52mZ
         LZiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565766; x=1798170566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IzRrhCV+dliAvIfEyLMucr+B7Ju6aPjML8dPC30oAHo=;
        b=SiGUIQQUJSTK7JHHD1yMtW3wmNNUjHlN8pYH/D/WiM9FZ4HrA/iIgPJt4S/mSx9yWx
         jwpVg+b8ih3aRiZeBBbxHbDuwCiI7LxQQK9Eg9Ep7/0x1HoGzIIrVTHvUfVMWgiehnJg
         c7hSlWI6n6n29Khqbpt22YGBqjDOjp7b4WAg26rYK9U2v2hAePcbe7sk6bnJE5OxNxxv
         wmH/RIbdRVXuBbEnFrZ+BmiJVgxj43ZXGrDwTtKls6c7/DpLzp53uqaXbY3QcSe5sogq
         avwEa9TuSqTCNFQVTIVddl6Z1YYGhxSrarILqQSpXsZtKVstWM3JWHSIjDWEuLQaoABJ
         VeHg==
X-Forwarded-Encrypted: i=1; AL+hErF12AcgOnWJhoWfENidfJ51eNHjGUUAkNGcTSkf2yq9OZxASUckDzMPmEV0Hl7J3vV4dNBl9L8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwbvzFrXpiH2sO4B7egOFgEqvxZ4aQ9lC6QoxJQElJ79P9Marz
	nlVVnO5HbSFmj/p/sOtXBwpOaitati5g3zwT95+D0WchuvaEHWmHeTRm
X-Gm-Gg: AZFdTZcdUZGmB03LeY+V37pkpXzvlU3OpOptuw47/ooU67uvEkOmnC0akCGAuPtmsWT
	BEE3rZuBjkScQdyJYEPOvlL9A5KDgHASla1jVt0KpXPw5nQg096xkxKGMtdQrFfyj7gqeXbTg/X
	pSNZGMXSqxXWsMH/5eLV7OGBdg7Y6bHbsfi41Im9gTg74fRMmcJlI4N6kZXdIAFm+uIvp+l2l/C
	Pz0rBbSipSYsjpnoZ0Qv/3C274568H1qzbI8e2dvdWBMzIcQMZViWwnErt/5Qx4UL0Yo/RYuOIq
	/qVYxy0vGePZkRXQUXP+/TXw73Ews1iwR+c3lPrYcCA2PBFl759luzoRyERaJq/IkYCXrLQj6po
	IdT4tfUO+6EI/iF9lxklxb1MHQmwBKSBt5Z0ZPcS3VQPZVNFeWX33cGgwN2ERn+QGB0oiuXPYYv
	KUxepkewCx+34o3ewppzrprEJQX0aE5XHiwP/P6WBNi7wEd7T+kmFhNUv028pl/KwPfw/vg+6T/
	dqJcnemqAulyXIv71QkRkq5WwhQ8FRhCZOsub6fgKYTITOBLe2WcBcDQ28T9O38rLE73gUkeq73
	FOIMyjNZBXyZdVyHX0oYoH4Vsb5KYVJAujO5q6T9OvPuUig6e1hf/+U93zmAikLflNqI0bvahcx
	JmaMHFKxbX4fIi9jXrXcBhKBMMkUeJQ==
X-Received: by 2002:a17:90b:4a49:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b98f6bbf05mr777317a91.51.1797565765689;
        Thu, 17 Dec 2026 19:49:25 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm19330236a91.14.2026.12.17.19.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:49:24 -0800 (PST)
Message-ID: <def78d80-be28-496c-85df-ec9c25c99b42@gmail.com>
Date: Fri, 18 Dec 2026 09:19:20 +0530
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
 <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:44, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - pas->mem_reloc and stored in a
>> 32 bit signed int, while da and pas->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> pas->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < pas->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > pas->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/
> 
> Konrad

Looks like I missed that. I'll withdraw this patch.
