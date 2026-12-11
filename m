Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949051;
	b=yS3qjo5Oror6/nZ8DHkbimuUWtcaOwD4XRmKfDAUo2GhRbyaixotBQVpuNoHKVWIBJnr
	 hO0pM4e14XhHBHOGGsPrYmVUdxUOP3xurs2deq/7t80kputso0joQKYLfmljgZVjz+3Jl
	 LQfvq7zgCs/cEWn0NX5squVkywgxTB2e/iBp78uifomJ8GqqBSpUqo2eyHGO8jECNBAFk
	 X99t73d5NCjuXKogZuYF7ccSMbAlMr+QmjZ5gLYp1bRSLh8SwOQbKIsis5kwen3ztMUwA
	 bQ5FwHi3HKlskmp00rnP+G23YhxqlyWbJj95CLQuhiCTcueeil6jBhx99s3A2Sbjlsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
	b=CQS1IxlUq9kuuws1ngCkkloFa0w8FGvd1PKTJ+51fBLysWkfXVCTHjH8fQY20rFS6qBf
	 1NsanCgMSKfoy6+c9RCuPAgN1VMldwkRGbT2x0x/KqSBzvzCXEMlc52qsRg6rHePLgpj/
	 9VB/S6P8t+G4DhrOIDQ5SPHbv//62cnb1dY3uTSMp8RMycNDauG+ouWzN3TLX/u7aB4lE
	 xb/+EsEe2UHGaGCaNQrRIJ12svxd2/iXLxTeddj7IT0FUiMVcGsS2TO0S1IUdi4Qkll1X
	 2ttQRpROro/bqY0jdV2Of7swkA9c+1/+CoP2Wx4R4bokusUePp+M8UHWQyENdP/UEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9739606A329
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9739606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djYtzq+P
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so3169705e9.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949049; x=1797553849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=djYtzq+PMg1E8sb2FF4MoGzg2GVqu+ZxM7FMRTr7sBnOVMzFuCNdaRnQNGsv02/Y47
         4yVuXnxWgR84x0DxAJkceq/jY74nDC0lz5nOr3+L444GC/RV/cWYpZHgJ6FP0WwH4H8J
         08zyXfaXxuD4aN87ZJEJ6Ml55B0EAb9PcvkLXLSSJ2qxPjnFcSstZq4D3HZpFZt3UVb3
         9j7NqSG3mv2fbp3PX6maeS4UTHhz3qBXXRLUfBqUOQBS2ym9raR88BsvUhRWhnoGhM2T
         8cHD/Mw3J9Qr7JcAqCDmBFm8jQ5aDk3IwuMkdW3pGwXFodf+WkKnadi7gfhUCtPo7CuL
         LFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949049; x=1797553849;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weM/914c6nGU+GkH7/zj0Yxs4Or3pvWd3Li2BD2TWp8=;
        b=tqnBmR6NA4v50jaCK09O1o+iNGSSDHkAlJkvrEmnHFvJOc4Jq9zU90PvUCFN4vnEW/
         Q0NZT+hjqd/uLzjaDfBw7DWgMNrDF+D3GGp6FUoGEI0yRH9kkkxelpGi0Fz5DSijanK9
         2Gh+zTkqwtNyts1+CxOo6qJ9qXs3TBtbfdUTdYwCnIclXW9gMokfKFyThw23Ohytz841
         ZSsd1ibSTo1ckaJtbF1TeU5V0NrBhjrmjd6t08rmcdcWF0hS74HrNLJIsfB32XcpYgFJ
         4sFogVDk5oUairMS1f1Zq0EGONjcpkiAR2sSORF9LMRJ6qhtP74/ssAqaPVh44vGuGvE
         X0nA==
X-Forwarded-Encrypted: i=1; AL+hErFvy+FlIu2HU6y+0qXmd+aSdUnSrTD2UCJvr0gLneokMS8BrwtAHHYHXQbi6wE+jzxVGbtzDB4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3LSCLgiVtaoenXeFO9y8yPY907GilSe2PgYicszFoJzWd1G9Y
	/7s+ngd6gLR9C8Zq4zv6vJhe3B1InW0imLMNOVTRxHBS1pTQejM+KW0lzAp9xjknflY=
X-Gm-Gg: AZFdTZfyVbqql0ig3OPFSJviRqyaoNjo56czz8wngTTtEKxMP/0LZQLL8LQp+ujwyDO
	Pt7qL1QN89FEl+5MZR0HIGDobSgk060sakd9YIs12AhOyoAOLloVBHthp/sMmAJTeMAXfsbgKy+
	yBn2Ua7FEZffJwMeqJ5GoHPLZwHPV7rWlHd8vAA93i9uZ3IsRUdoYveqUYUR+pUr5434ukoWqnM
	wi9D0xme6rMyt3sjBWjQuHurMSWpPmRUQYkPoOkozOIe4rOHHsYN2c57czNXa0IGVRNZ52ezRRb
	y7Su/aJXCjEI6G92wywVzPrl16dmLvlGLWevvIxCpm8SvG6HObwkQfRIprsDmDR94mucqfH9bJ0
	rF6yCogxQ8enhZGUUlxbDA+J6svxD6Pm+qzYNQM1BPmAVMNNYmgZ0prtDTzIrL+FwtnAN4mI5ZZ
	i95nzvtn5OfRJFE3oKtW+/cb9IdYGJUR3mWt079fCaiSAwliEsZg1R6nHPvski6gKng6a79zpu3
	7Ggeha5IaJXSJPQPVDeJGTGBNhcfJSw28fJyyR/wFJKurDtCFjLFYvvauQDZFX+5WjAF4IP4yeg
	sE8O878Aw522tj5bpSPGPYEa1IPpJQXdEb/JAa0iKuxSnrPXagoxx8n5DoZhkw==
X-Received: by 2002:a05:600c:5486:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc27a34021mr17016715e9.20.1796949049315;
        Thu, 10 Dec 2026 16:30:49 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1808097f8f.16.2026.12.10.16.30.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:30:48 -0800 (PST)
Message-ID: <b0b65929-7c1e-44c6-ad13-80ac64719c55@linaro.org>
Date: Fri, 11 Dec 2026 00:30:47 +0000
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
Subject: Re: [PATCH 2/4] media: iris: Fix NULL dereference and leaks in the
 iris_open error handling
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-2-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> The decoder instance init uses the format structures right after
> allocating them, without checking for NULL, so a failed allocation
> crashes when a decoder node is opened. The open error paths also leak
> memory. If the instance init fails after the formats were allocated,
> they are not freed. If adding the session fails, the control handler is
> not freed.

Break up your NULL pointer checks and your error path fixes. Also nice 
catch on the free() of NULL can't believe that code slipped in.

---
bod
