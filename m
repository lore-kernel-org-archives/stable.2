Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803129;
	b=Cx1QQK5SWbQGKo9n3kGBHYBM9x809oajSaSkzleffC3zZr26W4aBrKIseMvuGG//0R6T
	 5aNYwL9QlmesGEI6AqSh/IMwLP1DuS3neAMCQ2E1KopE9cXXoCDeJ3eiTuMIlEMqdAyfA
	 ecgLCODqyR+hX4zEpay7ksgHdGewrNfxoEK9tLqBNemCgiJ66CwcW8S54TKzbo63o34xU
	 VOeU/a7rU5VJZZELPONjirKGX57fUODhJQGvPh4WZb3lBAKX/ZwT8h0mnG3H/3y5PaijO
	 Ads5GTYR262R5LmGhxr23VbkxgsCXZWh9uWZLdCBbbdGfOvoFvXsM0dJ0DKIzce216g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
	b=3B/Nl1hWwmW3qLGdc7OFHxrBt+fmk7OuO5WE+mFkWkl/axTTZcg/JEWvTQl9F/as2097
	 SlKJZCKspxcAaEiEVce2h0aNvOjqmAir5tpyifRfPS2OLgoSHA0c5vFxwWjC36GGm2mXL
	 +bepoo/FC6bIc5H6pHLx/+Lw8iOmVvl2U8LPCj+oPLO1kwPzG/cMMFxX6rX1v8gSdscSb
	 rHMCfsX8I9OO+ckVIS9uw9bMotX7LpnSAtREQnXDp+/mhX7/wlX33WEW86Dfjij1+bz0u
	 mvMj7LeCb4MWspvlyTbTwZbu3+y8YgSImvXkfaVEKJXb0vysfx9s3bnImehdL3w4vRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agIh4wJM;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C6B606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agIh4wJM
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f045b921caso4329785ad.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803128; x=1797407928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
        b=agIh4wJM6GyOe5O/ZkwwyUxJy5BooBLUMUlq307kI30oL2eOj0Nz7PUGgKsPx+ngJ2
         YVx9aD6nPCTaGh/8RZv+S9DSGNZqNwgWXe/nxPfMgQ+1wcivLiSVg0953bAVZpnPc8El
         xu8TzOUub8aSeIJokwkkygwijmp4Bndp6K2SOAwDiziGN9lNGg4pKCsF30ZiJSbrb1qD
         l97WIGsWlaz2+Tk0Bzux3t5xfATApd3EPfW/uwGDLSWPZgUvgE3C6C2oWMOd42Yayllk
         57ZRJEy2LGBsaypaLMhNIiHEjPReAUWPbqnE+OGEGXcwJqyHye5zYBsn7Y0AeAH4SBUW
         K5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803128; x=1797407928;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
        b=MimvstuKc/kxSByC39h4G3T6Hj2Hf2KnnxIz2/6o1u1RnwRwkTJgR+X3SWg2Dqv18U
         X6oBKR3ErmpDeuag5C/SCRO7msMc0BQ7QaHlPrJjGyHWa9FRyE5r8XEF54W1/zKIfHax
         9/vEFoOw5BThn9FEF2MF/V7pqXbMchOCklh3kLvbys7SRcy84k1LKjvq3nV6DMBh6hzR
         LOxAcu1+/V2JzV+uiDVm9nIfNcLdXjPnOG0dQYBMxyaRiZ1wYi3dX2gDsHiCCIamTNtk
         YqwpixiMgYEvuB2UX66szupHC0MSCUKUVZc4VzPUmWJgwNYN5cghD0jcliPF/R95MCvq
         JoXQ==
X-Forwarded-Encrypted: i=1; AL+hErHrnMHkev+UduSTkeXr93vXHVBGvRB3Jiao0bff9fMLQDEv99pKr9zGm7om+E3d+glo/s8Sb8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/JCok+Ge5tvkglyxvXxviIasy0W+j/LgJuGtXd7QelFoxkqF+
	HRKfbaG/Nevmrqez6BzEnEO/PbXZ7Bj2a3Gxk58h9Uv7kDAGoPAkVffr
X-Gm-Gg: AZFdTZfV0Jx3dROVQRNPAloE2/W/Wt/YIAQsaOmXJhc1V1rMFOt6KPfMqEX3EtUzxy5
	PqnwNco6Z8qrwlBdDfrlHWuAo32EQ/23eCtphr9OJo/i2wYbEP72P3gWUtw2wcmy7V/gTpKSwyF
	UPGw+GXaS6EOZRfet8ZDQ+8KyH1P/jdFiMkid/8h8MTbKNZDTJX9wl63JHZbsil17hVf6xXjBnp
	lg4W0Pw5Xu53/XzqK4RcA7CMEl8m5C2k0RZmVajFUqRb4enH6z+wLeOspbIAUd8uEnO8xQ00k7C
	aV2HZjww6ZY0fG6cPfPLGyZoW7plgzsxFSld0Uy0JoewBjqNcLz0VzxKjH/3aqqkEDP9FQ0hY4Q
	vFtuTMY16cYGOBIRTdSR9/vbdYsnrNGDvnsu+XCTVSsCSJQd7/aLNdhKxeWjvQ+vVTBvU1b3nVK
	u/4bqDmBaJbcDVd3iyVHL8NG+Smvm3Yzvd3JYY1nAc8wqGu1o378j2cpuazYMrFVRZGmN8HraEm
	MfDAA+7UOwuvqF2oF+c6CKUZZ4mhWFOf3d9VXmj2Xl+5tmbbbxrMCT9V7z/Nr+rX2Bgx5ppVZbR
	QnGZgulOOcpKYrXstB9hmsNmIYF8o+TnbzRZYWtBor503Z5aroNY/boSgjT4HbpZMO6XEae2Qdq
	Wg03ACldHfVCNbkx8TNirrKqg
X-Received: by 2002:a17:903:246:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f42c341083mr21748655ad.7.1796803128153;
        Tue, 08 Dec 2026 23:58:48 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm10700055ad.18.2026.12.08.23.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:58:47 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] rust: configfs: set the module owner of attributes
Date: Wed,  9 Dec 2026 15:58:33 +0800
Message-ID: <20261208-emailbox-review-0007-v2-1-8ac544606229@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0007-c2a7695799d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Attribute::new() initializes ca_owner to NULL. configfs uses this
field to pin the module when an attribute file is opened and releases
the reference when the file is closed. Leaving the owner unset lets
the module unload while one of its attribute files is still open.

This also affects attributes on a subsystem's root group, where no
user-created child group holds a separate module reference. With the
Rust configfs sample on x86_64 QEMU, opening the root message attribute
leaves the module reference count at zero, and rmmod succeeds with the
file descriptor open. After this change the count rises to one,
rmmod fails while the file is open, and unloading succeeds after close.

Pass the module owner from configfs_attrs! to Attribute::new(), matching
CONFIGFS_ATTR(). Update the expanded macro example for the new argument.

Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0007

Changes in v2:
- Add before/after QEMU results for an open root attribute and module unload.
- Request stable backporting and describe the owner API adaptation for older trees.

v1: https://lore.kernel.org/all/20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com/

Tested the existing rust_configfs sample as a module in an x86_64 QEMU
VM on Linux v7.4-rc5 (fe6ff8d5d675), before and after the patch:
  before: open refcount 0; unload with the descriptor open succeeds.
  after:  open refcount 1; unload fails while open; after close the
          refcount returns to 0 and unloading succeeds.
Both cases read the root message attribute successfully before unload.

The fix does not depend on the other patches in this batch. Older trees
using THIS_MODULE require adapting the owner argument to their existing
macro API. Importing the LocalModule conversion is not required for the
owner-reference fix.
---
 rust/kernel/configfs.rs | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index dbed72844b31..0c9d61c7a159 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -643,11 +643,13 @@ impl<const ID: u64, O, Data> Attribute<ID, O, Data>
     /// Create a new attribute.
     ///
     /// The attribute will appear as a file with name given by `name`.
-    pub const fn new(name: &'static CStr) -> Self {
+    /// `owner` identifies the module implementing the attribute operations.
+    /// Opening the attribute takes a reference to this module.
+    pub const fn new(name: &'static CStr, owner: &'static ThisModule) -> Self {
         Self {
             attribute: Opaque::new(bindings::configfs_attribute {
                 ca_name: crate::str::as_char_ptr_in_const_context(name),
-                ca_owner: core::ptr::null_mut(),
+                ca_owner: owner.as_ptr(),
                 ca_mode: 0o660,
                 show: Some(Self::show),
                 store: if O::HAS_STORE {
@@ -872,7 +874,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     static CONFIGURATION_BAR_ATTR: kernel::configfs::Attribute<
@@ -893,7 +895,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     const N: usize = (1usize + (1usize + 0usize)) + 1usize;
@@ -1044,6 +1046,7 @@ macro_rules! configfs_attrs {
                             unsafe {
                                 $crate::configfs::Attribute::new(
                                     $crate::c_str!(::core::stringify!($name)),
+                                    $crate::module::this_module::<crate::LocalModule>(),
                                 )
                             };
                 )*

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0007-c2a7695799d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

