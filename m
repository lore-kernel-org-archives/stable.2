Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233697;
	b=woP+evi7NFfj1jRELR2T1d6CFZrM7MahEIRnPe1tKEmAmY3f70OJIAKtTC/UWMbpDvVf
	 ZTZZiYmLzHXu3hPvsYLCsdEClO6RYUZ6SRVQeGWGw7BO5u1mhsCO30/2sZJJBUdgF8y+/
	 L4vBvjYKUVwieJ2iNf533N4uRa8PEChO51EAXCvm6F/fQjOA9ZphZZNrcfGMdhn1WZOEj
	 bnB5mnR7eCasfqB5xt5ptQVnzQPm8pbM7LHVWgRrvF7niJgvCRi42R/btT85NmVfZkZGz
	 P009u+71+dVqeRdjt465IdWJpKCx/d7JVvAAGLbGCkCb8p1sotxnZuBAf+L7eUIho3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233697;
	h=DMARC-Filter:DKIM-Signature:References:Received:X-Original-From:
	 X-Lms-Return-Path:To:Cc:Content-Transfer-Encoding:Subject:
	 Content-Type:Mime-Version:Content-Language:User-Agent:In-Reply-To:
	 From:Date:Message-Id;
	bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
	b=w9HLVOsQNNH2D3H8pquEMALtzyn9ZyKTU683cUmLfahpzeWY+jdHptDvHVh1EFgHudWv
	 lkcoBy6ixgjeBHYSsP7zR4E7b5TofUxbkESnQ66Bc3WZtpAb2ghtgRYSqFn5YMmVZIygi
	 d3nLSf2vLQs9Lfa4YSYcbPeS9+6ArsYdnbx4MSwyK+t78CHHP0WT+ZuOIFTspfQWa8iLM
	 jbPV9SLNKwPIuZsJ4giyKHqZaFSN2xFI2ph13bNUo/WO6/zjo7T4xrX/hI3mudarufVnT
	 YcBIwi/Dhir8Nyac2gWsBGQTa2s+lFo1edn5oJTxFr61NlYgBfNt/o4iVF+ojl4prpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ;
	arc=none smtp.remote-ip=209.127.231.40
Received: from va-2-40.ptr.blmpb.com (va-2-40.ptr.blmpb.com [209.127.231.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DB1606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DB1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233686; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
 b=w5ZPZKyQSIKeEjkcn6IiTcatYoDn+9L6DbVhBwmRdyzpYmDQRknj0uPhKuwRF380E+6Mmi
 idXLczvf1eGKERH1Z9XcQJxgAakk+5pxrVJHu/wkxgsfyDAONfm93GKBz3wrUWwYgPfi0E
 4mgDUcFRhylDYBxDdP9Ao85sEtklrtaRZzFNBtz6dn/75fdWZoOEv/lsZKDNbb8MNQ56J+
 lM2DEHA/iuO/7jRNASbb6wkCF+GgqkzH4LtDK3/B98JBQcQDNIKndrWIRVJGy0VVo61sbc
 Fnz+BpUkJaFInGCD3F+R1ca2fh/BWroKKMuJk90GgO4sYEmPtw4vGHqD0wMPjA==
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:34:42 +0800
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b1f9c14+1a110d+vger.kernel.org+yang.yicong@picoheart.com>
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, <atish.patra@linux.dev>, 
	<anup@brainfault.org>, <will@kernel.org>, <mark.rutland@arm.com>, 
	<pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Cc: <yang.yicong@picoheart.com>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Language: en-US
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Mon, 14 Dec 2026 15:34:40 +0800
Message-Id: <bd7b1b20-b4e6-4ec8-971f-707ce374298c@picoheart.com>

On 2026/12/10 13:50, Yunhui Cui wrote:
> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
> 
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
> 
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
> 
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>

Acked-by: Yicong Yang <yang.yicong@picoheart.com>

> ---
>  drivers/perf/riscv_pmu_sbi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>  	.probe		= pmu_sbi_device_probe,
>  	.driver		= {
>  		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>  	},
>  };
>  
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
