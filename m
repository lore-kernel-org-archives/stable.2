Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376568;
	b=pE6EqogahECKBiyvK32LE1kbgCreM7C6AgPOWFVOI9btKvD6OgoBwiKc03cFQDo0wads
	 Ooili7+gKcpyJmd67G57M0onBGIaz6VQ3lU3qftEUwG0dhM/+UA8dB58dlpqiYaZ3xldM
	 XBAmBauR0V9UxI0F6EP5+O7uP6Di97+bAsDE7a76Fh4gTJ42y0EZnvZU3fPqUtFwTO2ap
	 1Q4hoADs0HYNUfYAmJp1h3DX+TNXI74lMIPKJaktACHzZIdAVUVdrRAHNbdVzK3ya/joR
	 OjYxOpzfg9RgWe/hq+P9rx0OMR8zMK7w2PyIeO8Wa1mlnXY31g0SE1SlgU7atNFqwbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=76bMF5d9SgU1uF3Ghv/JWWVnIcM26DnqliTe8oN+EeE=;
	b=kxagKHTHeDeAAJUNpqozvgDAAvkKkAO1Aq6HC0lFqJbzph0hdjM3p83Vbqu+rqhJl3yA
	 AjbTezsA8mSrpPaZuU95s/XEoYm2GfZpkLO74KZ2L4VX57PiXCF6LaX4VEAaEAXGl4lKE
	 FzCr2hweoMEobVq+q7giootHnL8PlSESp8uTe2Xh9OBWHEUL4ojKTTo+bK2djZUJgg9UE
	 Cfs3f1M0qRBcK1t8XJjr/xUV7PVJPFIlKid/BlA+dym3DpafalxK+u3eNTi9cSualy1L7
	 TZPsv6L6GseuhA+AqsDeQkgZAft/TS1hW2nEZlKDCxxe8YVKKbNR/eSnBq5Jxv6cnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="daTf0/dH";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C54C606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C54C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daTf0/dH
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0464dd6b6so5554235ad.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 01:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376567; x=1796981367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76bMF5d9SgU1uF3Ghv/JWWVnIcM26DnqliTe8oN+EeE=;
        b=daTf0/dH5+CbVU02WkxObLMucnW6HMw3bmNtFFhoOXMOlhpKnTH/tIjZQ5guQRGroP
         7wnJVP71Bm4RZEndc9EhlXJNg2YFuf+uSwF7howl9a6+pbVzfmkWAqw9PxEVXj1uQbcA
         q2unK1F1uQnVpV6CG8ILoJapBjN7bc13sxasNiKyKE9S10ooTPodVotoNup7XdT3NbYO
         696vJ4F35RLor74ug+a2vxEE7NiXCxBNvyPMrMryVBpoLfkwfKtPddfO5cBku9FYfXGS
         sgTUABLUS7stamnRs/WrTmK8Xg+V5K1zST+nOBiliXHG4ViFrizU/YzNxD6S5mpnw2MO
         j19Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376567; x=1796981367;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76bMF5d9SgU1uF3Ghv/JWWVnIcM26DnqliTe8oN+EeE=;
        b=ZnkUNVQf2xECbYhEeAjfJHRCcnVjuTcLd/zMy7WC/HHwcxz6ernqMVw2sM2ZkGgto4
         ZJcJ6j1O2KiS4FBCf4JxOemjHuWh3LWuDZ9Cm8B/fr+EFZOfkMwJCtmZ9Oq8jvkTfE+r
         bEoOB7d75XxhDeUryZvSEegZ9MfcZnr+Sqn0nFgGC2Qp4xdyKpNwQvmEZ6fEFMa52TUV
         dNlZVbOj8mfkqDBOMQuvh2ZDuLfJNHopqGZXh9/4RC8P8lMKLLGvpkmkrqo+D7Bhzx4q
         sP9B3hzBZlIhizN2avHh8rD3QZbYZTRs1gSvNsB1ErGiIAoskYD1rJPWzEH+4A9Qo++9
         b6Lw==
X-Forwarded-Encrypted: i=1; AL+hErG1s5XM3UK8MDjIwDmo2/OWgvM7UR9J/hRd/1JtK32mFBxwGrceSRyR1qCkzoaO8GuN7NyVTuM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I6mZCXvvDCVsFGdQcHEQHhsZTYsISmulyWq5lbZcCa1EbRLB8
	ZCiNvBnb/vBbkRzcrQ1MO6gm5Y6vLNOCy2wDTDjbiFGeUUkQs1kCH6lF
X-Gm-Gg: AZFdTZenwkS2H0TpPi8WRABMk3mrZp5UzD0fGSfGC07tIwSeagJ5LyYfb2ke0Q+W1Xa
	TxMmmjAwfCA9YN2ItGdenPh3kmO3PYYHWtsqFWgBQHP6tftLhA+ZbvF4bjK4gldCLDw915fUw+b
	V8FJjbBCgce4aPFNxVabo2DeQg4E34ajANfpAgGErvIEPtN6deOA6rbB8rmt/Hg+JRkQeoJqSAO
	jMRB6gNutzsRzRrWFocLH8rlgzbL3XsNX3gAF7PnRq9q1DPqF45TWpGcb//Vqn0tYznf7wyWDwV
	4EnyflTffd5u3+BK2+Z6nhoOENMGx258DgjozWxKRUBzD3u1ha5dRZVapgbxMcAxlfFmLnIbyof
	rnwczOk/vIL9EnvV4OR69io2SJOjsyIMi9IDcs4SqxYRe0fpNbNF9UsXFPxysYn0ojT5pudN8ET
	84lg6InrdswuAsHKhthak76Fa0t798ZiVXzaAHOUfnDwRAB3Q6OWTnJtzAUNArs74rFC7vXvZYp
	5aIjRPooD8ykAWhCLrjdm6ADnFiBo/o9bfaSFAqzv+KmVkId/nlt+2Eo7EALNB03ANHRZBinrF4
	YgieXHzCcqJPd7tbPTrt9DVyyOn7+wdh
X-Received: by 2002:a17:90b:3909:b0:3b4:12a9:2e1 with SMTP id 98e67ed59e1d1-3b5e06832a8mr1152319a91.33.1796376567286;
        Fri, 04 Dec 2026 01:29:27 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8381955a91.2.2026.12.04.01.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:29:26 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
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
	Franklin-Qi <yusq77@gmail.com>
Subject: [PATCH v4 2/2] rust: time: add KUnit tests for Instant Delta clamping
Date: Fri,  4 Dec 2026 17:29:10 +0800
Message-ID: <20261204092910.253781-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204083408.229840-1-yusq77@gmail.com>
References: <20261204083408.229840-1-yusq77@gmail.com>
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

Build the Instant fixtures through Instant::from_ktime() so the tests
use the same debug_assert!-checked constructor as the rest of the crate,
instead of writing the private fields directly. Restore that constructor
for the tests, and static_assert that ktime_t::MAX matches i64::MAX
(KTIME_MAX).

Suggested-by: Andreas Hindborg <a.hindborg@kernel.org>
Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---

Changes in v4:
- Use Instant::from_ktime() in the KUnit helper (Miguel).
- Restore from_ktime() with debug_assert! and
  static_assert!(bindings::ktime_t::MAX == i64::MAX). bindings::KTIME_MAX
  is not currently exported; this asserts the same upper bound.
- expect(dead_code) on from_ktime() when CONFIG_RUST_TIME_KUNIT_TEST=n.

Changes in v3:
- Add KUnit tests for in-range Instant±Delta and the nochecks clamping
  paths (Andreas, Miguel).

v1: https://lore.kernel.org/rust-for-linux/179610727734.137620.3884652165779521586@gmail.com/
v2: https://lore.kernel.org/rust-for-linux/20261202080227.898512-1-yusq77@gmail.com/
v3: https://lore.kernel.org/rust-for-linux/20261203092101.63850-3-yusq77@gmail.com/

 rust/kernel/time.rs | 75 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index 4ff65c74b5b5..a9b781753d9e 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -257,6 +257,31 @@ pub(crate) fn as_nanos(&self) -> i64 {
         self.inner
     }
 
+    /// Create an [`Instant`] from a `ktime_t` without checking if it is non-negative.
+    ///
+    /// # Panics
+    ///
+    /// On debug builds, this function will panic if `ktime` is not in the range from 0 to
+    /// `KTIME_MAX`.
+    ///
+    /// # Safety
+    ///
+    /// The caller promises that `ktime` is in the range from 0 to `KTIME_MAX`.
+    #[cfg_attr(not(CONFIG_RUST_TIME_KUNIT_TEST), expect(dead_code))]
+    #[inline]
+    pub(crate) unsafe fn from_ktime(ktime: bindings::ktime_t) -> Self {
+        // Instant's upper bound is `KTIME_MAX`, which equals `i64::MAX` / `ktime_t::MAX`.
+        crate::static_assert!(bindings::ktime_t::MAX == i64::MAX);
+        debug_assert!(ktime >= 0);
+
+        // INVARIANT: Our safety contract ensures that `ktime` is in the range from 0 to
+        // `KTIME_MAX`.
+        Self {
+            inner: ktime,
+            _c: PhantomData,
+        }
+    }
+
     /// Create an [`Instant`] from the result of an arithmetic operation.
     ///
     /// With overflow checks disabled, `sat` is the saturating result and `wrap` is the wrapping
@@ -1010,4 +1035,54 @@ fn to_jiffies_timeout_saturates() {
         let negative = Delta::from_nanos(i64::MIN).to_jiffies_timeout();
         assert_eq!(negative.as_jiffies(), 0);
     }
+
+    /// Build an [`Instant`] with a chosen nanosecond value for boundary tests.
+    ///
+    /// `ns` must be in `0..=KTIME_MAX` (`i64::MAX`).
+    fn instant_at(ns: i64) -> Instant<Monotonic> {
+        // SAFETY: `ns` is in `0..=KTIME_MAX` by the helper contract above.
+        unsafe { Instant::from_ktime(ns) }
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

