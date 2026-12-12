Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119937;
	b=5isLIZhVJLIBw4TcIpB8d/ujR+l1brzZLjEkSbGu/ZRXOy5yJ42hNaSsoiGlMeT5UsAt
	 arHNhVoScKt2LsqqF2ifnxX0sz7iM+0qea68qa35V4Mf2WN0MOB14W1iMTBOFpZkAOsIu
	 VU2CBolrm9x0HlpFe90tTFps2zoY3yCw//EmGWagYVQSNLgylQfMB6wPtJefBXGTez5+d
	 qi+3eY4qhYJZACeRk1IhtOQqxdwn4hyMYfCL7owj4exdVrJvrbw/i89Tl3AI8s+AkkIQS
	 iCSFmxPSOMvc4OGXJFmIsz/B4l88KNWb5XeOYxQq493mHoo5jsDXHsKprjQm0WQPY0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119937;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=15AJH6pqeC+cBkT1C2d7rgu3E8l/+XtfW3Q8lHFda3s=;
	b=A1QrQ5sgcrrlP8rJyLds8ZgPzhkGzGdsotAd6PlsTfIvSI7xWtXh6KUTcg2tN5CGssMX
	 E1rko0VI+M/CLvSgnpW5B1BOHHsk522LInOdfy4mkPas+8gjHdEVrUQO8KTAErLPzBP9k
	 l25d3gT1zOQDXLa3sCD8rISAtU1DpFqi66spi9DD+2foOVhDQLCzaJq4gvCqsMV38bd1R
	 0p/1q10NgbVw6iz7NOc+T3WXJ2t/NAY5Zdnp1mg5p/eHA6bbQ86wvKtzblGd5qytwrsxU
	 sOyhN4/6k11tH6kAndrUMpfrpTlcg6mmFIYbbAj0nZQCADF4J93ItFK71W5Tl32uZUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.169
Received: from out28-169.mail.aliyun.com (out28-169.mail.aliyun.com [115.124.28.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CC8606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0751197|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0040113-0.0263708-0.969618;FP=16415282026989161963|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=zhang_wei@open-hieco.net;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kMWz1cf_1797119924;
Received: from 192.168.1.5(mailfrom:zhang_wei@open-hieco.net fp:SMTPD_---.kMWz1cf_1797119924 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 13 Dec 2026 07:58:45 +0800
Message-ID: <b94e9512-65db-4802-838f-bbdebc9ca7a6@open-hieco.net>
Date: Sun, 13 Dec 2026 07:58:44 +0800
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
Subject: Re: [PATCH 6.1.y] x86/cpu/hygon: Work around XSAVES Erratum 1386
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: "Borislav Petkov (AMD)" <bp@alien8.de>, Zhen Yang <yangzhen@hygon.cn>,
 Qiming Deng <dengqiming@hygon.cn>
References: <2026121038-enclosure-unbaked-ca55@gregkh>
 <20261210161710.3625693-1-sashal@kernel.org>
Content-Language: en-US
From: Tina Zhang <zhang_wei@open-hieco.net>
In-Reply-To: <20261210161710.3625693-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sasha,

Thanks for the backport! Looks good to me.

Acked-by: Tina Zhang <zhang_wei@open-hieco.net>

Thanks,
Tina

On 12/11/2026 12:17 AM, Sasha Levin wrote:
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
> [ sashal: Inlined the microcode check in init_hygon() using x86_cpu_has_min_microcode_rev() with explicitly initialized x86_cpu_desc entries. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   arch/x86/kernel/cpu/hygon.c | 27 +++++++++++++++++++++++++++
>   1 file changed, 27 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
> index 3b8aeccdbc9d5..05cc006b9cab3 100644
> --- a/arch/x86/kernel/cpu/hygon.c
> +++ b/arch/x86/kernel/cpu/hygon.c
> @@ -9,6 +9,7 @@
>   #include <linux/io.h>
>   
>   #include <asm/cpu.h>
> +#include <asm/cpu_device_id.h>
>   #include <asm/smp.h>
>   #include <asm/numa.h>
>   #include <asm/cacheinfo.h>
> @@ -294,10 +295,36 @@ static void early_init_hygon(struct cpuinfo_x86 *c)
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

