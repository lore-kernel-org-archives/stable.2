Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994414;
	b=FLbULq8y+iGDmqeDE8roMQU7lKYEBVbY2PIdaC5oR+sUUf57Z6sJh+4bOZHVQBUJcQ6c
	 fKwHFS9RDiukakzf8oXTpT8aWfx4MceWLkjcq8wvMEjxck0G2I53n65ZiCvkX8O5p2Pfw
	 BKHOOY4MT3NTX3D5ugiwwsjxoAzuGTP8uLu4V1x7JZbeLxzGtBYmmX0Dyr612D/d8CN+Q
	 hqTJF6i4bFj9FRKTSgLO3vwbDXXm9PZdQXtaJTbuVXVs4LJbVPXgEToh0m3i5nQ6kpFCC
	 wwt5Od85na0lXphG3AJ9IKCJ4/tnZjTX256W1mrjb+E5paEUwRShOZbKWydMn51W0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
	b=kdiFo9JjCVK66MdJ0Uyr4XZz/dkMq6sswPjenJSbho0NNKyWd3us/WnDtV/qGer2boOE
	 Bt3AVhm6bTck3vjiHw0o4Dii219OeRNEc7HjVgrahlyDotzEVCQ2oCZcOd/flZu+iU2S6
	 ltWBb7YzG9JaIpHZ6yqF0fDjPL/wwTxwOfaZoCqbxGTjiycb5cSB9Hm0fOjpmvOwiVF4t
	 a+JSHHaY2G+pGkAmbJeUpsDfAY8QMsj+AAW6LWRSiDGCHQWbWOt3fdmdx0eTCp5wzOZWq
	 XeFdSZdK3Eo24BAs0SwGyPyBYPWHd24Cx7V/uZtD6fP4ee4rBrkk/28DXZpiFhwZi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3C0606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F52Ncc+B
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so593999b3a.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994413; x=1797599213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=F52Ncc+BYiWN+KLoEj5jz54n65MvZWBy17L+IJTpEYa7co8VuQdTShV8Q3FnEWMXhB
         D83RXPWYYFJjQrVqjvTpmXcF72/A6L4a8scPgRnrWygSnuXvu0V1h1LaYGLP2frW2UFP
         mtjL8u7ZuW/mZiw/YHDaeo8vWUAWw+cQ+ZabuCcscX4yvwbzMct8vEo7aQmU7BJDoaqg
         +l/yhey0/Pl8rdnlLxe818vnzuGfax37gHgxI/x51cCecjA6SiYNK2TzNTPhovhCCqji
         gWJGxpp9Wb5pMCJxW8bRwsLOtDGoolyzSCU4ut9Niy95E3TjvgzLirVPD24yytEPtU2b
         u27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994413; x=1797599213;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=WJZ3mBtfRBkAI06nINMDhEGNl8tPvceQQOs6syH/HUQl3jOCECHKMR8IyXSmCA/+7u
         kaAPRcWClyTwokrO9p+I/U9HJY40rgmQRK5IZ0YdNWG6N9xO1XsLGfT1CTeCifC30BCj
         DD4f3JJxeXXrd1t9X8/H9WaA6KH6AbEmdElXn8xatJE3T4AjVtdV4SkxWetKA7xvc4m7
         l1VurnemRh2klqlXTdOEnl65baMm75INeHLxDzBQXOFGmsXUMXT715fAWD9+jg3J6x2I
         drYDzzPs715ROWywz0jxAobTPU+IZS2nlkJy/bg8f+GqRzL0c3lj6/ux7k14SdWtDV6q
         2DNA==
X-Forwarded-Encrypted: i=1; AL+hErF98VJVVm52vwOOJmOXhCxRJNrZSyEJq7jUmCZKRdAkU2E7gGlIvdn/w7K9VEn+z+6VdVhKJXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uESstbJVM0PfKxGJMYSVG83Wq8ODCO8jnuyxNqwTyTWPkZ70VHR
	lUSZ+U0PCtOg0VhCS1lOHzzgHVj3xtawhvvsUmqe58T76XPATIw2pBo+
X-Gm-Gg: AZFdTZfP6Ssbom0o9zLd3hUSYKwBtMCi/Cd0doXM2iN3Cf8ERvUSPDKie71zm0ofnwb
	jakLauschR+yR/gN1GBET3n2T1uhrBZSJI7EhJAFpkgGLc4HcehJNt78CEXBkEgw799G9YN2lrt
	LGYfg1kirQ9oNbDCxEEaDR+HdNRUVKvFMceuCFr8hgvX3z8lPZU3zzUjuVs9ndMlHekG6Sb1CYZ
	+QNl41dJNu3lY+G4EW1eK6/WzLDn5KNi9FdHGJ0QiTK94lAkbIFZLyDpnYH+uMmJFMLtc7zQGDB
	kq1k2+g4mMVtgIWRFb2bAL7oWr0i8Ht4k7qcJa8xOdMk6PQIAqkphQ+76+LyrvzHtBQqBa2Mo/z
	SVhIZGWHFaAelOm26YoBXFl5UZFuk2A6hvaN0MjteWeo4FLlawz3MnH2uEVVPM12wdTNiV4ZJZY
	n/Bt2zP1dovHtI9dFrvN0EwsJVU/tmFcFg0x2ZZR6AoY8BW1tO13XAfruEpDRj+BQ3tokPAO+u0
	Tb7mes9nLZk1Vvqai5tnByoeJTwIpk0PTpQ3m4ObiRutIVXZ54fPiPXwgmoOa3sGNGti3HJEQNO
	MG9TWFWBHGeYmFYbsnbb6yPDc8BqCFUfB6cDhWcmmOsVfFUDL8AahW/7gjQR0uBY2H4N8YcIhbT
	JfvhnBdk9n2WEKI8Yi5BqXAtVDA==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr2178719a91.20.1796994412944;
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1754668b3a.28.2026.12.11.05.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: check freeze notification state before allocating
Date: Fri, 11 Dec 2026 21:06:41 +0800
Message-ID: <20261211-binder-review-19-v1-1-1e03b9c00428@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261211-binder-review-19-02ed55621aa5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

freeze_notif_done() allocates a FreezeMessage before checking its
cookie or whether the acknowledgment needs another notification.
Under memory pressure this can return ENOMEM for an invalid cookie,
or fail an acknowledgment that only needs to clear is_pending.

Check the listener first and allocate only when a clear or updated
freeze notification is needed. Drop node_refs before allocating and
retry the checks after reacquiring it, since another thread may have
changed or removed the listener. Keep listener state unchanged if the
allocation fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0019
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Seven source-derived host checks cover validation without allocation,
allocation failure and listener changes while the lock is dropped.
---
 drivers/android/binder/freeze.rs | 72 ++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 29 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..228fc0f8cde5 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -269,43 +269,57 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
 
     pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {
         let cookie = FreezeCookie(reader.read()?);
-        let alloc = FreezeMessage::new(GFP_KERNEL)?;
-        let mut node_refs_guard = self.node_refs.lock();
-        let node_refs = &mut *node_refs_guard;
-        let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
-            binder_debug!(
-                UserError,
-                "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
-                cookie.0
-            );
-            return Err(EINVAL);
-        };
-        let mut clear_msg = None;
-        if freeze.num_pending_duplicates > 0 {
-            clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
-            freeze.num_pending_duplicates -= 1;
-            freeze.num_cleared_duplicates += 1;
-        } else {
-            if !freeze.is_pending {
+        let mut alloc = None;
+        loop {
+            let mut node_refs = self.node_refs.lock();
+            let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
                 binder_debug!(
                     UserError,
-                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
                     cookie.0
                 );
                 return Err(EINVAL);
+            };
+
+            let needs_message = if freeze.num_pending_duplicates > 0 {
+                true
+            } else {
+                if !freeze.is_pending {
+                    binder_debug!(
+                        UserError,
+                        "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                        cookie.0
+                    );
+                    return Err(EINVAL);
+                }
+                let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+                freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen)
+            };
+
+            let msg = if needs_message {
+                let Some(alloc) = alloc.take() else {
+                    // Allocate outside the lock, then recheck the listener before changing it.
+                    drop(node_refs);
+                    alloc = Some(FreezeMessage::new(GFP_KERNEL)?);
+                    continue;
+                };
+                Some(FreezeMessage::init(alloc, cookie, self.task.pid()))
+            } else {
+                None
+            };
+
+            if freeze.num_pending_duplicates > 0 {
+                freeze.num_pending_duplicates -= 1;
+                freeze.num_cleared_duplicates += 1;
+            } else {
+                freeze.is_pending = false;
             }
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen) {
-                // Immediately send another FreezeMessage.
-                clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
+            drop(node_refs);
+            if let Some(msg) = msg {
+                let _ = self.push_work(msg);
             }
-            freeze.is_pending = false;
+            return Ok(());
         }
-        drop(node_refs_guard);
-        if let Some(clear_msg) = clear_msg {
-            let _ = self.push_work(clear_msg);
-        }
-        Ok(())
     }
 
     pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-19-02ed55621aa5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

