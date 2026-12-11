Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947996;
	b=wG6B0yjkTzJ4+op2XHUFciOez/bQVwWGD6vNmt8SZ1ngAOhgMFg7no+/x6x1cIQzatnZ
	 73ndYpdv347gjg6ERxWGKaZSb/+Cilku9KBKxldCcHfCKe4IL5AVeZviTSyGsDE8gHHAy
	 LwN9k2xjt2YUiEsZ8ixGxM4mqeLEYMdqkm/WuJMbUfQpRUGu7lJ2Z9lDgVJ6kM0IHrA9/
	 +2dIJjE6JMa50gAyvAyIOykQBA5z5VHA9IvB/CjirQSDrUL5b+aia4SDsh40j2aotSs0y
	 FbutPVtSezOxgKCBTqVUyRBP8qTWMovNYXKZ8Cwj11aQrjnCkIIRZtNQI4M8iXjOR+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
	b=LaMfmWD3YoCgu1XKepBYIWIipb47UMSUs5H+oilWhZwrLMe3Pg8gWa3d2NsGJX/t5Sx8
	 1+MIO3104m6aSiIydvc868+QahBbf78oS7KtJRVtApCbMfJ26dUP4AtjmYziyMRVr9Iwb
	 Sn7B+B3qNXXsLwoWl1JfOLibR0WOVDzOE4DFkA9hex7Zshi9aWlyr99QAr0S+E7wOK9Tz
	 UmjJZvH+nragt6JsE/Lr+0FPzRInXA48MhF74hdTxYaX8YKQ475NQUQMSONSWVRShsPvo
	 hlMBWd9Gd3q8TIxgq3n8/qCK63G5IZRSTGeAsXXEQ9XBcUboa0oS7vtdwjbucip4v8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009FC606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rDEk2NxO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2275e4a0so2827835e9.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796947994; x=1797552794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=rDEk2NxOvPqVtfUYhrWG3QmXtEkUtSVupaNjA7kMk6kTta8cfyCYzT6uN9awXo4R2x
         G1Q37Qo+3G//DriCrXUTUjoIzIohY8S9dZtJgXKjU5R/AYCm8ETfgIYQZCUyaDPKqPCC
         Cxlx+o9kG7FKNb2lk7ZJkW2WVj/jW8cMij0FDwYBXU+0F53hNx565DXCgs+mXiWJb4w5
         ZiclbMTzdfpYseDai784Uw9BgXOaMZIvwt+o46bKHBN14ny1gZUaRzkKR0rDKc9b+lMU
         /FqGo7qkTT4O943CJBIiFW+iZKn//hMXTVAEQ9e+BjoVXS5iTJ2hC/K9oBTT5CXCCtmo
         YQvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947994; x=1797552794;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3EMljzbK19GuyOU/3b3tYw9sEjECM3HHLqOzwQA+h/A=;
        b=1WSOf1wnSh9ubWZ+ANtsFTCePSGadc8StI29afMVyOA99HOUHNzJC6rKzJ7A7mCiUR
         Vc26uCQHOJOTA4bngLr/H9DjL5zt7DIrSC7nm1SEl0gU8OAIPQiDW3fLbiRx2rKHTOea
         4VqR8WUOcJ8OpQyNyG133wB2zr8itG8YUYPgY3SA2sJuqKA+OTgMEVGjwczroPH3URBl
         mLfDnElgtlpvBnxd4w2hMJOd5QcLrbQPr4+M8s1NuOnt01hcATRkoETsukeLy37TiUX7
         /C+kcGUpmR89hXqnNxV1E53MuEIxNbsHLGzeXPp1kdFBSNDN1bu7dxcVnPxzpM24OZIt
         OB3g==
X-Forwarded-Encrypted: i=1; AL+hErGsLuWfX7DkhfF5fFuNY0yUpBkPFazziN3AbMGsmPgTUgqBGhUW+GR3lLV4oGNeMJpYZ8wT0ao=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9y1MG79fzf4oWKe/jmcxYEpCYCoFvs4EYrvtYEoDrTMy1pAkT
	/kpftTArgKWldmjVxWCYTM5aVNqb9bJqeeJq+DS5gh5DZZoKiqmH3G9XubiIy+dYybI=
X-Gm-Gg: AZFdTZdYaSbzKKntKWpbFB7Sj9GZhAKfAVKUFA2npF6GVDXbN1YoL/9vVaI5eaxf8tg
	eabHmOmkEuALR2HRDx3EkAFMVUW0a/ZuX+DCHGFJPx/1PM+/zPnjUn2YbCrW70/XkXO39GC6EWX
	ErR8ZBM35H1CAoB5wnsxfzdLuCKmwhcjcf1ugmfwehRXn8jUwsISUsBBQ522J3ZbxHSXnz8jMw6
	fnz6ghIcR0tH0eD3p7nonseQTAmtX/OpCptTb66HzmrKokQrl9NbITh1Gk1ZBt+Tz72CJIl9amw
	gjX0wcIjbCtOopMhHNSZnp4lQ/9fyCG9UjpHVEEJ+enEmUlVU+LjgpP7f3EqhNjIerXDMfI0Sh9
	7/prX+Byz4Svonq//g+kWMtQXrs+dE36SYwXvd17wPoHxHLK8CraLa+Q8zwPpT8NKVB7Tavco2H
	PyD/oXH+XjZRKewZq8gfza1+wp8nzSMt6GgSN4QJSWmF6WPmufFViVCJknxz96HKwqVMXcx2YvN
	UlAqYPyYkcv5T/ByFAXqd32Xz7bniah7uIiY/534IWbxXhg/YeP/D2xCfWjs6CGBc9xViza3O3Z
	EPH9sBJ54x/VmfD8BnN1bbKACRD/Pll/T4w0JfXh
X-Received: by 2002:a05:600c:4f15:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bc279f9bf9mr16466205e9.8.1796947994170;
        Thu, 10 Dec 2026 16:13:14 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm5585895e9.14.2026.12.10.16.13.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:13:13 -0800 (PST)
Message-ID: <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
Date: Fri, 11 Dec 2026 00:13:12 +0000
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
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
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> If the firmware does not report ready in time, core init returns an
> error but leaves the core powered, with the firmware loaded and the
> queues allocated, and the state set to error. The next open only resets
> the state, and the one after that repeats the whole initialisation on
> top of the old one. The queue DMA buffers are leaked, clocks and power
> domains are enabled twice, and the firmware is loaded again while it is
> still running.
> 
> Deinitialise the core when the wait fails, so that the next open starts
> from a clean state.
> 
> Cc: stable@vger.kernel.org
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
>   
>   	mutex_unlock(&core->lock);
>   
> -	return iris_wait_for_system_response(core);
> +	ret = iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
>   
>   error_unload_fw:
>   	iris_fw_unload(core);
> 

The git log doesn't scan for me, in particular looking at the deinit() 
function, this will unload the firmware no ?

void iris_core_deinit(struct iris_core *core)
{
         int ret;

         ret = pm_runtime_resume_and_get(core->dev);

         mutex_lock(&core->lock);
         if (core->state != IRIS_CORE_DEINIT) {
                 iris_fw_unload(core);

                 if (!ret)
                         iris_vpu_power_off(core);

                 iris_hfi_queues_deinit(core);
                 core->state = IRIS_CORE_DEINIT;
         }
         mutex_unlock(&core->lock);

         if (!ret)
                 pm_runtime_put_sync(core->dev);
}

BTW it looks extremely dodgy to unlock the mutex resume and get lock the 
mutex and then deinit.

---
bod
