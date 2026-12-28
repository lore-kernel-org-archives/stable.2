Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417966;
	b=OzUiYropFOpyoh0A2fru3eG5F9VqsrowaR/A1RAo2dIsMVxpvFSRMnt4Eg4yS4VXQe9R
	 hrBOhvq7pAMRoGQIY+V7ovIs+kmSQJ0MU5SXCGYC5ztakrPzArAYdHNYuWf2m/tCvTztI
	 X+b1G2Tzuq0YXWk+wPjeDBUSFP//T08bYoaFXmYpLonXUzHMprkLGDRdERCD3cnKwDFNn
	 oZHMdkrncXWU18WFTMvEa9h8Js1n/aQdbjVk60imFTXa+3y0nfi0YgMm0KwAD8pEFgStY
	 cldzhPetfVNpJ38wxRtCIa7nERF9P69YtJLLcSapFiK2bYwJWkWKCYwy0K/uXRsisRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417966;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2DRpDRIAeuYvHB6slQDwpMnau0kYSZjxRViU5wB7yHA=;
	b=LrbWTV5YXmcYY+sfShe6Ujy6N/RcXFRwvxenwccUgXI5mCnoyCwmSpiTc21fW9/qG8Sb
	 eaVQ5vtGPKz0e026ZyDbY4/zHJE51OQS57Q/pfpYmlkwWrEORkfR6X39O1ZUvfKycCvj8
	 fpcvksVJc1IzfojrAGP0hSrREDA8gYYy9hOZEf6CCF4PTID02zDSAGUZLnKvxnsU1yn3h
	 AoU6dR5+HWSnmHtSAsfUKec9xJSDfnk1rbgtY7trl6RT9eRi142bOQV1+bH6ovYxyYTuH
	 yFQcDY8/EkUJQ3+emcgLSUjzqgKSC2IPGcdhoz7ON1C3zU2JmmnpJezFKQQCOwqC3YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMyyqmKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66764606A31F;
	Mon, 28 Dec 2026 00:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMyyqmKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69131F000D9;
	Mon, 28 Dec 2026 00:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798417966;
	bh=2DRpDRIAeuYvHB6slQDwpMnau0kYSZjxRViU5wB7yHA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jMyyqmKhV7CJ4ZBzkyO8ixTaqZEE9jxNgsj+DUAHzYxdHSIaw7/T9CRmED40Taa2P
	 fAqf/6s0UqDI/Lk422rX07y+KuF55nvdUb6yB8xgqtY6wQVKbltz89bVS2MI+sLZuP
	 QPdg1xrjYc6F0INVUFmker/vqPArGruCyf70Mt5i8sfF1X2XnWJx/HqgnZsXMWDaHW
	 77bqV0p9Kj06PmXWbiOrW8jCtlPU2kRphE9/MC7OrEJ8Mnygh9CvcPA+YOMPYQ6WK6
	 IAnRQ+whaEHRnEogYbDNvSWjz7B5T20L7BguUlxrYVWzVaSMyada5VtHS/f8JI+JRU
	 3bF5OhWX6YzBg==
Subject: Re: [PATCH net v2 1/2] gve: Only assign IRQ affinity to online CPUs
From: netdev-bot+sashiko@kernel.org
To: joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com,
 maolson@google.com, amaan.cheval@gmail.com, nktgrg@google.com,
 horms@kernel.org, jeroendb@google.com, awogbemila@google.com,
 csully@google.com, eugenehlee@google.com, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 00:32:44 +0000
Message-ID: <179841796444.179043.11391996048763565347@kernel.org>
In-Reply-To: <20261224001915.287248-2-joshwash@google.com>
References: <20261224001915.287248-2-joshwash@google.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message of "gve: Only assign IRQ affinity to online
  CPUs" does not describe the user-visible impact of the bug, and its…

--

gve: Only assign IRQ affinity to online CPUs

This commit replaces gve_get_node_mask() with gve_get_numa_cpu() so that
queue IRQ affinities are only assigned to online CPUs, preferring the
device's NUMA node. It also holds cpus_read_lock() while setting affinities
in gve_setup_notify_blocks() and splits the TX/RX block indices on
priv->num_ntfy_blks / 2.

> gve_get_node_mask() returns cpu_all_mask when priv->numa_node is
> NUMA_NO_NODE, and gve_setup_notify_blocks() iterates node_mask without
> filtering against cpu_online_mask or holding cpus_read_lock(). As a
> result, IRQ affinities can be assigned to offline CPUs or walk past
> nr_cpu_ids if the device's NUMA node has no online CPUs.

[Severity: Low]
This isn't a bug in the code, but could the commit message describe the
user-visible impact, and is "IRQ affinities can be assigned to offline CPUs"
accurate as written?

The old gve_setup_notify_blocks() in
drivers/net/ethernet/google/gve/gve_main.c could pass cpumask_of(cur_cpu) for
an offline CPU (NUMA_NO_NODE with cpu_all_mask), or for cur_cpu >= nr_cpu_ids
(empty node mask), to irq_set_affinity_and_hint().

However, the genirq core appears to reject such a request before it reaches
the irqchip:

kernel/irq/manage.c:irq_do_set_affinity() {
    ...
	cpumask_and(tmp_mask, prog_mask, cpu_online_mask);
	if (!force && !cpumask_empty(tmp_mask))
		ret = chip->irq_set_affinity(data, tmp_mask, force);
	else if (force)
		ret = chip->irq_set_affinity(data, mask, force);
	else
		ret = -EINVAL;
    ...
}

The caller then stores the hint and discards that error:

kernel/irq/manage.c:__irq_apply_affinity_hint() {
    ...
		scoped_irqdesc->affinity_hint = m;
		ret = 0;
	}

	if (!ret && m && setaffinity)
		__irq_set_affinity(irq, m, false);
	return ret;
}

So the vector would keep its previous or default affinity, and only
affinity_hint would refer to the offline or nonexistent CPU.

Is the observable effect then lost IRQ spreading and NUMA locality plus a
misleading affinity_hint, rather than lost interrupts, a stalled queue or an
out-of-bounds access?

> This issue was found by Sashiko during review of a related XPS change
> and confirmed by code inspection but not triggered directly. The fix was
> tested on single-NUMA and multi-NUMA GCE gVNIC VMs using both GQI and
> DQO queue formats.
>
> Fixes: d991666b7b69 ("gve: make IRQ handlers and page allocation NUMA aware")
> Cc: stable@vger.kernel.org

Since this is tagged for stable, would it make sense to add a sentence or two
stating that effect? Documentation/process/submitting-patches.rst asks for
this in the same situation:

    Even if the problem was spotted during code review, describe the impact
    you think it can have on users.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224001915.287248-1-joshwash%40google.com
