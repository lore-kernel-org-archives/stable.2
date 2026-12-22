Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975668;
	b=BkVNVrGV641AOicRPypRw4/BEjBUbJr48uJVxUKEidS05rjaaR7n8WWPTc4zdV8G57ql
	 MxdMyNw3cSQmoy0tNAwcR+o+dY/AuquIY2pfTZZI3jjmmcbt/TIQs7NsceNycBfFuqVkb
	 GsqXjWRzqyM7jOMQ0/cp1W3MWzjiiXrpTS/WgjB9dFrPtKW6ylrc+h90I7mVoCcJPpidu
	 4uTfNBl8FxZFqjQDCw+/DQ1KZUbWVBAXmt81PLtvQYH04mvIgD0xXK83pvswshPeIT4mq
	 0GyQ9hRrhllV/7TEsc+M9vBDQNvppvqElQtmTGp0dg5Uc/bUq92wTe4dMdYSJ+fhWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C/6VVm6HS6xRUIUv/fTdSd29Of9dVvPY77rGNqgVQ14=;
	b=RtNRtKf9CRaY163vENnh6WZp7SzDuT/sTUsGcPZQlT45HlT5/qpxEJlrEQj+n6Z/BiNb
	 jEgJSwH5fwPiTZ5Wmavat4DvaKQgnTEq4fTw5KPPtdhKMHC9ZmYVxYehXQwgYclmJP9UB
	 g31RLllVfBo05e2LSp8Pa8OpzDuTOa5dkXVUXXyZmL7HsdkPI/qm3NyP7sSBl/idAA3PG
	 hU44MqunI2bYaEsDbxlN9G0+kE0TP0tkBNvWnqzcKo85P3FSych6rPIdQXeqbVPkdrNE3
	 cQkjaLsDuuQDhi/uEZVQSfb3sJmkYOA6+oE0kM4stlbXwdEgWX5JPHS92rCuEQ8+bxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPEcYW6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE360606A31A;
	Tue, 22 Dec 2026 21:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPEcYW6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FA51F000D9;
	Tue, 22 Dec 2026 21:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975668;
	bh=C/6VVm6HS6xRUIUv/fTdSd29Of9dVvPY77rGNqgVQ14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YPEcYW6Q51tw6rWy67MmgXzSe3Sr/9xyspYRK1bUebZhx7MC5ysAWoAcfitDRkcd0
	 PVqjg7P19tqSE5DxZZfIsm0yj7ufImSJe8COFQqPqiH7SGaHch/lkA6vDzpIa+CIkH
	 TqojT0kbwJQDSDjZuBYji+WjbrFpvZ9PzS3r+TfovIIqtaoxw7yP6WUQGJ1XMwnkHJ
	 Ccg+6Yd5N0V7j6ZIHHpSyvrtebFQgR0tJDfIFefmAv/eVQhjgtCz7YY8B5RKPSSKjL
	 7A6PibkDfqy5+LKOKM+eusG5lg1NKUX09ARkyXEzT8JnhpgIEISQ1GTD9o053wIoYV
	 9WhyUnCATDA/Q==
From: Jakub Kicinski <kuba@kernel.org>
To: xywang2018@pku.edu.cn
Cc: Jakub Kicinski <kuba@kernel.org>,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: Re: [PATCH] net: ethernet: ti: free the CPTS IRQ before disabling the clock
Date: Tue, 22 Dec 2026 13:40:56 -0800
Message-ID: <20261222214055.313303-2-kuba@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <68ab7642.412e3.1a26a71fa45.Coremail.xywang2018@pku.edu.cn>
References: <68ab7642.412e3.1a26a71fa45.Coremail.xywang2018@pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
> net: ethernet: ti: free the CPTS IRQ before disabling the clock
>
> am65_cpts_release() disables the reference clock while the threaded interrupt
> requested by devm_request_threaded_irq() in am65_cpts_create() is still
> installed.  The devres action runs only after the client release returns; an
> interrupt in that window runs am65_cpts_interrupt() with the CPTS register
> window gated.
>
> Found by a static analysis of probe() ordering in network drivers.
>
> On a real SoC the gated block aborts the access.  In the test environment the
> clock gate is modelled by making the driver's ioremap()ed register window
> non-present while the clock is disabled; the access then faults in the driver:
>
>   BUG: unable to handle page fault for address: ffffc9000003e020
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:__am65_cpts_fifo_read.isra.0+0x100/0x990 [am65_cpts]
>   Call Trace:
>    <TASK>
>    ? __pfx___am65_cpts_fifo_read.isra.0+0x10/0x10 [am65_cpts]
>    ? __pfx_do_raw_spin_lock+0x10/0x10
>    ? am65_cpts_interrupt+0x1a/0x40 [am65_cpts]
>    am65_cpts_interrupt+0x25/0x40 [am65_cpts]
>    ? __pfx_am65_cpts_interrupt+0x10/0x10 [am65_cpts]
>    irq_thread_fn+0x86/0x150
>
> Free the interrupt before the clock is disabled, so the handler cannot run once
> the register window is gated.
>
> Fixes: f6bd59526ca5 ("net: ethernet: ti: introduce am654 common platform time sync")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Xinyu Wang <xywang2018@pku.edu.cn>

[Severity: Low]
The Fixes tag cites the wrong commit and drops the trailing word "driver"
from its subject.

Commit f6bd59526ca5 ("net: ethernet: ti: introduce am654 common platform time
sync driver") registered am65_cpts_release() with devm_add_action_or_reset()
before devm_request_threaded_irq(), so devres already freed the IRQ before
disabling refclk.

The bug was introduced by commit 4ad8766cd398 ("net: ethernet: ti:
am65-cpsw/cpts: Fix CPTS release action"), which converted
am65_cpts_release() into a direct call.

With Cc: stable@vger.kernel.org, citing the earlier commit can misdirect
backports to branches where devres still frees the IRQ first and
devm_free_irq() would hit WARN_ON().  Should this instead be:

  Fixes: 4ad8766cd398 ("net: ethernet: ti: am65-cpsw/cpts: Fix CPTS release action")

> diff --git a/drivers/net/ethernet/ti/am65-cpts.c b/drivers/net/ethernet/ti/am65-cpts.c
> index a00e34954a9f0..c09157aac7a2c 100644
> --- a/drivers/net/ethernet/ti/am65-cpts.c
> +++ b/drivers/net/ethernet/ti/am65-cpts.c
> @@ -1491,6 +1491,7 @@ void am65_cpts_release(struct am65_cpts *cpts)
>  {
>  	ptp_clock_unregister(cpts->ptp_clock);
>  	am65_cpts_disable(cpts);
> +	devm_free_irq(cpts->dev, cpts->irq, cpts);
>  	clk_disable_unprepare(cpts->refclk);
>  }
>  EXPORT_SYMBOL_GPL(am65_cpts_release);

[Severity: Medium]
Can this call devm_free_irq() for an IRQ that was never registered?

When devm_request_threaded_irq() fails in am65_cpts_create(), the error path
jumps to reset_ptpclk and calls am65_cpts_release():

drivers/net/ethernet/ti/am65-cpts.c:am65_cpts_create() {
    ...
	ret = devm_request_threaded_irq(dev, cpts->irq, NULL,
					am65_cpts_interrupt,
					IRQF_ONESHOT, dev_name(dev), cpts);
	if (ret < 0) {
		dev_err(cpts->dev, "error attaching irq %d\n", ret);
		goto reset_ptpclk;
	}
    ...
reset_ptpclk:
	am65_cpts_release(cpts);
refclk_disable:
	clk_disable_unprepare(cpts->refclk);
	return ERR_PTR(ret);
}

Because no irq_devres entry was attached, devm_free_irq() gets -ENOENT from
devres_release() and triggers WARN_ON() (or a panic with panic_on_warn).
Unwinding ptp_clock_unregister() and am65_cpts_disable() directly under
reset_ptpclk before falling through to refclk_disable would avoid calling
devm_free_irq() on this path.
-- 
pw-bot: cr
