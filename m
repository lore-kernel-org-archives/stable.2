Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680277;
	b=NQNE2fC52UDeye9ws9EHZy7yuRcWU5NTX/cyU5IPQXZImTvK3tJGnwS8kHwcMa2qNUnT
	 YhNr8fgS+95b1PN0dpBm7FxPEzEJXfxSsHA8R+IpBdNixBFpZXEdeChkKTPjuYX/4ngqL
	 68dt8/xKHn76Xs7iXGA3vQoxUXd41Dud04nWNRKhYaYdYOHUILvOpYfXm6rpkgLH6hsUW
	 d4TowOFCrWQgEL1W2d9DkVfHINdlktNOszh1cGYIUf5772NmBCoHaskOHyjMcvkzuFDI3
	 bxIwpf2T4HQoTcfgOWBfp/r0402CNXhCKnO6n7pCfdZECrlUisBMzykJPeqeSznAfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680277;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FS0BSLhb2N130xIOhfvfEHM0ignEPGNLTweZnXDbMYc=;
	b=b3LysceDxHWp5j3Ldv6CMEdUzgXsvBFAIDxMoRIods3S/WIsY+UZKGq6M/mwbYP437GU
	 RucSZ/QLnsKkYxMPUIevJOnZsJ0k6EZFyIu9CFY4OPTKmocHKiuuK75vOEz527ra6Zpad
	 +2tNUz3Clfc44h5GkVuFQTJHQPCJ1Q3DrJrVhnR8wap6zNjz9blXUrspsxG+DsVpqKZ9Z
	 20ICVnPq+UDnu3/4E4M0wPHoNJZDbXYZJRhphS4C++4J+APtkj52Oa7M/5/+MF7WmuXso
	 v6SoCs3HaCbf7c9aZqD4uIOJBmQ970AxwvUq9iG2WNBGzeBgzIxpVMc4nNeRHH4qlFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Swri3H+q;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DD03606A31D;
	Mon,  7 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Swri3H+q
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6597F1476;
	Mon,  7 Dec 2026 13:51:12 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C4BC03F7B4;
	Mon,  7 Dec 2026 13:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796680275; bh=Kj4ekPyGLWgTS5iEhzRUt/kZ2furTvJ73qGy0rXCSx8=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=Swri3H+qrlBlLHWMI/EgXf43Mk20p02yukYznDFWQMc4HuLtVqt/ePER12Dgz6MyR
	 8GGThTJH8uhuEIO3OoQwM0A3KeH8f9GBj0D1NujY8H/mBMq0hsrGmFg41dJLhD9vBQ
	 XW9O+yQhyXLtyWN1vSfd3kN/Gfx0ecX3ITPrgNWM=
Message-ID: <135c870a-813e-4d61-98b0-388988a6fa4c@arm.com>
Date: Mon, 7 Dec 2026 21:51:11 +0000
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
From: Ben Horgan <ben.horgan@arm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
 James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, Fenghua Yu <fenghuay@nvidia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261124135843.2276437-1-liguangshuo@mail.sdu.edu.cn>
 <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
Content-Language: en-US
In-Reply-To: <fb3fb17f-efc5-40db-8b03-99f57f2dcd16@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Guangshuo,

On 03/12/2026 16:29, Ben Horgan wrote:
> Hi Guangshuo,
> 
> On 24/11/2026 13:58, Guangshuo Li wrote:
>> The PPI device IDs are allocated separately from the MSC. If subsequent
>> resource discovery fails, probe destroys the MSC without freeing its
>> per-CPU allocation.
> 
> The device id is also leaked if the MPAM driver is torn down e.g. due to an error interrupt or an MPAM-Fb transport
> failure. Your patch looks to also handle this case.

Actually it doesn't handle the mpam_disable() case where MPAM hits an error condition and is disabled until the next
boot. The devres release never happens on that path as the driver isn't remove but the memory should still be freed as
it will never be used again. I was expecting that we'd be able to use mpam_free_percpu() there but that's been removed. [1]

[1] https://lore.kernel.org/all/20251111144104.910241-2-andriy.shevchenko@linux.intel.com/

Thanks,

Ben

> 
>>
>> Use devm_alloc_percpu() so the device releases the allocation when probe
>> fails. Its cleanup remains valid even if the MSC is freed beforehand.
>>
>> This issue was found by our static analysis tool under development.
> 
> This can be below the --- rather than in the commit message.
> 
>>
>> Fixes: 49aa621c4dca ("arm_mpam: Register and enable IRQs")
>> Cc: stable@vger.kernel.org
> 
> This is just a small leak that happens when MPAM is already not usable so Cc stable isn't necessary.
> 
> Thanks,
> 
> Ben
> 
>> Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>
>> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
>> ---
>> Changes in v2:
>>   - Use the arm_mpam subject prefix and describe a memory leak.
>>   - Add Fenghua Yu's Reviewed-by. No code changes from v1.
>>
>>  drivers/resctrl/mpam_devices.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index 27abf60f4d67..ba341a6a59ce 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -2351,7 +2351,7 @@ static int __setup_ppi(struct mpam_msc *msc)
>>  {
>>  	int cpu;
>>  
>> -	msc->error_dev_id = alloc_percpu(struct mpam_msc *);
>> +	msc->error_dev_id = devm_alloc_percpu(&msc->pdev->dev, struct mpam_msc *);
>>  	if (!msc->error_dev_id)
>>  		return -ENOMEM;
>>  
>>
>> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> 

