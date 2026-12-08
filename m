Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758381;
	b=aysw2LLU5tUBa6orVjWMBnTiCn81UE3Jiu/vMe0T6oGEd+FLnCisDkE2jH59hvPD+/yr
	 fnoCRDMyi3ZSk6iMJnJQQw1pfpRPnJd4hVRLmgDReFm2OI63YQ8514H6AomA54b/y0lXI
	 6zP94qE/xEW/+qHbmOokZduMGMZu7QDiotzFXduuB6S/tluYSJt2Cqmd56dnBUUuw/G6V
	 f1oZQLY1AZaxxJp6ydn31gRX47aIb2NWTqBrYqwl7PTKcrfi2cEPzMZ5xTwO4u6udLLiM
	 rz4NFs8bXW4XndDlZxMLZPIE/rQRh+U/dDx8s6BnglFYDi+owBrKa8W8cKqvCgE02gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758381;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TQCQ+4UtCV8Zsq77v19IP4WoIgMVqWv4ih9yVW8IQK8=;
	b=1K+grIetqjSpbQ0pr77T/iSb4IIVmtCw7i/WSezFFiyZhYqCqgpuqDx3yDQpO4szimhd
	 vZZVKHEdghGv5x1SW/C9n6W93Vf+SqJwvz2Y9e+u6LNxF7FsTcH/GIZQpIcvUlmVcSZdP
	 ln1gOS3QCtZjmYbofeWrdw7bVFTI46HhQfsR64pEc+g0yvChj2av5voivQ6/uG/lMRLNi
	 FoGhhcp3l1bHequvtxIHnmYqAx+DG6DcBkhy4BTvqSdgpUy3BW6pnDTOXoIfWFY65BLHc
	 TW5uY6PgtwyxXZcQC11tztX1b6fjlSO4DWWrsC2WsvkeH1yvDHmrKtV1sfBbSIzNp8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EZ/PuMJO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDB3606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ/PuMJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7951F0092B;
	Tue,  8 Dec 2026 19:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758380;
	bh=TQCQ+4UtCV8Zsq77v19IP4WoIgMVqWv4ih9yVW8IQK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EZ/PuMJOdCBuH3ALaroO44NntY/y01EewxBRKS0zBRq8ItcWvkXv1jBpA0bpCqdgW
	 8POdK9zJt9uUIvE5aKXFaqZz/z772rFtQEUMlk5R01aoOVwxkAio414oRMy5XUFd/A
	 XHdqE9q8pfKjKbve0L/BP1zZ1o9PB18KGwzcFOILVgxT0XzwmEHTMHgE1CXMP4X5uv
	 JbJ6Xbdd2drYP6JCD1pDSy9+9rtk88FjGXNi8vdaok6tpcdythkd4sgAKIpVKki+kX
	 syp6GTHi2F3AcGFyCfvCXRRCpqwl3MXp4sj/e/LnmGa3dsTXIGIFz9aVmj1JyzWBYe
	 HZHFrIfXdSKaQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] kho: don't release incoming bootmem areas when kho_init() fails
Date: Tue,  8 Dec 2026 14:32:58 -0500
Message-ID: <20261208193242.3555376-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120805-runway-sauna-cd9f@gregkh>
References: <2026120805-runway-sauna-cd9f@gregkh>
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
[ sashal: Adapted the guard to the existing kho_scratch cleanup loop at err_free_scratch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/liveupdate/kexec_handover.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index e36f23286e7b8..e10150a4c92c0 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1287,11 +1287,13 @@ static __init int kho_init(void)
 	put_page(kho_out.ser.fdt);
 	kho_out.ser.fdt = NULL;
 err_free_scratch:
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

