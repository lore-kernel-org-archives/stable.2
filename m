Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324565;
	b=wtfcvenwxwZ87ODReF9BxUngBCuVZ0iijDvTfwsaLFeTtlTetE8CKuuzlJoJgqsEvIQY
	 TKCf3vWW3qT2ETzAZNnhNBJJVo3CdelQzgCkwJi4lrI96Vk4GJi0B8/VW7e+q/DdORZ6y
	 +EvNvSkj4I7qDTvc8OoORbkxgzQv2yv1TFKNIItfY8bvJImW8QhNBBR6xv5OMAOAl43DX
	 XJlCaw/n+Qemr7L5ZeOQ8v1OnEZNTPayu74tanUNuRZokVKcxTjxLFUtcUa9hhyx5eada
	 lyuAYR8dPU+sGA4dmeNcKogRkVmcYdrdc4I4cTqHBJSl5ABfDftGG2c4EKW7YIKAM5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
	b=VvD+pk/k0vKeEfcaYq5SVaztFQsHVZXUX+uFjpYp+OeDf0g3JMNJmjnrut1epaLXYrdb
	 /kHeHGmAGGguZJghsB4GWjQFbUJJoTcOY1+1OAzaIu2KAd7WqNL54+6/J8MR/KQNJD42n
	 3zRzli3NXKvhQfQRkTTSuAVlodvQPqSPYNBYG4zFTfmnybiJ9J3SPFzR0WnKgi0+k4jzU
	 ImEydKr359gvYygPvEuh5pFI1YKS94Z3RorJaHpRKeuvsr8hopUoG+DU8kepRX7sfLKkN
	 sFZU/+6iDMhY0CePOwycqee2W9qF3+DjXm+UjUeTzAl+gQjYaZohb4+SbiyzZQ61Fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aanisA0r;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CCF606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aanisA0r
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0481b35c9so3469625ad.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324564; x=1797929364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
        b=aanisA0rhBsyXfyYa+tnPljJ2Q0wwTg0daV82BTfm07C4MXPXUk4KQ1HPAeWFZ75r2
         +9UQLpgjBvcx0ZpjD2MzptT/opkj6xWeQT99p4RP4MADRCAJy9PM4c5uxk4krz4/2gs5
         gGEJJBYrgapVk1GEyjEcwZqWA3RUEE3tBp9LjX3h8DaRvhGKUeHZLgLi91gjVm/Vm2Mh
         xvWiXZQUrPSZMWI94TBkUtJjlePlg495g+TI8idjAZRTL8vnDYMsCQ2uD146co9JP5uv
         oiA/d9k24lylInXKvWTzwxJaES3IDG53L3ARcHhN5qi4+JxN/v53X25FHjLa2UQ0wvrE
         Lwbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324564; x=1797929364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlPvLOw5IXR6w2wJIDzU60fenuSyP3yyPLXEhg75I8o=;
        b=U5HIqQ7Ykz1UFEDQOgcUr8gpSW+K1Tdbt/2j8nMyfrZVfP+VLltjt5Uc6F2QVpdib4
         z4tGWR6M54wmP8m3M44/2pakVUdZnlvGvq8LZyzSu5rRlPbokaKeDxLXfIukKw2o+Wdi
         uY3vrnZ11xOt2oGHuFvhIUEtMzC0EgnU+PD/MnV1HG5x5F7+LA6Q3jXuC1WMYuAFySCr
         CYtDrfLtvc7EeUYuFtzesRaQ70zKXgMo7IbxKLuCU6z5PdVjfzpd4RBgIUNlktEK3HNm
         WpHn3WrrUCh/3BbmDnu1ZZjJ11N0HP139NDUe5U27oAiNkxv/tcrpoKShNgZKfRkZCyi
         8wMw==
X-Forwarded-Encrypted: i=1; AL+hErGLWpolG1LlyQqAFtcG3lssaVlzV1v7pXip/W/iTYGuxQCnYfB1pouE+NuWWwx/f/m6XLdHoIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmuTpHgPlRtYtyuzXmk5d6wKMI6GG+21WtG+NXkQjcS1Wy4Fwx
	dDsfvcvjPauyUWSBBdgPF4MJl77QqLRa6QCK0y0sIhngTdYnFxNCnOww
X-Gm-Gg: AZFdTZeMyCzRE52FBlmX5jMbb7fCcZhJugJQZ0xfl1Si9W8pgWczC6U1+RPAX2RjhKO
	N95yi+c7QJ9p6h58RTsde/jg6LXj6MADG0jgfO11053OHXxcln/42RKJprqfrIbdhYBuezWaDwK
	HueWCmr54JSrEHjxXStfaDpF4/HWp4v/cRqlc7OsknsWHU/qlCaZMoTHecK2fmFPuDKaCLAeRmw
	LpIc+8d6+RbtE8n243hHpNmea1SdBHV7txygi6bW3MXBKDe29ADAFdTNO5jBNjp8KXGFCeB+XTZ
	3pdeAIk8SIYkttBZBoC4bVnxihARD/TD8l9wj+UdymFhljuxKZqC5r0tER1UPvCuQ8mUTCYO/N0
	/0t1HzMGoonTmtu8/9WFGnYkobiTRzne4RbcRWy1xtv4Qpx9efi/CGwpBiWQyAQ5/rulQr9xZqF
	gefu+wCRVi5IHJEVbwztZnpSHuInJu3AyPOCtzKIzQ5YkDJ+g9oY4dQLX9JV71DpG3oXCpqwwYf
	w0MTNCcWZXT1mWGuL+8gV8apbYuh0w8e/3wKIZ7sK4w1/wQsOS0tq7y9pcTkLJd2KVZ4P7kI5EI
	bwzDAAeLMTIGuFk8M/dXEXpk40aqo3QG
X-Received: by 2002:a17:90b:1c8a:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b931496b41mr1407663a91.26.1797324563705;
        Tue, 15 Dec 2026 00:49:23 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm14052664a91.1.2026.12.15.00.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:49:23 -0800 (PST)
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
Subject: [PATCH v6 1/2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue, 15 Dec 2026 16:48:39 +0800
Message-ID: <0e5f9afd39505d47c38f6800a155dd7c85366f14.1797301594.git.yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797301594.git.yusq77@gmail.com>
References: <cover.1797301594.git.yusq77@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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

Changes in v6:
- #[track_caller] on Instant±Delta add()/sub() (Tomonori).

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
v5: https://lore.kernel.org/rust-for-linux/20261208075259.10310-1-yusq77@gmail.com/

 rust/kernel/time.rs | 78 +++++++++++++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 24 deletions(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 0782fdb06bfc..d59adc4d6eac 100644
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
@@ -273,40 +309,34 @@ fn sub(self, other: Instant<C>) -> Delta {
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
+    #[track_caller]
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
+    #[track_caller]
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

