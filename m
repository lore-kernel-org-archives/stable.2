Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500080;
	b=tSokU9kywVHTy0knLV/XhcXTq1+sGMZT7wlxiQ7OFo4imYUh2vKAuQuDU3PJuiUGDeLn
	 2SiqR1pQXt3S78No5TvwXBicMy3uY6Q8gt6lCSGk/KBqbXbZmeW1AVntE121d7m7uBAo8
	 enQu1JQxSFvtZSJB5ZMPCo7NfvICwGRYLyS07BitGatMKj3P4RuuLAPVnerTmCdvKoaKA
	 DE5A4leZFS2m1Z9BGyi9e4OBXHKobPsfJyQAqA0oZim2/HHR06ELEe6Rmykq0e9DiFbQD
	 9LFleH93RI543UtiESTU61Jhqhl575TG/r4NgleR02YTJlwMS4Fkc6jwTfGjed2crcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
	b=YkGM2xHQoDr8RN1ukqIBYEPPBVVX9Ky7na5cTh5Wb6ZBhOd+VZiM3AWMT9u8ceJjqMla
	 +CDyQNcRC+PxIe3lNp6HM3VI0HzEn69FYv1t99OTeqCYD9VrMDd4bLfhxYfxtpnEIe9Wv
	 m0mlLZiJiJVLOqaLAWMsmff7tcy32INnTOqc4deYt2PRzz3f3VJe5oSOiNxQWeKvDtzcy
	 9+0g01LC46b/3NQG5MIKAxHiDMj2TtQPVXmbmv+el6z419oN5prG6JV4wmxSVnHgVnWJ5
	 Pjh1TPf8Xs0GcQFJ7HvYaxlj/rrd3hV0+2kThWmvZo4yvc6hHUA1z4A+VvwUwi5atGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kn+5zDjE;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB34C606A69F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB34C606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kn+5zDjE
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1525052a1so229589a12.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500079; x=1798104879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
        b=kn+5zDjETCYji0NZqhMu4evphZ4K8+dSdt5ysuUlAxOR0JaO7SjvdgXoN9GGRn9Bfy
         i/l96JiNXkqNUPw1+4/kOtwwx4kdZVDkDtgo7eJtN9UQcoiJlUdSIu8NU6j5GPG36v81
         lsdIR+/dWFUdjlJAynjCsN+E4vNMURaGiM4ELd23gVhZtcfz0KsVkeJ0YBZ6GHx9e1WP
         +zZ5GdCxeeLspUQLlBLpGn0Xc9n40fHXCSYNaZn3onJ4WGnRPL3HTcZUkmKheztSilWa
         ohahh3DDmBKvS42Dqkq5nHEh3r6aAHA5NbP1FziB5y/8TBbNtXfvXJAfFhjE2l75Z5Rs
         lZew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500079; x=1798104879;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APujz2JEwJ88XE0kAb4QGTV1/jfW49D6Elne7E0XGX4=;
        b=pT6O6LWO5/RaHqr2yM4ov9hnhRLnI0eAWydNgOl0/Q5GpuAA0NHBP+VN4wBzKzfefT
         oD/8iDYdwNAiRxIdsGIrRUDcxYWtK9KWHU88l4t35jhK4sAjV47ru+quXjSKau0w5cZV
         2fU9G2LBtoGd0Ias1ukMaMNB3lj6TGvEnYgmqKhFTHo2hLupP1btIWSfRnSo6emaOOkr
         Chu49y+3PfSZbZOfc0bUckUfMDyeuc3afgZVhOlWnDy5KVa42Y7c/Ri8V+V9f/iy3qd8
         rSFEhf2YOZOPYA7OEwPicnTC033UZrZMIP2DA5J2DJD6b0d3gkOPoilpkZW5zNtBwDot
         0qmA==
X-Forwarded-Encrypted: i=1; AL+hErFoLhSYifkCba4S/kQBAtey3vGEeUXnSXRHmrDmm8FIfyAmFGOz/Xbkiz6af/qRnTgbIewXJ4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+LbkghIrNzGIy/uXJJ1+Ml+T1/ER4fN/zkLmNIuI/b7ABGenm
	fEDTLBd1LqgP4i61w9MeHxe5ZfcMoBBBLG829i/xcYrrYAflwE29v8wU
X-Gm-Gg: AZFdTZeKwFod3m6MlBL5l5Um0f7yYjdwyzhb87bnvQ1cyScbtoeUgoIyGZmqHKl2GmQ
	O6e1/CPgDH+35C9BypXUpph1tkNsH6UtUdfPN10yXE/tw7zm+ww9xSMLFdTd36ztc512634eCjH
	dSwo3W3JaYZzHInQ0OOo7TdYbs0/4J9rPOvOb9GcG/spUqVkiA00PzlCrl1N2Df0j3JpL9bxLQe
	t/PQgCDKQbJLI7i9HtXZwk7eVE9w1PMpPThhbE59bk8vsvNANhThZE4W9q6FTk8tdR13ugF7vWz
	fYETmYrUJryu9vupHBXdFGFpIgAATzP2Gp18rSo+cs4wz0L+wQhK1F4O8TA3+HeVeFgrpbNskpg
	vR1RM/8UkyQeuyeDhNZt0nIMwtaBZb5BE47zsvBpIJnn2fqS+4RRGFhEkSElbdc+f25OQYdgxb2
	SI6zzoWQpny+3m1KFjPjsbY8DpyknBKcvp+sjpF5MXmDs0Nq3fTOukadkY1/CbM0qztVRh4uQcq
	n1U3tzyq5ApDmBG8rnRQnjdx+S0IOV4V5yhfriuyMN7mkZHNKcK7sTVd1CqsMyP1YGcmVLY5JGC
	8KxgK6r4wkdYvOs9ivJF31pibxYa7HVcUDWjVp5QVge6UWpN1Ep1iyLV2qZEEyoTwnKgTYDfcRu
	E20+iaHQ8km5NdBUIBGHka+N0fjom6FX6YsqPqbtE+WIrLPU=
X-Received: by 2002:a05:6a20:4310:b0:425:87e4:3a8d with SMTP id adf61e73a8af0-429e7fb2ef3mr1427691637.31.1797500079106;
        Thu, 17 Dec 2026 01:34:39 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:34:38 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abdiel Janulgue <abdiel.janulgue@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for device after loading
Date: Thu, 17 Dec 2026 17:33:07 +0800
Message-ID: <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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

Firmware BOs are DMA-mapped when they are inserted into the MCU VM, before
the section bytes are written through the CPU mapping. Return ownership
to the CPU before those writes and synchronize the completed section for
the device before the MCU can fetch it.

Use the same DMA_BIDIRECTIONAL direction as the shmem mapping, and obtain
the scatterlist through sg_table() to validate the mapping device. The
firmware BO is private and the MCU has not been started during this
ownership transfer.

Use a cacheable mapping for kernel-owned firmware BOs. SWIOTLB copies
through the cacheable linear mapping, so a write-combined vmap alias
would not remain coherent with bounce-buffer synchronization.

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API in patch 2.

 drivers/gpu/drm/tyr/fw.rs  | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs |  3 ++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..3c9ae8010fa9 100644
--- a/drivers/gpu/drm/tyr/fw.rs
+++ b/drivers/gpu/drm/tyr/fw.rs
@@ -19,6 +19,7 @@
         Bound,
         Device, //
     },
+    dma::DataDirection,
     drm::{
         gem::BaseObject, //
     },
@@ -166,7 +167,7 @@ fn drop(&mut self) {
 }
 
 impl<'drm> Firmware<'drm> {
-    fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
+    fn init_section_mem(dev: &Device<Bound>, mem: &mut KernelBo<'drm>, data: &KVec<u8>) -> Result {
         if data.is_empty() {
             return Ok(());
         }
@@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'drm>, data: &KVec<u8>) ->
             return Err(EINVAL);
         }
 
+        let sgt = mem.bo().sg_table(dev)?;
+
+        // SAFETY: This is a newly allocated, cacheable native shmem BO. `sg_table()` checks that
+        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping live. The MCU has
+        // not been started, and no other CPU user has access to this firmware BO.
+        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
+
         for (i, &byte) in data.iter().enumerate() {
             vmap.try_write8(byte, i)?;
         }
 
+        // SAFETY: The mapping, device and direction are unchanged. All CPU writes
+        // above have finished, and the MCU is only started after all sections have
+        // been loaded. The CPU does not access this BO again before it is unmapped.
+        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) };
+
         Ok(())
     }
 
diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
index 3bf3787f5c3f..b0ffdb7e914e 100644
--- a/drivers/gpu/drm/tyr/gem.rs
+++ b/drivers/gpu/drm/tyr/gem.rs
@@ -118,7 +118,8 @@ pub(crate) fn new(
             ddev,
             bo_size,
             shmem::ObjectConfig {
-                map_wc: true,
+                // Match the cacheable linear mapping used by SWIOTLB bounce copies.
+                map_wc: false,
                 parent_resv_obj: None,
             },
             BoCreateArgs { flags: 0 },

-- 
2.43.0

