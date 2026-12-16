Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451752;
	b=EAvBHdXQ/4IweS8z1u/RowtVpp9Y37iy5MzZ3pIHW0Xk9UFfiqvf6o87v+GtMQUui9hI
	 KQEhJH/XMt0FCYr2eU528JCvqFYW4QYAayLIPIoGm5eEa7fwVv6HHdbXq/eFjoK/mBNqv
	 v2hYE5gMBSAppaj6M/YM03NPJl3xir9ghjpo6MS29WCwE7DkugfDL27eQFtBDyaNEGbJO
	 u1miT5xqKGGHO2KISkmzhR9LIgFJXD3PXUrOFzO6MplORjMwb82jkdKaZOVywZNDQbOwJ
	 CfKySz799R1mlCtZ6Tjhx/LuohLUV8lFqkoPPIXk6EV5EeeCzMLV+v3O7iFU5zZTCIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451752;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=Cv6EOBoNbiMVVhwc2PjJl8aHkXFnSy6FWgYtPGH8DGo=;
	b=hJz8eEgfboSs5M9HVEOOmc5uqr3qOd9LZw33U1dZwcJjnONRhenW0AjntjFTtZFPHF8o
	 1w6w9HsQOgmtxqRi5OzgI1Y7wWCrHX51m4om3wdSSvTwNNMzmcu6z23G534pVkn+IjCkS
	 3LqkozBBwy+AwotRzonlEm3yInMNaM/PI3ArHVyXBtdJJXzbV6AZdrKzdhdSvDFTUQEjS
	 3thnHrKeyN7fuTq8Ln81as43cadmzC4lAEsJCuCwei4QztWDHotITvqNQVq5Jb3j28QPU
	 JbOKilgcqLeRdEjE/nBi+HnfuzoUpllTm8eDO+v1epiJGFpAy2MQEkBnhk3KSuj/IcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qubQwcZx;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qubQwcZx;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D96606A690
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D96606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qubQwcZx;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=qubQwcZx
Received: from fisk.suse.cz (unknown [10.149.250.42])
	by smtp-out1.suse.de (Postfix) with ESMTP id 0042F21DD8;
	Wed, 16 Dec 2026 20:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797451747; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Cv6EOBoNbiMVVhwc2PjJl8aHkXFnSy6FWgYtPGH8DGo=;
	b=qubQwcZxuYTk0Jn6rODL1Nrd5fb7ECYhMisDJ3oNLQI7G4qOGqkccuyGk3avSey6oHvHjT
	BZ7ixHOcG2SEyKYLDL88ScfZ6fpGR0lUzMcgGJ7eeleUHBFfjpQTG2cMh9QdZ7TdEQSvlh
	UHWZBXNOrUCUz4biKkBbFmbom71ncMw=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797451747; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Cv6EOBoNbiMVVhwc2PjJl8aHkXFnSy6FWgYtPGH8DGo=;
	b=qubQwcZxuYTk0Jn6rODL1Nrd5fb7ECYhMisDJ3oNLQI7G4qOGqkccuyGk3avSey6oHvHjT
	BZ7ixHOcG2SEyKYLDL88ScfZ6fpGR0lUzMcgGJ7eeleUHBFfjpQTG2cMh9QdZ7TdEQSvlh
	UHWZBXNOrUCUz4biKkBbFmbom71ncMw=
From: Nikolay Borisov <nik.borisov@suse.com>
To: nik.borisov@suse.com
Cc: x86@kernel.org,
	stable@vger.kernel.org,
	"Naveen N Rao (AMD)" <naveen@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Dan Williams <dan.j.williams@intel.com>
Subject: [PATCH v4] x86/devmem: Drop /dev/mem access for confidential guests
Date: Wed, 16 Dec 2026 22:09:06 +0200
Message-ID: <20261216200906.293323-1-nik.borisov@suse.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_ZERO(0.00)[0];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[fisk.suse.cz:helo,arndb.de:email,suse.com:email,intel.com:email]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

From: Dan Williams <dan.j.williams@intel.com>

Accessing /dev/mem in a Coco guest is fraught with situations which can
trigger an EPT violations and result in guest termination. While certain cases
of such danger accesses to ram got fixed under TDX, other cases for MMIO acceses
can't be fixed. Similarly, SEV-SNP  also exhibits cases where raw access to
memory could cause guest termination.

A non-exhaustive list of causes:

- devmem access to "unaccepted" confidential memory, i.e non-ram pages
  below 1mb, this is pertinent to SEV-SNP.

- For *system RAM* above 1MB, it's possible the kernel maps it as
  shared which will conflict with the private access via /dev/mem

- Accessing an address without a backing memory, as such access via
  /dev/mem is mapped private, which in turn would cause an
  EPT_VIOLATION, which eventually will be propagated to QEMU as
  KVM_EXIT_MEMORY_FAULT and result in guest termination

- For TDX Connect MMIO accesses, it's possible for a private access to
  MMIO to be initiated to an unaccepted memory which can cause a VM
  hang/termination

While there is an existing mitigation to simulate and redirect access to
the BIOS data area with STRICT_DEVMEM=y, it is insufficient.
Specifically, STRICT_DEVMEM=y traps read(2) access to the BIOS data
area, and returns a zeroed buffer.  However, it turns out the kernel
fails to enforce the same via mmap(2), and a direct mapping is
established. This is a hole, and unfortunately userspace has learned to
exploit it [2].

This means the kernel either needs: a mechanism to ensure consistent
plus accepted "encrypted" mappings of this /dev/mem mmap() hole, close
the hole by mapping the zero page in the mmap(2) path, block only BIOS
data access and let typical STRICT_DEVMEM protect the rest, or disable
/dev/mem altogether.

The simplest option for now is to revoke memory access via /dev/mem for
confidential guests. Require confidential guest userspace to jettison
legacy dependencies on /dev/mem similar to how other legacy mechanisms
are jettisoned for confidential operation. Recall that modern methods
for BIOS data access are available like /sys/firmware/dmi/tables.

Preventing access to /dev/mem constitutes a user-visible change but it's
not expected to cause problems for modern guests.

Cc: x86@kernel.org
Link: https://sources.debian.org/src/libdebian-installer/0.125/src/system/subarch-x86-linux.c/?hl=113#L93 [2]
Reported-by: Nikolay Borisov <nik.borisov@suse.com>
Closes: http://lore.kernel.org/20250318113604.297726-1-nik.borisov@suse.com [1]
Fixes: 9aa6ea69852c ("x86/tdx: Make pages shared in ioremap()")
Cc: stable@vger.kernel.org
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Acked-by: Naveen N Rao (AMD) <naveen@kernel.org>
Acked-by: Ard Biesheuvel <ardb@kernel.org>
Acked-by: Arnd Bergmann <arnd@arndb.de>
Tested-by: Naveen N Rao (AMD) <naveen@kernel.org>
Signed-off-by: Dan Williams <dan.j.williams@intel.com>
Signed-off-by: Nikolay Borisov <nik.borisov@suse.com>
---

V4:
 - Added Ard's/Arnd's Ack-by tag
 - Removed Dan as the patch has gone several iteration and he hasn't commented on them
 - Reworked the changelog to include reasoning from Xiaoyao Li's
 - Incorporated Rick's suggestions in the changelog

 arch/x86/Kconfig   | 2 ++
 arch/x86/mm/init.c | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..52daab4758cf 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -901,6 +901,7 @@ config INTEL_TDX_GUEST
 	depends on X86_X2APIC
 	depends on EFI_STUB
 	depends on PARAVIRT
+	select STRICT_DEVMEM if DEVMEM
 	select ARCH_HAS_CC_PLATFORM
 	select X86_MEM_ENCRYPT
 	select X86_MCE
@@ -1490,6 +1491,7 @@ config AMD_MEM_ENCRYPT
 	bool "AMD Secure Memory Encryption (SME) support"
 	depends on X86_64 && CPU_SUP_AMD
 	depends on EFI_STUB
+	select STRICT_DEVMEM if DEVMEM
 	select DMA_COHERENT_POOL
 	select ARCH_USE_MEMREMAP_PROT
 	select INSTRUCTION_DECODER
diff --git a/arch/x86/mm/init.c b/arch/x86/mm/init.c
index 079f8c7e9e3c..b4ff015cd770 100644
--- a/arch/x86/mm/init.c
+++ b/arch/x86/mm/init.c
@@ -8,6 +8,7 @@
 #include <linux/kmemleak.h>
 #include <linux/sched/task.h>
 #include <linux/execmem.h>
+#include <linux/cc_platform.h>
 
 #include <asm/set_memory.h>
 #include <asm/cpu_device_id.h>
@@ -866,6 +867,14 @@ void __init poking_init(void)
  */
 int devmem_is_allowed(unsigned long pagenr)
 {
+	/*
+	 * Enforce encrypted mapping consistency and avoid unaccepted
+	 * memory conflicts, "lockdown" /dev/mem for confidential
+	 * guests.
+	 */
+	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT))
+		return 0;
+
 	if (region_intersects(PFN_PHYS(pagenr), PAGE_SIZE,
 				IORESOURCE_SYSTEM_RAM, IORES_DESC_NONE)
 			!= REGION_DISJOINT) {
--
2.56.1

