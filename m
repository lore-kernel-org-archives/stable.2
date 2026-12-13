Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120093;
	b=sBYSXk0ThSxkkZwwML2dtiAHSNtHvcif5L9RnWbCFysqeboIJmE8KBMl7iVHvR9HMdUG
	 euIgJzE4CHqWOtE46//vVOyQf2L320/U8z1Tpg4DKks0A8B2obHwWjI8jbFbh9xxx8OoH
	 WOdkzAXxSaEge/ykCnMKs9p/ub3u1oAQz+Z73vrlo0EKBbTTnBbW/DH/whiLWvSGLbnqp
	 pEol79HFiu2520OPVYhN45I7xsdMiadSrhJWWZhSG6lO8gdY6JqmjJBW1lVnHqlAwpOrS
	 TuPnHQxQYK+SKzvgd5W3aQcI0fpg9CTHCMLbOLPzYlnmMBCzVw+pwwgIFZ9yOxO8Mzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120093;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lHenydKuaZkvVLZpWOYZkfswzYRvJk+MP9fG9kVDX48=;
	b=ok36El6o/ICExA5TFLM600rFVcUdWYJyA0qXYIG0t4rHKTtNhWVLceOQYatahMBOF3zT
	 SkvZPFOyRlUzeuV1EWCcLWIlpr75zVTsAQVn2NofNR1CRy+Nm5gA8ekWhszGw48sLa7fL
	 AfqAZiQ1L0769Y2OqR9V3tNerOsAblkHy6BHjEaegKuxElU/1T2LD0rWJzp6H0wyjzgnV
	 d2GR/JQKIm/2gbrw0APuVyoHDPXesI/Ct3iSPWbYsa/FZN6VyK5GBsEuR6/STbOt1x6Bf
	 70PbZY2QMuFstssa8VhPiHBrr+25q/vzCg+i94NKAdRY0G7e2TOWoZKbuTERkgNIZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE61606A31A
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 00:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07531125|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00383585-0.015476-0.980688;FP=16415563501965706667|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=zhang_wei@open-hieco.net;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kMXjDE8_1797120082;
Received: from 192.168.1.5(mailfrom:zhang_wei@open-hieco.net fp:SMTPD_---.kMXjDE8_1797120082 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 13 Dec 2026 08:01:23 +0800
Message-ID: <1d0ce9eb-8574-45ae-b7f0-c8a9f1c4af96@open-hieco.net>
Date: Sun, 13 Dec 2026 08:01:22 +0800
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
Subject: Re: [PATCH 6.18.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Borislav Petkov (AMD)" <bp@alien8.de>, Zhen Yang <yangzhen@hygon.cn>,
 Qiming Deng <dengqiming@hygon.cn>
References: <2026121036-flatfoot-feisty-69e2@gregkh>
 <20261210155704.3535948-1-sashal@kernel.org>
Content-Language: en-US
From: Tina Zhang <zhang_wei@open-hieco.net>
In-Reply-To: <20261210155704.3535948-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Sasha,

Thanks for the backport! Looks good to me.

Acked-by: Tina Zhang <zhang_wei@open-hieco.net>

Thanks,
Tina

On 12/10/2026 11:57 PM, Sasha Levin wrote:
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
> [ sashal: Inlined the upstream helper’s check in init_hygon() just before the existing code clears the 3DNow bit. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   arch/x86/kernel/cpu/hygon.c | 23 +++++++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
> index 5526209a48fa6..881801e95e2e9 100644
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
> @@ -168,12 +169,34 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
>   	set_cpu_cap(c, X86_FEATURE_VMMCALL);
>   }
>   
> +#define X86_MATCH_HYGON_MODEL_STEP_UCODE(model, step, ucode) \
> +	X86_MATCH_VFM_STEPS(VFM_MAKE(X86_VENDOR_HYGON, 0x18, model), \
> +			    step, step, ucode)
> +
> +static const struct x86_cpu_id erratum_1386_microcode[] = {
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
> +	    !x86_match_min_microcode_rev(erratum_1386_microcode))
> +		clear_cpu_cap(c, X86_FEATURE_XSAVES);
> +
>   	/*
>   	 * Bit 31 in normal CPUID used for nonstandard 3DNow ID;
>   	 * 3DNow is IDd by bit 31 in extended CPUID (1*32+31) anyway

