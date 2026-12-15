Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340405;
	b=A5YLWH5KwRz+UIkUonPa3dB6dqARFdAs8C1eNoSGb9Lg1PiTsIaerWyMiNU0TvAt5NBH
	 ncMiXA24Pp1m6mEAzEW9iXKy09MXE7eXrqWGu1/b4WtzJrdniMUDk7JT2bEVWXRMqo00w
	 M/my6lE8my7+bzPEl+4XV5+UizBCyTNpVdfEmCm0CNe8DMPGl8dxK763ic2tzZ/4NZsdO
	 sBWo3W8z3FoCBdEBWgC9E/MdSYAwOzqxNNUE+MrOxQie1eHov+rdT2P7vG0KTk6yGFaVu
	 a8BwxpejgHQQ/DSGkYWGoOJb8bleAJltWTwIht+c+1573DdrGQUOC7z+p9WgwYtRs9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340405;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nIlavOmZWnbgG/ZdLviXUTwjX8GxswDcuE8oN8a600Y=;
	b=ul0VsG1QSooymCiyDKVlr52s+coZDLanAqtH6H7iNBu7uQaO9aTaaczTJi0BiCqmIxu0
	 wW/W1KTqNItaewundf1yt0iiVCJI9f1TlmlEuUIY2tFsAp0+etFrWOFKq8LC/v4IqjqJV
	 MCmA9EC00Hp2d5sQKDPio6AanpSb6fUEuqKAKRK5L5IC/NenE3laW1MxbHzeoAkBd6z6k
	 Do/T8EwphspwcsbpfYUCwCotfz/9nT89jfuo1ecwzSBYP5JLzmT7Xb2O/S3CLcQLgr8Ef
	 o+jGqERkUAFeGe/l2wn6q6BMY2Wy0QX/bgF7lYA4ZcuaLIfk8bfYQ37YiWZDyUcHCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xd30u2oz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC01B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xd30u2oz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317D81F00936;
	Tue, 15 Dec 2026 13:13:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340404;
	bh=nIlavOmZWnbgG/ZdLviXUTwjX8GxswDcuE8oN8a600Y=;
	h=Subject:To:Cc:From:Date;
	b=xd30u2ozY+mXOXtvh03j/OHxPBLEv8SsfuqCiF2A+EP0uriB0/Jsq8UQjUplc7Clr
	 FbUoMqxdcib6a9oOEIcdMcd10HpQSudkzHR9QnW/rmPDZFsqzI5dT5iaDIAHuwk8Zp
	 4K/MxwT3EgxN+ga0dtAgHiknCmUXARam8bZ4tTwE=
Subject: FAILED: patch "[PATCH] rust_binder: align scatter-gather buffers to u64" failed to apply to 6.18-stable tree
To: aliceryhl@google.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:06:35 +0100
Message-ID: <2026121535-scrooge-pension-4839@gregkh>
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
git cherry-pick -x b426d7e0314b379b45669e169ac52aa9a2fbc142
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121535-scrooge-pension-4839@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b426d7e0314b379b45669e169ac52aa9a2fbc142 Mon Sep 17 00:00:00 2001
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 26 Nov 2026 09:53:43 +0000
Subject: [PATCH] rust_binder: align scatter-gather buffers to u64

Currently, claim_next() aligns scatter-gather buffer lengths using
ptr_align(), which is 4 bytes on 32-bit systems. However, when userspace
computes the buffers_size, it assumes the kernel will always use 8-byte
alignment. Thus, to align with userspace and C Binder on 32-bit
platforms, update this code to use 64-bit alignment always.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-4-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
index 56c786475237..6be62d27da5f 100644
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -298,6 +298,11 @@ fn ptr_align(value: usize) -> Option<usize> {
     Some(value.checked_add(size)? & !size)
 }
 
+fn u64_align(value: usize) -> Option<usize> {
+    let size = size_of::<u64>() - 1;
+    Some(value.checked_add(size)? & !size)
+}
+
 // SAFETY: We call register in `init`.
 static BINDER_SHRINKER: Shrinker = unsafe { Shrinker::new() };
 
diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 785a04764c49..62351ce1b65a 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -32,7 +32,7 @@
     stats::GLOBAL_STATS,
     trace::{trace_transaction_alloc_buf, trace_transaction_buffer_release},
     transaction::{Transaction, TransactionFlag, TransactionFlags, TransactionInfo},
-    BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
+    u64_align, BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
 };
 
 use core::mem::size_of;
@@ -213,7 +213,7 @@ impl UnusedBufferSpace {
     /// into the buffer is returned.
     fn claim_next(&mut self, size: usize) -> Result<usize> {
         // We require every chunk to be aligned.
-        let size = ptr_align(size).ok_or(EINVAL)?;
+        let size = u64_align(size).ok_or(EINVAL)?;
         let new_offset = self.offset.checked_add(size).ok_or(EINVAL)?;
 
         if new_offset <= self.limit {

