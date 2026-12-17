Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493952;
	b=3Y67hHdtUYa3nY6DknOXqMjwvRmLMgR4q5/12+XubzypADtuK2UBx0StRUfPpes4Iben
	 Ldt5TwhpdJaqRiXU8NM8BchTz3JyAew/1/lChcSk3cI+45j8aD2B5VaEw8FBnzqkNAjEp
	 T/0LNJsGw+ImPKwW13B2/LmOyOuxjDO/pF5dDs7Y8InjuBuW5sMK2+R2EzoUOitxdQskM
	 lTcdIn+C6dFxAtNFEug2K4oIZ9HaD358b6nvEjQbS/5Vfsgc6/gdLvD0GkrKy/g0p7iTn
	 KIErp6nUEIW4xgNGwM8rana2ceZlE1b/xzsxR/BIPyvP5U2OuTrgWa/6OJvhqrjc68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
	b=h/3pb5gXobPKD+EOQARV7WlUEPEh7zlcRJEL34tkgZb6lIHk84lOZG2mkRZvin0s+aLX
	 gAaK5DS+0hRkY5SAwXQPbtQ7qtEdXxupwLcEW9N1STm/fRA9BvCOhL/zCFrbuisJWXGQj
	 +VT6U6+JQntauRygwfi2gx8qrXKKDtQLKiBCABgxwilr+UEHyqOcEkHwllKxZCspF5ZqT
	 v7lGSylJ0cbAYJtrJ7RWKAPesjEaY7Hsan8kNCBCUBxd25qTS+ZIi6ZZRP1eoFDcOHRiu
	 OogNC4/V8mphObcF2ww2rPJ9UTgvuXyOxYLgXEY8CThtIHgrEyBH1xSNbZ3Beq9Rvbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdWrs2re;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B204606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B204606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdWrs2re
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e07f81c279so398803b3a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493952; x=1798098752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=jdWrs2re6bBkg3yddYacIHEtI/+yN1UkmFTjlSa+2sl42Ry8fI5TUrUP7q2NB2aaVo
         Pn1vhTo90nRVLOEK6QHqhElGTeof5lyDrrtlGHmyIlhdxs+iF6Txn9UggT5chr5ynv3l
         GewS9B97Mpwxqu8N22sX7ZUvRkjVX5cNvfsj0ZJZSTXEBajQ4FsIgmnwIulrfu8xFcUv
         g8z0wtRPEGOZRY0ZSjhQuuz3QDblBeTPhYCI2+B61Z1RSIFD78ZoHRsli1R/0Mxn9XNu
         66tRBZ7exBlWBqGrTe2+1ltj2CtO2uDe4h+lDahSyQhmt+d8Xc1ZgseikDXB1dr3jelp
         TKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493952; x=1798098752;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDE3MqRhCMWcxTDknU+BUB7uE+iFE3kc8tUUM7fky/c=;
        b=ewrL0HWiIyGVgwzon/LnlwJJ30l9aj6WNsOr/W5yGNJXXVBpqufgddSRnqZ4+DhHSE
         FpNpRALRoeXmsQS/wmOj1NByknAW+ks2b38UdXkJgSXfSG+ZxvixCXg6AlC0GM3553yR
         ZfUtILiou0z2Xx0ZGReQqUFhevesP58pglHDuQ/U2H6nTf0aNAVlpeic2ROs0edUn+7i
         55+7IqHO2Bh8FPAJdG2jVblFtlPOtGGvMchnb2/Z18sveiPWGd8LaQnli3JTRweGEC2O
         jOvgUxvNZJ6NxhXlctIVt/Ia2y6bxzanJmeU5Kmj9re7brBPiGOjnKggHSyNCDenF7ha
         OpxA==
X-Forwarded-Encrypted: i=1; AL+hErHWsmBQKfa5HEUvUqscNQB/UPc8tqXc5A5UHbywrpqOtxjSbH+pnrdBh1ujAuhrHCGwC5wy8fM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP0wpX7+t3CWqYn+f/+is9S1N6BBtOwddGK4pUgG7kDGmcsMS1
	JG0bRfh6FrBV4I7s0TJovhYAc0a6z+I9dBT4BrVT5sRWW5REBNsSVI/G
X-Gm-Gg: AZFdTZeeapLFgPpAtqTw29lg4F/lgnNK5L/NTSU+eR0bP4rD18jo7ojKp/pKYffY3VI
	XzmwIdbrG3tMLoUbtTQWstN+6MsuXa3Uy1s61qwM0SENLkfJxOn63EunIyg+98si7P+jJXZrwoz
	/dILuJ7XHuC1OSZcCGevjoTqVKHNwnMHvh9+Ots3JyuO8yTuRi5I3INgbOjtBK7bcV9rfgbaulY
	fsJmESnPQqaF5S39VZ9EqCJQX4Z3qYZhS/6E6MtkjKd71ZbYaB/vOqnFTr/9ei4+Ajq7Hgzn58w
	mTkGShtjvih9qWyRCw8CrXUSPctBK9UxbhzFPIlUSGpiyvtpmfBtBSlIsGulTMyqZItZiMDmkoM
	dTrwfTNmDMo7LKNlweFNN0u7cCr2HyskbFbqAAPz+bjbpOGij9R092l5KIZg8+U6p6vtmwHX1V/
	PyopOKsO5mSA8bPEt1prRM1wR3vqeXy4D8588MTNo9DtLfo1kVSLI1zbqZL0Sd7I8UU0GZLgBre
	BO2E/GQyZwsi+xxTn76tI8Qbv+PjKZCnltLWoy8uKqdltrMvgv1BIchzzQtBq7Ajjc+rr1yd2gL
	6TKYoBYpfRKqREUfuRmxg8ML7AWgtubVQVuiKc5zWB44Pf3M1hKBRhhJs5qDXCtGbaZyuU3PbJe
	FSWVcESbALje++kLq8KSkKIny7BSszR11Wgu7FFWFWL25Ag0=
X-Received: by 2002:a05:6a00:1798:b0:8ef:5962:8c4d with SMTP id d2e1a72fcca58-8f211bdfb0amr774231b3a.38.1797493951733;
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59d407sm7380947b3a.46.2026.12.16.23.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:31 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	David Airlie <airlied@gmail.com>,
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
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/tyr: synchronize firmware sections for device after loading
Date: Thu, 17 Dec 2026 15:51:29 +0800
Message-ID: <20261217-batch4-work-v1-3-03b589fbc5e2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
References: <20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com>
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

Fixes: 44e7e7f7cffb ("drm/tyr: add Microcontroller Unit (MCU) booting")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Backporting requires the DMA ownership synchronization API added
by patch 2 of this series.

 drivers/gpu/drm/tyr/fw.rs | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
index aea151ff1f93..59d94c70522d 100644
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
+        // SAFETY: This is a newly allocated, native shmem BO. `sg_table()` checks that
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
 

-- 
2.43.0

