Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757905;
	b=V58CEVP2fllg/lq5JtwgfnMOiWkvPx9FAq8cmCfF5ZhjehHbK0xiF13zJZoFyKlfKU2E
	 5e1bJ/wHKxyrrpXtIkR1AuBNbpEvi2WmPvFYuBUTOFbGHKGpjukpeFI9apv0oCgNUFAY7
	 NN8I0M0G246+sm6mW4L1MDVWXCpxSOXcJI/lV3c2hMNp8L2kAMrtAu7vt8yY405TdC3O9
	 95owsY3QsdbWXTSzUPGNNVpb0NbvqzTe2sQciD1W/BoraS8094pttr0Wjx0K8sCOSQxVN
	 GCo9cfBrUa+kQuTd7o96isYDpCjwQaCc1qKJt9pAOCn/AJi8BzC3eQUuDGspuPdE8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=g/RVbMDvkhskguq9nsGaYQ2oElhMfMKlyIzO0fWxCFk=;
	b=qjT3we+gDW9h1s4Y6YY2nbfJMTYy7X7mA/DRrbua0VSJMXwCdjwD2HjVvzny3MKOuC44
	 NZt92t7Fx1rUbbrGyvWT+DInJNoqrui+1Qow819CU/kmfcFTrzZNsuDZs1kZztI7ik3ot
	 QHL+2PojJLRLw72LUtoaGJr78pLqJEOwO5WSGotUpRjw9ieHHTS0Vt+nWJhje0ahk/JNr
	 Cz0eVGEaZJzf92CFBJcFSvPbTK3hJvPdmyjAPZrwlpcj7KSV/fv3P89yOShCxotplcGkp
	 t7YnWwMEavzT59+8fv6HQfO8yDY2/4fPNKhpwtuWHhJ1pNlhS8FMTKzZzJmUQQ+KNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5C0zG30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9ADF606A333
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5C0zG30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4771F00A06;
	Tue,  8 Dec 2026 19:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757905;
	bh=g/RVbMDvkhskguq9nsGaYQ2oElhMfMKlyIzO0fWxCFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5C0zG30vzi1KA/FfOYcYe6dj2KHi46CXdOnE8FVQCu0826QH9P2PZCfAljYwf//Z
	 UcrvzLb0nNdDXZzz8l3E8kkvepPykchu2kz/VRuWRGzWLXWMyG+iGgbEyD0A1m0/eu
	 xDPFIMAzjG2sZjyDDxYBaTUCsfI4Y50BGT9gfow2/6C9b7nPckU3ovh9bq4AdHnFAK
	 Sx5W6mf/vNlo+6Mc83tfCuJHxRCrN+Q4kWGL/11gORkdfwHg+TmFDLmOVi9wEfWfg5
	 7o1hKw+YZf/GprY+8rYggfLEG3EiRh5qhkMIScPVjPVKfj5GS6/hkXbrmCYvUylujQ
	 xZ5oEc2/9Sf3g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] kho: don't release incoming bootmem areas when kho_init() fails
Date: Tue,  8 Dec 2026 14:25:02 -0500
Message-ID: <20261208192446.3533744-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208192446.3533744-1-sashal@kernel.org>
References: <2026120804-crumpled-camisole-3fcd@gregkh>
 <20261208192446.3533744-1-sashal@kernel.org>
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

From: Chris Down <chris@chrisdown.name>

[ Upstream commit 0e88c65680e2d0afd0abc557d138aed52ed43593 ]

On a non-KHO boot, kho_reserve_bootmem() reserves the bootmem areas in
memblock, and they stay reserved until kho_init() releases them as CMA.

On a KHO boot, the bootmem areas are inherited from the previous kernel.
kexec loads the new kernel into them. kho_populate() adds them to
memblock as free memory, because early allocations are made from them.
Whatever is still free afterwards goes to the buddy allocator like any
other memory.

Unfortunately however, if kho_init() fails, err_free_bootmem currently
frees every area with free_reserved_area() on both kinds of boot. On a
KHO boot this frees pages that are still in use, the kernel image among
them, and frees buddy pages a second time.

With CONFIG_KEXEC_HANDOVER_DEBUGFS=y, kho_init() fails if debugfs is
disabled, so a KHO kexec into a kernel with debugfs=off added to its
command line is enough to hit this. In a VM, the new kernel then oopses
in kho_init() and panics.

    BUG: kernel NULL pointer dereference, address: 0000000000000008
    RIP: 0010:free_pcppages_bulk+0x10f/0x280
    Call Trace:
     free_frozen_page_commit+0x1fa/0x430
     __free_frozen_pages+0x205/0x600
     __free_reserved_area+0x7b/0x120
     free_reserved_area+0x89/0xe0
     kho_init+0x301/0x3e0
     do_one_initcall+0x89/0x260
     kernel_init_freeable+0x1e0/0x250
     kernel_init+0x1f/0x140
    Kernel panic - not syncing: Attempted to kill init! exitcode=0x00000009

To fix this, let's only free the areas when this isn't a KHO boot,
because that's when kho_reserve_bootmem() reserved them.

With this applied, kho_init() still fails after the same kexec, but the
kernel boots and the bootmem areas are left alone. A non-KHO boot with
debugfs=off still frees the areas it reserved.

Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
Cc: stable@vger.kernel.org
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
Link: https://patch.msgid.link/c9c7b0465b1b27312eaa170692836dd30541bba0.1795835884.git.chris@chrisdown.name
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
[ sashal: Adapted upstream bootmem references to the existing kho_scratch identifiers and err_free_scratch label. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/liveupdate/kexec_handover.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index f82fec4bc57f3..cadeffdf24062 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1882,11 +1882,13 @@ static __init int kho_init(void)
 	kho_radix_destroy_tree(tree);
 err_free_scratch:
 	kho_out.fdt = NULL;
-	for (int i = 0; i < kho_scratch_cnt; i++) {
-		void *start = __va(kho_scratch[i].addr);
-		void *end = start + kho_scratch[i].size;
+	if (!is_kho_boot()) {
+		for (int i = 0; i < kho_scratch_cnt; i++) {
+			void *start = __va(kho_scratch[i].addr);
+			void *end = start + kho_scratch[i].size;
 
-		free_reserved_area(start, end, -1, "");
+			free_reserved_area(start, end, -1, "");
+		}
 	}
 	kho_enable = false;
 	return err;
-- 
2.53.0

