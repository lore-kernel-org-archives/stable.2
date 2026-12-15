Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344730;
	b=qVDpw4u9bkcsLts50neeCLXnZ1NdmoQuPUe2avE8FVgn8eRJsb/n+q5TDr+XzflL7fZb
	 qfRFK8VhKYJOajeU25XgC7QlplyD5oTo+GbqWF5Lw/ITq14EHgpOMdmEtrVBKCrYZN5sp
	 msD/UC05lfFArc1WdO4eXf5yZ75royzQSJKSLvliJvGquSkuUhFBgkHRT3KvrTA0pFN5B
	 F4dV1OpVygvd3WHnUkqTOdkCthm4qMZrb7l+kSMu9gTfu7cOGW6SJ+PxdWMlgig+eHkpF
	 n1+o/JTpUwguE125I9POxSmbQx9DlXvUZlhaCnGxZ7zAzVVeThNHBA7k4IDXW0hLO9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=R2Mia4tXjXvuniFO8fc9N+Wq9gBa4XKXZZSuLo/qQnU=;
	b=JeeQRxLR6997qJ/Xe1ft3AOJdPD/wxHMK79coLy7wenfjjVjIUE4DR2V1LJkM6RK/xZd
	 OD4l65kFJs6+NWTspN+m+JnOoAHUVeD4SYcfyk+09Z+q0vJ4JOYot+ns7J76uDerPVq9G
	 zLIwXarbToDqfaEN8oY0eToeh3qdQgwhw+baeJuegtsj4Zr/jTf7wZvKVR/uFnXSuQMOj
	 abl4UZqN2GngD/TCdQ/Heg67Tp82oXFPy/CbFkDCJst9V/d57+zJoaPFCz9SsQajAgYbg
	 QuQc7oUIDRHp8Xizy/sVEU9/Al1S8l7HKIJeGAsV20CBfblbEoCzMnDIHqsnHi3jjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHX2TdHm;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56672606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56672606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pHX2TdHm
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c56552ae03eso75271466b.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 06:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797344729; x=1797949529; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2Mia4tXjXvuniFO8fc9N+Wq9gBa4XKXZZSuLo/qQnU=;
        b=pHX2TdHmIzUQQTpLHtwc+/LqxIU6kEbYgZHmuqkagA24R+gQXhwAGVFoqyzniCmhGT
         PtCIEnIPU+lS0unRoM5Bk0oxpOUMOcXuMopXwSgwKhsM8Nlp/1PrRGENlX14fx8OWpRM
         YAJcjzV7I4s6A9bZxsu1OdtjRXx62SXDaxabi8OrqxH/QlyiMf9TaC/8McF/yTJPM4wb
         mr8xpu+u+u6nPQnl0x0Vh5IJXatXu40QnAAcRjbyH4Oj+SK881RmA7JumIAxIHSyn00p
         vzVIEg9R+l6NfIYfTf8RbbNvNXRbl7sv4vviYb+kbz+D4SuDDzzJw0AfEpIB0NmKI9Sb
         szqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344729; x=1797949529;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2Mia4tXjXvuniFO8fc9N+Wq9gBa4XKXZZSuLo/qQnU=;
        b=igheoF47RYJo8GDjyv1XMCX3MngPnq6ENK+mKPlvHHBC4ld7IgoxlQVrubjjDozQA+
         8sz1k0oqIcWbwcaXqTYruAQMj0wPWrr2rQkGSSjQ7mt4MaggPSSgswNmgckUP+Yo2j4e
         O+tPK/by32OpLx80V2S5Ln+8Qah/AuaP0Bn+kpCCm6g7UJEvpdnsM3b5t1uZkza4mGrG
         Hmsw2SJUPTm2z1/eBOrVr1ShGzQ6vALo5Dc3Ec4f68Ope8IgT3yVp2waQgTxYWDDPuIZ
         aXAWr15tO8VYjLV6PBh1LCRzdROhQFTISZ3BNb+V2pQ7qcLduH3h6k78mpLVlEfYmtoQ
         6ncw==
X-Gm-Message-State: AB4q+uGPn6U0/DtAxU3K1gq2Fs0RiqRCNzg1pvoI02mJopgdIMQKMKZG
	gGgc0oO2gPAgQLf4hN3MDafQAqsMfFcyXMwK/JuSv7Dm2A5tB+m5F+WYGfzEu3RnGwNVLkfgL4w
	wB21FvMZA+YABy0u2OAs2Il2HRsrjJoB+OLnwZ+J85xorOTEP5h0cXINvhAXN95uMay7Q7wRqIS
	dFBfMnE2pqRZuKL15ll0vugv2o1ujfLvABp4oY6S30yDfrcfAWl6xt
X-Received: from ejgv15.prod.google.com ([2002:a17:906:b4f:b0:c50:594b:c9e6])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:d54e:b0:c55:f1d2:b10e with SMTP id a640c23a62f3a-c564b36c704mr207213166b.41.1797344728530;
 Tue, 15 Dec 2026 06:25:28 -0800 (PST)
Date: Tue, 15 Dec 2026 14:25:27 +0000
In-Reply-To: <2026121535-scrooge-pension-4839@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <2026121535-scrooge-pension-4839@gregkh>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=2599; i=aliceryhl@google.com;
 h=from:subject; bh=fJbBVxhxbDSqv8d7TNFDK7nFBgjB4qHcqXm1DRPd1uE=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrIU2CXsZmDGpze9P19N+Z5VVY9dvL1QUDXoEin
 jN3r7XL2W2JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCayFNggAKCRAEWL7uWMY5
 RgvqD/9/D0QZ6tmIsEUCKGJZDwSHmXaLd8Ic4YST5PCmj9OD13k04FUyyFxYnu4/g6XG2fy7hHp
 VNu8SqqPwJg8wj6j+uIgVqOEiVaBinIWNobC/dF2UfTxJEbcNbOP2IWs55egqK/wRGMzaR1Y/gY
 p/b/a4AAmPw2jVBnU3YJT+M6krjqRYwg2Y2uf+3KAfu0y7l8xEQDSOC00M4qD87TVhYJ/FTxI9X
 F3ohGC99+U+bhm6ZlpJHmivbRQIsImqMpuhV+xfXLXBBieOKriRTMwkYPEfay6ZBNflCYTPSKnx
 +6ffrpmMHKJgDLKAHGEC4wstxMhBxevzaX/bY1Fbj8D4jSfEVPfS+MnGnsn0tL3ypJrkhsMs0YD
 y6oAUhFLFJ8LH+BJM/5kq1bmYeqqOPr0J3kfnSEQGvPQCFr+x6B3dwZ2as7mqmKUhbASg/uarV8
 H2lH1awmgAxypixgN26w8ADnRQtFOMfZTBZHMK9X/VZiUntDcciy6ORNIB9xJQGPplkIJFBJ8xt
 DuUPnej8TYFqBFYwAFm6cBVmZgahcLitFkgSPWie07DqjLy3I5tVjiIg+vwzGgRx8tbA8TJtOzv
 upBBdy5Dmv5tRvJ1iZByeVcF+HXRpSa91DOnr5z1QJhCD8jI6ddVkjVBhoMjopG8lkjT035ZyBB Cf2DbHjPsM4TYFg==
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215142527.3132666-1-aliceryhl@google.com>
Subject: [PATCH 6.18.y] rust_binder: align scatter-gather buffers to u64
From: Alice Ryhl <aliceryhl@google.com>
To: stable@vger.kernel.org
Cc: Alice Ryhl <aliceryhl@google.com>, gregkh@linuxfoundation.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

commit b426d7e0314b379b45669e169ac52aa9a2fbc142 upstream.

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
[aliceryhl: resolve minor import conflict in thread.rs and use core::mem::size_of in rust_binder_main.rs]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 drivers/android/binder/rust_binder_main.rs | 5 +++++
 drivers/android/binder/thread.rs           | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/rust_binder_main.rs b/drivers/android/binder/rust_binder_main.rs
index 2b04e83835f6..91f1bde8a034 100644
--- a/drivers/android/binder/rust_binder_main.rs
+++ b/drivers/android/binder/rust_binder_main.rs
@@ -276,6 +276,11 @@ fn ptr_align(value: usize) -> Option<usize> {
     Some(value.checked_add(size)? & !size)
 }
 
+fn u64_align(value: usize) -> Option<usize> {
+    let size = core::mem::size_of::<u64>() - 1;
+    Some(value.checked_add(size)? & !size)
+}
+
 // SAFETY: We call register in `init`.
 static BINDER_SHRINKER: Shrinker = unsafe { Shrinker::new() };
 
diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 87d4d73052f0..88304499a949 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -31,7 +31,7 @@
     ptr_align,
     stats::GLOBAL_STATS,
     transaction::{Transaction, TransactionInfo},
-    BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
+    u64_align, BinderReturnWriter, DArc, DLArc, DTRWrap, DeliverCode, DeliverToRead,
 };
 
 use core::{
@@ -215,7 +215,7 @@ impl UnusedBufferSpace {
     /// into the buffer is returned.
     fn claim_next(&mut self, size: usize) -> Result<usize> {
         // We require every chunk to be aligned.
-        let size = ptr_align(size).ok_or(EINVAL)?;
+        let size = u64_align(size).ok_or(EINVAL)?;
         let new_offset = self.offset.checked_add(size).ok_or(EINVAL)?;
 
         if new_offset <= self.limit {
-- 
2.56.1.987.g2ec0ab4260-goog

