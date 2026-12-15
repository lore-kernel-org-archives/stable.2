Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324591;
	b=l0xgiIzdDhyH2ZEjG/GOrTm29u/GhsL/h2xzFkt1HI/K4cBc4hKdioryB7bMnsdmcc1C
	 w1QaX5WToW/GKem9xAB/aQ8DJ2Z2IWPorFWUbRlGw/sMLHbmsJXZ4mFZ3CJxc7rrnR7FD
	 bS/Qgohzh8jt2Dn67+R8ccqKrmgVOlawsLaMArp+siqID+wqeBTMqISQ19iOkjv/RzSg2
	 XSN1uf9VdrnpdI+a+ToST4/t/ScQF3mccqRY1re1AURD1mzq3WMebF9cYps0revhLe3o4
	 fdtpXmrrwkCCPfMublRdPJnHOt+2RDNRGNL2T1GAnXU2vKgaTIC89mnmhsgHK9mQ/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
	b=e98vvbNaMF4QpxXKR9mQ9KtzfpeeYQGSpvRfO2yOJ83yEWsK9Ltjp9pxE2r4y//yKix6
	 xHRD1126XZkY91BwAB4APiTTfQ3hm8wqCaNF9elT2CpwPOi1tFLfxLBYfYOHkRvhHVBSL
	 hkKLC/DcIE7supjsXKZbDwRXHTiCF8HsBgcxDf+sxE3ASNuRdtyQDFkKL+YO3aXVIAanA
	 Yu5d8HNQjMTcXGf6s/20Cq9aQ62rAtgvSPS43b3Np19bSO6rpiQ8JhQl0179pY0spMKba
	 k4pKoFQCxW5oUMYK+rE8lyo5958kAg28BsSLX86Fx7KErkfgRIAZLXkGT0SeU/ATQaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnxIqRFp;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD10606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD10606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mnxIqRFp
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so197126a12.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324591; x=1797929391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
        b=mnxIqRFp6/UqlBMJDlWZcwtWN5ximV/tq+23QrVMxHbVFk47M69EceHtNZk4u49rFC
         9r27e5qzFKsCCNRkq3h2sIGY8jnvheLiBsA4AaoMbgsNNyjHCir6RwhV5amHr73FbFqx
         aZqIlFxBB+i+L+lxQuRqyFby0+oBPLMOLgSH4maeQMzS49fvsV2ixB7CYvCOC9jb3ODq
         0hSR/Lwww6FT77SFToY3vAMLuwP02viXZ9wo4J4ZYaib6cKv8ubggt0MvtxBzitwA9um
         Y+lu6Qj6EcFEPBFb9egqKrj/N8CBzt2eKR6QHCvetGoNWZqGmsQbQZIoKRHoCMGKoqpO
         w52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324591; x=1797929391;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gC2uMI+GZGWWc5lRjFdcKbVS5Eitfdi69onQsrS9kbc=;
        b=RBtEc2XuZohr412S5U8Rq3fWiKqZ5ixLO5nCg2Bihsptf1qxRZ2ohzGwDvY2Svrafa
         YBw5sfRedUrOq2QsjHTjeFivZ+3yPVcRlw61DenBlcR0Kizj10I3x+k8+hcvvKp3btVa
         JhXNS6SVdEdsbnZJ6LKjuaYV/j2Civ6kCry5ilRw7onxOH4vpNdIUcpC3mjCR6UeQsUx
         FRSej+tm4jXXk5cPN+rgl2FG7XaVHRwJGx4dNWc3g0RmTuRgbYj5JP1VajgeyIsqhZBV
         4WVDNo/il9aXekmVoDmoNIGIGHmWQ2Wu08sqNgr25iFDODKkT1dkL7QQ+MTyrNOSgEbH
         evew==
X-Forwarded-Encrypted: i=1; AL+hErHhNC34RLOj7aaQEg1hBV8jYjDnp6ghLiFloJv/gtmUuf338d5DInJ/9QYAzTzt53ap1AWHE2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkLPKxK2gMFB0CREWQ0+RoLPOhdbfuT5wUsd+YULh7n9D/BDGC
	OYM3AfUexrbOEK24NdDNstSUE/sk7EzWl94bvgrheiQ0PaxSpu9wBfWL
X-Gm-Gg: AZFdTZdF0C3f/SJbuh14cIJTc684PKTNy7tfdSIVGAwfY/uuRS9vW8MkbTcBYOSDIxT
	E9Ob2EAYRzyFoRjEh1e7sMs8RVwK/50cXPF0u+SYJ1fywG9nf9l4Akqms51ijB+JDMQZs8MWK8P
	XWXxaV4W/r3/FIrHfq3ZYj3niaYJg5ccC2HCQlXCftOh5GGCfqalScyMG9uUwMiKcPelJC9MtkR
	vS56DLInN4h3xVUfMLcu/II3ARdWYonBPHC56EYNR7Tn050S9zH7mXs+RE4Ew6/QL5+E+CxSABc
	DRHv6VEix3RA0RPfQWZtZ22N+mWcV61h5mibSWHEVZ5yVMbWNExk2/ml5cjo58tdVhffDrVwdb5
	toXmPJmF7kVN7Mi/dtBXbyccBjCUYFyO0PFNvUAtD7lBZaWx78iJOAW7osuXFNGUVUrXgiX44Hn
	ui0Rg52op4RjqYgkfN6hzD3k+DHFnBxycjzdZd+N/UqXAzLkoG4hP5R9UV1ZfgGq3fPJb8clyW+
	PyGHgJ0KToeGSlFwcw241id3cO5cH09P1zxMS9iKMai75cjGvm2Vt8j/nBl4AiQ6oo8iUBuyrfu
	c/EOVGv9Outp96VWYsStwBO9EzasHmy5
X-Received: by 2002:a17:90b:3c0b:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b8ea00f5c0mr6273388a91.10.1797324590367;
        Tue, 15 Dec 2026 00:49:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9aebesm12112435ad.43.2026.12.15.00.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:49:49 -0800 (PST)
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
Subject: [PATCH v6 2/2] rust: time: add KUnit tests for Instant Delta clamping
Date: Tue, 15 Dec 2026 16:48:40 +0800
Message-ID: <8a14e77cfff254bf448db5a763b7301571579e67.1797301594.git.yusq77@gmail.com>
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

Changes in v6:
- No code change relative to v5 2/2.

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
v5: https://lore.kernel.org/rust-for-linux/20261208075337.10399-1-yusq77@gmail.com/

 rust/kernel/time.rs | 54 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index d59adc4d6eac..214518352464 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -979,4 +979,58 @@ fn to_jiffies_timeout_saturates() {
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

