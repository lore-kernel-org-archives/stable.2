Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246034;
	b=4INOo43W1WbmJZMldvx5WYF4nJAx9EsqReEWxYZYH8EP4PaIZE9cCdULRGfnBiMhSnhp
	 wWzWJkPxc6dBEZn3YXwcCyE5WecZVGda/lgmue2PWeIOWpE+JujeBk0WVNxdBMIRqSL6g
	 6mSksL8bLxesVMF158wQtN89+Tyrgian4+bMX6d9TRv9r9+CSLe65k/kFhJUrBm4Y+k2k
	 6F3SUhH7Z1IjYeUM8+xHJieFpR/rHaiVW7fqtzZgzi8i1v4eNpIVagFwJUAPktXcRYYLZ
	 N23bFcmiKGYHEDvkP1dEjadAiYwzaEK8ER1gQMDiGZSB4wPr572BC0LUBSfAhuUW6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
	b=Io4YNVliHdWsmVjG7iM52UDB+uyfyThkQh7cRSPG5Kk0s8PQAWEq6UF4/IfFoMhBTA+3
	 TqyqShwm54YoRqBEH/VdF76hx+fDoliSqjq1qVClOFKUpKNOn97oWrGas5PTTSFFb3uLq
	 ne3QhxIwiAOI3jaQwLquk/y98p3qEkU/tOVEGs2HNNnVC6GbitBkH7601X3Q0KwiD8FXj
	 5760sseCEJggoWMjmhXN4if9Gkxthky3FRD5Dk6+GRgtMl6tjzMbp6WpY1p8NjrhtHqY9
	 Bbc7+o/VLJIqB4RSZLLXRhlyoclKFPOf8xCapi8jmmbiJk2OvJFtGWOrjSjt5OvUN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L4vXLxKS;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54795606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54795606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L4vXLxKS
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55ca0025c1so580855866b.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246032; x=1797850832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=L4vXLxKSYWNTQb0tb0i219zobAbD9b0rLQDiD2CNbVqxGMdkuBOIW1FP424yGrWaaX
         UJ78VQowrrFL8Z1cicYMarbdaHSa6MUdgTbvILzi50fs5vMRSNiVc6T6Uu3LOsC/LTiF
         cDQvtBCOQnyuZHDeL+jZcLfg1OoHPB1PCXUZ/9QQS5QW8zEbYQ2gP98acTtkzzgGpPYf
         n2CazG0fd6wGzH8/JX0f/6FDj3SZGFEOuD2RBQXed7+NmScOH0F/+TgvOw45Ilxg2Kzi
         ub5bp4zl9Fjs0o1JY0hZCntb3dAdJZf6iJe4aWl3FxaCR1K/TBHcQZNI/1ptDJW5y2Yq
         e93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246032; x=1797850832;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GyjC47CPsDKzttbLwCs5hg01wGI7TwMFUBMxDgpdm8=;
        b=MYZbymHu9mpNn2d2CNQXYNwleNNLg93bEeOxJrzqWyKNn/DfLbI2U/QKbgLXtfzBKm
         J3/+cit51jXh5VZpeGOe+bGeaKBFekIw2Brs+sigBm0IknlPkAsQmD2pEMJtmWMtOA0K
         yrBDMzV4Pwjcyk+/SSgrvZ3oP2a0L8MFCrZQnarROhCN4ag90r1Ig4nrasxwMjdRbHRP
         1hx6yaPyz6KnfbpgUEis9OOBX3ydIRBSHEdVia/PQGSihkDb1F8XG+9UzltsyCbiMuBN
         E8SwSpzvZkUDB4yQQnv2TIdkJK/H2sjR8+UQmUk1DIJh99diMUiVbn6HQKBFGx5ZYR0W
         ZOHQ==
X-Forwarded-Encrypted: i=1; AL+hErGiYjpAnFU0L/dXP860bjflYwcRY1Ol3ecSqzi3ui0gNvDeHNYmqRube+k/za3KkLsYIlnmEow=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqmRpKhwbdwtcO8AA1chehmj89aDRISzsphmSeKTJI2rkkVvuS
	ONG71yxZk3GlGHDwqIYOQ2xCH4UHJU/c05Y5ry6y4ZanKx+2tsCKECjB62TwVDm03ks=
X-Gm-Gg: AZFdTZfqafrCaVIEfDqYKisCF4UOGYpP8MKidAamvcWrTe1BfZqowojmFod7ZUqjX+C
	K2rBbpL9DxVLt68bf8J/Mo8pBXNtR/s4FZV63lBNIWW6b/qT64ViI2TyXbX27D4BtlKO5vpgzaI
	W30Q5DHV2y0khaz8mgTuen42ZYx5FkzY7yZN0dWssPo+esNjFxjHHwxwU9QYyT0vDSyzD7JWujF
	W0yqJ/H9rW9hGk5LosA0e6lLttr47h4fFH0Z1Xi4ivWdXDgET1jg+ITNg/bnpYP21HCygTzJaj1
	0PQAjc+YyabkBHKU7T3/cQm9j4/VxvVc1TBYSkBAuscKh2/FKtyUEsF9RrRLz2T19DSWeCbjBZs
	XBnDo0SKK4AGB8TNAo2nJy3LxoWT351wqOiPNpO+4/fs1tdvI3A3GPC+dOq5oGYe9U+cbjbUuhT
	5qMBLOpThtjtq/cIy08SzimYqC0aiY8gyZdwnP78Z8yFmMhBm+hKxv4mVKKbuecWN6F79847dob
	5y5GXfI+vRgyd6AA4FGzOTKD2yJLdD3rv5Mv38C4uYOefZ//tfOQYV7Q69V09JU4xhr5/pn5muC
	eSMnpuKIkJVnICCgThMfDCdJzxheGucE6jF+WIua7Bh2GqwPgQ/Rdt9iKRERycg=
X-Received: by 2002:a17:907:7b86:b0:c51:268c:a129 with SMTP id a640c23a62f3a-c55f3981842mr367042366b.25.1797246032482;
        Mon, 14 Dec 2026 03:00:32 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm162881866b.7.2026.12.14.03.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:31 -0800 (PST)
Message-ID: <fc9f15e3-8167-41c7-aba9-1ebc4aa7e9bf@linaro.org>
Date: Mon, 14 Dec 2026 11:00:28 +0000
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
Subject: Re: [PATCH 4/4] media: qcom: iris: Fix DCI-P3 color primaries mapping
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <v9_cNFWcijA9fOdmCQdSkYWFoERxYdDDhW6efuYEe5AkZ2wBtBZEOPTBEKOIo7w6sp36to1uL7Y_Few8T2x5Qg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-4-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_hfi_get_v4l2_color_primaries() maps HFI primary values to V4L2
> colorspace constants, but the DCI-P3 branch swapped the case and return
> values, matching V4L2_COLORSPACE_DCI_P3 and returning
> HFI_PRIMARIES_SMPTE_RP431_2.
> 
> Match HFI_PRIMARIES_SMPTE_RP431_2 and return V4L2_COLORSPACE_DCI_P3.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index 8c8f5c34a..36a66335c 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -27,8 +27,8 @@ u32 iris_hfi_get_v4l2_color_primaries(u32 hfi_primaries)
>   		return V4L2_COLORSPACE_SMPTE240M;
>   	case HFI_PRIMARIES_BT2020:
>   		return V4L2_COLORSPACE_BT2020;
> -	case V4L2_COLORSPACE_DCI_P3:
> -		return HFI_PRIMARIES_SMPTE_RP431_2;
> +	case HFI_PRIMARIES_SMPTE_RP431_2:
> +		return V4L2_COLORSPACE_DCI_P3;Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

