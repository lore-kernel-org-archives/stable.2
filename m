Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232741;
	b=xPjC5iAKlsy5gjH+uraJkbYyuVMoExWCwmNiEKuRTDhKAK3N8d7e0G/8Wy47zaAq2SDU
	 Q4xDEAEcwshuzIejtKofGtq3x9dX3OdVpD2p0mRjG0hvKe1URoKkqBEjttNRX8YnVExs4
	 2B6hPCHmoLcP+JDm56RrXYcpM8XX03pMyDNbGoXGJo1+RMZMP0Bv44eQFEPF+qowEt+P8
	 9VhWpmJctum0EIXKPt6HptAOCx1jUGyQGWnYdfgPteq2ZNuAlGaxsh3J/led9TOiAwCcz
	 7KUL7nSBTORdRQ4uak2+6MrubciR0Be+2vOkcQ9mMwMvBOJTXBgfBYqNTgurnX5yCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232741;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pu9mBbmuwadWNaU3EG5jHFlWu2ck1i1TUe6H7JdvuP4=;
	b=NNHLRktyp/r/YzcmSU12bDlSgwXNv/mF+sTpq//pDpTvv2zOqTceE5pAWZZsLvFNy5bv
	 CJtGDOEBpzOD9zX9oE//OQ2oPEchquU3p6rJ0KFm0FfEmZH/PO+Pj3nOtzpL8mEcHwaGW
	 +DmpsVTmw7V6Vq2o5K0cXYC6/QFimajfgcjPEfaU/8OFD9LAPvfHCm8Lkc2bYsmKhxSRY
	 LfpYW5bn0YSKBVRw3u3nu8LdCE0MLn5OOcnIBSesJ8YR9XSo6lA9+bjs20uXn9QV9uftb
	 YgQasYcRdOnncbdgUr3d8dWfDr/vkFkkPhCgtIA8wld/HPYI2gzfvorC6WwiLcmyyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iwEMib8t;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59CE606A31D;
	Mon, 14 Dec 2026 07:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=iwEMib8t
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797232735; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pu9mBbmuwadWNaU3EG5jHFlWu2ck1i1TUe6H7JdvuP4=;
	b=iwEMib8tZH7Ha/OshgE/OVCzPA6toaowCi0u13S+5pXf+lRTuu0FqxqtOre92xVx4GAUjXVszlx5tub4XoZlFLs8cQPaS72X8c9bnCp+CfkYzJtOdNnpKL68qdCoi3k6ikAkKXBjtWQY8cuzBOzdSpmth1n85w+nJxP4bEwi1hU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04446507|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00276867-0.000170249-0.997061;FP=13967204650876475642|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNLpYYI_1797232734;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNLpYYI_1797232734 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:18:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	dianders@chromium.org
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] kgdb: Skip cache maintenance for a zero-length memory write
Date: Mon, 14 Dec 2026 15:18:51 +0800
Message-ID: <20261214071852.78850-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214071852.78850-1-fangxy@xiaopeng.com>
References: <20261214071852.78850-1-fangxy@xiaopeng.com>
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

write_mem_msg() flushes the range it was told to write, whatever the
length:

	if (CACHE_FLUSH_IS_SAFE)
		flush_icache_range(addr, addr + length);

For a non-zero length, copy_to_kernel_nofault() accesses the destination
first, and write_mem_msg() returns its error without reaching the flush
when that access fails. A zero-length copy accesses nothing and returns
success, so the flush can operate on an address the copy never touched.

On arm64 the flush loops run once even for an empty range, and there is
no exception table entry for them; hexagon underflows
spanlines(start, end-1), and arc warns.

Guard the flush on a non-zero length.

Reported-by: Douglas Anderson <dianders@chromium.org>
Link: https://lore.kernel.org/all/CAD=FV=Xa1KgtocDBZ6GE7hsntZo_aKgcNvMh+5uHuhRiXiGVxw@mail.gmail.com/
Fixes: 53197fc49549 ("Separate the gdbstub from the debug core")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: 292ac9b693fa0 (v7.4-rc6).

Nothing reachable today changes. Commit 13962ef7021e added the header
check that refuses "X0,0:" before the flush; the patch after this one
relaxes it, and that is what this guard is for.

The three costs the changelog names are Douglas Anderson's; each was
re-read from the tree and holds. On x86 the flush is the empty inline
in include/asm-generic/cacheflush.h, so the guard changes nothing
there.

One site covers every architecture. write_mem_msg() is the only place
on the kgdb path that gives flush_icache_range() a length taken from
the packet; the other callsites size it themselves, BREAK_INSTR_SIZE
at kernel/debug/debug_core.c:286 and arch/arc/kernel/kgdb.c:94 for
instance. The 14 that select HAVE_ARCH_KGDB are the 14 that define
CACHE_FLUSH_IS_SAFE; loongarch and mips set it to 0, and sh only under
CONFIG_SMP.

Only arm64 and x86 were built and run; the x86 runs are in 2/2's notes.

Testing, arm64:

  QEMU 4.2.1 -machine virt -cpu cortex-a57 -smp 1 -m 1024 -accel tcg,
  7.4.0-rc6 defconfig + CONFIG_KGDB + CONFIG_KGDB_SERIAL_CONSOLE,
  nokaslr, kgdboc on the console ttyAMA0, gcc 9.4 (aarch64-linux-gnu).
  The guest breaks itself in with "g" to /proc/sysrq-trigger, the
  packets come from a python client on the host.

A WARN_ONCE in front of the flush makes reaching it visible on its own:

	if (__COND__) {
		WARN_ONCE(1, "zlprobe: flush addr=%lx len=%lu\n",
			  addr, length);
		flush_icache_range(addr, addr + length);
	}

__COND__ is "CACHE_FLUSH_IS_SAFE" on C and A, and "length &&
CACHE_FLUSH_IS_SAFE" on B. The images differ only in
kernel/debug/gdbstub.c, and the rows below run from the shipped tree
to both patches applied.

  image  applied                     packet   reply  probe fired
  C      tip as shipped              "X0,0:"  $E22   no
  C2     tip as shipped              "M0,0:"  $E22   no
  A      "ptr > buf_end" only        "X0,0:"  $OK    yes
  A2     "ptr > buf_end" only        "M0,0:"  $OK    yes
  B      both patches of this series "X0,0:"  $OK    no
  B2     both patches of this series "M0,0:"  $OK    no

A is the window between the two patches: the header change on its own
lets a zero-length packet through to the flush, so taking this patch
first means no tree is in that state, stable branches included. C
reaches nothing on an unrepaired tree; B no longer reaches the flush.

The splat from A, in answer to "X0,0:":

	zlprobe: flush addr=0 len=0
	WARNING: kernel/debug/gdbstub.c:414 at write_mem_msg+0x1ec/0x204
	CPU: 0 UID: 0 PID: 1 Comm: init Not tainted 7.4.0-rc6-dirty #4
	gdb_serial_stub+0x42c/0xd30

What this does not show: TCG treats dc cvau and ic ivau as no-ops, so
the translation fault comes from the source and not from the run. The
emulated part reports neither dic nor idc, so ARM64_HAS_CACHE_IDC and
ARM64_HAS_CACHE_DIC leave both loops in place and they were attempted.

 kernel/debug/gdbstub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/debug/gdbstub.c b/kernel/debug/gdbstub.c
index fc6a7a8c1f6e..5612c71a4f16 100644
--- a/kernel/debug/gdbstub.c
+++ b/kernel/debug/gdbstub.c
@@ -410,7 +410,7 @@ static int write_mem_msg(int binary)
 
 		if (err)
 			return err;
-		if (CACHE_FLUSH_IS_SAFE)
+		if (length && CACHE_FLUSH_IS_SAFE)
 			flush_icache_range(addr, addr + length);
 		return 0;
 	}
-- 
2.50.1

