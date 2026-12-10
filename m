Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901840;
	b=DJEZ2OjimyHsgbF3zmnECLtxW/ewtOFFGKNqP5YPflbqcASUAVKJe6E6wVOT6FtWipti
	 ynSE6LIOYiQE99wtPhPaUM9pcyTyZ2VZyJTywGiWgiw1PI58vS7VclVX++aZGFZZKyIgk
	 tS/MlL3TCnVxScekQHLKdj9/WEwPxgk28M7ZFmsMq15P+/SVTz+V9TfaPF+hKezJ9nHAA
	 sXxuL/zYoE5xgpq/ldOI3Zp+76g8sjH7qEhsqdDZOeggJ18elB750ngjhS0NCEarPtzMB
	 7QHuFRxNmXPtGGyVqVKVfv4Mm+emMQ7Ve/aTxizE2L6LxyrLpqj8ipHYHVv3VCMPZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901840;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pVAJXmaPmtJ8TetSM1KNp1Q4nfSQ3Lv4UKjg3u/3Owo=;
	b=smdpu/B00Cy8WsRu0WXC4smdOx9y36XQcFU9ikMIIw6fhfcIqHsJT5/ud12uAmL5df0r
	 H7UO2wEdqqE+yO38jTGoN1CHCLv3OZy1zIdGuBde1t5b95y3TItrz8A3LyZoy5uQL/tS4
	 w89keZwwCH0IrW9j/Tch8prH6fh9Ba5wmgT7cAmvePLEze4FQMGW8Nqh3NzFc3/j0d3ry
	 WsYLcAsBWwQufA1NIWF0j+O3FczLc2/mZQXb00HupTJLjCJTY3AsHrqOLRT61MKJDr6FN
	 j2MykeWKV0CPIOb5Tj/CJNWRv0oRboSlhVg+kiBAunoqtLDPIpJzeOTRsj+o3iHA8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xeOdaJMk;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C174B606A32F;
	Thu, 10 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C174B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xeOdaJMk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796901830; bh=pVAJXmaPmtJ8TetSM1KNp1Q4nfSQ3Lv4UKjg3u/3Owo=;
	h=From:To:Cc:Subject:Date;
	b=xeOdaJMkpMDAkEcKjZWhN2VYqfqXPjny9u0oitUkU6D81LTPHdPVLWYcb14tM+xzz
	 NaPM0haYeNb8PKa+utma6KnQWnW+OE/C4kj5hAmCuz2YxNCyK+1iYaJS1dr+Hv4ISI
	 jkH279LbLI6sAWr2x8FfpwGM3YsXf90q6TxrdDvc=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 5EA8B8A9; Thu, 10 Dec 2026 19:23:42 +0800
X-QQ-mid: xmsmtpt1796901822t01mbo5s2
Message-ID: <tencent_7367D11A5AF64E6FDC8F74BD2A6884C6E009@qq.com>
X-QQ-XMAILINFO: MTEKjEyAppcs0YlQx5QiftC/B0Zizc8qfQbO0t3h6uSG82AbKGnH4Z68WW3M5t
	 /Z8n1qYsoxjSkCRxeKsbZ7r+dxAPZUb+xywL3esXjMljWRS920r+6RlvZQDjYJy83gvmWMeHw4cC
	 xRTO1Pt+uOFVDWAEgT5TVQZSVYuXFPuZND5kWqDM7nBD00HO+u9Z22BuzsgLg1Pgc5mBHDD8xyun
	 eIzlNduLSo48v+7/IBxbHNyUjEOXmBkf1qxvplnC1VQWkQp8WsC8DQFu3IzWpJy9QhqOMqwcRYTd
	 e66VECuVFvZd7GRzag7KAJG8QqvU2ulfF2I7sO/nr1lW58Jtx/n5ZJxMC37wjKsq99Ce6RqXdI4M
	 GZ3wMBYM5FES4uVaLknTfw2RZaT4yG/8jI7998kEKdhYMp/VQ42NaCg7WEUznh2IyWADHTRsIO9B
	 wVtaDBJdRX5GaCwOkNi7GAfpsXexE7UVIPvCcVbnMLpLaOTni/zIagwvhHdJE9RgxBUJHdVpH4Lh
	 8U+x2VD1EClfce9sD7ONykhtDDPp0dxyuh6aHQ7eE90cDU6x0EfUC18/+mDaGCv/yl5RbCXgyuKd
	 f5Nsg+9hRyNBhr1u5pXNUc7Er+d1y4HiHdGdJj2N9lybpez2ksy/8iP9SDYnv/inCDdx2nj8MZ9q
	 mbsFQOe1UpTItl9jyW0Ij9VYGCPQaq25jMmOMNE2USqXorph8J9pfWUelRUXk5A0VDC4hANOrGg+
	 BWv8dwbrBw+5nq+uUA4WqqeVtd7QcygUZ/Gh4OXQVNJGhzqJy5hzT9s6HKy8I9d3R2tOL/FtdD8l
	 QgmYs+RNjVvxFRgTExgi9DMk1/G8peMFYTQs32qTtJE3dxl3zWTnEOdRJ/TikdB/+wEw4xX/drvh
	 YYOMVdd91rr6FmztuQT+IO3JeKctb97MYnQbXaroAwq924ACHCyeAdIB/pFIGyjCAYHsD8lzwL7a
	 fahrbGd011vAIi7QWn8GTQzD3rI6DkFqOHDRtoXWLJwqjDvPy2nf7KpgcNbPkC8+N/ij1/aL3Wo1
	 nqUk7PAu3bn1vau0fRKfcCB/E4X2mpm7Dycdm3qIHeqwbgGuYBs56Fro27jVDcMuSWGP9sWMOIMu
	 LeaDwAzkbvnzU9UxhT6g//v3lqh3vYgRFl/GIA
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	David Hildenbrand <david@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the leaf bits
Date: Thu, 10 Dec 2026 19:23:39 +0800
X-OQ-MSGID: <20261210112340.402-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

Since commit c3cc2a4a3a23 ("riscv: Add support for PUD THP"), riscv can
map huge PUDs, e.g. 1G pfnmaps of VFIO BARs. mprotect(PROT_NONE) on such
a mapping goes through change_huge_pud(), which writes back
pud_modify(pud, PAGE_NONE). PAGE_NONE does not have _PAGE_PRESENT, and
pud_leaf() requires pud_present(), so afterwards pud_leaf() and
pud_trans_huge() return false for an entry that still maps 1G.

Core mm then treats the leaf entry as a pointer to a PMD table:

- munmap(): zap_pud_range() skips zap_huge_pud(), and
  pud_none_or_clear_bad() reports "bad pud 00000001000001e2." and clears
  the entry.

- mprotect() back to PROT_READ|PROT_WRITE: change_pud_range() calls
  change_pmd_range(), which uses the physical address of the 1G mapping
  as a PMD table. For a BAR that address is not in the linear map, so
  the kernel takes a paging fault at 0xff60000380000000 (the linear map
  alias of the BAR) and oopses:

    epc : change_protection+0x498/0xf74
     ra : change_protection+0x2e4/0xf74
    [<ffffffff80263f4e>] change_protection+0x498/0xf74
    [<ffffffff80264c18>] mprotect_fixup+0x1ee/0x32c
    [<ffffffff80264f96>] __riscv_sys_mprotect+0x240/0x344

pmd_present() already treats _PAGE_PROT_NONE as present, so PMD-sized
mappings are fine. x86 had the same problem with PUDs and fixed it in
commit 144bb0aee33a ("mm/x86: make pud_leaf() only care about PSE bit"):
PROT_NONE entries must still be reported as leaves. Do the same for
riscv and only check _PAGE_LEAF in pud_leaf(). pud_present() is left
alone, so pud_access_permitted() and GUP-fast still reject PROT_NONE
PUDs.

Reproduced in QEMU (riscv64 virt, Sv57) on v7.3-rc2 and on mainline as
of 2026-11-19 (v7.4-rc3+), with an ivshmem-plain device (2G BAR) bound
to vfio-pci in no-IOMMU mode. The reproducer mmaps the first 1G of BAR2
at a 1G-aligned address and touches it; vfio-pci dynamic debug shows
vfio_pci_mmap_huge_fault() with order 18 returning VM_FAULT_NOPAGE.
Then:

- mprotect(PROT_NONE) + munmap(): "bad pud" in 3/3 runs, 0/3 with this
  patch;
- mprotect(PROT_NONE) + mprotect(PROT_READ|PROT_WRITE) + access: oops in
  3/3 runs, 0/3 with this patch (the data is read back and written
  normally);
- mprotect(PROT_READ) + munmap(): no "bad pud" (control).

x86_64 with the same reproducer shows neither problem.

The issue was found with a research static analyzer for
cross-architecture inconsistencies and confirmed with the QEMU
reproducer described above.

Fixes: c3cc2a4a3a23 ("riscv: Add support for PUD THP")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
Resending after two weeks with no feedback; no changes from the original
posting, and pud_leaf() in arch/riscv/include/asm/pgtable-64.h is still
unchanged on v7.4-rc6 / riscv fixes / linux-next.

Original posting:
https://lore.kernel.org/linux-riscv/tencent_9D774595101D7C0F5A46CBCE69817B8A6E06@qq.com/

Notes:

- The tested mainline kernels (2026-11-19) had DEBUG_VM,
  DEBUG_VM_PGTABLE and PAGE_TABLE_CHECK(_ENFORCED) enabled. With this
  patch the debug_vm_pgtable self-test and page_table_check stay quiet.

- With this patch, the PROT_NONE -> PROT_READ|PROT_WRITE case reaches
  change_huge_pud() -> pudp_invalidate() on a PROT_NONE PUD, and
  VM_WARN_ON_ONCE(!pud_present(*pudp)) fires once:

    WARNING: arch/riscv/mm/pgtable.c:160 at pudp_invalidate+0x42/0x64

  x86_64 (same mainline, DEBUG_VM) shows the same warning with the same
  reproducer:

    WARNING: arch/x86/mm/pgtable.c:527 at pudp_invalidate+0xb6/0x100

  so this looks like a separate issue: pmdp_invalidate() has the same
  check, but pmd_present() is true for PROT_NONE on both architectures,
  while pud_present() is not. I left it alone here; I am not sure
  whether the check or pud_present() should change.

- The reproducer (a static /init for QEMU) is available on request.

 arch/riscv/include/asm/pgtable-64.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/pgtable-64.h b/arch/riscv/include/asm/pgtable-64.h
index eb7708e35cf9..1f45ebce8a75 100644
--- a/arch/riscv/include/asm/pgtable-64.h
+++ b/arch/riscv/include/asm/pgtable-64.h
@@ -226,7 +226,7 @@ static inline int pud_bad(pud_t pud)
 #define pud_leaf	pud_leaf
 static inline bool pud_leaf(pud_t pud)
 {
-	return pud_present(pud) && (pud_val(pud) & _PAGE_LEAF);
+	return pud_val(pud) & _PAGE_LEAF;
 }
 
 static inline int pud_user(pud_t pud)

base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
-- 
2.43.0

