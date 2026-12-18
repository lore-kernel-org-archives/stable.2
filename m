Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565665;
	b=spAYiw/6Pk9sPWIXlsOV69UrDL+ERLXHuCCeMCqq7/fveHIBmZSq17MBYEn2TrwR5/Wn
	 L9sJXvf9j3YBcbcR8jzJbXKDsDVJCHQIdwg0HVf18jO7+JYFxHFHXXh988qykweffkVQM
	 f90W5YDCc5pLc1sqwb2p+RDWEdLwfSALSQDXOEM2mIdIS8U3p7b8mMX4DNep+gyPIXpOP
	 eTEKM52iyniIvbF9Ap/w8//Q8Z3pG7XYTA3AQe88xRIHcIA7KCiFeVrIwPBFF+1sYTzQg
	 /H1IazNOLBsq/Lxu8rqtZW3nGO2/ZyYGTk6wl74N5LnkYvPu8WIYQ2+QBpQQVH83kTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
	b=M5PvUhWhCqlzxmw7Xnlga/DthAew/tBSw0QS1mFLXCuhevmOepLEp6zCY1qn4IwZ/wTK
	 9GToxLn7aqVYbsyTCKHt1LR7l632Rua2dUq8CVvqSEyE+uksUXA+5QjTse/6+Wuf0WmWU
	 WDfEoKnQR8uwx6jJQEYurjZnVA3MFnqXzA3/ggoXxNrn3NYOrqtsgdo7GqDvULQ1I/PPc
	 YnD+DbkaFpyqR6p93J/BgfWx0ZX5K8Owrg/AlbVNj0aRrSFcW6aDzY9a1WdWKX1Q1QyF4
	 OqoKioorBpU3yG9Ie1XsYRC1nCQu7HCR/miaGr4/KZwWx6PgRbySbYy4dRRXi9/6tzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8B8606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8B8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mV99GlzM
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b324c772so849148a12.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797565664; x=1798170464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=mV99GlzMW1C7lzvGWOp9NNj81CiW3Zy3zQly44A6UMmolkWsMcDaxjfB6n+W/OMaaP
         XUfo7hOOyDOBgHbeBlIyU6ysD92pChTeUR/ReJsL/N6r/8dS4uh5CZ9hV8nr4TsbgOQz
         l9bXVh0GCLRvGCHOjS1r2vRQ2CDi0LulGu3/x2+N8msS5S2o56XuoAF3XNYi1fiNZr8q
         /yFC2h3w2N9BSk2XvpW8XBZ+4xPsb5PNUg6yfPEAmNWVGn7GN7O14hBDeVVib/vVDb12
         ZiQjb/L02o4Baz/6a4yzblDro7xvbtIH44gPqHVPfVfYezzJfnC1ThMFzwocEyRgU6sf
         9bxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565664; x=1798170464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiPfLfh/V7ACo3idBUkvBqpTY+fQI4LR9ksj45PN1l0=;
        b=U4Wjk47DoXtFBcdEvPAWwTMvemsIQSEtU/GnNTKRcLV3n1u4jAI5eNaRIPFc1o5iEo
         0ZlN+VuHnfE82dZvmARx9BTfUpUl2KRw8e2aY9RVLEDYCmEY1V7yLhHZh103bElsDyoL
         8osdZYaoVDj5PSaWOUsd1pRVs5QjSrBUS/AjMwflErboUmDbgHWQR/EYwnipwnrlgAQK
         C65Gv43yMtKYSn2T83Kg06wHEV+9kzUga4jkR5fr8qUg14XMsQ6BYUy6oLC0k1xYDEU4
         jHKx0cAlzsX/ACWdQxcTSEeGbSwLL4HU1MXvv/mE3oiRH26CNYcdLIzcDTMTINd7/ymP
         tm+g==
X-Forwarded-Encrypted: i=1; AL+hErE6ibkgi/3vrB0GM5CZWLI8LKQHKUsURxrwYvTsGrhi1nBwUYEuPVsy5CGUubpfi87UhPg9It8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJglYzBt+puWXvhuthHkSB1FYkPRFTXx5YE25/xTL3o8pnOinL
	lrKddoC6BVBGmrh7buWHboCZ5Lobx9g9mDOZqqppJKo6Zu/4eQ7cd6ujRZKP9Sh+
X-Gm-Gg: AZFdTZfPHDw4pOU6PFE7u5Ygt04htP8dDRsP5H4SRDOBT/nlvgdgWsmYrrOD6Ckc/m1
	IPD0xLTat2bAkI6RUSRHck3xRm8QnpqjI0K/CGQ5TzpH7tDNAsiPyn3WjwZfz5kh2KlQ6RJyv4u
	b83VpfgIsZMeXHYRBnPFX7q9uoK3rp7CA7H2Q7rQ8I741UzH15o1z6luBlfTNcEb+fiQUkjpKno
	j/q2TyngCOfJuwx743Y9njRHQs+LPmOUCddgNjtu/mqcim+ma+BVajSWw9NE9otG8S6Yt/p6oQf
	5BwDVy58YnpwQfdgKJu78MshkVQy+9aE2Uu7Yia9+Y/50tMCYqxvCMDrnW8MjC9tAScApZjJqmG
	dHLEHZINr6kaUr//l1l7hp4A3Cd/YR519kzrooC8ocp8XFv43JLZbAYGYpT0AkrTYkfWbnKuWe+
	0XwlCCmiEywhOqjgkl78+zC1Ui8yjiEJixRTvPXe0DAlon0uI91vjIxK3Vs2oQ+IMwLDzphAadf
	JfdQKWZZynL5Xk7h2TG3ekEPcaR9tMORSrABNHPb2M6LPn+QHFFF9yp1eFKNFbIWHPUzS8Q7u2g
	NcaVdZtiy3hZW/6UEkrDZSSFAZtcB7stSTQ2rkNz8T7+D74AoVwYWyc2JBHoljTngD6dwWbxhvX
	aO5e42s7uA8EyAzNHwqh6AraWUMeEIg==
X-Received: by 2002:a05:6a21:e113:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-429e97a9c16mr4334241637.53.1797565663883;
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Received: from ?IPV6:2405:201:d028:10ff:4562:5d08:cd88:4829? ([2405:201:d028:10ff:4562:5d08:cd88:4829])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm7719898a12.1.2026.12.17.19.47.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 19:47:43 -0800 (PST)
Message-ID: <fa611159-c848-4185-a729-47b57ef9eef9@gmail.com>
Date: Fri, 18 Dec 2026 09:17:38 +0530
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
Subject: Re: [PATCH 1/4] remoteproc: qcom: Fix bounds check in adsp_da_to_va()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
 mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
 quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-2-atul.akella@gmail.com>
 <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Language: en-US
From: Atul Akella <atul.akella@gmail.com>
In-Reply-To: <b5def3bd-4028-4758-bce1-f619ff8fe922@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09-12-2026 21:43, Konrad Dybcio wrote:
> On 11/6/26 7:43 PM, Atul Akella wrote:
>> offset is calculated as da - adsp->mem_reloc and stored in a
>> 32 bit signed int, while da and adsp->mem_reloc are both u64.
>> For a sufficiently small da, the 64bit difference is truncated
>> into the 32 bit int, bypassing the offset < 0 underflow check
>> with a small positive value. Additionally, offset + len >
>> adsp->mem_size can itself overflow when offset and len are both
>> large, providing a second bypass.
>>
>> da and len come from firmware's ELF program headers via
>> rproc_da_to_va(), and the result is used by the ELF loader
>> to write firmware segments, so a malformed firmware image can
>> cause writes outside the carveout.
>>
>> Rewrite the bounds check entirely in u64 arithmetic. Reject
>> underflow before computing offset (da < adsp->mem_reloc).
>> Replace the addition based overflow check with a
>> subtraction based one (len > adsp->mem_size - offset) so no
>> intermediate sum can wrap.
>>
>> Fixes: dc160e449122 ("remoteproc: qcom: Introduce Non-PAS ADSP PIL driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Atul Akella <atul.akella@gmail.com>
>> ---
> 
> https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-2-f19b4b947bba@oss.qualcomm.com/

Looks like I missed that. I'll withdraw this patch to avoid duplication.
