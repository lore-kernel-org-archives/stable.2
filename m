Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045343;
	b=QldaInhTRZHY5W+lujtLdOEDVkycNcd82XU2wkZDSd4YekciIne+PcstFgTsQP5lzazI
	 DVzakagqk8OJ3HqW516n23s7J4vgCyYRdUDbPxrWqQxbCoAUBRp6qI7HgLeL1WhQhrpSr
	 mYD7GjxJ3lVESot6+7xwAFv5m8crfGC5Bah7RFNAvMUvfA2576GOxlxUYsWzARQAom1OD
	 AbXZWY/pfTRyto0tYkJxIroIhmpWo4bzOYN1H35LbQ0SeO6+l9Ja9+oi15zjGHzgb/JOs
	 wMgP1TH2+4L6YSNTAwTDHmZK0O91bTo+cnRVD4JBu+WQRMsQuz1DM3npIaVnJY3T/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
	b=D+1bRGRuPAUOx3wiQZwXscypc+KWGThcG92LY06jBqqN/cehAIeseNYOG3xg6+2vrzI2
	 16sb5VQgj3WbUdDMqfjIZ44En6j9158zkybM5k1oWGcrRaQv03wFNdVqnQDSaPxhAyA71
	 Js2WtRUBPhSiY+9HXY7uQIlIkewi0lK7//SiQIrfVmo5E92rBPC+8ecMP0EPJ6J6+GaQz
	 mL+hw182SOlapsIPcNB1M4OVQEHm5en3iil9cgc5G3bBBlVq0LqkwKF4txbkidr7krcWJ
	 G0oZ7lr1ioUyuJiIn4rMyLatbdUpMbxVjDfv0BT3p8cKZuhgl17TjS5jQfRFPf9SBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llZ1U79K;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8B6606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llZ1U79K
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c71ef500aso160781385a.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045342; x=1798650142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=llZ1U79KuOL8I857eUGNxW7jRMYMNR2A1FxeG7yAG4n/jCJfDEqcK7DVkI4oQvdqqv
         G1ou4yrPqkzDZOMR75SW98IGkXxb9mW9MWSWYxH2OLPijr/WQh1KAM0mUWDrmaOTcfsW
         W/fqQuH7FlSCwsqizfXJuJrxXshtrRl7KxZZUp1QwiiNVrObUrA8Mb57EbAo0e4ztx95
         KoQ9bPmWUUgDLuy4CAfjwSFbCUgGygqfLfKq5jkCgUDlHgkCflRO2OcSgfCQx6+RQGdU
         odiMO8QbHHaOrRaUimNALxsa8GvqQFDxwzm9hHm8HyzmAM1bTYFa63taCKdt+WiMyspU
         61Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045342; x=1798650142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2m8v9zQdMooNj3kVtH9n/kOl5YQPSgWk2N9fI6vWis=;
        b=0H9Bxh50Qfx1cHzbmeRdEz/RiZbDRhLI0Hfb2oFBpvd0LecnVgRsQjzUcdz5kakpII
         FvjfoP6aDoYHPfejLPBFepIrm0u/m3tIT2N/2qofQTzbvTkFPttMYsRJenu9HcVcrZV2
         RymwbjhS7AX5jvwrqN6b9LoeeEl9LBzNnSA7wtAec2im/KRahBwrWPEXwT6ZNKeoD8GP
         GkeLlmDTr3dVLHO1nmgJW/hkySFTu6WN3ShnQpNiY48GWHyNC1XVp9XPSMHgM7iyaunU
         IjPvvNzAbZXCfXfOk15Ut4aYrKyZOmAxbm0HXUy615JOv5vWNGWXJsg2ZCYbViPHFLL/
         o65A==
X-Forwarded-Encrypted: i=1; AL+hErESSCvuKEFFxL8Pl3VZ9O0+8/X67tLML4YpAGuKoKH1iWhZh9USuq1Ej+9+rTsvTQFbUXavygA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuw9RuuvXsZE/bxlnQX+HL5Pab+xkH8QmoGRfyxTc9NV/Ik3K7
	uAU7YLaSWkdU6vicj5r+JjJ0cC0AjK2j3pFy8HNxBZa7Vnf8M2JijSjP
X-Gm-Gg: AZFdTZebsWpkRdI3v4EXSfSXvwersbeLXUTy01D+n8brqJ0jyXv5fu1FwezWRd7U7ww
	ub1GN1kDcJm4LD7TxfNq8FT7Y6Gfe245DuGXuZT00YpoejHUkteWL/kxu3U4q/mHdarPgOo2n5Q
	Tcv6pYsCOHNfLq96B9Q4AJR7r+6SEuqleFIeMDCwaFqurQ4l61xn/tmU4K2yWqGPjZ+FTNVOyZu
	HMkGitcgHWe9+nHfL12qSzJ0I1oJq5L4bqAaomMldjYrt+5OYNsJM8dyrQLEQaq10ZsjS8MW18n
	MyaYhKa9TX4AeIgukhKgc7htRQdvy12aUF0sfDC9ViYH+4nGjUqxty/OJoswgYFwL/8WQZkBPZE
	byxeN0lnTnr57xJ7DPvDXPbgT5+McsZlXGAYTsxlIJpNoZO6DXp2pLhJzRqKiaagNWxid9BY/dV
	aSC4M8KF/+IJJnFYmUgOpQtJJUrwMOmwPmGNTQsUinUCOGVlUvUsXa6X9gGzfUMFek0IpHUoqao
	R02WjjYugtObRE3/ueQwI1R3uJ53LYmw8QLaq1cMAeQD39M6Bt0psiKz7wJg/dGe/En4mMC5GPx
	DJSd51vIG6WDAXFd8ZiuoTER2FCoKhZEnb0Ru7OZIiL41Iu3vWQomYiUwh5XR4igFDhdZ2Y=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr1065118285a.26.1798045342098;
        Wed, 23 Dec 2026 09:02:22 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm1133134585a.27.2026.12.23.09.02.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:02:21 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: dakr@kernel.org
Cc: rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	stable@vger.kernel.org,
	abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com,
	robin.murphy@arm.com,
	a.hindborg@kernel.org,
	ojeda@kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	georgeandrout13@gmail.com
Subject: [PATCH v3] rust: dma: remove DataDirection::None
Date: Wed, 23 Dec 2026 12:02:02 -0500
Message-ID: <20261223170202.3897519-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

DMA_NONE is intended for debugging purposes and is not a valid
direction for DMA mapping or synchronization operations. Passing it
to these operations triggers a BUG_ON().

Remove DataDirection::None to prevent this at compile time. Users
requiring a placeholder can use Option<DataDirection> instead.

Fixes: c2437c43cfb1 ("rust: dma: implement DataDirection")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
Changes in v3:
- Correct the Fixes tag.
- Link to v2: https://lore.kernel.org/r/20261222160254.2340035-1-georgeandrout13@gmail.com

Changes in v2:
- Remove DataDirection::None instead of rejecting it at runtime,
  following feedback from Alexandre Courbot.
- Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
---
 rust/kernel/dma.rs | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3427bc..19d05f667758 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -322,12 +322,6 @@ pub enum DataDirection {
     /// The device will write data into the buffer for the CPU to read.
     /// The cache for the corresponding memory region is invalidated before CPU access.
     FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
-
-    /// The DMA mapping is not for data transfer.
-    ///
-    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
-    /// will not perform any cache coherency operations.
-    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
 }
 
 impl DataDirection {
@@ -361,7 +355,6 @@ fn from(direction: DataDirection) -> Self {
             DataDirection::Bidirectional => Self::DMA_BIDIRECTIONAL,
             DataDirection::ToDevice => Self::DMA_TO_DEVICE,
             DataDirection::FromDevice => Self::DMA_FROM_DEVICE,
-            DataDirection::None => Self::DMA_NONE,
         }
     }
 }
-- 
2.47.3

