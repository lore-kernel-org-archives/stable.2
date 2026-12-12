Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120009;
	b=AUO8bTI7J4cMPVvVaSJkfEdYW/xJX1yu/qheEhsgNIHD9Aog7YfE95lKDQw0aeRJ+g3r
	 P8LuSbNCiKNz+zjC+GBSXBQhoVEaWWSoawKeTS5DnuxdffA/AoCoBvLWzRk3rad3YRAQt
	 ku1nBu21LmAMnR97+h+HNwM8BqvFcm8+w25/DD/VMI6dUISZ/RdH7UZls+loZsvSyUUgb
	 vXApPkJleFqdcWEp+dGD/DoVUneHFwUqv1ufl503sEacyYuROIFl7R0VvtymvQ4Yh+gvI
	 we4/rfU5BVuQHZhtW1UfQ4BhRV6M7WsJbQibQRnAbJl3QBZP+hioU+nTH309QBzdhWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120009;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jjYm+IiwYhi0KTNl9GmzVVh9CRgY415A5ShcthgCRDU=;
	b=vOz5vFEcOE8jfJizBDajR74FaXi0Brep6tP6F+j5m29IlSUeMzRLRgtq712chpWtXs43
	 YlZEyIQp3VY3BgzgThZ2D4kW0xVDD0F6knjaAsfVFpqvSpl5CZc7tveQmVKSzo7lXju6C
	 cZDsqVXWNfn4I3I5aDcE0jRjjG+GpNUcuA91LO/D0j5KvqkQ528n3/hAuhwA5MIYtiZaT
	 r4VaJ7EpxPr4NY5YFqoIwgV5FoFYtgmzIkBgbtWw4RwsTcvi+3/vIwh3jFGUjKOFdSZGk
	 oClUqQlbfCWJHJ6YlpO1PfeETjj074kctwEu76luNJXTn89DvM07/737lK69mvQ5btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.97
Received: from out28-97.mail.aliyun.com (out28-97.mail.aliyun.com [115.124.28.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EDF606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 00:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07521245|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0036822-0.0132643-0.983054;FP=16415158883834269163|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhang_wei@open-hieco.net;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kMXn.N0_1797119998;
Received: from 192.168.1.5(mailfrom:zhang_wei@open-hieco.net fp:SMTPD_---.kMXn.N0_1797119998 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 13 Dec 2026 07:59:59 +0800
Message-ID: <017a0b91-38c5-4b20-aba0-60d999dea600@open-hieco.net>
Date: Sun, 13 Dec 2026 07:59:58 +0800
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
Subject: Re: [PATCH 6.12.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Borislav Petkov (AMD)" <bp@alien8.de>, Zhen Yang <yangzhen@hygon.cn>,
 Qiming Deng <dengqiming@hygon.cn>
References: <2026121037-lucid-thrill-1df4@gregkh>
 <20261210161001.3575180-1-sashal@kernel.org>
Content-Language: en-US
From: Tina Zhang <zhang_wei@open-hieco.net>
In-Reply-To: <20261210161001.3575180-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sasha,

Thanks for the backport! Looks good to me.

Acked-by: Tina Zhang <zhang_wei@open-hieco.net>

Thanks,
Tina

On 12/11/2026 12:10 AM, Sasha Levin wrote:
> From: Tina Zhang <zhang_wei@open-hieco.net>
> 
> [ Upstream commit d430c96a291a9c2e7f9a279e8bf9ec252d18c4a9 ]
> 
> The XSAVES malfunction described in AMD Erratum 1386 also affects certain
> Hygon Family 18h processors. Under specific conditions, XSAVES may fail to
> save XMM register state, allowing stale register values to reappear after the
> state is restored.
> 
> The failure mode is documented as Erratum 1386 in "Revision Guide for AMD
> Family 19h Models 00h-0Fh Processors", Publication #56683.
> 
> None of the affected processors enumerate supervisor XSAVE state components.
> XSAVEC is therefore equivalent for their enabled state components and is not
> affected by the erratum.
> 
> Family 18h models 00h through 06h and model 10h are affected. Other Family 18h
> models contain the fix in hardware.
> 
> For the following model and stepping combinations, the minimum microcode
> revisions containing the fix are:
> 
>    Model  Stepping  Microcode
>    04h    0         0x9040000f
>    04h    1         0x9041000f
>    06h    0         0x9060000f
>    06h    1         0x9061000f
>    10h    0         0x91000004
> 
> These are the only known steppings for those models.
> 
> Disable XSAVES on affected processors unless a matching model and stepping
> entry identifies a sufficiently recent microcode revision containing the fix.
> This allows the x86 FPU code to use XSAVEC instead.
> 
> Signed-off-by: Tina Zhang <zhang_wei@open-hieco.net>
> Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
> Reviewed-by: Zhen Yang <yangzhen@hygon.cn>
> Tested-by: Qiming Deng <dengqiming@hygon.cn>
> Cc: stable@vger.kernel.org
> Link: https://patch.msgid.link/20261127003818.1208038-1-zhang_wei@open-hieco.net
> [ sashal: Adapted the microcode table to use struct x86_cpu_desc with the existing x86_cpu_has_min_microcode_rev() matcher. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
> index b6485817fb680..97817177bd6e7 100644
> --- a/arch/x86/kernel/cpu/hygon.c
> +++ b/arch/x86/kernel/cpu/hygon.c
> @@ -10,6 +10,7 @@
>   
>   #include <asm/apic.h>
>   #include <asm/cpu.h>
> +#include <asm/cpu_device_id.h>
>   #include <asm/smp.h>
>   #include <asm/numa.h>
>   #include <asm/cacheinfo.h>
> @@ -167,12 +168,38 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
>   	set_cpu_cap(c, X86_FEATURE_VMMCALL);
>   }
>   
> +#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) {	\
> +	.x86_family		= 0x18,				\
> +	.x86_vendor		= X86_VENDOR_HYGON,		\
> +	.x86_model		= (model),			\
> +	.x86_stepping		= (step),			\
> +	.x86_microcode_rev	= (ucode),			\
> +}
> +
> +static const struct x86_cpu_desc erratum_1386_microcode[] = {
> +	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x00, 0x9040000f),
> +	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x04, 0x01, 0x9041000f),
> +	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x00, 0x9060000f),
> +	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x06, 0x01, 0x9061000f),
> +	X86_MATCH_HYGON_MODEL_STEP_UCODE(0x10, 0x00, 0x91000004),
> +	{}
> +};
> +
>   static void init_hygon(struct cpuinfo_x86 *c)
>   {
>   	u64 vm_cr;
>   
>   	early_init_hygon(c);
>   
> +	/*
> +	 * Work around Erratum 1386.  The XSAVES instruction malfunctions in
> +	 * certain circumstances on affected Hygon processors. Clear the feature
> +	 * flag only on microcode revisions without the fix.
> +	 */
> +	if (c->x86 == 0x18 && (c->x86_model <= 0x06 || c->x86_model == 0x10) &&
> +	    !x86_cpu_has_min_microcode_rev(erratum_1386_microcode))
> +		clear_cpu_cap(c, X86_FEATURE_XSAVES);
> +
>   	/*
>   	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
>   	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway

