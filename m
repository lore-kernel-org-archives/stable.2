Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487165;
	b=rL0JzgP/DIFzxvLqX9cf5/BO+C/kuOsfFvKAY6d/rReQpVhnKIt20sleJVya5pt/PHni
	 hqIxDVrwd+ZfMW1ZV/DYoCGuUxXjQhZppQv/i5d0uCTvCTlyCSOuspxURvUCQ+lJe0piP
	 NfpZtSSrCXA9paDou8hI4R2uRbgopSzUTEW5Ehpn/GFOzS7DjmVtDO9PjYKamggLIU+FR
	 ff62md3Q2WruuPRiPLSmjizO+0zUPRMq18UUl74XWeJTVurusA3bJeV0Tres/bgzye6/e
	 sJH/Q+NUV4fGV7SvVnPrmcH6yebgXWV6CgItHgJSMEmI5BHXrRmzeUpNzGjG1nY1qHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Cc:References:
	 Content-Language:From:To:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tbrWZ8+zUGe0EpMrPBPYtD267C7iJeJQA7bW9JXVrvY=;
	b=hrKr396ap9W45Qyg8kqNmdj57bxt746ycjO3G1T/2IV2gb1ZMKQ96JUp/Qy2nKY2X8pn
	 0EEXR2eD8V9u80vWbznBUXJt6RIaKSMJu/+xlgHrsGznsM+0wzTwMkIhgwx55ibA0lcyP
	 Ukhu+2RSbWd4xleYtdOg7pSsAcqGlUx8NNuSmzH7ubUGbkCnNgO892wl1e5W/0zXIbQOo
	 Iw0c7WJX32BqcrkECFeIbQ9cGk1pD7aKdD/EkDPNvWs5uC4J6VEaUGseNIYJ7BRyhuIx0
	 xPGehy7owWjb9thjxVHE4H7tu7awTQY0SbJ555VIbkY/ZP1yY23ZRn2z5FxcVc/qyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bJwdKJFy;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF16606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bJwdKJFy
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2749845e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797487163; x=1798091963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:to
         :from:content-language:references:cc:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbrWZ8+zUGe0EpMrPBPYtD267C7iJeJQA7bW9JXVrvY=;
        b=bJwdKJFyw2iZcdHRFE4TL7ZAD/CHwR+mJn44bpbmsv3pQziXyUAp9V7lUXAxkH8HUv
         u3cj+hOgkpqtiTSfFQR9PDqHc3sPvnPCGMaAoJnzUkwZqjuUaARvOfqpZThZAdB1XEil
         zMuoSW2EJdtNr+1VUamBcBT8bgI9m5XFuSSq2aAdzx/jME6mLk2/7V1hsDpYyZ/Ewdyv
         N/oumQ7aJMBNf+Ly5F9YJloV6d/DI2X9ymH6deRpj3daP6R2OSzxkvNoxCWI/YHTyfJZ
         mqyWCKzcytxrO7LmL1R9ab5wUdWLqxB3bY5HZsuA754Ga1Dy/VwewWNh2ef4kdGSCIk/
         wHmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487163; x=1798091963;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:to
         :from:content-language:references:cc:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbrWZ8+zUGe0EpMrPBPYtD267C7iJeJQA7bW9JXVrvY=;
        b=2rddz4v8giPaayKcjloTdgvG/jAEazL2KT9cgT8AEsi7lqBt/KeHI1GiGsBFSE/T6y
         uea8h7nfe9/9N00svdZHJdaVsmfB0y9HNUiCkUtlfXkB1qbMcug1lZVngVZDsA0MqwuK
         XorpV+eQTLsYmvst2PdZ5WRBahhvo+4oY+o5WsYKj+ds1EL+UCbbrp09Gd3R1nCH7RlX
         cYlMTv/CcW4wY60kptaNDVE+aWOPIXICD/kdEtfvB+gkTISv5yWMLsBK0qer1ILgAq81
         CIEB20/nH8odYldxkTS3QPawF8z+oaYIPH5XPXHAsCKJANFG4t9X7/KHz5sUvjYgWXQ/
         T63A==
X-Forwarded-Encrypted: i=1; AL+hErH/EMEdpPSbtiVucLIMTRMRz9/wNcmMutCaArLzEstMF8V8ZO/xqskeJG834ucS/lxjwIqHOcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb+ggPlOfgrEI1W9mc5WApQ2ey8nfXrMULtlzKaWbhegJI3ucW
	S8ionf6CnSR4BKa+GNsB+FR4WZbyENSag08LnvVTbxXjtOLyb+cTQa2+OU0vBIjjOpE=
X-Gm-Gg: AZFdTZd7RULSRu0nF8QDS9poKltzNHLXd2kkVuZwh48uy3pjsHQUHeRbcoGlU6Dkj/i
	QDM3e403KtDNOr1LY9tjk4pjK/W726tzD/RRx/4hu2u/PwLLVaEQmdmAzYS+qGz472hbD5Fm3xD
	XHwI08tn+iOyJIMMELZgnHSHT3P8ARRI/g9CH8YUFebHCvSVm4a4X4+3+0ajkcvg+4CdoogH20p
	Fm1Y6uotLXFIJs6VoSTXhUYWbCYr1GGdfCL+VZ0RKu2yW3SWmlQNIeDqNs1dj06GDdOAciVCi7h
	D7tFYV1fxx2QoDlNJqAgYZjr4bs6AL7nu5JJJ4IaM+TisixJxZWuaO8FDNQk+VlRGlAcw6i4U/j
	JQCjquVmu2Jbn8VIBsN3E5UOgGDihKLYm0vKVieFH+fJXGXzerUJc4jpChgIgPPoq5BPr28vqiq
	1LulI6LfI1lHhl+pZvTstCjno7bwuGF5CrHpral1+XglTOz/mtrFsV61nTHDgNvwpSHgiG2W9eO
	fGmSkMlU+BVS+TkydPWhcb3xc6x19vqBK55O+f8J83Hd9HdevwTkAcAGuhnlRInnGUhNWFuarm/
	NpNM5c3b0gZZemCKBDPVbtn1GZnwvLr0z+OO3yE3EqaWXBDN0avTvIK3gA4DV1o0TqRqcEvGPRc
	=
X-Received: by 2002:a05:600c:a41:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bd9e11be54mr11639765e9.13.1797487163584;
        Wed, 16 Dec 2026 21:59:23 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92876c72sm100026835e9.2.2026.12.16.21.59.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:59:23 -0800 (PST)
Message-ID: <7d0e8e99-0664-4808-ae08-d9302349397e@suse.com>
Date: Thu, 17 Dec 2026 07:59:22 +0200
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
Subject: Re: [PATCH v4] x86/devmem: Drop /dev/mem access for confidential
 guests
Cc: x86@kernel.org, stable@vger.kernel.org,
 "Naveen N Rao (AMD)" <naveen@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Dan Williams <dan.j.williams@intel.com>
References: <20261216200906.293323-1-nik.borisov@suse.com>
Content-Language: en-US
From: Nikolay Borisov <nik.borisov@suse.com>
To: Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Xiaoyao Li <xiaoyao.li@intel.com>
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261216200906.293323-1-nik.borisov@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

[Adding Rick and Xiyaoyao to CC]

On 16.12.26 г. 22:09 ч., Nikolay Borisov wrote:
> From: Dan Williams <dan.j.williams@intel.com>
> 
> Accessing /dev/mem in a Coco guest is fraught with situations which can
> trigger an EPT violations and result in guest termination. While certain cases
> of such danger accesses to ram got fixed under TDX, other cases for MMIO acceses
> can't be fixed. Similarly, SEV-SNP  also exhibits cases where raw access to
> memory could cause guest termination.
> 
> A non-exhaustive list of causes:
> 
> - devmem access to "unaccepted" confidential memory, i.e non-ram pages
>    below 1mb, this is pertinent to SEV-SNP.
> 
> - For *system RAM* above 1MB, it's possible the kernel maps it as
>    shared which will conflict with the private access via /dev/mem
> 
> - Accessing an address without a backing memory, as such access via
>    /dev/mem is mapped private, which in turn would cause an
>    EPT_VIOLATION, which eventually will be propagated to QEMU as
>    KVM_EXIT_MEMORY_FAULT and result in guest termination
> 
> - For TDX Connect MMIO accesses, it's possible for a private access to
>    MMIO to be initiated to an unaccepted memory which can cause a VM
>    hang/termination
> 
> While there is an existing mitigation to simulate and redirect access to
> the BIOS data area with STRICT_DEVMEM=y, it is insufficient.
> Specifically, STRICT_DEVMEM=y traps read(2) access to the BIOS data
> area, and returns a zeroed buffer.  However, it turns out the kernel
> fails to enforce the same via mmap(2), and a direct mapping is
> established. This is a hole, and unfortunately userspace has learned to
> exploit it [2].
> 
> This means the kernel either needs: a mechanism to ensure consistent
> plus accepted "encrypted" mappings of this /dev/mem mmap() hole, close
> the hole by mapping the zero page in the mmap(2) path, block only BIOS
> data access and let typical STRICT_DEVMEM protect the rest, or disable
> /dev/mem altogether.
> 
> The simplest option for now is to revoke memory access via /dev/mem for
> confidential guests. Require confidential guest userspace to jettison
> legacy dependencies on /dev/mem similar to how other legacy mechanisms
> are jettisoned for confidential operation. Recall that modern methods
> for BIOS data access are available like /sys/firmware/dmi/tables.
> 
> Preventing access to /dev/mem constitutes a user-visible change but it's
> not expected to cause problems for modern guests.
> 
> Cc: x86@kernel.org
> Link: https://sources.debian.org/src/libdebian-installer/0.125/src/system/subarch-x86-linux.c/?hl=113#L93 [2]
> Reported-by: Nikolay Borisov <nik.borisov@suse.com>
> Closes: http://lore.kernel.org/20250318113604.297726-1-nik.borisov@suse.com [1]
> Fixes: 9aa6ea69852c ("x86/tdx: Make pages shared in ioremap()")
> Cc: stable@vger.kernel.org
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Acked-by: Naveen N Rao (AMD) <naveen@kernel.org>
> Acked-by: Ard Biesheuvel <ardb@kernel.org>
> Acked-by: Arnd Bergmann <arnd@arndb.de>
> Tested-by: Naveen N Rao (AMD) <naveen@kernel.org>
> Signed-off-by: Dan Williams <dan.j.williams@intel.com>
> Signed-off-by: Nikolay Borisov <nik.borisov@suse.com>
> ---
> 
> V4:
>   - Added Ard's/Arnd's Ack-by tag
>   - Removed Dan as the patch has gone several iteration and he hasn't commented on them
>   - Reworked the changelog to include reasoning from Xiaoyao Li's
>   - Incorporated Rick's suggestions in the changelog
> 
>   arch/x86/Kconfig   | 2 ++
>   arch/x86/mm/init.c | 9 +++++++++
>   2 files changed, 11 insertions(+)
> 
> diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
> index 3159852fd6b3..52daab4758cf 100644
> --- a/arch/x86/Kconfig
> +++ b/arch/x86/Kconfig
> @@ -901,6 +901,7 @@ config INTEL_TDX_GUEST
>   	depends on X86_X2APIC
>   	depends on EFI_STUB
>   	depends on PARAVIRT
> +	select STRICT_DEVMEM if DEVMEM
>   	select ARCH_HAS_CC_PLATFORM
>   	select X86_MEM_ENCRYPT
>   	select X86_MCE
> @@ -1490,6 +1491,7 @@ config AMD_MEM_ENCRYPT
>   	bool "AMD Secure Memory Encryption (SME) support"
>   	depends on X86_64 && CPU_SUP_AMD
>   	depends on EFI_STUB
> +	select STRICT_DEVMEM if DEVMEM
>   	select DMA_COHERENT_POOL
>   	select ARCH_USE_MEMREMAP_PROT
>   	select INSTRUCTION_DECODER
> diff --git a/arch/x86/mm/init.c b/arch/x86/mm/init.c
> index 079f8c7e9e3c..b4ff015cd770 100644
> --- a/arch/x86/mm/init.c
> +++ b/arch/x86/mm/init.c
> @@ -8,6 +8,7 @@
>   #include <linux/kmemleak.h>
>   #include <linux/sched/task.h>
>   #include <linux/execmem.h>
> +#include <linux/cc_platform.h>
>   
>   #include <asm/set_memory.h>
>   #include <asm/cpu_device_id.h>
> @@ -866,6 +867,14 @@ void __init poking_init(void)
>    */
>   int devmem_is_allowed(unsigned long pagenr)
>   {
> +	/*
> +	 * Enforce encrypted mapping consistency and avoid unaccepted
> +	 * memory conflicts, "lockdown" /dev/mem for confidential
> +	 * guests.
> +	 */
> +	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT))
> +		return 0;
> +
>   	if (region_intersects(PFN_PHYS(pagenr), PAGE_SIZE,
>   				IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE)
>   			!= REGION_DISJOINT) {
> --
> 2.56.1
> 

