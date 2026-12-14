Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245921;
	b=QKE5XdbFyibjnFBDskgeCWKC+tq6DPXbP88fJ3xXZV9u+QHkLidl7410NMAfZP1DDnc9
	 dTW8KRF3BKlRSr3CY0XO3ffJBfe+ZX9l01YBfyzz/BJ2bqcRv2PbBNE6X4HXTFrfFi568
	 6a8VkwM2/a6biAL0xFKdtBCBmjPrhDVl6oJHPhqz14/UCQwT9+XsnWtwfXIxPZdqJEasL
	 aAI+4hkcLAYu77BCX7Z4V2Yzl6jMAt67yFVswePXu58Qe8P47VuZf+KqQK71CO16sdnA0
	 OsfaE8ZLZBMyH6niF0Vvk/OVkiSvbe/at4UybiwjVHl2mwPL95JKgc823Cm3QExw51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245921;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vuqCSdl3j9G2DT9v9yr7dsAtFWH6JQQA9HmzJEMGs2o=;
	b=qCdnzvvLVWG7rCfHdC/GugHAYPFsbe+9qdT8T/wxxAkXRbRITXomwGaDRGmmN+izeo6K
	 fx3CRR/szYIMAGUXu7UfyWRalaiOrYKd4gEix4w1FFfZFifAgV7CX0IV0RzyKnYJoFjx7
	 MHScZQtlO6o3R2sXvFLNhfSKdPwjzyWa0YUsdoc7PoY22HuceIxCadLyNMlxQvfosjYEZ
	 ovZD+2LiF39VMb9KwEeIYbthU6h8/F9LXFVWX6xrrq/nq0ljRpXbyNKNdzC/91voa7iNq
	 NoTPi6SqJNp7P5tPvNbfjs1XpqzJUOaXRE3cb9gf/J0UneqKRYsXLF7bZ8orapoDcqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELg2eX4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B664606A31D;
	Mon, 14 Dec 2026 10:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELg2eX4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A621F00936;
	Mon, 14 Dec 2026 10:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245920;
	bh=vuqCSdl3j9G2DT9v9yr7dsAtFWH6JQQA9HmzJEMGs2o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ELg2eX4mznitei2c8QfLiw14rV+Ncp0wP7lRYJW9V8kRDHTaeg+TMsY/e/MEBPl1s
	 k3FyS7SLrjS+PPys3SupDvEMUADZlyInS/NK7PZKp+F6b+Wo8xoLqIFXfJezlCzUyk
	 5aBYJYSsWzj+sdSnMdB+qYE9sdN6bC70Vz8LGNvLqUQH3+YrlFaQV/CtTO85f2jwcZ
	 fD+oXuwcNW8wDe73KtkePOkIl598PJOLpsMsGMObpnQhTwcWZ2OQzFIjOGo3+LhjC5
	 kcA8LQqvsEWZoRB+tt6N3gtqr2fsnV/IZh7ATPxyWhbqfRcUJXOjDwCst7tK95REcS
	 sxQivSFuPp8mw==
Message-ID: <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
Date: Mon, 14 Dec 2026 10:58:35 +0000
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
Subject: Re: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU
 power-off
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
 <cqJ7WiBeRvWjRYLwGdIA0qDGq1RTPaWvYO1E9RRwErbk-FA2z7AoYIfG621GUiq4jAOQ8BOSRob_SREUGusL6g==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> Commit b9c2215bdedc ("media: qcom: iris: use disable_irq() during
> power-off") replaced disable_irq_nosync() with disable_irq() in
> iris_vpu_power_off() to keep the threaded IRQ handler from accessing VPU
> registers after power-off.
> 
> Because every caller of iris_vpu_power_off() holds core->lock while
> iris_hfi_isr_handler() also acquires core->lock, an IRQ firing right
> before power-off deadlocks:
> 
>    CPU0 (power-off)                   CPU1 (IRQ thread)
>    ----------------                   -----------------
>    mutex_lock(&core->lock)
>                                       iris_hfi_isr() -> disable_irq_nosync()
>                                       iris_hfi_isr_handler()
>                                         mutex_lock(&core->lock)  <- blocks
>    iris_vpu_power_off()
>      disable_irq(core->irq)           <- waits for CPU1 -> deadlock
> 
> Fix both the deadlock and the power-off race cleanly:
> - Mark core->powered = false and mask the IRQ with disable_irq_nosync()
>    under core->lock before powering down the VPU, and mark
>    core->powered = true before enable_irq() in iris_vpu_power_on().
> - In iris_hfi_isr_handler(), check core->powered under core->lock; if
>    already powered off, balance the hard IRQ's disable_irq_nosync() with
>    enable_irq() and return without touching hardware registers. Snapshot
>    the watchdog status under core->lock as well.
> - Track core->handling_response while sys_hfi_response_handler() runs and
>    return -EAGAIN from iris_hfi_pm_suspend() so runtime autosuspend cannot
>    power off the VPU mid-response.
> - Drain IRQs synchronously with disable_irq() in iris_remove() (without
>    holding core->lock) before cancelling sys_error_handler and calling
>    iris_core_deinit().
> 
> Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
>   drivers/media/platform/qcom/iris/iris_core.h       |  4 ++++
>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 20 +++++++++++++++++++-
>   drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++++
>   drivers/media/platform/qcom/iris/iris_vpu_common.c | 11 ++++++++---
>   4 files changed, 36 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 3e4cf652b..e7785706e 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -77,6 +77,8 @@ struct qcom_ubwc_cfg_data;
>    * @hfi_sys_ops: iris HFI system ops
>    * @core_init_done: structure of signal completion for system response
>    * @intr_status: interrupt status
> + * @powered: VPU registers can be accessed under @lock
> + * @handling_response: threaded IRQ is processing firmware responses

This is just adding more flags on top of spaghetti. I've already 
mentioned elsewhere that adding flags to code to try to work around 
deadlocks is verboten with a capital V.

https://lore.kernel.org/linux-arm-msm/20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com/

---
bod

