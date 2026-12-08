Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719388;
	b=UzsaHOvrn8FVbFjcHO78q7yn7xHjhYstV6wUEgninfYeblcz/RhXqQTebKVbKwGM03oZ
	 97CRenYk2WvVLqIBisLayS2kK4JOHFosQu0eot+T3TiPkOGSZ3Aw1ApT6hoXjhdVN1cdz
	 b9rmqzDrtV9Q3KVFjo0KQ+Oswgazs6xXIwyy7Ko804pFG5bFJuDusanG8P85d/V+oT+4X
	 X5b1cbi5Xov14X8D+h8WP0WSim+Ku8MGz24yRZ91dn8BS7ohOvrqOzsNNqGDU1H2qG/3+
	 1cyeUc+/Zu+SXr2RzjVvtCnj8pRRV8n9JFwmV3Z5kr5j9qCw5Ckg9//DtTWlfoY5bAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719388;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=arPXlNKQbMD2Se8o2nqjzKeb+0aKaoYakyAOPl2QvKA=;
	b=sg53sDpf/hvoVOtoYAGVhybPp5JAM+pUaCXGl/9FJreMSOoLY0Zp2KBPN5090c3dBrkT
	 SR2R0dQpotUOhPlJaueHtzh4MlMrQiSg3duiQOg0sL0mtKY2O0reQXpXmm74X8vbU7nLO
	 71FZIbm2nL18fNV6oItJKSOSX9jfWy0kyNJg2k+eQ0BZbemX2HnMqbtFHVc3sWewy2+T1
	 o4/jIFoghm/OVETsJ6OGbDZt9VeVcy4j5k5rSPL4S50q6zG/WtZ27bZGAdw4AtxK5B06F
	 xF9z+I9sV/Jqfao4PMggigniIzAVBPJFLgOk2WyvZ0ReFV+fDRayx/t6upB+GmEKk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=phMUagF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E67606A688
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=phMUagF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561D41F00936;
	Tue,  8 Dec 2026 08:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796719387;
	bh=arPXlNKQbMD2Se8o2nqjzKeb+0aKaoYakyAOPl2QvKA=;
	h=Subject:To:Cc:From:Date;
	b=phMUagF1yeygbQgXfh5dxa5UvRP7sN5eAayrkSgVrb0RGgyfqWFkF4AXHU4H1AExc
	 FNlZp7yazND+HJYqde5AHj4lVCGouBOBkiH6GSvsx5DsNp0RBywQBiDrxGN30aEPG0
	 idkIcw+TxDOvaIGcy26CUMkpYoUed9iRxw3r9zk4=
Subject: FAILED: patch "[PATCH] kho: don't release incoming bootmem areas when kho_init()" failed to apply to 7.3-stable tree
To: chris@chrisdown.name,pasha.tatashin@soleen.com,rppt@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:43:04 +0900
Message-ID: <2026120804-crumpled-camisole-3fcd@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 0e88c65680e2d0afd0abc557d138aed52ed43593
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120804-crumpled-camisole-3fcd@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0e88c65680e2d0afd0abc557d138aed52ed43593 Mon Sep 17 00:00:00 2001
From: Chris Down <chris@chrisdown.name>
Date: Sat, 28 Nov 2026 01:21:49 -0800
Subject: [PATCH] kho: don't release incoming bootmem areas when kho_init()
 fails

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

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766..663dd22e7172 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1899,11 +1899,13 @@ static __init int kho_init(void)
 	kho_radix_destroy_tree(tree);
 err_free_bootmem:
 	kho_out.fdt = NULL;
-	for (int i = 0; i < kho_bootmem_cnt; i++) {
-		void *start = __va(kho_bootmem[i].addr);
-		void *end = start + kho_bootmem[i].size;
+	if (!is_kho_boot()) {
+		for (int i = 0; i < kho_bootmem_cnt; i++) {
+			void *start = __va(kho_bootmem[i].addr);
+			void *end = start + kho_bootmem[i].size;
 
-		free_reserved_area(start, end, -1, "");
+			free_reserved_area(start, end, -1, "");
+		}
 	}
 	kho_enable = false;
 	return err;

