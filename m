Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946578;
	b=yE6IG2MPwrENVn5f8R3ZSjFtY5f+cdA99QR3HvA6ehnu8ogVV0vGBq3TMzl344VDjrLt
	 ILuOB6YKVa7oSJnuCTrr4ztnvsxeGVd9/NZYnKnqfFlFTyEb8xTjam41uhzydAkjfnNmH
	 LpS1nC2B90DFf/yoSm0s/QMQy38Vax/ToEDlfqpWAIKMtzlUSSrlPy3Qu1MVNiE6BDEXf
	 9X1plmqAm1cfZNcLEy1u/wSf5SNUy5iBG8mPxl/+rzVG9RFkOIxsTN5YNIeOvc4AZbW2a
	 w7zkjvYXs3TlCSUPkX5fl2ZItDTZKx3wPxLfzqSVgT7CluzOYq5qIbb1WGG0YlHu0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
	b=uPe0rES1qtpm+M06E/cMZimjkSSRxiQLS3Tzbr/ieLQmq7gwv3S9E/bDk6uf/LYIh7AE
	 d011UmK1Q0pMHS+MThFngs0GHsB84t8HM95u3iRDVIylI9RifsTiJym2dsB5ao7VAXfJz
	 RykkudagEyaEiUPE1LtLROzUQUUSkBoIj7OAzJifD4YRiv7Ow8UkRXLiaIYevFMk5Q5mT
	 ycZwkBMqAe/cJGKktQubD5NiuOlmUxlv4BaOISQwPPRMUm+ZcJ+725YjRQoRjnjDm2WfJ
	 d2bJ4lhRvEMxcn/MJVFpnOXvODelfHLkW/U6Fv4C+OD0JgxeSaKDtUktCwFbwyj2PYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Qy4EPeLA;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92256606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92256606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Qy4EPeLA
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86653b3fa1aso307375a34.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946575; x=1798551375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
        b=Qy4EPeLAZTHyRifZwnoRGbF+6OYRTO08pE5Y72Dy0dfdJlwwDfEsFoAC3EXVf6aq+r
         j7XoJAVDvYVTO/580sK911PLUILccpDYgAd9XBxu6zJDCSX19Ma6Ct/rw7BOQ1vsRPB7
         aCmH12kWxZKJ6CaJPR277N0DfKBh+DuyJEohI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946575; x=1798551375;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
        b=vAPqcJZE+ABj9AN7dTlDIoZD9Tuq+P+jmIfQjc0ymVb7IDWAJoBFRMvfw+NhGZj/GE
         0bN5Yntza64MsATuJKrdBTuhpIL5GxvJoeeSLUEc4TB+J+e+STRR2neqxuSjA7ROj0ce
         NbQZ9Q1jXpQX1x7rhO7SlNo06C7e/ht2U4yUr+D09qMoEKHMyE9ZETD2c1NRadZ10wvt
         rZoCvjzT1yYjnwdsKE9VS4GPEv6f077oieMVFbtnlSeHiXWTOFQrmNhkSZuO1aOaYgVB
         9sIOsAq+kx1CUuV9k0gTOAIfwHCCEjiDdvUWOfQhAZ+AFE46j3Cm8dox6qKhM2PrcIR8
         BcJQ==
X-Forwarded-Encrypted: i=1; AL+hErF/adkTQY40jrKhZ6/ykUDA3XCoV12PJaaBkC3yozOz7lfstn2Ovf4Kgf3hxlcykeXyHhWF3R0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3wlDZ/TUdy4+Jvq/MCBzsUTwZFDY44UfYPiK7GqmcTwlE2sjd
	tI5aUOShpslGyBa1urkFsQv7wUIvTq41SUtRanU5LyywD19UEnQO2AOd7pBUu4krZQ==
X-Gm-Gg: AZFdTZe0UHlmxnGiToDJyUlXZWZa8qCqKZ6bFjeIrfbvoLnoS2GinhrClfwOOPCmX1T
	fJIo0FtBIqdrSv/xxo3/2n6YxRF4C5Ud8FV450ZYe2Bn//KnmHj3JSFLEu3WMjWgrGDSlVk5MeH
	wOOICAQ+FY9EqhT1daYDkoHUpQAiWT99pG3pXa08wvrKFQbm8ZnjgRb+bZsqqV/mWSbwKGm4mOE
	ez9IkcZXCcgizwcOk1l/UIy5edukP6eXmSGSLnpPZp61qTphyaTsTyO6iwQ3Rkp2djAO5jc5AAW
	bdRd0qvtNr6TxOAO/W0TzlGnaqemUM9Ve3dqdSTnkde+qu5iT0pwpIftNeMtp3YbTZT0++CsdYV
	SIvsrT0oAa8RXdFgdZIeowcIZGRnSX1T44DBMJoPpVzNrppQcTMhVm1gPd/UaFkE5aXWgpw0wuY
	J58cyh6ZgCUdMQA1gX+YHrz0XiqmfFIQ9UOeoo5MY30gSOmTlsha1RvZQl+L7lKWCSFZzGXRglX
	DApp/DewkKM2N5cthObyLZbdaLAOb+qbkYvPJ9Grs8f/fvtcKnqbFZgFJo3Arq2j/bBktDxYUNi
	wKscM4oKNRlffFCdNsPKsTriF67l6wXO/mMYPaEbBbq98sO1
X-Received: by 2002:a05:6830:2316:b0:863:588:fd47 with SMTP id 46e09a7af769-86684039ef3mr1599288a34.16.1797946575246;
        Tue, 22 Dec 2026 05:36:15 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm11571529a34.20.2026.12.22.05.36.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:36:14 -0800 (PST)
Message-ID: <c7250d0d-3867-4677-aa60-ca47ddfbf0cd@ieee.org>
Date: Tue, 22 Dec 2026 07:36:12 -0600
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
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: deebumg <d0b34y@gmail.com>, elder@kernel.org, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, stable@vger.kernel.org
References: <20261222085857.14297-1-d0b34y@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261222085857.14297-1-d0b34y@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 2:58 AM, deebumg wrote:
> ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
> and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
> assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
> always programmed as 0.
> 
> Use |= to combine the fields, as was done before the commit below.
> 
> The bug was found while reviewing output of a static analysis tool.
> An AI assistant was used to verify the bug and format the report.
> 
> Fixes: 62b9c009a862 ("net: ipa: define some more IPA register fields")
> Cc: stable@vger.kernel.org
> Signed-off-by: deebumg <d0b34y@gmail.com>

Do you have no other (Western) name?  The e-mail "d0b34y"
and the name "deebumg" aren't really similar and neither really
identifies who you are.

Otherwise, yes, I agree that this is indeed a bug, which was
introduced by commit 62b9c009a862.

Reviewed-by: Alex Elder <elder@riscstar.com>

> ---
>   I go by deebumg publicly: https://github.com/deebumg
>   drivers/net/ipa/ipa_main.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 14ac2d2faf7c..bf51f17bab86 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c
> @@ -317,7 +317,7 @@ ipa_hardware_config_qsb(struct ipa *ipa, const struct ipa_data *data)
>   		val |= reg_encode(reg, GEN_QMB_0_MAX_READS_BEATS,
>   				  data0->max_reads_beats);
>   	if (data->qsb_count > 1) {
> -		val = reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
> +		val |= reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
>   		if (ipa->version >= IPA_VERSION_4_0)
>   			val |= reg_encode(reg, GEN_QMB_1_MAX_READS_BEATS,
>   					  data1->max_reads_beats);

