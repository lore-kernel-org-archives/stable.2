Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973694;
	b=VDs/g55pGSFAfLwctewSzVBA1oKG8nopfAyypK1W9+f3mnTMPACTRMo9IwDpuW+fn56g
	 UsvOPxmwaflYUsDba5GYzQvqZGRGE6L4Oy0Chictth60gz+lYm2yNs0wj/fF1o23L29y9
	 PpxNVfRZDwZQoNVt8qkVtcSzT+5D9bAzN7po1HTYMy3WzyYAxbNnMIVej9EEKGBdVanrk
	 eiNGioCK8/UXjHPrX0XeyVgXX0Icx67QP4TrQhN3Heg3UUC1ltdnCY+NlL67713LUuyF/
	 qBRYC765kkNPjSbGRJRXmzaXwuDPTXMmO+kGou9TocJpk0o/b3Knt5DthojHZ62guEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WDP5NBqJdb27N/Xho2FLJWtQlwoOhdG+hDWtQBtQiQg=;
	b=v+KuVaFR8PlDjSGQ076BabeylLAGkmK6p6ZIzI91OQ+gNVv9wgGwHDzq0cHJWjG/HLrJ
	 50YvulogRTwKTIpa2yTCnsebXfw9o/Gpfu9v7zjU0xrJ0FCzOPFC7PGEM9U0WIHK4/fga
	 jqXVc1scvGCLYZlXLoJE+0pgv+myx9TjyM8/d3qZLV2lJsjQ4oUkSxSLwmd18274+7x+j
	 CqVB3r9vLLpCpAajOADudPtv3NRlF8HNr4g44YvzNpjtw3bi/LDSzH1LS3Q4HRK1T3VEK
	 EQ9+m1wB4fejZFOfZScbVu8BF9p9QZGIv3wW+rWzu0jauE8GYkqpRXR8rvFflc8EGag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F;
	arc=none smtp.remote-ip=91.218.175.120
Received: from mta0.migadu.com (out-120.mta0.migadu.com [91.218.175.120])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24096606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24096606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E7GfxTJgcye98zKklsO2jmOWd8Yf5oKCm4U3MPLf8i4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973692; v=1; x=1797578492;
 b=VoZEdO3FjGAxVyQXS+eYxhajjk7k8NFrh3vlRR4lVLKTRmG2l9GQneGXBO0A7n54whNWqYai
 pP+0YhL8xOopUo2Zc7V28dyggaEv4g9yXty1u29UHeg7MwRAauyZuV9j01gLHTC/Py7nwktRhh3
 +e7mBNVeGvHt2RVG6Xra2Np4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff050886e6aeaf9b;
	Fri, 11 Dec 2026 07:21:32 +0000
X-Mizu-Trace-ID: ff050886e6aeaf9b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
Date: Thu, 10 Dec 2026 23:21:23 -0800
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
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: yunhui cui <cuiyunhui@bytedance.com>,
 Yicong Yang <yang.yicong@picoheart.com>
Cc: anup@brainfault.org, will@kernel.org, mark.rutland@arm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 thecharlesjenkins@gmail.com, linux-riscv@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
 <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/10/26 7:46 PM, yunhui cui wrote:
> Hi Yicong,
>
> On Thu, Dec 10, 2026 at 4:44 PM Yicong Yang <yang.yicong@picoheart.com> wrote:
>> On 2026/12/10 13:50, Yunhui Cui wrote:
>>> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
>>> through sysfs, a subsequent perf_event_open() dereferences NULL in
>>> pmu_sbi_ctr_get_width().
>>>
>>> The built-in driver initializes a single PMU at boot and has no remove
>>> callback. Unbinding therefore leaves the original PMU registered.
>>> Rebinding fails with -EEXIST, and the probe failure path frees and clears
>>> the global pmu_ctr_list still used by the original PMU.
>>>
>>> CPU PMU drivers generally do not need manual binding or unbinding. Set
>>> suppress_bind_attrs to disable these sysfs interfaces.
>>>
>>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
>>> ---
>>>   drivers/perf/riscv_pmu_sbi.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> --- a/drivers/perf/riscv_pmu_sbi.c
>>> +++ b/drivers/perf/riscv_pmu_sbi.c
>>> @@ -1587,6 +1587,7 @@
>>>        .probe          = pmu_sbi_device_probe,
>>>        .driver         = {
>>>                .name   = RISCV_PMU_SBI_PDEV_NAME,
>>> +             .suppress_bind_attrs = true,
>> reason for not fixing the legacy driver as well? the
>> issue also exists there.
> In my opinion, the legacy driver may be cleaned up separately later.

I think it's time to remove the legacy driver altogether. It was added 
because there
were not many platforms supporting hpmcounter at that time.

I think there are enough boards available now-a-days in RISC-V that I 
doubt if legacy
driver gets used at all. I am all for deleting it completely.

I will take a stab at it once the counter delegation series is merged in 
7.5 unless someone
objects to it.

> Thanks,
> Yunhui
>
>> thanks.
