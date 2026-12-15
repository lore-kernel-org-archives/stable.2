Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340401;
	b=hALGagJHoOTgLVZmcXe1vxNFb9G4o6q8hfhzOqVQ+6fhnIX/WYHQqJT1Hv9CyjZ8au5/
	 VlLq8f1xRLUMdK6H9oQj8VITPqc2nPTwx2P/aDDMbFUQMBau3DcUvNp+3KsBPSuE5GViy
	 186vpdK5fDFdmCeAuP8anmHVi8GBPBD4xxWiZ2P4ZW+BuZzXjGqQQlU/4GNmUqc8TyPdj
	 Xa7mdS97n1XyHR5H3zqDdnF1UHUpeWaq4VilnP+J8Jo6Wf3/ecNP7KcPzis1DVVJcEdN7
	 QVbevr23sNUsN5epw7lGzoyfq1VEUJ6/zHAzzZyNC2MSXvSEsMFgVCuYePwAsxysuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340401;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sv+pJdZZ3T35TdRAUfkr/Bq9b9yJhfa6Mwselv4w4bQ=;
	b=0w3Iq6Cb7coOKB2/338LLgccv/5EL7CGEkr8yB6KgkZwjRpz4pF/OK1gD4mTXtSHsclU
	 7JlrN2shJms9sr8qFzahB/dLRcg2tZOI8UNWzNzAKh6DwlSsPSuaXRoJpItDywPw6fWo0
	 /q+IFUtAPNohsAdyxEBoVnRPPThExX/I9a9vmRArPb06IGA7g3e03LdNpCjyDfI/vEj1q
	 g3/bsZyYw8vgzvTCTiQn/sio5Y3DWg4d9Olp4mV7LX9gyKXS38y8ruYlcgTfFzLgMpa/S
	 Tt4DA3dXDZ9i89e5YwwYQQrlxKS14oNWucGMc6TsSNlW3eQlkplckplN/ESQIgq4Sfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J01xFT2v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A048E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J01xFT2v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5081F01564;
	Tue, 15 Dec 2026 13:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340401;
	bh=sv+pJdZZ3T35TdRAUfkr/Bq9b9yJhfa6Mwselv4w4bQ=;
	h=Subject:To:Cc:From:Date;
	b=J01xFT2vvZm35+/PynoWgImPxv7LGSYFOj4dYMR1qle8SYWE3Rf0GJL2ule4Snw5w
	 zS7BF8/1QPBs7mUXjVz+8dID+gsvIWZMYRWqpzLV3Y5MAgG5AoOj+UtFjszLUugvfD
	 Cdc07eQDiJnjEiAianL3Wpz0pxdRKHwYtB/hVe2A=
Subject: FAILED: patch "[PATCH] rust_binder: clamp write_read buffer sizes to usize::MAX" failed to apply to 6.18-stable tree
To: aliceryhl@google.com,gregkh@linuxfoundation.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:06:28 +0100
Message-ID: <2026121528-porous-siren-8887@gregkh>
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
git cherry-pick -x fdb387a46ff62d49b7039071cc3749e1eaa62281
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121528-porous-siren-8887@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fdb387a46ff62d49b7039071cc3749e1eaa62281 Mon Sep 17 00:00:00 2001
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 26 Nov 2026 09:53:41 +0000
Subject: [PATCH] rust_binder: clamp write_read buffer sizes to usize::MAX

On 32-bit kernels, casting `BinderWriteRead` buffer sizes to `usize`
silently truncates lengths of 4 GiB or more modulo 2^32. Moreover,
`Thread::read()` subtracts the remaining writer length from the
untruncated 64-bit length, inflating `read_consumed` by multiples of
4 GiB. Thus, clamp these buffer lengths to `usize::MAX` and compute
`read_consumed` from the clamped length.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-2-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..25bd4c72dd4e 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1515,9 +1515,10 @@ fn oneway_transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> Bin
 
     fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
         let write_start = req.write_buffer.wrapping_add(req.write_consumed);
-        let write_len = req.write_size.saturating_sub(req.write_consumed);
+        let write_len = usize::try_from(req.write_size.saturating_sub(req.write_consumed))
+            .unwrap_or(usize::MAX);
         let mut reader =
-            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len as usize).reader();
+            UserSlice::new(UserPtr::from_addr(write_start as usize), write_len).reader();
 
         while reader.len() >= size_of::<u32>() && self.inner.lock().return_work.is_unused() {
             let before = reader.len();
@@ -1587,9 +1588,10 @@ fn write(self: &Arc<Self>, req: &mut BinderWriteRead) -> Result {
 
     fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
         let read_start = req.read_buffer.wrapping_add(req.read_consumed);
-        let read_len = req.read_size.saturating_sub(req.read_consumed);
+        let read_len =
+            usize::try_from(req.read_size.saturating_sub(req.read_consumed)).unwrap_or(usize::MAX);
         let mut writer = BinderReturnWriter::new(
-            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len as usize).writer(),
+            UserSlice::new(UserPtr::from_addr(read_start as usize), read_len).writer(),
             self,
         );
         let (in_pool, has_transaction, thread_todo, use_proc_queue) = {
@@ -1649,13 +1651,13 @@ fn read(self: &Arc<Self>, req: &mut BinderWriteRead, wait: bool) -> Result {
             }
         }
 
-        req.read_consumed += read_len - writer.len() as u64;
+        req.read_consumed += (read_len - writer.len()) as u64;
 
         // Write BR_SPAWN_LOOPER if the process needs more threads for its pool.
         if has_noop_placeholder && in_pool && self.process.needs_thread() {
             let mut writer = UserSlice::new(
                 UserPtr::from_addr(req.read_buffer as usize),
-                req.read_size as usize,
+                usize::try_from(req.read_size).unwrap_or(usize::MAX),
             )
             .writer();
             writer.write(&BR_SPAWN_LOOPER)?;

