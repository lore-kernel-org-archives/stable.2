Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502579;
	b=t2ZFFZfbFLD0qxWZSxV5DE3k5cLqbWlzyXF2IR43FpRQ8TXqznzqMfNONyV2QTT81y9+
	 QyHwHlBrPvKsPbmfYTpUXnqSeUmEJ9OFsePtzU+YWG4AZDyM42i5xZaKFSOZ38MJrIXWv
	 MYDib5vn2gLN28WEeRKK+JZBQnM5xcnO9yB0QttZJY2udfIGR/XsrTmBpkU2SYnZMMdnB
	 u8xxcODdp8tMsNNCYl/Ch+GsAvHGd2iuRageuFPqbcVABoKc78m+wUoyp8OzraTWCRI7/
	 AERZfsv+qYg0WV+pNVxhaQFs/scUwYTFG6kj4vq9J1WfzgdvSWSwnm/oR48Plpk/TGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
	b=OJVtAiEAGuaCDAkfUxtnGTMg1i0ITxhcB/BRnwK0k+ldzuaoYjEZnBrYMRUp/oG5jUf6
	 b55oFEu/3L6m2PDlrFAuFfmo2VcNBJhceRr0eT24vDg1Ob9+ZcHmvujjlHM4DkFYkvSWl
	 a37qXuf3mejWB1X1Zfahph9gnZ1w3mBUJMR0vPwYzCJKDlAJ9+R7yQRKzGNwcE9efzuGL
	 y5X4Nc5nzrybOAjyuhJqOFf3mCfa2kz6ziKZgRtMWfcv3U9tZYySQaxLG9hkmuTjblCnK
	 AssWuYtPkp3mqiCwTcG+coAMjY0pnlW2qyCjoA1oyLltPnqXrnWt0ZTc4rMqGXFRlHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fllPrTmq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10544606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10544606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fllPrTmq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so4178935e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797502576; x=1798107376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=fllPrTmqQaVERxvwPSsNHn6EerXnaNpS0D9XvmZsDwEt5i6Ha3il5VkuzL1xEFp4Wj
         FrrCo5RImWb5TSBbyR8WKDSRcFgk3EDkDQSjoVgRaOBIzTxMPnes+tx+0CEV7NlNw6Hj
         PuzDRJ4N1pl7MDqTrTS0ElHHHFYbVavwKA5jiCTiSGsizs89+Hpt2ThMHMwl+nn8US0r
         3b6dj/w8rWVeCqgFGizL1jBLYjQQ7ZhpP762RNaNtDFFUfoyKh2iwbTM/kf97sXeDKlW
         73dGgn1Gyj9Z91JjjViYiXRddG7L1+4dlwoCd/iLdnnS9AT9SB+NxM7u7Po17oQnm6f9
         q51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502576; x=1798107376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=UputrZU3v5DzJ9brjR8GlnrQLR16JJM5pohDIrUWMm8A0q+5xd4y1bLEEOfwhy4C2o
         W6Wf/GlXafjK85SNat3vLTqmvo5tu7QD+v3tziqXsucw5PTVlJVO/Z2tHXVmvj1thBzP
         +iGYlVAeBObdMcrPQ7M+PQBSGjBQokF7awb2ZHeW5n9AyodKy5xIbUdT2E6MEUdsAv+S
         dxINNFnGxyy6TuTPYMFYl+0QKxKrOpXihQbY14sBCZ6dYoEVyi/do6umFLl8YZw3vwIU
         32I9o3SQ23e3A3aO+Uf1sDqpsgMjZt4CkMfGUap+ZFG/wqv1/wgHYRqIAPsUTQywacVt
         6o2g==
X-Forwarded-Encrypted: i=1; AL+hErEgerJofY1lm0xj4TmBTeYpy4DSVhbklQvcvAt/PJzFz3ebwYGDe0tH+QvPU8dttALNyNLRhFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3fm40RLzcoNv1KJvamOx+577tv3aARRN9NBgrv+xDIaz1KuJw
	aCyeqi2PfTiAjHdcJCKFVqS9y0VBRQ84+kfXQ9AWjXttANIyMBNHlBHD19qcs3bkRDw=
X-Gm-Gg: AZFdTZeTLBh2+eKlCe2F5ui91Wmp6JMmjCXHKjtUcbVX7l/2wlWFXS0O0QMZtQ1uhJT
	kcU9zg7/G7LR1/vfPtfb4QuZQCxR/5snJYgZxTxnK9KMg/hqdHexcqHtB1Xd9s78ujGN2r0KiR4
	olkYCJ5o42Dw5HTw66owCu0BuBp1fIcmEaOrEx+dDvMZGxrLTVejknvqOuqPMhBwFx89zSiyiHD
	V1TAw4TtpwCP42mi0WomIGJQc+rvALMrg9l77FryO6+DkI35K8YFoH0DLwq26jT/ctXTOSGEtyP
	EqjQcQYbdZf60pZ2pf/Iye2pxpcQM01tXaQ5vpuh1KBg0rc51pdLDKzcMd3L7P6nE8CTW0TgmIb
	Lb+DWE4i2+irqPReGa3w1HX07BVThvD6Wes2l37YXcBxauBO4kzTxhRtCSkAtAtXDmjZjxmO4Z0
	7xy7M+O5pmL+/E6kufhEiyCw5bQGDiJ+wxdAjr8xwXtpgF//XdtTtWDa0zY3hsobAaJ2dLgBWrn
	Ath8ygPDfWAZrIXeh/SQerA72QMQnSMv7HtV0X74afetEFUv68dMmQJHwZXWzaOoLgFKdHNsxVm
	0uJcIV1lEsHX24gg+FmZQcb1MlR4+OCEInJ2lOD7Er3kZAICUpg315M=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr25468715e9.13.1797502576399;
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm6611468f8f.25.2026.12.17.02.16.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Message-ID: <f0eb08ff-6474-40bb-ba69-83f7232acc17@linaro.org>
Date: Thu, 17 Dec 2026 10:16:15 +0000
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
Subject: Re: [PATCH] coresight: catu: Avoid calling tmc_etr_get_buffer() under
 raw_spinlock
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yabin Cui <yabinc@google.com>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261216184318.704174-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261216184318.704174-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16/12/2026 18:43, Eric Chan wrote:
> Commit a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock
> for enabling/disabling") wrapped catu_enable_hw() in
> guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock). However, since
> commit 6148652807ba ("coresight: Enable and disable helper devices
> adjacent to the path"), catu_enable_hw() calls tmc_etr_get_buffer().
> 
> In CS_MODE_SYSFS, tmc_etr_get_sysfs_buffer() allocates and frees ETR
> buffers with GFP_KERNEL (which may sleep, e.g. via cma_alloc() in flat
> mode) and takes the ETR spinlock. Calling it under
> catu_drvdata->spinlock triggers "BUG: scheduling while atomic" and nests
> the two spinlocks.
> 
> Move coresight_find_input_type() and tmc_etr_get_buffer() into
> catu_enable() before acquiring catu_drvdata->spinlock and pass etr_buf
> to catu_enable_hw(), matching how tmc_enable_etr_sink_sysfs() prepares
> its buffer before entering the spinlock critical section. In
> CS_MODE_PERF, tmc_etr_get_buffer() only does an atomic pointer lookup on
> the pre-allocated perf buffer. This also avoids leaking the claim tag
> when tmc_etr_get_buffer() fails, as the error path now returns before
> coresight_claim_device_unlocked().
> 
> Fixes: a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock for enabling/disabling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   drivers/hwtracing/coresight/coresight-catu.c | 31 ++++++++++----------
>   1 file changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
> index d1f9c89dfeee..15934913a64d 100644
> --- a/drivers/hwtracing/coresight/coresight-catu.c
> +++ b/drivers/hwtracing/coresight/coresight-catu.c
> @@ -394,18 +394,12 @@ static int catu_wait_for_ready(struct catu_drvdata *drvdata)
>   	return coresight_timeout(csa, CATU_STATUS, CATU_STATUS_READY, 1);
>   }
>   
> -static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
> -			  struct coresight_path *path)
> +static int catu_enable_hw(struct catu_drvdata *drvdata, struct etr_buf *etr_buf)
>   {
>   	int rc;
>   	u32 control, mode;
> -	struct etr_buf *etr_buf = NULL;
>   	struct device *dev = &drvdata->csdev->dev;
>   	struct coresight_device *csdev = drvdata->csdev;
> -	struct coresight_device *etrdev;
> -	union coresight_dev_subtype etr_subtype = {
> -		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> -	};
>   
>   	if (catu_wait_for_ready(drvdata))
>   		dev_warn(dev, "Timeout while waiting for READY\n");
> @@ -420,13 +414,6 @@ static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
>   	if (rc)
>   		return rc;
>   
> -	etrdev = coresight_find_input_type(
> -		csdev->pdata, CORESIGHT_DEV_TYPE_SINK, etr_subtype);
> -	if (etrdev) {
> -		etr_buf = tmc_etr_get_buffer(etrdev, cs_mode, path);
> -		if (IS_ERR(etr_buf))
> -			return PTR_ERR(etr_buf);
> -	}
>   	control |= BIT(CATU_CONTROL_ENABLE);
>   
>   	if (etr_buf && etr_buf->mode == ETR_MODE_CATU) {
> @@ -456,12 +443,26 @@ static int catu_enable(struct coresight_device *csdev, enum cs_mode mode,
>   		       struct coresight_path *path)
>   {
>   	int rc = 0;
> +	struct etr_buf *etr_buf = NULL;
> +	struct coresight_device *etrdev;
>   	struct catu_drvdata *catu_drvdata = csdev_to_catu_drvdata(csdev);
> +	union coresight_dev_subtype etr_subtype = {
> +		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> +	};
> +
> +	etrdev = coresight_find_input_type(csdev->pdata,
> +					   CORESIGHT_DEV_TYPE_SINK,
> +					   etr_subtype);
> +	if (etrdev) {
> +		etr_buf = tmc_etr_get_buffer(etrdev, mode, path);
> +		if (IS_ERR(etr_buf))
> +			return PTR_ERR(etr_buf);
> +	}
>   
>   	guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock);
>   	if (csdev->refcnt == 0) {
>   		CS_UNLOCK(catu_drvdata->base);
> -		rc = catu_enable_hw(catu_drvdata, mode, path);
> +		rc = catu_enable_hw(catu_drvdata, etr_buf);
>   		CS_LOCK(catu_drvdata->base);
>   	}
>   	if (!rc)

Reviewed-by: James Clark <james.clark@linaro.org>

We can ignore the sashiko comments. Discarding unread data on busy isn't 
an issue because it would have discarded anyway if it wasn't busy. It's 
doing what the user asked in either case.

Not freeing after allocating on busy isn't a new issue either. It 
already does that if the claim tag is set. It will be freed at some 
point later so it's harmless. And fixing that would be a bigger change 
than should be on a fixes: commit.

