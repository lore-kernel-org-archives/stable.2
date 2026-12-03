Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315344;
	b=cwugsdIXmhXxFIo1rbS4BdiDQZskxRQ+zcs7tTuqFfw/9siLgJ12FYBmrKHsLZ+0iGpB
	 aIt4TQz9OHV2rI1EJgwL4PTT/UCMyW2ldM3MSrtdgBvtUhFP9LyyWRWaoP0FgsstXTM4m
	 DDBEkmYG4pfvYIZJxvysP3Kpq9dJin7V6C6F6N2n3UnNHfonduAiiCjBdslIp38VLS8HK
	 FDVaCn8E3mmLKoUO9oLrS1scj6bDruT1+B343i1PZdTXIGe1GQ4gCxoapVU7Qph1RAsn7
	 tT83eCX3TQ2PcF4h8n50c2EyZpL0A+2WwaRzfajWY5NDlAC8nFPLW3N6m3leLcIxpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315344;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FuwGuTyydiGaRNS6MUn2rbDbcvMn6VAUvZXwQBBIjPc=;
	b=ZOh2LWi+3yYN9Be6XLB3rBORT2rj/YjaQ+FqPcn4MbCbHzr467C6qGQjQa1bt5UVmsF+
	 wSJqWA1owBkzENSdKpFv+xTXA78/W7D+sPgnXnHq6f5GGHI6dJlV9jGFkI/bj78slO3Qd
	 8K/YOMRuJjQXjhP/2Xdskhk9R6Vbw7X5Jd/jCPZFUzLNB8GYNrDeGqrcxqaY1pmFL7bZV
	 em4oK1gnEkQcD0RdAZO4OpQib6D6Ys6VHhmTcD84JQu85gaKKU5WGhbcCM8QLuwMemkHM
	 XiFEWxrv7m6d2xQaC1EB5HnYZySAa4HwPJzLSWV/SDk6ziEcmzjCmT/+tqFNMGeqp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aImUgY1G;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EE2E606A322;
	Thu,  3 Dec 2026 16:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aImUgY1G
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BABC81477;
	Thu,  3 Dec 2026 08:29:00 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.91.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 17FE23F86F;
	Thu,  3 Dec 2026 08:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796315343; bh=pB4K4AZS558JUl++u3UvWYE/9/HczqQfRHgL3Gk0zu8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aImUgY1G4/w0wEfBFLE6CDonlitpFXAEkhQqd/0wgwGageKVXBZZWbVOmeJQAWf4Z
	 g3jr7rpm7aMvC5gEmem4z2tHpGnKTjR1KRD4UCFU4h/EP9DapzPhe5SOEQfquryYfm
	 SvMDv30lrEiDYbOxDIiJuysUEuCsh9F/Zjp3hco0=
Message-ID: <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
Date: Thu, 3 Dec 2026 16:29:00 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH v2] arm_mpam: Fix potential per-CPU memory leak on probe
 failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Guangshuo,

On 24/11/2026 13:58, Guangshuo Li wrote:
> The PPI device IDs are allocated separately from the MSC. If subsequent
> resource discovery fails, probe destroys the MSC without freeing its
> per-CPU allocation.

The device id is also leaked if the MPAM driver is torn down e.g. due to an error interrupt or an MPAM-Fb transport
failure. Your patch looks to also handle this case.

> 
> Use devm_alloc_percpu() so the device releases the allocation when probe
> fails. Its cleanup remains valid even if the MSC is freed beforehand.
> 
> This issue was found by our static analysis tool under development.

This can be below the --- rather than in the commit message.

> 
> Fixes: 49aa621c4dca ("arm_mpam: Register and enable IRQs")
> Cc: stable@vger.kernel.org

This is just a small leak that happens when MPAM is already not usable so Cc stable isn't necessary.

Thanks,

Ben

> Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> Changes in v2:
>   - Use the arm_mpam subject prefix and describe a memory leak.
>   - Add Fenghua Yu's Reviewed-by. No code changes from v1.
> 
>  drivers/resctrl/mpam_devices.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
> index 27abf60f4d67..ba341a6a59ce 100644
> --- a/drivers/resctrl/mpam_devices.c
> +++ b/drivers/resctrl/mpam_devices.c
> @@ -2351,7 +2351,7 @@ static int __setup_ppi(struct mpam_msc *msc)
>  {
>  	int cpu;
>  
> -	msc->error_dev_id = alloc_percpu(struct mpam_msc *);
> +	msc->error_dev_id = devm_alloc_percpu(&msc->pdev->dev, struct mpam_msc *);
>  	if (!msc->error_dev_id)
>  		return -ENOMEM;
>  
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

