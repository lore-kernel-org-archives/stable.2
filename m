Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438639;
	b=f5jXvFkjEMD+RJYsxeYulDIwKnp+rmXEJGtY3vr+9RiFZKU3u3L6vHMfUDg15VzhW02p
	 YVxBIoTlSN7GHosBUUxBvYRCAS79NdoYStvpTgWJ4yubFJj5CZ6HRVcN60RYbxYkZEmTX
	 Po7SOHpVMC1rIHbMrkDvdGWlCa44UfFk7xaY7cIgxMbAaIoQ4Z+oXtVdNL0lxe2Co4DsD
	 oQVNCnbZa0xePlMIXar1XNCM1cNE4FsSwePQrX2sUOZlKSwTZ9CbjRXnSPt0yH0MTKNIS
	 gkLxqC5caN20IkoE8WeIW+zLyUKhlGDaupHbngh/gdPsdjBNMtiH9HgFcFvN8soTGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
	b=3nu/7lbdEIAniz+YcTQ5+McTKOxO12ogo6anrN/n7bMskHBJJK/8BO2GDvrYNKX4rK2U
	 Z1xfNuGvG/CsiUpCJxRM7mvC8xQ/tPSt206pD5PCh52o6SeHH13/VhQhqvMZbBnxD1krX
	 4RVw7Xi2I9KHl73+nE4O41b13v9C68XhafbNJYGLPTbJShgvtK6+a+m7rMNe1Qc1onIf6
	 /5vzcDTjQmqi/oe3lJ2+zwOGkPVhoJwWjecxi0TOwEUKyEdKrti6LRbtyGOEruFZvoi0l
	 AZEmD5G1onWXuF11fP9os+zZnlhEwx50bm4ZQYANDwz6hnb6nwGHRlOKAZoi6NC+TVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhWtTDIR;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A7E606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A7E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhWtTDIR
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3329116b3a.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438638; x=1799043438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
        b=lhWtTDIRVfqfaGl1G52EaZ6/s0mdzo/vUxwzaAueH26V3tVPNT2Bt/7EI4Wm7rRMgW
         HJLQhJiGMZ5kpmA17l8QTTE4zZ7I9+rN3pqshcmoDrnID86s+xZV7EIJOSQ97ODCpi9K
         f85qtgVi2HPaV/R1ytUwEv7yXHrAv6mpYAX29N5FXljRMPzauqOd7vPtYydQle1J332z
         UvBQ6V4DejrY6vQZEwjtH4GSd4Lb100cyXVI2UTIWCvd9i0psYiflUsw5QsN1NK0sWZg
         aSRz1Q/5WFdR/E4YTbXijq6bXzSA9Q6Si7wRVSiYKoaw2zMz1k9nUx0Jma4m5yhWlYvh
         7yKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438638; x=1799043438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYTBicPDz3r4n5pF7YfguQLUnuKfNz9i7YG/QUIlIk4=;
        b=h2ZQcSiBkOC07H/J4ItIckqCcZe0RFblL2TpQzOUEDHPfM5RwpbW1fpH0jS5ti/UuR
         SnSQUpEK9ZlKbeBO6opufnDHiL7tL1vR+gCfzQshc+rihr6Zal4hArz/7u4vYggh3Bn+
         +t7fi00kIa2GaNBEu1S/DQuvVWm0EsYTg5Vkx8mFm94zt+yVmPpJiI8v0cbvX0nKdLOE
         uwBwAuD71dxBCFRVzZFTcKqhjJ0uQoTJBnCLVS2vY6WWkyf1uZHAtLt9EV9aQOC49rNx
         +xeoMQzPmF3+G+5P6GW0MhsRGsYjh/vRHp6iu8mJH92tHBeLETq5Xr9pccGN1y0JW+0S
         C26g==
X-Forwarded-Encrypted: i=1; AL+hErGdFgj/jq6nHajrpmJ9t75dYwtEHmXIntB5sJiI4vajbX8ivJelBkVjNvpx73rno6nUT+uLLiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAM0Y/3FfEiV1fNuQSpzdgOws1uU8uYN4kaewW0e9nR44e0Psx
	nkCeS5SY8hYvrb9gtirEqvZCX2f//VKNbQkgMk0U2o76FJQUswPcrQa+
X-Gm-Gg: AZFdTZezgfNil1IOfJ+YDYQZYV2OHadWXasGMsIMmDy/jWE90BAEKdSpqDRrYHWQN7P
	Zp3+ePsN4+f3KTG2cdLnp0IQLPe9voebbTtVXyod6KyskNVZLZFHeXQUJ19Ik0gSNux53aoU4Vw
	tq/E5k1l4IhIHOa/CrQ9J0r2J1H4R2LK559Iy7zt35ERJtVdojkhSHev2I3Q27S4XpJuYGlnM6F
	sJ3Qo00xalz2yEuMkZtZPHQqxqJpndCr5Lkh+Lmg92Qb11Hjsug5Eij2BnMtVuWt09s3mij/yOz
	jsiwxzZ0cO6zhMzJPAOWnFDWrj8o9cpoiVPJzeToJ3A9pLTnPmG9WYYEAScwo/wzbTRqJaTF1JJ
	JvlEQYDz9nqle5PAOybFAMyduI3fe2Mom82Aj1vO6DbVOlnhTsqtXIDvI7TBeh1I9ZgiFOtlx1b
	n5XZ7J6wxeiNlx7BfQ9P3meFJKZJeom5Wm8ZUNfWtDFx2W0GbBoE4pWuk2sQeS+qPveXS3RPWsa
	0Uf7W4X+kWR0aaP++kNScOLyiMLYD3bMVnPI20QSkmbCubLVnc3ACVFKLmkhBToVwrWtispHYOd
	t57VtPv0fYDwI2Ehmn0nYHBMvY1ym1RJvvEFOEc+N5UlGaShcvKGhnDktbXp96Pm
X-Received: by 2002:a17:90b:2807:b0:3b9:b938:9035 with SMTP id 98e67ed59e1d1-3bbbb7de9b4mr15651973a91.57.1798438638330;
        Sun, 27 Dec 2026 22:17:18 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm18924076a12.12.2026.12.27.22.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:17:18 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Alexander Potapenko <glider@google.com>,
	x86@kernel.org,
	kasan-dev@googlegroups.com
Cc: Marco Elver <elver@google.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] x86/kmsan: keep CPU entry areas contiguous under KMSAN
Date: Mon, 28 Dec 2026 14:17:11 +0800
Message-ID: <20261228061711.2548553-1-r772577952@gmail.com>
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

On x86_64, KMSAN maps addresses in the CPU entry area to per-CPU shadow
and origin arrays in arch_kmsan_get_meta_or_null().  It calculates the CPU
number linearly from the virtual address:

	if ((addr64 < CPU_ENTRY_AREA_BASE) ||
	    (addr64 >= (CPU_ENTRY_AREA_BASE + CPU_ENTRY_AREA_MAP_SIZE)))
		return NULL;
	cpu = (addr64 - CPU_ENTRY_AREA_BASE) / CPU_ENTRY_AREA_SIZE;
	off = addr64 - (unsigned long)get_cpu_entry_area(cpu);

When KASLR is enabled, init_cea_offsets() places each CPU's entry area at
a random slot across the 512 GiB CPU_ENTRY_AREA_MAP_SIZE region starting
at CPU_ENTRY_AREA_PER_CPU.  Dividing by CPU_ENTRY_AREA_SIZE then produces
a random slot index instead of a CPU number.

Passing that index to get_cpu_entry_area() accesses __per_cpu_offset[] out
of bounds in cea_offset() and dereferences arbitrary kernel memory as a
per-CPU base pointer, causing a UBSAN out-of-bounds report and a kernel
Oops (for example, in get_desc() during UMIP emulation).

Disable CPU entry area randomization in init_cea_offsets() when KMSAN is
enabled, matching how KASAN skips memory KASLR.  Calculate the offset from
CPU_ENTRY_AREA_PER_CPU in arch_kmsan_get_meta_or_null(), reject addresses
outside nr_cpu_ids slots or non-possible CPUs, and keep the lookup O(1).

Fixes: 97e3d26b5e5f ("x86/mm: Randomize per-cpu entry area")
Fixes: ce732a7520b0 ("x86: kmsan: handle CPU entry area")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes the issue "UBSAN: array-index-out-of-bounds in
get_cpu_entry_area", which was found by our modified syzkaller.  The
kernel config, kernel console output, and reproducer are available on
Google Drive:
https://drive.google.com/drive/folders/1_254fNElKrnwat2fkWA_GmED4PzGHs5h?usp=sharing

 arch/x86/include/asm/kmsan.h | 15 +++++++--------
 arch/x86/mm/cpu_entry_area.c |  3 ++-
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/x86/include/asm/kmsan.h b/arch/x86/include/asm/kmsan.h
index d91b37f5b4bb..fa347e5918ad 100644
--- a/arch/x86/include/asm/kmsan.h
+++ b/arch/x86/include/asm/kmsan.h
@@ -13,6 +13,7 @@
 
 #include <asm/cpu_entry_area.h>
 #include <asm/processor.h>
+#include <linux/cpumask.h>
 #include <linux/mmzone.h>
 
 DECLARE_PER_CPU(char[CPU_ENTRY_AREA_SIZE], cpu_entry_area_shadow);
@@ -29,18 +30,16 @@ DECLARE_PER_CPU(char[CPU_ENTRY_AREA_SIZE], cpu_entry_area_origin);
  */
 static inline void *arch_kmsan_get_meta_or_null(void *addr, bool is_origin)
 {
-	unsigned long addr64 = (unsigned long)addr;
+	unsigned long off = (unsigned long)addr - CPU_ENTRY_AREA_PER_CPU;
 	char *metadata_array;
-	unsigned long off;
-	int cpu;
+	unsigned int cpu;
 
-	if ((addr64 < CPU_ENTRY_AREA_BASE) ||
-	    (addr64 >= (CPU_ENTRY_AREA_BASE + CPU_ENTRY_AREA_MAP_SIZE)))
+	if (off >= nr_cpu_ids * CPU_ENTRY_AREA_SIZE)
 		return NULL;
-	cpu = (addr64 - CPU_ENTRY_AREA_BASE) / CPU_ENTRY_AREA_SIZE;
-	off = addr64 - (unsigned long)get_cpu_entry_area(cpu);
-	if ((off < 0) || (off >= CPU_ENTRY_AREA_SIZE))
+	cpu = off / CPU_ENTRY_AREA_SIZE;
+	if (!cpu_possible(cpu))
 		return NULL;
+	off %= CPU_ENTRY_AREA_SIZE;
 	metadata_array = is_origin ? cpu_entry_area_origin :
 				     cpu_entry_area_shadow;
 	return &per_cpu(metadata_array[off], cpu);
diff --git a/arch/x86/mm/cpu_entry_area.c b/arch/x86/mm/cpu_entry_area.c
index 9fa371af8abc..bd7fe0073cb3 100644
--- a/arch/x86/mm/cpu_entry_area.c
+++ b/arch/x86/mm/cpu_entry_area.c
@@ -30,7 +30,8 @@ static __init void init_cea_offsets(void)
 	unsigned int max_cea;
 	unsigned int i, j;
 
-	if (!kaslr_enabled()) {
+	/* KMSAN relies on contiguous per-CPU entry areas for O(1) lookup. */
+	if (!kaslr_enabled() || IS_ENABLED(CONFIG_KMSAN)) {
 		for_each_possible_cpu(i)
 			per_cpu(_cea_offset, i) = i;
 		return;

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

