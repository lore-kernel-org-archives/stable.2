Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697825;
	b=GSkJeAh2++ak6vUb/GfGTwNfU/gEhdXMa0W6t0Lw7Vkx0aF0MsRiyTPzlcT6YSaCEp5t
	 Zs3Kx0APMx7evq4Iz6vegt30l78mZo+9eWji8MFMDryZCOCmMrsi8GZOINbaTgy/81D41
	 l42pSXhA/JeXEb35WcjyHFyJVOG9HFnJ4y5RBE9eaf2jEVq9HGK3A7Aevrk3FesheCv2D
	 4XTrQIRy+LhOZyp564ilbNCraHobZcuPRkbUCmiw4uss/9fSraDLstN3EETPKDw0oQ74i
	 fiuUEZX35Qtc+de4awfa9kKZxiUAF/UKQ1N2MUELhjeoJitibD/zucVwqwGrezSFBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697825;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SR+aXKHcf0OMEXQfG4q0w/zFqa5lxZFS6tDciu5ht00=;
	b=mp6ScTLHdQxAQvkJE/6aYv0RQFKDyyN3qJUGf2DwGow1BQQE9KAqcAPNXk72lnO9EqPy
	 puISj5jP80FZ2plhZk5ejL+Lke7qa1NdrwxaB6wJRje9qFBliC40Rq/N5eXFkQCQSlOJy
	 /1VrlH14C1hnFDP15tf27pEZ1boWjXkM8w3sRUBYlNG4hYyTfyoTqcZKbKoxdNOL7/NT7
	 yItdiUp3xwKAaQGRvWKhkyPAPF9w7KiP7/4WDQ1/FcJVI8fn6b8Gxe0IzI/ZqcXRjz7DD
	 8hzgV0NlJvXfjeKjXrhRB0aiiLYZUIRqN7S8/oh4pNXBZCqgm747FIhm7h+VElAfJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSrpIGbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AFF606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSrpIGbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 885E81F000D9;
	Sat, 19 Dec 2026 16:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697825;
	bh=SR+aXKHcf0OMEXQfG4q0w/zFqa5lxZFS6tDciu5ht00=;
	h=Subject:To:Cc:From:Date;
	b=FSrpIGbeZmSfDCgPFN4edANarsf5fRUAsfD839ZWvC3kDcJ87h3iXvW688vjc+xci
	 w6uEAxL5ttHKtORLfLuW4bLgBYV6uFUf7EfV01gtW+MGdiYiK1em3mBNs3+iHYK1VN
	 g5+9LW4IkIP8pekpgEfbCgv2AYCjes8t9dC1+7lo=
Subject: FAILED: patch "[PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()" failed to apply to 6.18-stable tree
To: ndokutovich@gmail.com,mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 17:28:58 +0100
Message-ID: <2026121958-giggling-barstool-d11e@gregkh>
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
git cherry-pick -x 0fbc0605e0fd10c7b867a21713d5335f66871235
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121958-giggling-barstool-d11e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0fbc0605e0fd10c7b867a21713d5335f66871235 Mon Sep 17 00:00:00 2001
From: Nikolai Dokutovich <ndokutovich@gmail.com>
Date: Wed, 16 Dec 2026 02:47:16 +0300
Subject: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Compare the page offset of ref_ctr_offset against the VMA page-offset
range instead of forming a byte address.  Shifting vma_start_pgoff() into
loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
mmap(), grown with mremap() and split with munmap() so that vm_pgoff
reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
ref_ctr_offset values and compare u64 page offsets, which avoids both the
32-bit truncation and the 64-bit overflow.

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Also tested on x86-64 with CONFIG_UPROBE_EVENTS=y: a private writable VMA
moved to pgoff 2^51 via mmap(), mremap() and munmap() is not matched and
enabling the event succeeds.

Link: https://lore.kernel.org/all/20261215234716.26-1-ndokutovich@gmail.com/

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 5c089c3fc660..650058d0f744 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
+	u64 ref_pgoff, pgoff;
 
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *

