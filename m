Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955427;
	b=fmtJYoDPQzCU7tl8mjfZfN0so0CnHqrZ7Eg3mo0HtArqke6VyeecLKfM6+4i1i/eFwK1
	 djmODsSBlJT353HjABEOS+L3+gweEtdhWNw2vMGqWM+3MpqF6QapeqrKB2bSBn/Lpl/Gq
	 WLb3dYE2ueNsENTI262qBDWAHJFqmjnKC04pEOwPVdnSPfUazqZnTnV5ybjScXW4JNr4y
	 /yj3WQoxRGUmAU0h16jXTuKAMoQy+XkYHyiJXMdFL1vQNXUfIl92XC5K5KF0PhsPsiTBH
	 22eoQN+kOgZJNgo2YhscI+lx+/ZA7nLUue4709GkXKLHy8FGK0N0SUnTafH25ovYZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
	b=z/vyh3Q5BuCYPPbV62Rs0ALZvGCBDNitAXG1cgRRiKdKu6LqsLKir/sDaqzumEIxOXlM
	 46+5f6tlT1GxZ9/qZrTW58w9c6dzqVyHFbJbMx5n+cdVu0TdGgbGzQRYj+O/sXu5gNdW5
	 oABEtbssRH9OZBFCuT2Q0JLdzSW2Yq37+FchXLtFnMKhCmK32vfTC1t++aA6qjrf2+DSh
	 hu6keK1x92IsOS7fRWSKkoMjbCBqlOC8LKWOlfXsg08QzDUrealiIOWw1hIqYkrX74u9i
	 k3NBcocJj2sfrplvykxetjCX0yx9iZKi+T+DM5ua8NwwLDmmpQirJ6NjNWnTTmRf4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkeVuZcM;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8B0606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkeVuZcM
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5603d476bc8so9834001cf.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955425; x=1798560225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=VkeVuZcMaDQEgBRSqnYcoaUVqArIf8tB8ACmckGpLfjWGbh/WyMYyHrw+fArPQdUIz
         DtTg9eLeADk6tIoa/zoGvtI8X9PsQRNDrZALCLyCAkeWr1aqXOKeNUP7ucPqmyI5qR7F
         WFDLsGea5fn6ZhB6rWJu0GVSWiEqPbEp3f3SzzhqjzSt6NL3I/fVMVlPxLkweiGbzmrL
         tjX1hnhXRfojD/ejC2POGiEwrCWAItHlLpsL2Xjc2PV1SFHZhNDBbjCSMn74KPz0V9Ey
         Jdo6dz+obLDbzTEdJgkGcKAknOZfqiHI/OXbS8dbNdQpCFek8ncIIxkmZnK3vtCW/NnF
         2j0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955425; x=1798560225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SasAAR81pL1n5A9SgI+UXg4Rwg8WeBncQxnrx+e+Veo=;
        b=2dIbtEbafBRvN4pLi2LXvdJNfNNtVAMaz8rhl4PVP0vHEDlKwuBGad3UokZDTDmBAU
         neKlOPOd/VfWnupvONhkfdWCc6hDaPedxR1lDyRfYX0PAcAaHeyCP/jSRpb6KsZJuG41
         KAvti1noPRzzcFKVL9J+y0xd8Qh0IO//A1Tx8wcULkFbdsexsIpDCWLUDrryWcSXQQ6N
         gfKShc1zC30PIl5sUPUU+tZRSiCO+ZoQVwlcYt3sC2Nzz/3+kJmh15ijFt6vj4+vvrIV
         RbZnwnFNKDkb2UG73ziKZ1w5LGQnUu9PqV0KOUinxl3CJ9PaqJF+6n4aLXOyMZocmLb5
         VPYA==
X-Forwarded-Encrypted: i=1; AL+hErHiP0PmlMut9NIKfJYdiI+nPxqjaPYtSn4K3bxZFdsPYojgafH4grxivgt9ELstHUVdILd9gME=@vger.kernel.org
X-Gm-Message-State: AB4q+uECzPs+lcVoN7sQEhz6nELQz16mkbJBARUsL7xVERwJzLAl/Sqm
	w15LO9wCCeCDCXW3xIxQPxAdTZXnBnA6KrPtNmPPj6QR0elJvdzzO43z
X-Gm-Gg: AZFdTZd8eu+thN0dxoIzmfcKhcKQysOLs2HzUcQCQMd1f7TEWzWlcs9CH9i9fagfF/q
	evfAbjuDzPTajHIzO0eynOMdf2Vdt0WOUkTg5kl0by5jeGcb/T/6JoDjR8TnbwpZ2Y+W7XRrmWi
	JsnSkusHIqLeE2vn8wwkevXXfucv4yXMIS+pz3vdp35cqgzeAoB6HTlw8Rfr4RYizs7h3BiL/O6
	mGt1UhHs4u/wmYYvPtRZvxI6aenJMw7KA0dDV49hM216D+cclAQO9ciG/LY9H3jmj0ZnSAAdiZx
	3JYNVDwOfHSADaLG/yUQoCeEKIeOj8d314CPwTgEnkBSWKAugu1NBHdGNL/MHkHdoBLWlZWKp1O
	b32AwLYGbSZ0Tkiq3ScnHjZ8P5aC/ueOZsI39IYFSPo+ABrYA4klefKm8GOcsnVa3mTyC1aMDI2
	hn2NApDi1bR+AFDmRhsIuXsB0VXEXU5ZgAsYCI79uSZmaYMsPnDfMFbFYevilnb4Sy5N8brJTqo
	PULEHTUwB326modVYydYaTpXsUwfZFm1xdsdBGpsZ0efLqC9itblUVPsQQGkrjUOi9gSDIX0CFt
	5NyPxvGMsaECGSBu7owlHnU2wlBKNR9sNnB1DjIiCmgjrFrc7AH7npVV/c0jKqKOXzH/c/E=
X-Received: by 2002:a05:622a:560d:b0:560:39fe:bbf9 with SMTP id d75a77b69052e-5608f3c0780mr38375501cf.7.1797955424934;
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm63094291cf.10.2026.12.22.08.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:03:44 -0800 (PST)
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
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Subject: [PATCH v2] rust: dma: remove DataDirection::None
Date: Tue, 22 Dec 2026 11:02:54 -0500
Message-ID: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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

Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
Cc: stable@vger.kernel.org
Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
---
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

