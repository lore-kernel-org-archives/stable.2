Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290642;
	b=L2rI5qv4xT4Kxyf4KfbH15+1xRwsNLuAdaQ9Zue8+UcKqNgCzv+RkHfyNizuozKEPwhj
	 Cbv6WiZ47P7OcpYog16MTrrl4J7psPDUR+XDkelDjaNqd238prk/RwQpRQ9mpgfewtLSN
	 VYFcDstvgt/KlvXIBVYtNkJTcIhG71qLbQHe4q+VN0rIV0wtaHbw4TIOn6DE4CSe2Pl94
	 nSE2Z5q6ej7pqxZeH1WzoZP879hL70dFDN+X5CG9LdZT66TdJ+Sxx3fn88nBweHJMewWd
	 LQpimY2nXHiU96XsGOsMFpaR0UzkPwHA/8GD+FyQ1bc5HmCZorU/6BrLb/IhUawEznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290642;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=N3eevGx9iP+0bj9ixScgSY0Q2gQAuwFQOB1H/dP1INU=;
	b=fymU9AY3PDmDbRqAqler9AkAyx0NLVoifo15d3PR+gLQr2yi2E0YGOakgFGBRbs1UiYS
	 3pTWhIz/XTFTWJw2H2yF43kVs4T1PYEzwYt0GkSIgWWnQbfzLvoCO2aPLDhtIUXZgBjlq
	 zZwIhps20JWKLk0wiQMSoBya/SoxVZU0H3TXl5nY7Y0TRJCpBynFJmEAiMfNPrxBaRPV8
	 Wnp6uWXdK6gxB959NZMjl0v+P9XnuSo9VZjgRPJljD45KgBm/W20g3YUUXsIZLoIaiWC+
	 NcfnvaRvz9osnGA8+xvcdV4t4MohFy0cnNUT9pEfgp0rE557TwaSygVx+0nTPIQ7Shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9tLrdwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47537606A322;
	Thu,  3 Dec 2026 09:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9tLrdwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1B631F000C1;
	Thu,  3 Dec 2026 09:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290641;
	bh=N3eevGx9iP+0bj9ixScgSY0Q2gQAuwFQOB1H/dP1INU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=U9tLrdwQIl/H+JHZr9/cC9p7+Eo4qMWa2zBLO2K/4RmnuEpU3IOMHw3zvC7susmeB
	 TCHkjnssH+DMczrZ3J3DnmQcoU/vGbiwJBljlJ4SA1RaF1lpCAaDUfMDferKQBXWcv
	 JMxwKeV/wIPSxSzvy2OAC+HcRtyIf03NzWbMLNlUod+iVmcocJ7trgLv5/gLHFCSoK
	 5zNYgWFBGvWMuzRoFxS+EDU5PAFb1U1WBtVdhyU3Sw5z6wk7K8hIS7KT58E2tkhT2D
	 2t5r47AGdX2+7H3t27hgKPP8t2S8eSdfR44G/Dh08m8U5mIGJYL0bWx98wA2ilmW8L
	 wG5TbP9y714pA==
Message-ID: <1c36bdee-a3ca-4830-a652-ba669e5eb7f9@kernel.org>
Date: Thu, 3 Dec 2026 09:37:17 +0000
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
Subject: Re: [PATCH v4 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Hungyu Lin <dennylin0707@gmail.com>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Wangao Wang <wangao.wang@oss.qualcomm.com>
References: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
 <sAO5m9xSAbBpzFer2WHmcf_c5hxmR-DhJE04u0kxX62DYUWLCES8Zs38XdT1RQ84pAc21C4DHKlcegQm10wYVQ==@protonmail.internalid>
 <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261203-fix-disable-irq-safely-v4-3-2774a9e036b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 06:59, Vishnu Reddy wrote:
> The threaded IRQ handler reads and clears the interrupt registers
> under core->lock. Power-off disables the IRQ without waiting for a
> queued handler. If the handler is woken and queued around the same
> time power-off is entered, it runs after the VPU is powered down and
> accesses the registers of powered-off hardware.
> 
> disable_irq() cannot be used to wait for the handler. The caller of
> power-off holds core->lock and blocks in disable_irq() waiting for the
> handler, while the handler blocks waiting for core->lock.
> 
> The IRQ is enabled only in power-on and disabled only in power-off,
> both under core->lock, and it starts disabled due to IRQF_NO_AUTOEN.
> So the IRQ disabled state tells whether the VPU is powered on. In the
> threaded handler, check it after taking core->lock. If the IRQ is
> already disabled, the handler was queued before power-off and the VPU
> is already powered off, so return without accessing the hardware.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index ed8d6e0368b4..bbc5d632473d 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -3,6 +3,7 @@
>    * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
>    */
> 
> +#include <linux/irq.h>
>   #include <linux/pm_runtime.h>
> 
>   #include "iris_firmware.h"
> @@ -98,6 +99,18 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>   		return IRQ_NONE;
> 
>   	mutex_lock(&core->lock);
> +	/*
> +	 * Power-on enables the IRQ and power-off disables it, both under
> +	 * core->lock, so with core->lock held the IRQ is disabled only when
> +	 * the VPU is powered off. This happens when the threaded handler was
> +	 * queued and then blocked on core->lock while power-off was running.
> +	 * Bail out without touching the registers of the powered-off VPU.
> +	 */
> +	if (irqd_irq_disabled(irq_get_irq_data(irq))) {
> +		mutex_unlock(&core->lock);
> +		return IRQ_HANDLED;
> +	}
> +
This is a horrible hack.

Just do disable_irq_sync() in your power-off routine before taking a 
critical section ... ?

diff --git a/drivers/media/platform/qcom/iris/iris_core.c 
b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff0..7ebe513658c64 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -17,6 +17,8 @@ void iris_core_deinit(struct iris_core *core)

         ret = pm_runtime_resume_and_get(core->dev);

+       disable_irq_sync(core->irq);
+
         mutex_lock(&core->lock);
         if (core->state != IRIS_CORE_DEINIT) {
                 iris_fw_unload(core);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c 
b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index 243bd845349fe..dfe2a737b7576 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -238,9 +238,6 @@ void iris_vpu_power_off(struct iris_core *core)
         core->iris_platform_data->vpu_ops->power_off_hw(core);
         core->iris_platform_data->vpu_ops->power_off_controller(core);
         iris_unset_icc_bw(core);
-
-       if (!iris_vpu_watchdog(core, core->intr_status))
-               disable_irq(core->irq);
  }

  int iris_vpu_power_on_controller(struct iris_core *core)

---
bod
