Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720658;
	b=RfhPyzuvYgB3BQRzHlz5FyZMEJS+HWEvqeOWLOmnxgRM3F5db85zPDMttVDc9pcgnBgJ
	 kUNxWUy3FrygOQxgbwbZLnKldJ1/SIxfHe1LekhD2L1rh9kjtRmE7J7h1+VdIsVK5zlxi
	 Cix5ceeQmHldmWfrMIb4rwX4q480ocwG8YiAYB/+xqirJbP4W7o2Tmis5zgNHrc5uQzOj
	 XpoOof6S4ot/7Xl6Me9tAeLTlcqCLkIaxb8ceK/XQemUyS5UAY/iWfYdJrx+YPjWUIKFL
	 m4Tl7zDtWeiRvFoPEGP3oxG2F1pnVr9aQSZKiKhqOSEnr2aAFaigXREqTHSE5vn3Uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
	b=qvgZ/UA1jLwlRkz43nZUfS+7lTKZG/hi3AueE6ayVwfMFEepLOs5rLdXh0GBfaye56Kn
	 NVUUt0IhL+lFIz4CgpYirV8Si3AHhGvNoRiFF7EBU9ryKBSpWLji+KyZewtPJGf7UK+6/
	 X4HbBTILJcojilW8YQk7eu3+GsXcB2o4eFvJTSXCw1IuC2nwHWDOkTXMSK723n0rsPgY8
	 vuuVKvCLABjlSr8bUqk9PQY1oB/0kkCeypdj/6BjlIfTfDNIJytsTxBkbbwCX3cLEfs69
	 jOyJ8g2jhdL4bc9yoOCX1epziTN3AcwaK15MbHXUFKsJktpg94qtWqRNvGrHFozlHVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vylugcjn;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B851606A68D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B851606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vylugcjn
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5276e8e301so388624266b.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 01:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796720657; x=1797325457; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
        b=Vylugcjnu7uiOBpD2IKd7YAD1Vx+AAMpz6MJF47x9TVx9UjCAyWI4yh3L2HEdXHfsD
         ehVaRFY8kZ2AUrWrL86/Qzw/v1yOPHtvGNw4wQvL3ypH/0UQAs/ppqF1Pn6aC4ukousY
         G/sWbr27f2T6Z54Sr7iI468QS64+99El1uxSVNTO3F6tdHa/bAr2T3LQNxfJc4YR4wl7
         aSd/Z8+XZaL+0XETrWGcM0dPn9DKT+YyOTsgSRD2DDyoZHUxVhApPtnC+450jy7HWl81
         1CMdppGg0am1LRrAj+HzF+7u77p+24PtWETGuiEIGyZOvj0ZwlFkanIcenYCAlz3jaoa
         YQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720657; x=1797325457;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BXQQN78j38pMYyHI5u4u4W7Q1/wBwmjsROr1UtX7l8c=;
        b=lhld7qL2ygU+XgwegUnf1Wnyg/cPVpJGi/WyYjhJNjP36zeS132TFfct3TbaRyMLWH
         kKylOcjML0vi0pQkiKBF+bcapEvA+JPZXM4zqt2xNpH1GrdYygXfsuj5czuvYDPfGpce
         FHZsS8RZkYAgjyXZqiMtAzM98Ss45cMPbRVLbuRtoYWp0i77p66ccwcoidkbSjZOJhdT
         wUeXNevDnoQNx69HDGBdheFL+fTQmaLTcTxvI7Wnowyg6djo5cUNHf2/vn9VFdfGW2al
         b38ztVdATVOn7rb0NEbZmFKLa37TA0wTvvoF7JPkpD9GNksVNGrgpqqe6D61j4zeNPal
         phkg==
X-Forwarded-Encrypted: i=1; AL+hErEVhy/Z2jl2sHN2IUzftmHy53ZbpjSck69/T1k8uvZ/6Rr2KZhZJ6qo9WWwvJZEbVLBw6SFxwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+I/0NqhpX44crRatRYiAOUEeKdfnxyiTyBLSdn796bJwCsfw7j
	Xn97NyhTY/QzZlaUoyl7Q3ucUEnQcFCHA0qRxceMjidTKoit0hDwjj1OwFGE4vKq5Jq8cemQAU+
	NTCCmvNqOuCZkp5gtaw==
X-Received: from wrpt7.prod.google.com ([2002:adf:f607:0:b0:48d:f22e:ef1f])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:c4a:b0:c52:7015:5e88 with SMTP id a640c23a62f3a-c52701563b2mr513986466b.33.1796720656596;
 Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Date: Tue, 08 Dec 2026 09:04:07 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAbIF2sC/x3MQQqEMAxG4atI1gZsUalzFXHRxl8NgiMNyIB49
 ykuv8V7NxmywuhT3ZRxqen3KHB1RbLFYwXrXEy+8b3zTeAZV4ZxFIEZywbZue1C8IO4FFKiUp4 Zi/7e6zg9zx/pZ4DsZQAAAA==
X-Change-Id: 20261208-devres-access-check-458829c1b8bb
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3067; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=TpVXJPRiu4DvztbkRWS49cxw8jCjwChgcSEkrPydal4=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrF8gKRUokY+BvSdz4yIO5NGTu5AYF7pC9LP99x
 1ROEV6MCMGJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxfICgAKCRAEWL7uWMY5
 RujeD/4+ObUzdrUiQCEA74bl18VRLR1S1bczhEZcuGAjzX7grq6WGSclcNhEAcIekWsFfxRV3H/
 dqzr9feHionCVHoQcM+iOmbQ1NReiSWPvXyFcwM10cAVPsd+kUouF4suDlAbI8E7QmUMkVyLaXa
 u0ErDatttqVz3JqwNIYtXyephLVmACDjKIDDGyKoRE1vKD3v6IrdBOIq5Z1T+JMDcg1phCTMMFB
 R6szHkGaZKzexHAAkRuzRMMVDGHjr6wFKwfpinlnmEzYrw9xxzVHiT60V1kHb4ey33RFHfqMAHO
 ZyUZskJsl+5eDJ+Zfem4Tdj4Tpd9hmF8rr0e0jQ7qL1LmZcmNioS0K7ZYuKf8mkC99NZzU/BRnZ
 fxtMKBNHR+1Ry+2Gnf/SyJHPe9UU5nQRmoVXd+eSp4DN5ZccnMWMZTpv6IS7/S7jl7Y8ebKy155
 KSxITdeZrG1IwIu92jMaC8o9lJARjV/tLBn2b2bOEGE7Lb992Z8OPMikxGljabu9nLciz/4f42c
 6v6GD3fbPSGexl/sSwv1ffvC3poSESX04KobGl9yvOFYxzKkGDM/QGuFn0m00Mri3UL8vs0InWd
 nCm3+TnujYpsvegpjC9hriUQjXTg+cN9ASBkI9Z/4rww1S2RSVrhFKES5CFBsrsA0Mne9vmm3+N 75ka6mjYycBBlNw==
X-Mailer: b4 0.14.3
Message-ID: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
Subject: [PATCH] rust: devres: check that data is still valid in Devres::access()
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Christian Schrefl <chrisi.schrefl@gmail.com>, 
	driver-core@lists.linux.dev, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

Devres::access() currently assumes that presenting a bound reference to
the same device guarantees the encapsulated data has not been revoked.
However, if the device is unbound (or probe fails) and later re-bound
while the Devres instance is still alive, the device pointer matches
even though the data has already been revoked, resulting in a
use-after-free. Thus, check that the underlying Revocable is still
available and return EINVAL if it has been revoked.

Cc: stable@vger.kernel.org
Fixes: f301cb978c06 ("rust: devres: implement Devres::access()")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/devres.rs    | 11 ++++++-----
 rust/kernel/revocable.rs |  5 +++++
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/rust/kernel/devres.rs b/rust/kernel/devres.rs
index d2924aaae008..691394fda8f4 100644
--- a/rust/kernel/devres.rs
+++ b/rust/kernel/devres.rs
@@ -309,7 +309,7 @@ pub fn device(&self) -> &Device {
     /// # Errors
     ///
     /// An error is returned if `dev` does not match the same [`Device`] this [`Devres`] instance
-    /// has been created with.
+    /// has been created with, or if the encapsulated data has already been revoked.
     ///
     /// # Examples
     ///
@@ -335,13 +335,14 @@ pub fn device(&self) -> &Device {
     /// }
     /// ```
     pub fn access<'a>(&'a self, dev: &'a Device<Bound>) -> Result<&'a T> {
-        if self.dev.as_raw() != dev.as_raw() {
+        if self.dev.as_raw() != dev.as_raw() || !self.data().is_available() {
             return Err(EINVAL);
         }
 
-        // SAFETY: `dev` being the same device as the device this `Devres` has been created for
-        // proves that `self.data` hasn't been revoked and is guaranteed to not be revoked as long
-        // as `dev` lives; `dev` lives at least as long as `self`.
+        // SAFETY: `dev` matches `self.dev`, so `&'a Device<Bound>` prevents `self.dev` from
+        // unbinding for `'a`, and `&'a self` prevents `Devres::drop()` for `'a`. Thus, no
+        // revocation can occur between the `.is_available()` check and the end of `'a`, so
+        // `self.data()` has not been revoked and will remain available for `'a`.
         Ok(unsafe { self.data().access() })
     }
 
diff --git a/rust/kernel/revocable.rs b/rust/kernel/revocable.rs
index 0e55e2a0fb37..bc754ab3fc38 100644
--- a/rust/kernel/revocable.rs
+++ b/rust/kernel/revocable.rs
@@ -150,6 +150,11 @@ pub fn try_access_with<R, F: FnOnce(&T) -> R>(&self, f: F) -> Option<R> {
         self.try_access().map(|t| f(&*t))
     }
 
+    /// Returns whether the wrapped object is still available (i.e., has not been revoked).
+    pub(crate) fn is_available(&self) -> bool {
+        self.is_available.load(Relaxed)
+    }
+
     /// Directly access the revocable wrapped object.
     ///
     /// # Safety

---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261208-devres-access-check-458829c1b8bb

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

