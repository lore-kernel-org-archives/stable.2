Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289514;
	b=T9KkdIugu1FtlV9IuAj3om6OFyrd2yK9Ib3wZJyw3YqLEOb1mznxBzaR9560YMp7ztek
	 kq17Ii0AkiZC32i7O+KcZ0xy3kjzSH7C/vW8GHkJVp0WJAYVUAwQvMY2y81fWQ+0rshho
	 sufbGrB3H+kY5m9gWEq1NID86aVfPAdHC3Tc/zfsLFzvTzUFA5FUk87pSRa8GAomwpVEb
	 KDZLGLhiC1+9yVgfXlrdg7clLXpgbu0KZMnoubnMUVBAGhvESonVkId4ouGuNim1HErOz
	 MJhv9lLSCfDKvT1WGZNs/53CPIM7YL7FNnvskScfwqZvAEQgn4+B6Dj6UEBTM7Iy6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289514;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JcAEgrctc+6o0Oc9oXeKCpr8KuVSLWSODnfqYqPWfcA=;
	b=k29xq/NDDtl8i1a6Gjg5dBBAF4UczbUZF4dwyL+cH+sUWUiCo9d+To7yw5sIMYuC7Xr+
	 tt7BAhPMwUUkMbMlqrL72LTaTgTttPfR9jT2KRC1NLt3/VfrwsK2NgBQjxV0yMYBEt0T0
	 aOGvHiZFRy7QbxCQ//B2Jkzlj+CkreutbTmPX4GlrxvDNC1+zcaaPhbL7gmnbz2xE8Htx
	 ASZQwUnYFnKABaBHilsrOgP9DPr5J6NolSXzVH9kR98RFYHL4C2fl8zMqGMoGNJudd28F
	 FNi0mHNsLQJ9pwe/NgxVyidr8clJPUj+zrpWAv8WcKHqa/PvDwwFWvbKD51I5RHickA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3sA4JqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF20606A688;
	Thu,  3 Dec 2026 09:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3sA4JqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB16C1F00893;
	Thu,  3 Dec 2026 09:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796289514;
	bh=JcAEgrctc+6o0Oc9oXeKCpr8KuVSLWSODnfqYqPWfcA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V3sA4JqD3JgHr+60aBy2sP8xCNQRDdbnh+QCGfKRp7UsRVow9vmK9z7tcRGlL/YrC
	 Qa+/qpcK0EL+rlOhMlnxoSMRO5zYkAKJzsmtblunUwuIyPs4sF11cjEfl9IRvXlUbp
	 zzAZGUrRpoYma7md/M/Zl+ukXRqg5EuKLbwfALpSVTSKYmJ7ZcGdg3qH0lUJBDAvWy
	 A9od3W7PEZZUaHfI1QjI/qvKZej3sstPBL81/bdtfFVv6nqWuzC/C3gIdGw7dzPd33
	 2WSNodctbzJdeNnIldTgUd2WH0F9mY+ecV5Ek0Ctcw8yOrVrmGfpJ85KTOMcWTz2cq
	 mRpWYVHI3Jf8A==
Message-ID: <a1556826-ec7c-49a2-9ab0-5268f7db64f1@kernel.org>
Date: Thu, 3 Dec 2026 09:18:29 +0000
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
Subject: Re: [PATCH v4 2/3] media: qcom: iris: Fix IRQ disable depth imbalance
 on watchdog interrupt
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
 <ebcOf5Ck0Pen7BPro_uyjade7_7kgaOrUQ7aK1KItkLFfBo0VYnNk2s8vyUkUC6lQrhrAZZPs4mkcFrzZeSwiQ==@protonmail.internalid>
 <20261203-fix-disable-irq-safely-v4-2-2774a9e036b2@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 xsFNBGRJNSgBEADD7Vm2ZFa+v+JGJ2QYTJqQAkqis/uOHkhdFNXqpBarVBd47QU/DMNU5Rxg
 jedMQEmHoeDbJ6UOpjbrUQ63c5sgG1JbroHJJctwsEI75OOlekMuebEbjIJBLfgENGwPBMHv
 piv5TgCWr0VgYaXfp2eh2LINFywzqj823HiDPibQAXDrjzvF1ogksi/6cQZs8d4if8YQkLOr
 YISFouG+eR0nN1I7mUfIddXOWu6lJeTyqbWVurv58k2ekIXKaOC9ixLHFbcfYV0hOgRaTwQC
 B8CYF9nfqZla19iItfsN9QxN+ZdQjcRoYipp6HPCMfJlKH7GfaFcW93LKc4DKJ2lVL+pg/OQ
 lythZbjRPY492NG9kZ65aYstCs90uhMUEVVPuGUw7wBEku+6IEwZfrbMVKeWzLlPyM4Hv9hM
 8ktxSmxWsPTPqpBC8eyeAQLalMELAyVcZlkaCtEcbj7w4l/JkYz+4l37obG8ZD+B34udBUUz
 MsAJ8foDFrBh2MOFA3hxD6G90D23mmWsri7pnKA2tZs92aQX7Ee+FbCyg6g5ln62Sq83ZDbf
 53DdBs55EVpBadeInWmXhzCHPQx06H+CwTEjShTYIaMmBfrewvYUDKvFTC5iKQhAEUgt6i94
 JsbG7NoeqcxkUMcBOEUQ3uCQG1D70ugspgXc0wd3Rimiq6535wARAQABzSFCcnlhbiBPJ0Rv
 bm9naHVlIDxib2RAa2VybmVsLm9yZz7CwZEEEwEIADsWIQTmk/sqq6Nt4Rerb7QicTuzoY3I
 OgUCZ+R+mwIbAwULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgAAKCRAicTuzoY3IOimUD/94
 BwVEJX31JRe2sxbB/e1w2p8x1bxvTw5AeIzpV3ox7coJg1bSU2mnGuj1V4o0Yxf/3zmcJzCN
 VfVjwRF8Ii3GnC7uUXk2t+87piQfKTyJAYQABhZUKgoVJbjJq/S+C3XCKIyBA+EiezoUsgsA
 jTzwU+FzV7zVWIXFPJNtBERLwboE9w9U3KjAExOa1kSY8eLrsg6kOwlOHWy5UsQqYOjrS96M
 mzm2xuc1+RCjrndAyYhCnrOKvJ67HsPnBeJCjw7ImGD/U1GchwYbX8o3DO3JNHm3qfC86ZqX
 2sCouENg4OzgPTtLKUrueM6xsu6KMM7gj17vxsiR3KQEoJnnMB8D1xtBofN3mFZE0wD9M24m
 8yGunZbtntMCUHzIrlJgAPwKWKuGOYtA8UgMTFkccnUJtQrg9KotKtEF/FuftG9zLG9XEkt4
 5ZdNgbSoLWgelu3T47mbOJ8LHhiLaCWP7yrovtVAvLUQ1BsiA42u8ECrFCFvQj9nrejE/ICv
 kP+uqcKtdDvP9HrIGycF1WZyfZLp0RvopKW92FLvI4I1QFWJ+wenk6+LGyJ5bzlrWzevjxmf
 nHcXE6sJBHrE7eijlbbImDAi3uLYN8Nd9Dm11IDAy4GAIQxSiQn0yblDhPiyGtchy80EVkCm
 g9k17Wol+2E2mC4DKgVdCkyUtTRSLgsJCs7BTQRkSTUoARAAuTnmWHBS6izRcEE93ajpzI7h
 dgQO4U3IRvOEsvIKR5NGcNEs0ngGebwsZ/lVULjN4vYU0LleqVhPBidNXUoZCN3A0F0Z2Ov8
 NZdef+2EhQPBVWxFO7JBzhe8Z3ALj+wFtlg8akJjBzU56azW/iJzAobqHVrudzKoO2b1/CMg
 VbiAQ+RXjgfN5kY/HqYDU7mw+hXuUV9PbtX1L8xqQQac95oM9rHzKHHpiVwxTeJnGQsa+THi
 Kze+YET3rCoGHMvOQEJhdrucTv5FpAakKdkOFNel9FFckLRKEuWgCzhpFsjQ7xbirQgFUxG9
 vlk1+q4hMRGNyEqoD6svYEeqbiUSd0oPUJeioiC3rNMRCNHLVrfZ2J6SCPkxfda08uzSdDQU
 1/YPjOh8ZtQDMu7WctZ3XO288Z1gyBR49V7fbFs2w4sQxG+h/enlxqP7fdw1mjUlZjU5huCJ
 ielS0oEaIpmUpkugli7x4WhwLnhK2EbSoz7nLBC0y+ALUOdMlz/Y1l9xRt+bkDhpmf4O4IcI
 MxgZ0QMLq8rHDkGaEbsgZZHQPS58T0XE3IP30Q9SNxsruCMXtd2hYtBssf/wohc6JVsTtMg2
 VYTPDPIFNZFSXupEJB7jlqpDWJ8ooJfJRLBatbjT5+mVQaMYB7Hs/t+zWYWaJKHyc8O6WLEC
 NUV5Tdt5EkkAEQEAAcLBdgQYAQoAIBYhBOaT+yqro23hF6tvtCJxO7Ohjcg6BQJkSTUoAhsM
 AAoJECJxO7Ohjcg6LuIQALnXt36OUuK43wqw6UYt0cnN6EbUqJHApAF5eNFn0jCCB2XELjSz
 JKJwuNAweowBdabiBniJ+501WIW+ewEsz1uby5fUQjZuCEsIkuaIluyfUFPb73qrQyAGuusd
 7teA4WT+/jUku9g7lX5sVoRCrKQPkd16f6Bzfztyqyjcn43/X5yQI+wlboQ6HuKe/3I3yiOx
 OgmCHzOawpC9PvhEcKj79RLM3Zz5Ts5AuHpRX70Jz8Be76LwVFLp5Msx3S24ZTU1lBo2uiJ3
 xSkay2lTpyVWRPx9vgcwzxGguOPJQJwsQeLb7wpoJMPpD3ERoaRii7Q7hvmxklpZjhKYWB3d
 t6nQ497Ek9loCrp3MIjRCSDN5xEGffiHks9yTeGMUQwO4tX8RE04uOJPkUY7uCFzFqN6/qey
 X3oFfPgkULMdiHofPAL1OskZSTzGPSfTYRE46NCJw8yoZBQ/oOyWeqaUQbK0wmW/g81wm8p7
 LKSGEglMpiX07M1AotgvylN5C8fjbouoK+/RAMsXkk8jba6rPfuuXPaDjCyyKn6zSVHETnHW
 3AJbgVY50T8STpnxayBQvWbCvu+6NOEjXCbyaOJig+5l0zlGN9XHjdANXC5HnwmyaGRL9YDq
 Jh2nVXVJDincOdQRdKcJjYLqaOAoWrYWSDi1iZGspHBTDrnOvfMQzzHY
In-Reply-To: <20261203-fix-disable-irq-safely-v4-2-2774a9e036b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 06:59, Vishnu Reddy wrote:
> Currently, the hard IRQ handler disables the IRQ for every interrupt
> to keep the level triggered IRQ from firing again until the threaded
> handler clears its source. The threaded handler then re-enables it for
> non-watchdog interrupts. Instead of doing this manually, IRQF_ONESHOT
> can be used, which keeps the IRQ masked until the threaded handler
> completes.
> 
> If power-off runs after the hard handler disables the IRQ but before
> the threaded handler updates core->intr_status, and the stale status
> indicates a non-watchdog interrupt, power-off disables the IRQ again.
> The watchdog handler does not re-enable the IRQ, so the two disables
> are not balanced by the single enable in power-on.
> 
> Request the IRQ with IRQF_ONESHOT and remove the hard IRQ handler.
> The watchdog interrupt stays asserted until the VPU is reset, so mask
> it in the wrapper interrupt mask register when it fires to prevent
> repeated triggering. The next power-on unmasks it again when it
> initializes the interrupts. Power-off disables the IRQ once and
> power-on enables it once.

Great.

> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>

With the amount of change since the RB was given, I don't think this 
patch can continue to carry it. A significant change to code should also 
come with an honest appraisal of whether RB should be carried and "doing 
the right thing" if not.

I think this patch now requires a re-up for RB and TB since it has 
experienced non-trivial churn.

> Tested-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

That said, I think this patch is correct now.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

>   drivers/media/platform/qcom/iris/iris_hfi_common.c | 12 ++----------
>   drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 -
>   drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++--
>   drivers/media/platform/qcom/iris/iris_vpu_common.c | 13 +++++++++++--
>   drivers/media/platform/qcom/iris/iris_vpu_common.h |  1 +
>   5 files changed, 17 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> index dad906d03fdc..ed8d6e0368b4 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
> @@ -90,13 +90,6 @@ int iris_hfi_core_init(struct iris_core *core)
>   	return hfi_ops->sys_interframe_powercollapse(core);
>   }
> 
> -irqreturn_t iris_hfi_isr(int irq, void *data)
> -{
> -	disable_irq_nosync(irq);
> -
> -	return IRQ_WAKE_THREAD;
> -}
> -
>   irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>   {
>   	struct iris_core *core = data;
> @@ -107,14 +100,13 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
>   	mutex_lock(&core->lock);
>   	pm_runtime_mark_last_busy(core->dev);
>   	iris_vpu_clear_interrupt(core);
> +	if (iris_vpu_watchdog(core, core->intr_status))
> +		iris_vpu_mask_watchdog_interrupt(core);
>   	mutex_unlock(&core->lock);
> 
>   	if (core->hfi_sys_ops)
>   		core->hfi_sys_ops->sys_hfi_response_handler(core);
> 
> -	if (!iris_vpu_watchdog(core, core->intr_status))
> -		enable_irq(irq);
> -
>   	return IRQ_HANDLED;
>   }
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
> index 16099f9a25b6..366c9b81675c 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
> @@ -157,7 +157,6 @@ int iris_hfi_core_init(struct iris_core *core);
>   int iris_hfi_pm_suspend(struct iris_core *core);
>   int iris_hfi_pm_resume(struct iris_core *core);
> 
> -irqreturn_t iris_hfi_isr(int irq, void *data);
>   irqreturn_t iris_hfi_isr_handler(int irq, void *data);
> 
>   #endif
> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
> index 343e44c6b9c4..cecd2282e29c 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -311,9 +311,10 @@ static int iris_probe(struct platform_device *pdev)
>   	if (IS_ERR(core->ubwc_cfg))
>   		return PTR_ERR(core->ubwc_cfg);
> 
> -	ret = devm_request_threaded_irq(core->dev, core->irq, iris_hfi_isr,
> +	ret = devm_request_threaded_irq(core->dev, core->irq, NULL,
>   					iris_hfi_isr_handler,
> -					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
> +					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN |
> +					IRQF_ONESHOT,
>   					"iris", core);
>   	if (ret)
>   		return ret;
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index 1e183fc4e58c..a1bab1fb236a 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -135,6 +135,16 @@ int iris_vpu_watchdog(struct iris_core *core, u32 intr_status)
>   	return 0;
>   }
> 
> +void iris_vpu_mask_watchdog_interrupt(struct iris_core *core)
> +{
> +	u32 wd_intr_mask = core->iris_platform_data->wd_intr_mask;
> +	u32 mask_val;
> +
> +	mask_val = readl(core->reg_base + WRAPPER_INTR_MASK);
> +	mask_val |= wd_intr_mask;
> +	writel(mask_val, core->reg_base + WRAPPER_INTR_MASK);
> +}
> +
>   int iris_vpu_prepare_pc(struct iris_core *core)
>   {
>   	u32 wfi_status, idle_status, pc_ready;
> @@ -239,8 +249,7 @@ void iris_vpu_power_off(struct iris_core *core)
>   	core->iris_platform_data->vpu_ops->power_off_controller(core);
>   	iris_unset_icc_bw(core);
> 
> -	if (!iris_vpu_watchdog(core, core->intr_status))
> -		disable_irq_nosync(core->irq);
> +	disable_irq_nosync(core->irq);
>   }
> 
>   int iris_vpu_power_on_controller(struct iris_core *core)
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.h b/drivers/media/platform/qcom/iris/iris_vpu_common.h
> index a62b6184bde7..7ab77c786e35 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.h
> @@ -32,6 +32,7 @@ int iris_vpu_boot_firmware(struct iris_core *core);
>   void iris_vpu_raise_interrupt(struct iris_core *core);
>   void iris_vpu_clear_interrupt(struct iris_core *core);
>   int iris_vpu_watchdog(struct iris_core *core, u32 intr_status);
> +void iris_vpu_mask_watchdog_interrupt(struct iris_core *core);
>   int iris_vpu_prepare_pc(struct iris_core *core);
>   int iris_vpu_power_on_controller(struct iris_core *core);
>   int iris_vpu_power_on_hw(struct iris_core *core);
> 
> --
> 2.34.1

