Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107304;
	b=mtgKUC+84Vkktt3G4YMAT64ELlyjDajdPK+e48Y735vPG9Q9OQYX711bfvWFpx+Przqu
	 OvJ64SWgAY6dVZV6Ffb668TY8+ebBNkHu/uEMJTlCWCOLXTpc8aZ6iq2Vcj4G/Epw9QGO
	 QRCSlkWkm2vSMx+8P5ImaAtDZqjzLDGYY4hxvy010B2iHQDrtyIuJQf/KyHlESt+gCzRy
	 X/X3Kdu03mNrWR6d86FPZwnt57X1OMUkJyskc0/lqhJ7f/5ss40SWzcONTkRHvDhcRW1W
	 WDFo28THBUCZK1MVEowW2j/R62NJ1+8Vb333NS5GFq9VBA9BDvKT4+UIAFeJ2G+jkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1AZvSCs5F9ha4dOrSvumZnsd3LYSVcirwduXp/hl8Ho=;
	b=O9OnZKNGOff+lJkr0HEuKHPxxap+ULwwAJVsebtLilcBegnKHAchemipjrYBWMyDi1rD
	 cvtYOoty6Bio5S9wXbBOHvyCvvF4tJx+9ZefYysHxeTeN5izFLXlMoSMg2CzhQ6Tx39x+
	 bpH0ZmZuYnpuTmicphjhrKcGOtDx62D18H+WEIY0SyqSrtZjV28ZjvTcSELGBF70cHEsA
	 Z8YTjcmmxjVXFclMwugjVWXEKtccvdbiaAQqHh5ZbhpQdIFLgr+lpToEV44ja4ThhA2Tg
	 SuHKg5MNkgY7UdyLc9a7RIXICELgm1hJSJEotB/eVZzhodIxla/rvoE7ja3n7IxR2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBKeSz2Z;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A68606A330
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBKeSz2Z
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4851176a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107304; x=1796712104; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AZvSCs5F9ha4dOrSvumZnsd3LYSVcirwduXp/hl8Ho=;
        b=YBKeSz2Zg3d+z++oihpsWPR/JDwOufyKAP9OsDBZ4xeYh8pOKBVR5TPwhPe6N+20H/
         cRl0aD1Z8i/Y6qkIlDL053o2hEJMgX2pCfK4E6NhJcrqwvMW9ocqZq4Z6aogfQZmnXUO
         ruTpsVo+b7Jk2WSzK7Sixt1ddmIap27XBNH5TkPSvh7j4s/dl+CUISm5iaq9lAjh5YNG
         UemP9mOW255DNQsSKWyp0nVrW0LXgg2FnaEBcTkobHy8erWBFSOucbS2iy0x1yGOGSH+
         65Ozupl4uOfuwx1lFu8xhYq1s0aQ0UurG2prlWqwvHb+8xGOQobeXHyAiaPMCei9pAWV
         MDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107304; x=1796712104;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AZvSCs5F9ha4dOrSvumZnsd3LYSVcirwduXp/hl8Ho=;
        b=e0XWpgozGm9vYIHfHVUQORjZ1e2U1wB+pK8v+i+aG8Gb2MZQWbcRXHfFWvTLVmASMI
         6yg5MHYTKtgk1odM6VkyU1xSzIfh7inmW2dAVOSLSUNLCxHET3A/KGD/Y17PxSuvfU6d
         sNNc+JLCBvyPb/MNVCpfGdOigOFbMDBnvp5IwZSBKfFjcX8jNfVPLqhm9JXr+pOEMarB
         32WZv9VGYABTdD9wHi05klxSVCYGZChylTTeKzPLg7/0LMnpIhau8tOOb+EkTcrchGi8
         iwLFhPuxPv4UaxCgd8+rmzcEN5Yhig2pXKrEbgG6Yr0yRyglgJDOSw5gcKfe548cQkl3
         tjfg==
X-Forwarded-Encrypted: i=1; AL+hErEHYzXj389jfoHHOuolFS8AcX46FM0h7g2e4KsXfJzNKjUP5r3z4nqS24Do35Y+q10BG7WbPro=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mdBmULuum+QGWCPxXvODEtLelpJH7jR92imbtu8Vb/JakYch2
	so94jwy/8vi4Ac3XZfIpsDmZlXKOfjrkNIfrCAx1YaR/adHkyx588+GR
X-Gm-Gg: AZFdTZfM0VKM4ODjr9URgimie2fRUCo6jwfYA0BzsdzTW3hYs/ZseT/vud4/eRQYMcU
	MUiIumcB1k3WONOk6cvgxuNbt/aTfBu4674te6eewc6DXXrj/L6ne9DxZTHZRbs7U6DFUxeyFff
	4kTNFenHfI5zRhMVeL75Qsj9h83ugkf8FtMDaPLvc3Zp4Gea8yWKHquI63GLEtxoQDl92honOav
	VWd3BevNuot/Ap6azdqZN+20acC3MgVT2nkrLV+W2QL0mtuX/zEfavFlXhkBqpsW22ug3otDL/v
	pqxrIyu5bzCZSvCxyKmzCiz6VDSMBsBlcw4WkB7i4IvLwLqT+tIGadLT8kX3QW73XCtQe7hrStH
	PgBs0TEUdPwiVytv/5K2znWd4M7kdZiCF8EaPynePnj6kqleD6hY9pYl72uINSnrEiP6gKONGJQ
	u7G/dOsLVpcADQnMMLv+R+GnDkmDGkc9RzAbdyYrVEJYhySRbyTP4Rit85w8mm750O+kmyRs63c
	mnVnH848mdgaOPh5GqVqoobuF7U7DiTTU/W4yIocql0O5ddVEYC9gpkoegDCOAsNfubTI2kJNu9
	U9zFbS68MvvMnLr2eOr2QvuwAVRE2Yo=
X-Received: by 2002:a17:90b:134e:b0:3ac:9a5e:9ce7 with SMTP id 98e67ed59e1d1-3b41c96764dmr37618932a91.49.1796107303633;
        Mon, 30 Nov 2026 22:41:43 -0800 (PST)
Received: from smtp.gmail.com ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea3d3402sm3525745a12.14.2026.11.30.22.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:41:43 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>, Lyude Paul <lyude@redhat.com>,
 Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Boqun Feng <boqun@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org,
 Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, Frederic Weisbecker <frederic@kernel.org>,
 Anna-Maria Behnsen <anna-maria@linutronix.de>,
 Georgios Androutsopoulos <georgeandrout13@gmail.com>, stable@vger.kernel.org
Subject:
 [PATCH] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Tue, 01 Dec 2026 14:41:17 +0800
Message-ID: <179610727734.137620.3884652165779521586@gmail.com>
X-Mailer: git-send-email-compatible
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Instant documents inner in 0..=KTIME_MAX, but Add/Sub<Delta> only
asserted non-negativity under CONFIG_RUST_OVERFLOW_CHECKS. With checks
disabled, a negative result can be returned and later Instant-Instant
subtraction may no longer be overflow-safe.

Always assert the result is non-negative, and document the panic in the
operators' rustdoc.

Fixes: 22b65a40574e ("rust: time: Implement Add<Delta>/Sub<Delta> for Instant")
Cc: stable@vger.kernel.org
Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Closes: https://github.com/Rust-for-Linux/linux/issues/1272
Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
Note: Per discussion on the GitHub issue with Miguel Ojeda, this uses an
unconditional assert to preserve the Instant invariant (not clamp +
warn_once), and documents the panic condition in the operators' rustdoc.

 rust/kernel/time.rs | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/rust/kernel/time.rs b/rust/kernel/time.rs
index b6a2aab12a50..f58f55e440af 100644
--- a/rust/kernel/time.rs
+++ b/rust/kernel/time.rs
@@ -258,14 +258,17 @@ fn sub(self, other: Instant<C>) -> Delta {
 impl<T: ClockId> ops::Add<Delta> for Instant<T> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if the result of the addition is negative.
     #[inline]
     fn add(self, rhs: Delta) -> Self::Output {
         // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
+        // (e.g. go above `KTIME_MAX`). The assert below also rejects a wrapped negative result when
+        // overflow checks are disabled.
         let res = self.inner + rhs.value;
 
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
+        // INVARIANT: The result must be non-negative (`0..=KTIME_MAX`).
         assert!(res >= 0);
 
         Self {
@@ -278,14 +281,17 @@ fn add(self, rhs: Delta) -> Self::Output {
 impl<T: ClockId> ops::Sub<Delta> for Instant<T> {
     type Output = Self;
 
+    /// # Panics
+    ///
+    /// Panics if the result of the subtraction is negative.
     #[inline]
     fn sub(self, rhs: Delta) -> Self::Output {
         // INVARIANT: With arithmetic over/underflow checks enabled, this will panic if we overflow
-        // (e.g. go above `KTIME_MAX`)
+        // (e.g. go above `KTIME_MAX`). The assert below also rejects a wrapped negative result when
+        // overflow checks are disabled.
         let res = self.inner - rhs.value;
 
-        // INVARIANT: With overflow checks enabled, we verify here that the value is >= 0
-        #[cfg(CONFIG_RUST_OVERFLOW_CHECKS)]
+        // INVARIANT: The result must be non-negative (`0..=KTIME_MAX`).
         assert!(res >= 0);
 
         Self {
-- 
2.55.0

