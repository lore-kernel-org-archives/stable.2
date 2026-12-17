Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500024;
	b=hIqYFYfHxOc8DL5LzHWVOafEpdkbYmM0msj7yAecMMooneV/hVhJUJo5UrkrZLGpD4CU
	 7UVzxPEjwEON4CQMGx1JWbqxEzz+w/l/bfI1NbTHOoMXfYwre/O8jN99H64sAfnHZC1pN
	 g7SNIJ+Y7C+49cF0GpyRKCEdPFPLUsPO3SmkswVFHvZ1ne0t8+zwnD6TZYYBzGksLU3w7
	 wgXdxzws01qrQuwqr6rd4vu/q4n7ZNZDqNyggrZqEmQ0sd8qWJIsL6fn8z74dQBmssNvv
	 2yx13RhJSrjMCg6WhEW2R4fdypDUuBUVbxVR19j7LfnwTwrpWzMnx9sU/LfwTskXzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
	b=WjzvpJGJHm9HbeqoxU1o7apfim04QTi0R/mGg43slbEaWLq19tNC8C1jHGVV+yM4eMcv
	 7dM0A6DRhDNRpN15uHz03ifM4rFrycecZUI/FzCRL5UcnafCyD0k8T87lExZeyFfyM4l9
	 tbstekw0qbV7TqSrOg6V2pqosFHJVEMQ+k/8Po6oMIi2qDf9I7Bo8LzxsMQrZi72rpFVe
	 8OvqGPT1MLLDDtyqfdsMdkEnGCJ2ITiZB0wpc4QOtdjOWcyoz+Hr7EczhcLSYsI7F5iT1
	 BLgoVpSaYU37J4fDJfFZ8cdcAq0nUQ3V3D9PsVZsJMuZHSKFCvfKOwC9J9g9i1oey8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vthgTfJz;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19216606A33F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19216606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vthgTfJz
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso405075b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500022; x=1798104822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=vthgTfJzSRJqDt1MUXjFeIMF6eZeZhkZHr/aCkHzXvDYxgIAquFNuukdPiXpAjL/Is
         YqlzwIklU2E5wyEq1qP0koiUMk+acnVYV0G2D2dH+9uPzPjTCEson3SePIaxVXU7wYba
         ylZIVkCZq98k49bEDacur1IxODUZ4SZKuD641KTFweIbRy64yNjSIcP/1a5meYIq0xMM
         CJ0+CivVf77g+e24pLmDuYR8as2YkUBH3sL4LSNpfT47D3sVCUvMMczU3uEVQ4VVDyqS
         QbS4VxFI1qRyaDwd23vgxatIrIP7Mm6qlFbMtSfwmXKUDgswBe9N78kUXDuzp5d9z2u0
         cTrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500022; x=1798104822;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kPYTKdW/X+HcarbrMz6XFhz8+Yl9lcL7HlORceV91fQ=;
        b=V7KNQ29xskCpPQUe+WCXU+aSGe4T0eJXVEboIsrZbWOoz9G+2AFvOW507j3Hc9LwmO
         xt+OrDtPKLfvRRkFQIFX/I5yJZ2VBixwqq4NhSjBQzz4K0U/ZSYAYivJZsrP3zjHuevp
         qHw3dTD5+f5XRZhKfNQJ3HiszrCSoBWTmnbkj/kqvgt+vPAAgI6s6/A5N3elMI36FVv0
         Hy6CW4dMz7ES2rwQDNKw2nnTfTktABQ6w8s+BLzumEOZ5vDcMj+nSME2l636rSgVCPST
         W1tEaa7kCwWhxHoSVG+r5XdK1FbWrzXA/b0LP2fAarH8gAeCJN7Xxwu4p70kmH+TYlCd
         QNuQ==
X-Forwarded-Encrypted: i=1; AL+hErEideTAh6HVYZ/Dqb7HpWRw/+awCw+M0BYbqpCDt0mER9vAx04Oz5sc4tI2y7c7desTWrFlfdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/6+YEU08+fLraBtjJ9ZTa9p7fvlbtab+Mnr79idnQZ8ouFrf4
	O747vtHtfxk4VOrPKHQ3eav1k42ixvu2YOxXAnPMz3myBUz7nk+msOl+
X-Gm-Gg: AZFdTZevAWp5kUn8KShK2OHFs7GCfnEWonwRXxgywKIpNU2QHZbRUnusHPoWncRgqD2
	qhd2IijLcees+wih5/TUJngDIjAU3wKn/Nj87026YQPbRVZzPR7drQnXTTH9KPhha/b+kn2xpYz
	NmhKV/5eedTYaDH6MRr4OD5rke0lIZxZzz9deoOTZVE5F0Y+SBUSr9oH1eNxrzpxHiYWJ1cKhBI
	EDd61gDiPHlCjJzrvT5B3P97D4/1Be/gC3h9RgtyP7A9CNd9/u6ZdEbxlppwq8srgTbK7Yxz5sc
	SjNlcYujRh850bFLxz3k/T+nzrRPPIwm2NMvhbN6cMxSwprH5tFy6iu57AP22ktCRoaWpXHBVaC
	ikXIdurp7KvLWwYlzgZMtEn8Vap+Qb4jThKtcqoIvgMwV7P+c4nvtRrV+wDU11Y9X+kkKtGP339
	dYWPx5o8jNjDeJH+UKUcwY2sYw1eww0yvGn8Uu73Ixow8L97XWyxnYR+2oUcIWrE5cH8GX0xBgG
	zxha+SUIsNTjgwHApcOzjRNPymR7Q2gkCRiBHpB8ubUCjhoO1AB/hOFSMTWMwhNSOdEHAg9SAPr
	BwHpxz1ZfD6JuYYXOnFfo3gBiiLp1vY2Wp7DuoHobt7mJaaGG6yindFJCkU6CcFcqX/fkSEt8hx
	iivPU+tiOOEb0OqvXIUM/RuQds0fVssgRXI5PLyTQvrgiYOTwNFYb5yyHVcMUd2/9jnxD
X-Received: by 2002:a05:6a00:2ea3:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8f20f861ad3mr1003882b3a.6.1797500022257;
        Thu, 17 Dec 2026 01:33:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm7486742b3a.42.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:41 -0800 (PST)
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
Subject: [PATCH v2 0/3] drm/tyr: configure DMA segments and synchronize firmware buffers
Date: Thu, 17 Dec 2026 17:33:04 +0800
Message-ID: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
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
X-Change-ID: 20261217-batch4-work-d702039ac7b1
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Configure the DMA segment limit, provide scatterlist synchronization
wrappers, and transfer firmware buffer ownership around CPU writes.
Kernel-owned firmware buffers use cacheable mappings so those writes
remain consistent with SWIOTLB bounce copies through the linear mapping.

The series applies to v7.4-rc5. Patch 3 uses the API added by patch 2.
Each intermediate commit was build-tested on x86_64 with COMPILE_TEST,
LLVM=1 and CLIPPY=1 for rust/helpers/helpers.o, rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. A source-derived host model preserves firmware
bytes across bounce synchronization and detects the former WC alias.
Compile checks accepted explicit unsafe calls and rejected calls from a
safe context. The exported patch emails pass git am --whitespace=error
on a clean base.

Changes in v2:
- Mark both scatterlist synchronization wrappers inline.
- Map kernel-owned firmware buffers cacheable so CPU initialization and
  SWIOTLB bounce copies use compatible mappings.
- Keep the DMA segment configuration unchanged.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-0-03b589fbc5e2@gmail.com/

---
Shengqiang Zeng (3):
      drm/tyr: declare unlimited DMA max segment size
      rust: scatterlist: add DMA ownership synchronization
      drm/tyr: synchronize firmware sections for device after loading

 drivers/gpu/drm/tyr/driver.rs |  5 +++++
 drivers/gpu/drm/tyr/fw.rs     | 15 ++++++++++++++-
 drivers/gpu/drm/tyr/gem.rs    |  3 ++-
 rust/helpers/dma.c            | 14 ++++++++++++++
 rust/kernel/scatterlist.rs    | 35 +++++++++++++++++++++++++++++++++++
 5 files changed, 70 insertions(+), 2 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-d702039ac7b1

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

