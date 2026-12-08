Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716440;
	b=4BjmUek9FyZ0jO2Tqc3rw1agGNquJkb+NqtEyQ1yDy9hBL/1YVAVn9ZY9nh31/Wx52V9
	 FgpoFX/E4zDTYB4d9UGg1ZnJQ9GGDzk+fXLcGsM8TeVCwPFlrXQ86Dowg7o35cmDHma+a
	 MxAw6ZKc6lKbfqqn9mBhFopaWKWUs9cDdoKpVBRl6RWXBTNouGVv6dJxXiy/Np6Uo6vA3
	 cGlBEQChpx7PnQlZ/KN6f8YIyJubEfEUy1xxf2n2PtqUYs8SSyiDBD8VWqX+fxVoLY3XM
	 QV5tvqzhY+wIExQeS4GGmolKOZaUloPTOzyOsOG7/+1pLj3E3KlOwrF9/VF9HG1tO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
	b=TIHZGD4l5nL8eMTVSQEHoTeR8Y+8VSiAXIjXhV1GCGBXPq5+i8zVPi5lRZvmhvEUif2j
	 cKYUABc4/MBalgV8kXA+uM9jxJlSoYEinlgTSM4VD79K+/1KHUZBdwvLTk2bwDowLjUbl
	 isF8Bx5IgSIxxhNxfcZiG5yBX7k6CQwJeO3SVeXvXISgacJKUEg38VD0ssZMEXgakFPbm
	 v1Zpgj8aHhubZyLxRxAA2DW0g7fn+lUDuL2VCbvxDGa0+pnveLsVmHVEBPgpprhofOnp6
	 UUlP6HPsGFSJqqMbVK5qf/F+5WyFnzEBr9r4Y3Bn58Nd/Wf4MgPUKK7F7gIouXmZa2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuKxR8tb;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BDE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 07:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuKxR8tb
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2732985a12.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 23:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716439; x=1797321239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
        b=UuKxR8tbb01jidH+6amjo14xm00iOm95nQQ7S02UHVy2RZZ+adxlhg4ir4Kh6H/+e1
         XAOvC4xEOMTaAlku0gLuRqnDafF95IVaQBItq6QonPEZsjK6KroX6Yxp9Ed46pH65h/U
         m20XyDaQ6JrWB2ouNtvoKs+5/NWFRZoAIWiFFDjfqDywpnb+6SgbBxJKLw7IgTKcgRA7
         N7UCXNK6r2EKg4KHfiIc8kVq5IyYabVRD0WJ+L3zttxM35xnlTiRFYp8ItDmUy0q7DBn
         8AXcMMH/3ubkeaGkO6vGpdW9jT/wd1U0bO4zevJTuoyCGFhBeTwTzdGHufKUOWAOO2iw
         DU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716439; x=1797321239;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ic2PXfnjkLA2B7xD2+ipGewiBQW2PAGXBUz4MXLgtV4=;
        b=tdTtmv+Jzq+gvRgFGcNVQ0gu7o8xJDtxKNBQMzx3jDoIMxlHAhDvaDQ0QOAZ6db8UX
         SF0unTM4MZnO4i6Dae319IxP+up/LZFUL9XbvQgo1+1LokKu/b8gbPwY94EEMr3oXDL/
         aSgl5i8FHs3rU9D7KI1PaeqZ1UyyMn2yc3lSaRp1v6tGw6g3HTsy1cURpSMuRbTZfBhT
         P4gOW2xyBTHPaWTeBBN3uxj/y7m24VTxNTnTVgIOK96We6ffesMP0K6qRMw+VXgdhcOu
         4CB5QBpU7RyS6rDhSe8hENTgdtdfVv2m5fZrCxHfVH/mFj5v7OW5vAu6lI7Vp2gBnGHC
         7Atw==
X-Forwarded-Encrypted: i=1; AL+hErFWx4hwHmc4VI+XFMUkTgz5rRLV146JdqaIV561YQRYoSqWWFF1n2Pl+qti375fqhgScZt0+Ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z/i92KXb9lqS0/M5Y7K/MqD7iRNOZUuGDLEtle2XAqYTlU+wSMK
	10aGNdx3NfvWHIPmM65x6gEs3Pt6eK9dvL7uc3ROdB0XmAbLDHhGMKyh
X-Gm-Gg: AZFdTZcxVC8yiNvirkKK6D9hk3xcZ8DHpbYIZqA5Vf20OSxjfCzB1nozHNlH40zs7vW
	mHNZBshX/gkp3IP6OnBUXre9lkV4npxAR3laXbmv2frWjYdfSka9sZNkQXBhGdkds24nxJUTc+W
	uFpWhG2bSSZiU3x90srwN3L8LpPsU2JfwWDlq9lG1v4S6VbTC1iZrQWDBzh9Iant/92pG0s0mf1
	FRBioLOv5Xm2LURzCCyO/RNmK1bNNJwO34mwr4p/erAqG3C2udB+ShNZm7W75XmClmOhrCTQJss
	fyZ758EpX+Qd62DKaLVo3E8hvmtrPsE0fgYr7kgm5TCC4HN2ut3GdgqQIegKfQGzdjHtzk7AOod
	FXOALSTv5wAR1N4dP2fCEb8EFclibmhff1sJj9Rptlefrc1M6lOQaHQFZeIRenRw+i3ZgiwG/9m
	vuPSTATCYFic9Z+VM/Rkn6ao6VxWyehQlkZCgZlm3iyKg22h7R2FimtH5MCEhbo853Ddf5oo8ty
	E5YyCO+BoygSqADL1Ul6UI3mHgAY2deMzq1bKZeBHM8eOpt6Oq3DTD75bvAQhpCecdWQsBX7zmx
	CqMY1fMHx1U/tP87iKHabd9kv4SSxKSR0rEk5vfi/df+6HIKeQiiPw==
X-Received: by 2002:a05:6a21:3a46:b0:3e2:6b5a:fea3 with SMTP id adf61e73a8af0-41563ee8c88mr13194404637.71.1796716438975;
        Mon, 07 Dec 2026 23:53:58 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm643004a12.30.2026.12.07.23.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 23:53:58 -0800 (PST)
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
Subject: [PATCH v5 2/2] rust: time: add KUnit tests for Instant Delta clamping
Date: Tue,  8 Dec 2026 15:53:37 +0800
Message-ID: <20261208075337.10399-1-yusq77@gmail.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Add KUnit coverage for Instant + Delta and Instant - Delta after the
invariant-preserving arithmetic change.

Test an in-range add/sub path, and the clamping paths used when
CONFIG_RUST_OVERFLOW_CHECKS is disabled: a result below 0 clamps to 0,
and a result above KTIME_MAX (i64::MAX) saturates at KTIME_MAX. The
out-of-range panic paths under overflow checks are left for later
should_panic support.

Build fixtures in the test module with an assert that ns is in range,
rather than restoring Instant::from_ktime() only for tests.

Suggested-by: Andreas Hindborg <a.hindborg@kernel.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Suggested-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Signed-off-by: Shuoqi Yu <yusq77@gmail.com>
---

Changes in v5:
- Build Instant fixtures in the test module with assert!(ns in range);
  do not restore from_ktime() (Tomonori, 0day dead_code with KUNIT=m).
- From / Signed-off-by: Shuoqi Yu (real name).

Changes in v4:
- Temporarily restored from_ktime() for fixtures (Miguel); dropped in v5.

Changes in v3:
- Add KUnit tests for in-range Instant±Delta and the nochecks clamping
  paths (Andreas, Miguel).

v1: https://lore.kernel.org/rust-for-linux/179610727734.137620.3884652165779521586@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-3-yusq77@gmail.com/
v4: https://lore.kernel.org/rust-for-linux/20261204092910.253781-1-yusq77@gmail.com/

 rust/kernel/time.rs | 54 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 29041afd9b4f..190ee2db9e8c 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -977,4 +977,58 @@ fn to_jiffies_timeout_saturates() {
         let negative = Delta::from_nanos(i64::MIN).to_jiffies_timeout();
         assert_eq!(negative.as_jiffies(), 0);
     }
+
+    /// Build an [`Instant`] with a chosen nanosecond value for boundary tests.
+    ///
+    /// `ns` must be in `0..=KTIME_MAX` (`i64::MAX`).
+    fn instant_at(ns: i64) -> Instant<Monotonic> {
+        assert!((0..=i64::MAX).contains(&ns));
+        // INVARIANT: `ns` is in `0..=KTIME_MAX` by the assertion above.
+        Instant {
+            inner: ns,
+            _c: PhantomData,
+        }
+    }
+
+    #[test]
+    fn instant_add_sub_delta_in_range() {
+        let t = instant_at(NSEC_PER_SEC);
+
+        assert_eq!((t + Delta::from_secs(1)).as_nanos(), 2 * NSEC_PER_SEC);
+        assert_eq!((t - Delta::from_secs(1)).as_nanos(), 0);
+    }
+
+    // Clamping only applies when overflow checks are disabled; with them enabled the
+    // out-of-range cases panic instead (covered manually / once `should_panic` lands).
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_add_clamps_above_ktime_max() {
+        let t = instant_at(i64::MAX);
+
+        assert_eq!((t + Delta::from_nanos(1)).as_nanos(), i64::MAX);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_sub_clamps_below_zero() {
+        let t = instant_at(0);
+
+        assert_eq!((t - Delta::from_nanos(1)).as_nanos(), 0);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_add_negative_delta_clamps_below_zero() {
+        let t = instant_at(5);
+
+        assert_eq!((t + Delta::from_nanos(-10)).as_nanos(), 0);
+    }
+
+    #[cfg(not(CONFIG_RUST_OVERFLOW_CHECKS))]
+    #[test]
+    fn instant_sub_negative_delta_clamps_above_ktime_max() {
+        let t = instant_at(i64::MAX);
+
+        assert_eq!((t - Delta::from_nanos(-1)).as_nanos(), i64::MAX);
+    }
 }
-- 
2.55.0

