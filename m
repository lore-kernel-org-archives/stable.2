Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119984;
	b=1M9LimM5F9xmpKHnxiTJ6DZJnhi1+dJiG+Y/jDimay8IUmaI4Ff/39eiZXjJeMRYsLOE
	 y3x4wA8G5MkaSFUl7J+3K03jH3G8wOfE9aOW9Z4RmRgFBawZ0MA9U2QAc8Kuvf9a1J8HV
	 rFuk+94zEaqYeb3EKH41jNXkqRRdi08Wh9DQkslZUniNhVCfJ/J/2AHYInqjglRiYZjs5
	 Dmzn4VurIoU4oX/9HpxeLeq3z2qUBWtjuB72aKeCexe/XVZ1XbJCBr0aYdXNdhyrX0uIA
	 BBoohYPCpN2NS4UNaM6tVCmVCLfjthq671+KA2KMYsALJg25O9csa3x5fSfIEkCPkSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119984;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r81cYUKbPbLVRvLzg4ucph9jB6hN/d+Sml+/rp2xg5U=;
	b=5S3nM2qntJzF7+oQUk9aRE/KAqqfO1Uqbc9/SRm1CPGB+6mZCK+sQLZlby6mttNH0TDf
	 CfvSNQZ+yitmpWQHqhW95Ix11hYvIbSFGlbD40ZwMWub6JyZg0GC5n4hCKGSRZCaL0hKK
	 iS2wMK+txM4n6yf4QMoT8UiTxNk4+3DnISklP/TLQD6EsNuI+YS8YWz6zS0Tf1CdTixfE
	 FB9iejuwkToOwdjplyeIbKKM69BUhEVW35YVY1jBmFhC4xd//qSz4aXKMw0F9f151hKxz
	 dlKJLTfk6yY+YiHBHXQ6bKftFVoItN+KdT4AKUIE5i0VwYJJo0ced7dR8zNRC4pngCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3675E606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3675E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07522725|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0040113-0.0263708-0.969618;FP=16415563504113356267|1|1|4|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=zhang_wei@open-hieco.net;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kMXjBDv_1797119973;
Received: from 192.168.1.5(mailfrom:zhang_wei@open-hieco.net fp:SMTPD_---.kMXjBDv_1797119973 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 13 Dec 2026 07:59:34 +0800
Message-ID: <6cab3518-54e3-4134-a6d4-5311f2ff6221@open-hieco.net>
Date: Sun, 13 Dec 2026 07:59:33 +0800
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
Subject: Re: [PATCH 6.6.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Borislav Petkov (AMD)" <bp@alien8.de>, Zhen Yang <yangzhen@hygon.cn>,
 Qiming Deng <dengqiming@hygon.cn>
References: <2026121037-kelp-tropical-14df@gregkh>
 <20261210161256.3618205-1-sashal@kernel.org>
Content-Language: en-US
From: Tina Zhang <zhang_wei@open-hieco.net>
In-Reply-To: <20261210161256.3618205-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sasha,

Thanks for the backport! Looks good to me.

Acked-by: Tina Zhang <zhang_wei@open-hieco.net>

Thanks,
Tina

On 12/11/2026 12:13 AM, Sasha Levin wrote:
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
> [ sashal: Inlined the microcode check in init_hygon() using x86_cpu_has_min_microcode_rev() with explicit x86_cpu_desc initializers. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
> index 6d3a276cbcba4..aa67686c516bc 100644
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
> @@ -295,10 +296,36 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
>   	hygon_get_topology_early(c);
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

