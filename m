Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839414;
	b=jHUSYWU5TUG/p06n9sWrKjC8L6hb3cVGpuWvEdeDL/tCMHLI5N0HoGLGHvI58egHZp+i
	 Dz8VspqdZVl1OfirlDycwMq2hXSfaYklldiRP4K++8x7fUi5n7Fx1bR9MNq7WE1EZULQ7
	 bMKTnItqNp5RM8ezwty61rV2B/H3GcfXHRaAgCg4Fg4kYCaYf4dS9jKKOQ7AQmdoVNXjZ
	 4z4ovFXG7eFxvO1wzPxZLOG0TMrhy66nFJooUvVAJN92WU1xs5FCgg72ebvdiAScQ1oJ7
	 owa5zCGT7Q5zsthZRVEvQmx8MEsoY6EaxCCLEZRx26NMI+pwbN0tD5w+ROyNyKShTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
	b=XLtxOtbbJZcisiAlaWU08hIDRVGqrI0fZRh8AvbTFZFWImAj45I5jdKgg8FCvewcBlOT
	 I/3rgIjcq1WtqVk6l1rdvZRmXgG88c+XqKq8BjBw2iBeURaYyW+4910P3aJdJD31AHmeL
	 rx3NPvnkIqBrDs9ekEIEdd+o1fQfIVyEIRuj43T0QspBlKk9RCR9JvAd+s1uxXoUtXIdv
	 kEXM9a91Ut5Bsmcfoe8d4lITjlNwm5tnf60hTQnPYlJA9ENmh22N0wb0y/75VGbAqmJ5Y
	 dsaABygkPD8eoV8kcchGczPq0SvTYR7koHhmBSjbNTcd8mWy8kT7cDS6C+hJx7Dz6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaLTJ+3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E931D606A33E
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E931D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcaLTJ+3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2844390b3a.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839413; x=1798444213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
        b=UcaLTJ+3gUpdtpxiF7yy5XqHmlA4YBV0ZGN3oqx5WDHbxWYUC0jDcuRR9JBFy2fiW5
         rJgzlnz2F0XzVL5Rqq7Qs58sfDRoovu9keOA641sO3gsPjNTWR9C1gWfBAhbBaBElcCV
         PTikbm8MWdO/mG+zicdForcBE/DpeelYDT2BWen9CydQw4CNqDc6RxYFdxOSxMEp0+Hf
         JSiiRCZspn8Kmom/Z9Pnbzal9O7L6RWJU72T9hE+L7o9sLbwa0TZHuFpoPhRstTIende
         Ayi0r0ICzIrBn24O72mxWgMvpYTPUJBURdScu+EHDLOgSl4IdT0++vB2o2XGAAkbJKve
         pvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839413; x=1798444213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zokuMWq+vIpbQQcv3ezXRxE0VL0vZJbdShQ7vmsL3g=;
        b=alu2ynDpJUedmSe9NfgrDqKoyuzn8uBh7GMMkDkqTczA9tn6KfmkrJHXt7yF8eTKBv
         OdtHSotHqShprOuV+xvmm/Y6EIrwaVcXNX+77le5MUjog+Rl+2r5TVhJg5THJOLG27qF
         PIm0AYU/5ADWAYgMP/HgwZRrdvTZL1dBcfjCfut9Nd+5zvhizSp6GsU+LgibM9USUfwT
         WRMK+7qU+3cFIwnIQ/dAtb+xuFJUD1gPxTG0DLCdtim06DbTj9jHfUrGGU2+CLXOy2qr
         nnjzdtYWLShcmwvyOdnwKzJX6wBiLAiMX1ojBEcTmrjKCp3Xv7DZXWptDXq/MIAFqu2X
         65GQ==
X-Forwarded-Encrypted: i=1; AL+hErGRpaRTM84owPa/+tlnM4xqaGU2qYyAfi9Yl0SeJOHtYMNR+B/OiSz+xb/814KEjvzeK0QvPcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9fggHPKkUyVmDZJSgje4Bx1w3lALAd6AEwD6+ou1cKIssa0IS
	2cCkOqOAzwLSlC3aLUI8+V3fw6h706Sm1KW25ot0lkr0cd2jjsnXdjP0
X-Gm-Gg: AZFdTZcRe9JdoABcAmNbMtnm/aHWUbwjSW0B1tXmpiQ7lAK1tXMBpVX1jMHiYSevjmf
	ZdEZS3MEw2nF2Ar6Z0R+EoIoctxQqLiTvuJrrZ2/46Ke2YHS7OFrmkvT3JZHA6aAjBqcvoSuT31
	sgMQ9AFLCQMVD1wlz4yXluONWGH2QKhPKzeSvUIKp2tujE4DPj3M4rV5NmuGVmPlX2f0T87tc8c
	k5Y8pzcm47cH5zddIxdRIKy588ZAiJUoWzRpfUj5HKAFULvcld5RR5U5ebx0ySPc66EqsERrM/x
	/ISInqP5ILNoX/PIQbgsjz+tclRd8ByOhDXXGime5kUdnwxJI3KB6xIu1we+fFMoJ4VbzI0XRrd
	vG1zYC2pFU4RJn7Caz8QiuI+SzDHnhvAJwmJWC8ta878FFCd6R60EqrEbmrWfp/wC9tXT2E3pX0
	a6rzhb/U0n6uDIzjyWomTm2snDqdhXBAARcIO2iJhyDAIdgpumZ5AbL3Fr3S/jhjC1dYYm5jLoM
	Xv2I0XzXmyrEqZm0mW1agdpBJyy+72W4wjGtraoY+pFwhwCKePBpcmtBWXC+qZMPFmEQH42Gr4W
	A88utr++IbdA5kwpRADQU7zf2mcOZ18ynQ98z4Oi2MmXMHb3hkeAgV8wjv78PQCRkt78wB5ZN0M
	IBJYYKe3mpHRn2PjPQVxZsg8UwFeKWLm7/cvDviC90C3OeUc=
X-Received: by 2002:a05:6a00:2e09:b0:8f2:448e:22d5 with SMTP id d2e1a72fcca58-8f2468b2e60mr4327209b3a.0.1797839413156;
        Sun, 20 Dec 2026 23:50:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:50:12 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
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
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] rnull: reject device size overflow
Date: Mon, 21 Dec 2026 15:47:57 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-2-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
References: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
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

The configfs size attribute accepts any u64 value in MiB.
NullBlkDevice::new() converts it to a count of sectors with
capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
becomes 2048 sectors. Smaller values can also exceed
BLK_DEV_MAX_SECTORS and are clamped by set_capacity().

Expose BLK_DEV_MAX_SECTORS as block::DEV_MAX_SECTORS through the Rust
bindings. Name it after the device-capacity limit to distinguish it from
per-request queue limits. Also define the sectors-per-MiB conversion in
the block abstraction.

Reject sizes above DEV_MAX_SECTORS / SECTORS_PER_MIB in the configfs
store before updating the saved size. Keep a checked conversion and
capacity check in NullBlkDevice::new() as a defensive boundary for
future callers that may bypass configfs validation. Validate before
allocating the tag set or queue data.

Apply the same overflow and device-capacity bounds proposed for C
null_blk in the linked patch by Yingjie Wang.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires patch 1 to expose BLK_DEV_MAX_SECTORS to the Rust
bindings.

 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 10 +++++++++-
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  8 ++++++++
 4 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
index 34ef96fa125f..e8ae16085333 100644
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -2,9 +2,12 @@
 
 use super::NullBlkDevice;
 use kernel::{
-    block::mq::gen_disk::{
-        GenDisk,
-        GenDiskBuilder, //
+    block::{
+        self,
+        mq::gen_disk::{
+            GenDisk,
+            GenDiskBuilder, //
+        }, //
     },
     configfs::{
         self,
@@ -25,6 +28,9 @@
     sync::Mutex, //
 };
 
+/// Maximum capacity in MiB that does not exceed [`block::DEV_MAX_SECTORS`].
+const MAX_CAPACITY_MIB: u64 = block::DEV_MAX_SECTORS / block::SECTORS_PER_MIB;
+
 pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
     let item_type = configfs_attrs! {
         container: configfs::Subsystem<Config>,
@@ -247,6 +253,15 @@ fn store(this: &DeviceConfig, page: &[u8]) -> Result {
         let text = core::str::from_utf8(page)?.trim();
         let value = text.parse::<u64>().map_err(|_| EINVAL)?;
 
+        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
+        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
+        // that conversion, or that exceed the maximum block device capacity,
+        // instead of letting the device be created with a silently truncated
+        // or clamped capacity.
+        if value > MAX_CAPACITY_MIB {
+            return Err(EINVAL);
+        }
+
         guard.capacity_mib = value;
         Ok(())
     }
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..b4d2265402b3 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -59,12 +59,20 @@ fn new(
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        // The configfs store already enforces the device-capacity limit.
+        // Keep this checked conversion for future callers that bypass the store,
+        // before allocating resources for the device.
+        let capacity_sectors = capacity_mib
+            .checked_mul(block::SECTORS_PER_MIB)
+            .filter(|sectors| *sectors <= block::DEV_MAX_SECTORS)
+            .ok_or(EINVAL)?;
+
         let tagset = Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
 
         let queue_data = Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
 
         gen_disk::GenDiskBuilder::new()
-            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
+            .capacity_sectors(capacity_sectors)
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..d9ff2be53e17 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -123,6 +123,7 @@ const gfp_t RUST_CONST_HELPER_GFP_NOWAIT = GFP_NOWAIT;
 const gfp_t RUST_CONST_HELPER___GFP_ZERO = __GFP_ZERO;
 const gfp_t RUST_CONST_HELPER___GFP_HIGHMEM = ___GFP_HIGHMEM;
 const gfp_t RUST_CONST_HELPER___GFP_NOWARN = ___GFP_NOWARN;
+const u64 RUST_CONST_HELPER_BLK_DEV_MAX_SECTORS = BLK_DEV_MAX_SECTORS;
 const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL = BLK_FEAT_ROTATIONAL;
 const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET = FOP_UNSIGNED_OFFSET;
 
diff --git a/rust/kernel/block.rs b/rust/kernel/block.rs
index 32c8d865afb6..c7519b81efa9 100644
--- a/rust/kernel/block.rs
+++ b/rust/kernel/block.rs
@@ -4,6 +4,11 @@
 
 pub mod mq;
 
+/// Maximum capacity of a block device, in sectors.
+///
+/// `set_capacity()` clamps larger values to this limit.
+pub const DEV_MAX_SECTORS: u64 = bindings::BLK_DEV_MAX_SECTORS;
+
 /// Bit mask for masking out [`SECTOR_SIZE`].
 pub const SECTOR_MASK: u32 = bindings::SECTOR_MASK;
 
@@ -13,6 +18,9 @@
 /// Size of a sector.
 pub const SECTOR_SIZE: u32 = bindings::SECTOR_SIZE;
 
+/// Number of sectors of size [`SECTOR_SIZE`] in one MiB.
+pub const SECTORS_PER_MIB: u64 = 1 << (20 - SECTOR_SHIFT);
+
 /// The difference between the size of a page and the size of a sector,
 /// expressed as a power of two.
 pub const PAGE_SECTORS_SHIFT: u32 = bindings::PAGE_SECTORS_SHIFT;

-- 
2.43.0

