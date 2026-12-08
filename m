Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719397;
	b=fom4FeQy+3hiQPz6b6T19rezUgrA+sJqsC7ZkOD5g6WwqGLRxehI1UFtG9L7PILc0iJ2
	 edl3N7ZVWJs4GI5NXCv2H6kmUihCVb9s5VchCc5s0EU9zVVbCe6XD+PqqT3m1+2oko+zU
	 G7TvC8jRmrY+gcQXgVzQiJd66YYsKR1E+/8YqBfQQJgEzvmo8K9DYxaTM36PzfaYOntfm
	 Kxvpg7MhJof+D8Kyc1jyoTVZeHdQxZ7y4eSShGEX7e/eXkMAyKMehPOoeRG2iVsxwjZNY
	 lyw7FIQtOFq5LaI9LhzqPE3mjYv+GwXFQ0UMuvZIzjkvtFP9OOsIrWVMmgLjaTUHmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719397;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mvbNgXwwYbV4tdSSGVShSq3G9vl3Rxib+nrYq4VP0AY=;
	b=YhvY34aoZq/dZm3hgqmJGhFUd/zjFKOnfgMCYxA3naRSmUTS/BLK5czwPse0CFJL0SFp
	 V/ocgQkFyUo/Iy6R5i3YUYoRAmk/irrc7a+OkdCI63pD0r9E9NBp1UF0n8Jcmi2S9hz3U
	 N3cNiVUB1ryET2Glcg7lrIy5UP4+pZ3Wn81SSOl/ehvuCqu77XLQeyQWByKOQQjGFKxnu
	 aM5LYiE2PhP+IOdS0cD6F6KvOTlcdBfRhRZZnzMClAqZyJX73eFmLtESFOQqunv8NJ2Ny
	 s6nr/qs8xwaAcRkvZ7lvSlqWv93YG/4DqMH9iRYubMkmeKc0/I9VvgFWZHdaUwqCmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zekZh0CO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D87606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zekZh0CO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB401F0092B;
	Tue,  8 Dec 2026 08:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796719396;
	bh=mvbNgXwwYbV4tdSSGVShSq3G9vl3Rxib+nrYq4VP0AY=;
	h=Subject:To:Cc:From:Date;
	b=zekZh0CO4mBqPY0MJ/A8KeRFJh951trEqkfTNNEefShCudiRr9pQ6TGpj5bfQ05Ij
	 tvYsXAcL6tVJNmnIl9rRqfJkHrDlWR/ujkvWfXIDmt41i5iAq6TiUIhz2QWJoy+bUk
	 703D0t9IliyYPqK1P/jGerXhpqxpURPx5LniRCdE=
Subject: FAILED: patch "[PATCH] kho: don't release incoming bootmem areas when kho_init()" failed to apply to 6.18-stable tree
To: chris@chrisdown.name,pasha.tatashin@soleen.com,rppt@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 17:43:05 +0900
Message-ID: <2026120805-runway-sauna-cd9f@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 0e88c65680e2d0afd0abc557d138aed52ed43593
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120805-runway-sauna-cd9f@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

