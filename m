Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493995;
	b=LkBBnUeg4fbaceVr7kPTE3Ou96SFemYmCwJE54dhdNBsq1KsnsvOKwIrYC2IUwqyTheG
	 MtWZP3viyWu2sHxgYegD8HDjKhwHjZPG4IPpoDR2JQ1YS5b6yWOSGv8974i1gxUnD+62o
	 mCW2cFjxeYe43V3VC+meANn79xyWr4oDJ6pJrf7I+DUo5WFD7PJFsriXAaEQIglDCZwel
	 V9NLQUMo5MK6hbc+qEd+0V+8gsIvqSR8FeIPhnu0zertfLl6WW73wwqrRYjfzpHb3pLPT
	 jE6JgXGuQ+vk5ixVqhbWEyaRJvnidh9ITkR2uVVFKFw+DH8iN1lwYay8w4l2vcpELpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
	b=brbulyOPXFAXnWAw8W4V+vecusvCCinThe7nNqf5ekaWX78kQPOLyW7QJVZRA3qnB3iE
	 ixF4ayxkfsVkgKbZZB7cj577DVoXnjtE6D+peDbELiCM/XPM9+w7U2+UUDD1VKiLKS4fb
	 WnRXz2GfVayIEyp85bk+R2l6nj3voqW2S69lJMRtKxUrcGNJF1BGP8/OW1U5FqDDPwLcd
	 XOKK/WkI/1hkyxMLrBLiVUbtI0fz+XoGEgrVY4wkjX/RkPdVlgnp2UPm4C6VJSfcEl8Bv
	 +QwD8gjF8wat6o9BEqZ04lNjboR+9EsejWVY5adhmu+Q97qHIGdPWhHOZirwMa6Hj6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=creC4Q1Z;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53463606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53463606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=creC4Q1Z
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so194788b3a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493995; x=1798098795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=creC4Q1Z381+Oko6XazORnB/dzSm1xGptAOIMsSXiS7KOhkINYt+wdkPSJwOwcrmge
         X4YCTyATlOxeUYeF7qh7KQ4AzUBajRmZ9kDv3VY1QUrdeGwP6UQPtiRSQpFXnycmwTsh
         Ck3FXbsGiyBRZmn9RHOUeiC0qVNL8UKLN/ON0escFbgxlOjczJant6oxP5mexIwLHBNp
         sYoQFm03Dn1knYAxMyFZsvtuEjUhoTniclnC36bN1PEPcNc9Dzp5Mfxp0c0HVrh8KM0H
         XDKk/ema6eWNOYcF9fCCCbXnfHQVZfiLl8at03dd6KGJmJl/2+wstKzNgWwe+4EQF6az
         EcFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493995; x=1798098795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=O9Sw4IHgLu2JorRnbYXgb4HznRBZxE1d265V6BNQdpMmcG5hhcI0GcC95qxFpYpwTk
         ncF0vh9ZuENH7QNuoKHkv5psDPl/kiFc1o8CKGKIFVZWNhV3KHkIG0PY4+nfbEXfLcZI
         exmCfA3f2RsqcD7NqptCTO9dsuMlsRCfOdu748PPAjtSFVCkX2Qv+e6K+AQDiBxXymst
         HsTZSsc1EuKcI3kbsf6rJT146yOv/EvRQ/grt2ko+yBSdA+CaFM7Ra4O1W2wJzR8P7I/
         CjVviA/JNVIsUs3EfgQ6Re7gUcqj+KHzxbceY60pydi2dIhevOtFVQWWQIaxTBXmG5aC
         r5BQ==
X-Forwarded-Encrypted: i=1; AL+hErGuIGN/U/QgzV1MqiyMclZwzfIaLIDgFxOhYtS7keQJAFEvjmzkhTG+JtxAPRII2QQjLieYSVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN8Cn3or5GkbnH4SYeAPuXWIrrzQ5IJQ+wM92DWxSRZxJMrnZB
	AhlzCDwsP+/tzUIlPruIPSDF9RlVHOIRkxIe3HPmObl5ZisLkkDnc/9d
X-Gm-Gg: AZFdTZfxRp/5U/hpcjb+c+TpW+xSRG+reFUSNMvXGd1Nr1Cu9heBHq/4R2ZvY+ZMIqw
	PFbkbQlAM7GFwwIuTUY8iA7KVlkcAoPdD+lCdydnpmB6EZTN7oMPfo8jmEIW+fGUnFmUgCw29dz
	XbLEP9mravsppP5VHKF93jzRURF2vEeoKahPdvAnwSAbe+C9TTpbIWMWdXvk2PdWjStT1VDMa2R
	Q2aeM9JyDnhAAr4y+S9jUgmV7QJtGuNX4OIMbCbo7ayIps/C9/Qop0U8mVWnfY0YuEZOun3djHm
	2LQvHqUffhyl6L+0GIbgca3pNud9Ko1YSe3354xr6U00xonHVORiXgwPMJwCaDjqytjm04Keozy
	oSuyKAr7dBS9lr86hDhleQwoFBSHqrv03Uak03HlIFMINapu4WBntaKR10g9xLMF5zuWmBD3UeL
	RMMdJRYuQOaYURVknpuwSbdg22S02nvp7eF37w15/74dukTdJRmNSabD7xSPNgvW5vrAob2pYQ/
	rVMsZy7GnG+gMDqpzAopoYRsNG0dNqSjiGoD1fnY/hA7o+/yTttBLz7ay6skTh998kd+ouIowub
	qsMvSdpiy0UJeaoHnWfjrcWBYDUSQh5xbJ9meibVXIQiKJFQ8AefNVyazPAQKyK+FPADbgk5/Ii
	NfSf9HHZVyRPqK35EGQQQeus4cscXbtvh/aneQGsAJTtdpmg=
X-Received: by 2002:a05:6a00:28cd:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f210f22938mr693563b3a.47.1797493994563;
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/tyr: retain slot data when activation fails
Date: Thu, 17 Dec 2026 15:52:31 +0800
Message-ID: <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
References: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

SlotManager::activate_slot() drops the supplied slot data when the
activation callback returns an error. The callback can have programmed
hardware before failing. In particular, AddressSpaceManager::as_enable()
writes the page-table address before issuing UPDATE, which can time out.
Dropping the last Arc<VmAsData> then releases a page table that hardware
may still reference.

Keep the slot data in a faulted slot when activation fails and exclude
that slot from subsequent allocations. Leave the seat unassigned so a
retry cannot bypass the activation callback. This extends the resource
retention already used for failed evictions to failed activations.

Faulted slots remain unavailable for the lifetime of the slot manager.
Recovering them requires hardware recovery support.

Fixes: ae047468e047 ("drm/tyr: add Memory Management Unit (MMU) support")
Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -137,6 +137,6 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
             // SAFETY: The SlotManager holds an `Arc<VmAsData>` as SlotData while this
-            // TTBR is programmed and stores that Arc in the active slot before
-            // returning. Eviction flushes and disables the slot before releasing
-            // the Arc; if eviction fails, the slot retains it. Therefore the page
-            // table cannot be dropped while the GPU is using it.
+            // TTBR is programmed and retains that Arc in an active or faulted slot
+            // before returning. Successful eviction flushes and disables the slot
+            // before releasing the Arc. Failed activation or eviction retains the
+            // Arc, so the page table cannot be dropped while the GPU is using it.
             transtab: unsafe { pt.ttbr() },
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -129,2 +129,8 @@ enum Slot<D> {
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
@@ -142,2 +148,5 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
@@ -216,3 +225,4 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
@@ -237,3 +247,10 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
     fn activate_slot(&mut self, slot_idx: usize, slot_data: T::SlotData) -> Result {
-        self.manager.activate(slot_idx, &slot_data)?;
+        if let Err(err) = self.manager.activate(slot_idx, &slot_data) {
+            // The activation callback may have programmed hardware before failing.
+            // Keep its resources alive and prevent reuse of the slot.
+            self.slots[slot_idx] = Slot::Faulted {
+                _slot_data: slot_data,
+            };
+            return Err(err);
+        }
         self.record_active_slot(slot_idx, slot_data);
@@ -262,3 +279,3 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
@@ -290,4 +307,4 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };

-- 
2.43.0

