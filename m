Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716410;
	b=p5YqFcgwHZOmKneMvXQfK0nr/oA4GjcBEtxz1wg/yN7BTz6S6EWNK+qwiSHfSnYy2J3J
	 Re8ukfW/R5IDXkcNAKp6qcmTLSsmbEegLAu6gCJr5v4kjPg3UC1H/PWxSAB2NGRFLQX+O
	 3ZRvuzBPcv6YeHv135VGfgiSChuL86NP9rL6STnNkfnaEV94MJ3d3eeTcEwsON3bgF2nV
	 xftdCb7keRkqVWqufugloOOTov8m/J74rln7ojaRtMt7OharvdFEzG8/yBxTTWiL+ksG4
	 UxEgrmsp/2sTMq3qYjS8P+JORouNLuGoHFEMSkHAJxHIQ9zRTXNycIsaUOZoNODMIAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q5EdyOTmJxbwktcXJplMWgPVMiKQTUo9lnKt4SaQxAA=;
	b=K9FsFofU0toSewPfX/neLLmUDljjPQEE6j4pD8j3XUqwCKBhV03zEZq/Jww59sz1hbIh
	 fNNU/eN6FGl4+8czDSKqA1UL1zCmWUMkIudOVTpFj9hkZ/qbE60RL+tt9JEWgty0JQMe1
	 QfC96nL/i3MuxnEcnFRLVcKDjlOG0vfEO45AnrXBd0CZgfUEb9kPHyim9uzFgYgoK+IJg
	 5MOGHBGmKdvVPvNkbPuh0ez7xm+pOiEZxWGk86H9ZyRApzr1I211V7evMfBLV/CFLqm/1
	 alfGAAmralhaorR28WujN+nGc2dEcO6TieLWxPo3ljiHLIznJIbc4gtPbgViivgsAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KitV07Ed;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D96606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 07:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D96606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KitV07Ed
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05bc71e01so26555555ad.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 23:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716409; x=1797321209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q5EdyOTmJxbwktcXJplMWgPVMiKQTUo9lnKt4SaQxAA=;
        b=KitV07Edyw7WGZSUNBDtOGCbesRMnb4ZmktpgfQCILc8yJfRBTtVBsQ1cpl3spMMox
         TkOd4mlPhSpYYsiuBlCsdgnimaJ7IHytljfnX1QNZOll5w4XOG8be8ykJPtcx3YrH899
         DXtSICuSFlzLthN5a284vJlP5r1cISw9HPf06pCfvYzdYo/rZbawZsLIt6Kc5FSLoDLM
         Bf2zGlCwhq/PD061gLp/mkqOfQeRl9fED+GWcukb/SVvVPOAcGgG5o1glTw2C3gOAGII
         q8Tr89Lfk3byVrbTXYJsQoaF1OIBQtI/FJAzlXQxQJ4T/gO7A2GT/7CJZlDYo90fbH1i
         SfSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716409; x=1797321209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q5EdyOTmJxbwktcXJplMWgPVMiKQTUo9lnKt4SaQxAA=;
        b=DrgUcxVM1clN5ZAg7OXf9RbA4+T+csul2pmXSuT2uwNOja7lsAeEhmnV1kbciInJ2v
         g9qr45NrZ1kDPfv/3kgqffRC8Sr9kkc48WydG/LK02lclK1n2cmc6O2WmEAeReEHGxgY
         Hu+xV1iitby4fQOXn+l3K9ekurig6J9JJDL8phpJtfJKaA/N5F3PNUnYY+DvSHS3HLcS
         05K4wA1jAF7Mg3I1IVzzB8pLzIfOTJY5CGJ1bwJoL9wJbINAn/QjOhBFsxUyKxDluFfB
         Q6uC1OGreUtKdm+TV32KQdUpwr7FWG6PBF/BzaS8XravlYsrfKMWT4Ck8WkVa+a8rg5n
         PPCg==
X-Forwarded-Encrypted: i=1; AL+hErGIUbt3FLi7efBb3jWQHzbYHf2vaXKzgwvX5W0CFmigExVcVIut83ViejLNNkt8RlSokCLHncY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3AOnXFWplAo3lXoCeBWCPWD9wqZfyJRvJfA38KuTZhWxSDF04
	QrydGw4Lv04/bzg9GRKgVSLUIogL0aYqAS2qNRKA3LfAyIXgbKmAZTtY
X-Gm-Gg: AZFdTZd5OIjGz5ndC8mnrUH4gHuHaM1dvxwWCiE3mQcESZfleTrs7cDVd4qmT3l0m4U
	c26eOaZcO4ofP60Ieo8k/Pm2uK3Fk35HLQQ7UDMDNvn8GMqQ0CkfprZzBHpvlV80WwjO+PIihyx
	QCjEG2Z8leTSk40sxleegVNul5Vqwo45BGQMwV/L8cuw4CxfN30HnWyIFUmqwOQyJLF2iQ0kK6O
	yc1FM8de3gP48uFZ2b4s/M5WQ5Efm29JZks3a2LY4PVatv4ezlynUwRmSXkuW0cHVONRhCKtJS9
	v/OgJal8nhYvc1Fi6Fg5MpmI3VshyqOWtNYgcWwCBK0nTwddDSTOog9zxD2fJeP3eQgqLLKQOqK
	JxWB/SAUPyR2hFLNZqh1mxWdpgu4KibnoPkXCFeOkULBLA/Z/fu020EAARu7whAbN5sHgnHqTE1
	sBXdbXaeJqBIsNHsVzd2WOKlyFplhrGJhcQ+YYEJ5zOArWeUdMBaGDiuNyJp/Yx6zJeD49KcLsZ
	hBrDx/MNgDFjqgzdzTsS+q70DkRHovYpwqej/mpgKqZk9oTpISHXOHuBqAlKPlujKosR3+2OWQV
	c5j7c5SeLWf7New9RQIBKQwaRaPBRBNBZaklU0gO3a2OorJ6PIjWjA==
X-Received: by 2002:a17:903:944:b0:2eb:a1b:e9e5 with SMTP id d9443c01a7336-2f1ba232808mr124635755ad.52.1796716408590;
        Mon, 07 Dec 2026 23:53:28 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm63832425ad.18.2026.12.07.23.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:53:28 -0800 (PST)
From: Shuoqi Yu <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Shuoqi Yu <yusq77@gmail.com>
Subject: [PATCH v5 1/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue,  8 Dec 2026 15:52:59 +0800
Message-ID: <20261208075259.10310-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Instant documents inner in 0..=KTIME_MAX, but Add/Sub<Delta> only
asserted non-negativity under CONFIG_RUST_OVERFLOW_CHECKS. With checks
disabled, a negative result can be returned, and an addition past
KTIME_MAX silently wraps. A later Instant-Instant subtraction relies on
the invariant and may no longer be overflow-safe.

Keep the existing behaviour under CONFIG_RUST_OVERFLOW_CHECKS and panic
if the result is out of range. Without overflow checks, use checked
arithmetic and clamp into 0..=KTIME_MAX, printing a warning once for both
a negative result and a saturation at KTIME_MAX, so the invariant is
preserved without crashing the kernel.

Document the panic and clamping conditions in the operators' rustdoc.

Fixes: 22b65a40574e ("rust: time: Implement Add<Delta>/Sub<Delta> for Instant")
Cc: stable@vger.kernel.org
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1272
Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---

Changes in v5:
- Use checked_add/checked_sub with from_checked() (Tomonori).
- From / Signed-off-by: Shuoqi Yu (real name).

Changes in v4:
- (unchanged arithmetic relative to v3; see v4 cover for test-only notes)

Changes in v3:
- Document panic/clamp in rustdoc; hybrid OVERFLOW_CHECKS behaviour.

v1: https://lore.kernel.org/rust-for-linux/179610727734.137620.3884652165779521586@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-2-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204092843.253726-1-yusq77@gmail.com/

 rust/kernel/time.rs | 76 +++++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 24 deletions(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 0782fdb06bfc..29041afd9b4f 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -256,6 +256,42 @@ pub fn elapsed(&self) -> Delta {
     pub(crate) fn as_nanos(&self) -> i64 {
         self.inner
     }
+
+    /// Create an [`Instant`] from a checked [`i64`] arithmetic result.
+    ///
+    /// The [`Instant`] operand is in `0..=KTIME_MAX`, so `None` means the result went above
+    /// `KTIME_MAX`. A `Some` value below 0 means the result fell below zero.
+    ///
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and `res` is out of range.
+    #[inline]
+    #[track_caller]
+    fn from_checked(res: Option<bindings::ktime_t>) -> Self {
+        let inner = match res {
+            Some(res) if res >= 0 => res,
+            _ if cfg!(CONFIG_RUST_OVERFLOW_CHECKS) => {
+                panic!("Instant arithmetic produced an out-of-range value")
+            }
+            _ => {
+                crate::pr_warn_once!(
+                    "Instant arithmetic produced an out-of-range value, clamping\n"
+                );
+                // `None` is above `KTIME_MAX`; `Some(negative)` is below zero.
+                if res.is_none() {
+                    bindings::ktime_t::MAX
+                } else {
+                    0
+                }
+            }
+        };
+
+        // INVARIANT: `inner` is in the range from 0 to `KTIME_MAX`.
+        Self {
+            inner,
+            _c: PhantomData,
+        }
+    }
 }
 
 impl<C: ClockId> ops::Sub for Instant<C, Nsec> {
@@ -273,40 +309,32 @@ fn sub(self, other: Instant<C>) -> Delta {
 impl<T: ClockId> ops::Add<Delta> for Instant<T, Nsec> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and the result is negative or greater
+    /// than `KTIME_MAX`.
+    ///
+    /// Otherwise, the result is clamped to the range from 0 to `KTIME_MAX` and a warning is
+    /// printed once.
     #[inline]
     fn add(self, rhs: Delta) -> Self::Output {
-        // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
-        let res = self.inner + rhs.value;
-
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
-        assert!(res >= 0);
-
-        Self {
-            inner: res,
-            _c: PhantomData,
-        }
+        Self::from_checked(self.inner.checked_add(rhs.value))
     }
 }
 
 impl<T: ClockId> ops::Sub<Delta> for Instant<T, Nsec> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if `CONFIG_RUST_OVERFLOW_CHECKS` is enabled and the result is negative or greater
+    /// than `KTIME_MAX`.
+    ///
+    /// Otherwise, the result is clamped to the range from 0 to `KTIME_MAX` and a warning is
+    /// printed once.
     #[inline]
     fn sub(self, rhs: Delta) -> Self::Output {
-        // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
-        let res = self.inner - rhs.value;
-
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
-        assert!(res >= 0);
-
-        Self {
-            inner: res,
-            _c: PhantomData,
-        }
+        Self::from_checked(self.inner.checked_sub(rhs.value))
     }
 }
 
-- 
2.55.0

