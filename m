Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120502;
	b=Bq+XF/3/H2dHC898fSsGzR3FVorlGi8o7iLnBug8L0bVmUX4bWdb7TywAiOs8VAB7TlK
	 nUoWU6v9JWkLU+1IpyrvrV13ipf2a/YD6uKGm7t5SHmP8NLsVBcUmXtZhxyaySAm8DNAm
	 W+CZ4aD86gAxn3TLr0mje6utIp0t19nvZ79fHslJXiRyIde9KvRaWkY0mKqeMilPNfpsN
	 SdQporRclAAnMh2SxYvMRqbFsC7Yma34MwzyCd3986IWUwwN5CMGQheb0pVqAACkCW7yL
	 znxDe/uhbJEkuVY4HsmatKstDRgkT4bfSLtMyS4mCHR3C+AYsES91eTkax5IDUGxv8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120502;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vno6Hfboyo72WeeFkMTfNw3brD3JZ/uzmy+ZEBWieHc=;
	b=BWgpZyG/EfwxviCM3XKinTCo/74HhmpH89sQpxAtXXO+kfINWhfYZWpaBPwJgW3Saf4H
	 NNeeifx+kva6xfqawOoFJppAU613Mf9oSeIz9DDuemzeD/V5rTjvTwvAgn0tN/9XtQ0+s
	 +W92JKMe03zD4RlgmtJFqR+1GNI7HEHiuPR+qFx3C+9QajY9X/khi0OYrqu9T8s60d1qr
	 X+QX/8NIq5QwcvFeGQ5FdPkrJGUl0U+GLPnxfBWPsp/R5yOIE1260qqBZlD4bluQlMGFN
	 LfNI/M5L7IKauYVPpb80fsEADB58CSdhJ3LMgZcpHmGAofVuFfjIzbUblOy3+OkXH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2Rv1LIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93791606A32E;
	Tue,  1 Dec 2026 10:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2Rv1LIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1B91F0089A;
	Tue,  1 Dec 2026 10:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120502;
	bh=vno6Hfboyo72WeeFkMTfNw3brD3JZ/uzmy+ZEBWieHc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a2Rv1LIu/JlJB6zPJTHwwZCh+23I0e7aIltbNqfUzlDgvfvy8jOwM+dTVtBq2LkeV
	 ZU+LFxPvuk4533IkX/cgo4ps6jsUmDHq9JJvIlVWRViJ8M7y2KBqKV8xZ4gVzz/Vys
	 uX5lQ4Ojm72mmwvnKThINVhvo5ufatSlBIvGrHB1UiRYcf/1+YjPhr6ZhIOzgxVwwt
	 ioY/Lsd6Sh+SnJKtutEiapUXvbFLWE2Rd6hz1W37VHY96yhthvai9OPCsb/cQHpCSP
	 TXehqz9n23gct1btq/LsxdUcF+wzGEXCBD5dZ7PhgdA51MBsaPAiaU1Kn2wY1IexcQ
	 uz6FeA78bObXA==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 3/3] media: qcom: iris: Skip register access in IRQ
 handler after power-off
From: bod@kernel.org
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Hungyu Lin <dennylin0707@gmail.com>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261120-fix-disable-irq-safely-v3-3-82f9561394cb@oss.qualcomm.com>
References: <20261120-fix-disable-irq-safely-v3-0-82f9561394cb@oss.qualcomm.com>
 <20261120-fix-disable-irq-safely-v3-3-82f9561394cb@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 10:21:36 +0000
Message-Id: <179612049621.1465785.10396053242614247680.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=2318; i=bod@kernel.org;
 h=from:subject:message-id; bh=RQsyPEDSHkPqu2yksehnCwGFEfC30pqBCA6CbvT1BZw=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDp+wm6Br0ewyj+qST4qJLifCblEu5djwIT1WL
 Gaavw+ZWWqJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw6fsAAKCRAicTuzoY3I
 OlKHEACAIkYJTJx07mnX68kW7oH4RP1jetIuGZj+RDrK+8djiZ5pDYh7DejvNHDmjHVmqizsPXa
 ODtSr2hc/3ajcNPYdbGhuZM16xiNCfNXrDHrBZ6b9PohzG6EvMzDRPmRUZqSDVibM2Ri3OxTRlk
 XIf+T8UrphcyUkmdPuUz/vYofzhntB9rvee2y8n5FIwn2qZCX3f576c/Biv2LgKpqj95z01OezI
 vuHHyMsEbU/qfujO4W3+CSpDxb9fxEO9xGNivHjlN9yKUe6BMFh9n2AXzpmI/54xhdgMHB+u4vC
 4WMe/uVsZrNB9AuxFO8AsMJxJCMZX1C5TSUnNSbmc0exJ0UUO97ds/MOx18S3RMhU7+pvqUSb96
 AcbCPDUHs11YyC9OPXgClw+1kikmhY2URK2ilf4ajnIrAqk6sst01opXTuukbGq8Vx+lkU14CYK
 XaCQCDui0fKdMJxUWAvJ+jioG6Hnt0B6lSXKtTYu8G9m3l8VCXgAwnYgzLORr3xo2ayj7YBBnvf
 nVXXtP7VWufF3Rj4rZ9TrEc3FOzCJY/3KdFfoUFbLKZ+WuoHv4iJ3smeytFJgfwCnZ7gYj5nKzf
 rvN6yMPxuymkD3bOnH7MnuTXVcG1DY7DHs7n7K6KjYGdBSN8csdHMOOx/Os8VoDHSEFppqnTjFh
 /GddBU28SiUF0sw==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-20 13:12 +0530, Vishnu Reddy wrote:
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
> Track the power state in core->powered, which power-on and power-off
> change under core->lock. The handler checks it after taking the lock
> and returns without touching the hardware when the VPU is off.
> 
> Fixes: bb8a95aa038e ("media: iris: implement power management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_core.h       | 2 ++
>  drivers/media/platform/qcom/iris/iris_hfi_common.c | 6 ++++++
>  drivers/media/platform/qcom/iris/iris_vpu_common.c | 2 ++
>  3 files changed, 10 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 468ccb551ec3..ca1a55bec334 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -70,6 +70,7 @@ struct qcom_ubwc_cfg_data;
>   * @message_queue: shared interface queue to receive responses from firmware
>   * @debug_queue: shared interface queue to receive debug info from firmware
>   * @lock: a lock for this strucure
> + * @powered: VPU is powered on, protected by @lock
>   * @wdt_irq_disabled: IRQ was disabled by the handler on a watchdog interrupt
>   * @response_packet: a pointer to response packet from fw to driver
>   * @header_id: id of packet header
> @@ -117,6 +118,7 @@ struct iris_core {
>  	struct iris_iface_q_info		message_queue;
>  	struct iris_iface_q_info		debug_queue;
>  	struct mutex				lock; /* lock for core related operations */
> +	bool					powered;

Instead of adding flags the thing to do is rework the watchdog
disable/enable/mask logic so the flags aren't necessary.
---
bod

