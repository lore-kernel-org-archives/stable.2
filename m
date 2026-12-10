Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881807;
	b=sXRd1VrGVp7EHCTEfoRP4vgC5Ug1KKNvPwB+ynwclMyTc0NdE45vBZTkAgqGpoYmLK2W
	 dyx75tGJ+TzYD6eKs7+NvY7GpfLetOoZyMPTiT3nNI7+qdrKvNg4hoIIMwLHCyRRa7UJd
	 MtwYnZKuTrTBpHw3MmiS+Y/FxaHjPvVR8yLexUVXFn7pGmJbIXrym/22bAz6V8gVxVWf2
	 56bln/sqychtJS5L/cSZPxFhIgQUfFEKaU/i2SHGxuU/oi22KwbguIBDhah9QiFDSuO9c
	 m/3WAbCrprxX6z1YrDHhYyvA2z13fnOicSwNZoY2k10oLBi7DtKskhw8zkW7XJmJ5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q2DrXPVtcmSxN+Hdah8/fwDqZpnhCIqrUTf4Ht8qLtE=;
	b=ODjMkLJhEFmsQYxbAHfUmGlCN4ypDqZDHGEz6LeaAO+NkdebrultPON9csMTJL2LQnDA
	 x4TB7aEccFHOsP5+KFybvvMN3dcBd3PAvgWxC8TxImGKcvmbfGhH4l5NXHWoLfKw6fPol
	 OfuoYHjkFpTWtuMtisf2dDcQDxHaN4s3QegzOjIknB6yBxXgXjbJelNvd6rSmDyjNanfd
	 4ue/ckLmS5d17M1sNk7+gNuZrqk7foj5jjoP7VKxGiDtajlWg7MjA/g3Hfhj8rUAhOiDb
	 3pqbyffOBkpJVSHACsd53zon1OZ9AUNz13XziRqLrncZWf6GOvXDIl0KKtiH8apcqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flsc7+Od;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D20B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D20B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flsc7+Od
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796881808; x=1828417808;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Q2DrXPVtcmSxN+Hdah8/fwDqZpnhCIqrUTf4Ht8qLtE=;
  b=flsc7+OdANAEo5JaFeKwahF8F/UYQV/V36d2bRUF4SvTgC82lcI6PHDr
   NG2BVNRZiNMu+UF0sLXa/4rWKGBFbDE8GcWswPY/SNAdZBUzjFvRqCJ/Q
   tcFAeMp+4Q1ztUHqHr6DzWCEvBIYFSLJ0N69Kqiz/P5GcqYrhmNQlB84U
   KiMuXuqT3FjubzlPB/pfYOlSgLEZniRgh6JUaqw9xfzLAH/LZPNndJXr1
   wJ5hBFlvwUqvm3pdkKjoDNHIlXskLMHPPKfN5BlwO3bNwWOd8llrCmUGu
   titafQxlCVSwODhkqhrN6iz0Sxg6YyZ5BdOfaJ+isZoA7JRwUNO0JF3tM
   Q==;
X-CSE-ConnectionGUID: GPxeb4KCTHe7yvWXA+y09g==
X-CSE-MsgGUID: Ri7rvz8AQoa8CKjRZjD3ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5810407"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5810407"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:50:07 -0800
X-CSE-ConnectionGUID: IaUzoiDuT1ewFJ3d192jCQ==
X-CSE-MsgGUID: 2ZELdowYS2m8RaGjd/JtpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15920625"
Received: from unknown (HELO [10.238.0.101]) ([10.238.0.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 21:50:04 -0800
Message-ID: <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
Date: Thu, 10 Dec 2026 13:50:01 +0800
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
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
To: Nikolay Borisov <nik.borisov@suse.com>, x86@kernel.org
Cc: naveen@kernel.org, Dan Williams <dan.j.williams@intel.com>,
 Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Vishal Annapurve <vannapurve@google.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, stable@vger.kernel.org,
 kas@kernel.org
References: <20261130120003.136771-1-nik.borisov@suse.com>
Content-Language: en-US
From: Xiaoyao Li <xiaoyao.li@intel.com>
In-Reply-To: <20261130120003.136771-1-nik.borisov@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

+ Kiryl,

On 11/30/2026 8:00 PM, Nikolay Borisov wrote:
> From: Dan Williams <dan.j.williams@intel.com>
> 
> Nikolay reports that accessing BIOS data (first 1MB of the physical
> address space) via /dev/mem results in a "crash" / terminated VM
> (unhandled SEPT violation). See report [1] for details.
> 
> The cause is ioremap() (via xlate_dev_mem_ptr()) establishes an
> unencrypted mapping where the kernel had established an encrypted
> mapping previously. 

This is no longer the case.

Since commit 81256a50aa0f (x86/mm: Make memremap(MEMREMAP_WB) map memory as
encrypted by default), access (on first 1MB) via /dev/mem is mapped as private.
The kernel also maps the first 1MB as private. There is no mismatch and it
doesn't cause any problem.

> The CPU enforces mapping consistency with a fault
> upon detecting a mismatch. 

I'm not sure on this statement. On Intel platform, is it talking about the EPT
violation when the private/shared attribute of what guest accesses and what host
VMM maps are different?

> A similar situation arises with devmem access
> to "unaccepted" confidential memory. 

yeah. This is a problem. TDX guest will be terminated by the host VMM when it
accesses private memory before accepting it first.

Since now the access via /dev/mem is mapped as private, there is still the
conflicting case where the kernel maps a page as shared and /dev/mem accesses it
as private.

> In summary, it is fraught to allow
> uncoordinated userspace mapping of confidential memory.

I agree with the conclusion, but the justification above needs to be reworked to
match the current state of the kernel. See below for more.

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

For accesses to the < 1MB addr case, I think it's not a problem for TDX with
current kernel. Even if the kernel creates a mapping for the access, it
currently maps as private instead of shared. For TDX, the low 1MB addr is always
mapped by the kernel as private. So no issue.

But for *system RAM* above 1MB, it's possible the kernel maps it as shared which
will conflict with the access via /dev/mem. I think STRICT_DEVMEM=y can avoid
this case totally.

However, the access to iomem or an address without a backend, via /dev/mem is
still a problem for TDX. The access via /dev/mem is mapped as private, which
will cause EPT_VIOLATION to KVM and then KVM_EXIT_MEMORY_FAULT to userspace,
e.g., QEMU. The accessed GPA is not a RAM and cannot be private. QEMU terminates
finally. CONFIG_IO_STRICT_DEVMEM cannot help. So I think we still come to same
simplest option to disallow /dev/mem entirely.

Note, all my analysis is based on TDX. I'm not sure of the SEV-* case.

> The simplest option for now is to revoke memory access via /dev/mem for confidential guests.
> Require confidential guest userspace to jettison legacy dependencies on
> /dev/mem similar to how other legacy mechanisms are jettisoned for
> confidential operation. Recall that modern methods for BIOS data
> access are available like /sys/firmware/dmi/tables.
> 
> Now, this begs the question what to do with PCI sysfs which allows
> userspace mappings of confidential MMIO with similar mapping consistency
> and acceptance expectations? Here, the existing mitigation of
> IO_STRICT_DEVMEM is likely sufficient. The kernel is expected to use
> request_mem_region() when toggling the state of MMIO. With
> IO_STRICT_DEVMEM that enforces kernel-exclusive access until
> release_mem_region(), i.e. mapping conflicts are prevented. However,
> this is left out for relevant series when secure MMIO support starts
> landing.

Let's put this part under ---, which has nothing to do with this patch.

> Cc: x86@kernel.org
> Cc: Kees Cook <kees@kernel.org>
> Cc: Ingo Molnar <mingo@kernel.org>
> Cc: Vishal Annapurve <vannapurve@google.com>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Michael Ellerman <mpe@ellerman.id.au>
> Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
> Link: https://sources.debian.org/src/libdebian-installer/0.125/src/system/subarch-x86-linux.c/?hl=113#L93 [2]
> Reported-by: Nikolay Borisov <nik.borisov@suse.com>
> Closes: http://lore.kernel.org/20250318113604.297726-1-nik.borisov@suse.com [1]
> Fixes: 9aa6ea69852c ("x86/tdx: Make pages shared in ioremap()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dan Williams <dan.j.williams@intel.com>
> Signed-off-by: Nikolay Borisov <nik.borisov@suse.com>
> ---
> 
> Changes in V3:
>  * Only select STRICT_DEVMEM if DEVMEM is also selected (Sashiko, Naveen)
>  * Remove superfluous check for CONFIG_STRICT_DEVMEM, devmem_is_allowed is only
>  called when it's enabled
>  * Slightly modify the last 2 paragraphs of the changelog to reflect that this no
>  longer follows the LOCKDOWN model and simply revokes memory access. And
>  explicilty call out the omission of IO_STRICT_DEVMEM
>  * Removed tags as the patch is sufficiently different now.
> 
>  arch/x86/Kconfig   | 2 ++
>  arch/x86/mm/init.c | 9 +++++++++
>  2 files changed, 11 insertions(+)
> 
> diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
> index 3159852fd6b3..52daab4758cf 100644
> --- a/arch/x86/Kconfig
> +++ b/arch/x86/Kconfig
> @@ -901,6 +901,7 @@ config INTEL_TDX_GUEST
>  	depends on X86_X2APIC
>  	depends on EFI_STUB
>  	depends on PARAVIRT
> +	select STRICT_DEVMEM if DEVMEM
>  	select ARCH_HAS_CC_PLATFORM
>  	select X86_MEM_ENCRYPT
>  	select X86_MCE
> @@ -1490,6 +1491,7 @@ config AMD_MEM_ENCRYPT
>  	bool "AMD Secure Memory Encryption (SME) support"
>  	depends on X86_64 && CPU_SUP_AMD
>  	depends on EFI_STUB
> +	select STRICT_DEVMEM if DEVMEM
>  	select DMA_COHERENT_POOL
>  	select ARCH_USE_MEMREMAP_PROT
>  	select INSTRUCTION_DECODER
> diff --git a/arch/x86/mm/init.c b/arch/x86/mm/init.c
> index 079f8c7e9e3c..b4ff015cd770 100644
> --- a/arch/x86/mm/init.c
> +++ b/arch/x86/mm/init.c
> @@ -8,6 +8,7 @@
>  #include <linux/kmemleak.h>
>  #include <linux/sched/task.h>
>  #include <linux/execmem.h>
> +#include <linux/cc_platform.h>
>  
>  #include <asm/set_memory.h>
>  #include <asm/cpu_device_id.h>
> @@ -866,6 +867,14 @@ void __init poking_init(void)
>   */
>  int devmem_is_allowed(unsigned long pagenr)
>  {
> +	/*
> +	 * Enforce encrypted mapping consistency and avoid unaccepted
> +	 * memory conflicts, "lockdown" /dev/mem for confidential
> +	 * guests.
> +	 */
> +	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT))
> +		return 0;
> +
>  	if (region_intersects(PFN_PHYS(pagenr), PAGE_SIZE,
>  				IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE)
>  			!= REGION_DISJOINT) {
> --
> 2.56.0

