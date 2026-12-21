Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839331;
	b=zAhx/w1XAZsvI4smw9GzQ6J7kCcgihB/dPuzSIMvD6SbG+a8vqIcy2yVlaQou7eAWG9U
	 g12dDU9QCFqBLOCJTBdiGE6kpKOjE9n/Ec/XZQmX5tZV6z3qhFDfQlxIXLOuF035GZ+00
	 w4X18dUebrj4Lqxu/s6RjN3254a9tjx3yLzaiEOFoUBb/nlJCqTLUYAUPdC4YaVjWnK2t
	 UVASFwmaB9laZNFChtFkVFyCkql0IEVssutU1St19Q8PfyFupKRhxD17njuiSvmD087WD
	 ohLgtmEUtyXu2xmgqT7fzrkyBWPCqeOmo58RU80rKeOsrNkv0kAWZWwcLJHBpp08j8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
	b=wyRpAM8uCPU8qmKxqrZnSjn0ZR6pJL6NmtoBpKmiY8OVkdwnmMpj1sRLs/4eRe3YEOL5
	 GPKsOyzj7jo3pQ/WQgAQv1DtklSaIyyVqYueQM8Pjn4fUcO7G4nSbjh6oENduRQQldopm
	 tnqZeAgVCKZ6h0bf3ejyIKrQh/Z5IKGYSdeqF7OvzgPgbcU8DLu08Sk9QqFBa7grAph2M
	 4Fs5NW41UBxxDKKIQczlC50Ed9XOx5+sDEXC3rth3zDG530oRmnAcUzBw4h2TRTCvFQAD
	 gSIeMFTkpPX+u+dTFCYTr3SlCPAxDasWukCDrGhDEaCRCuXoE+wo8A91F69PqL1tFCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA678606A6AB
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA678606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2686779b3a.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839330; x=1798444130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=dwJKArVMEAyPc9+ExKcHOVBllPKaenInYxlkCgShF5GXoCvXS8IGNr5VuBrqViLTfP
         nj2z9i4AlWFt1mONWz68vaJCuDMxPxc7mQsQ5eIHRgGAKdtnVEMsGLhnL/R+WdCW264e
         ShXt5023g/uiRh8bhn4Zejvrq4qUoQPBvsQiBG1NPRaBQMF9cp4y10VNVJzuqBCTK7Kp
         zs7cNIKlGPaNvRaw4kVL//BypkcZk1c2OjkDC8XPB1kUrFgMhpmct8S6P2Igr1ZzI4wy
         gmrOJOr0hJH46ouFenOVBZTHqGNO4VqIJnKjh4gFpxNr2Y7hwfkU9QReFX4GSDIFiSkw
         ictw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839330; x=1798444130;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=ks63ArrSbDPyRPF/Bv4sb2EVRFrG4jGoqyQMoJli2qPcGtwmqhN55X9fu7iysHnZMv
         KqhSNDKRDKQiXRjmDGO1lM8gfSypaDeFpvz34mhXxrNNHyFR8dH6mpUVn8pwaehmRupe
         jlQ6nhva/cwufqiZ7zSAFlLb/ZSTYiRDeVXhiThqgk0G1uO9Vc8FrFfrYPiFL7hmJC8x
         zUoMk6fPuMbvYwM2rtV2GR1L1av4R5uljR8NHd5++/2Cp9gOFwt6zY/09LqWWW2/aJl/
         fbR6J39gRPxEKyrwxMAjbP1stJtp2v7gBsnTnAKqHfiKQ5E2Y3sGNsAAx4NoHmEZJtKE
         r35A==
X-Forwarded-Encrypted: i=1; AL+hErF/Bko1P7Dpnl4LnoJgrHtcWWpVNr9aMXZyr9Gvxn5uB+Gnf/T17FfpcYxZNHORPlpS5L8SeJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIpUqUmvks6ruDL33oDZhJd47IaZr4kGOa+H5yhRSzScrcmdvH
	uh/FzCsLPOLWbOyo0C71u5EazEAdA7jhNMdlbmeRy4W866G2alYgqQ/s
X-Gm-Gg: AZFdTZcDV0ikNaH92MEGns/1ciJe4XVlI4OGHdjzyEZLHnOSK+PZNC0j8s2iQZATBQM
	eSfspMp0vWiUk1KTfprdWwbW3x0W46q2eXBpEtos5MgsOV4MianYpK/Iyd11LypTFd1KJ6ct3yL
	V/7ulpX1BivonYx+wvHoL4z8lZpv51iAawZOLes01rdofsn2A/WkyG6J6UyQEEkqlzp1pX7wbMD
	he/4Td205Gog3PZbqwhajjXBE8Ec/wIoZZi4Vv3KmvaVRpFhmxjF/KvLTvioYu67eB+XRkokNIP
	wWGL3s5Vl2l1vzKau32XN/JxH2bab017Rw2Xu/eJktxHsbVUf2vN8RhWGOfOSKPa4/EUstJYQoG
	cM871bCSNp42BQlxlePkEcvZIyNgmJq0dFvDYRSmzgT8ZjJqkC2kFN7TLi5EqsjYlclyPB/kbpz
	WSakLEJmbmwlafWQ8ZVDaCPNNgBxFn02/LBrovl5BON/CfassL53ozojBMG4ZtXXLjVFh9qbs0K
	3fx5UWBhSBXoVo55Dtl8qbZU/9I2rrh87RrOIwfnoshHu8X7uMANsPmrO9lKJDF2rpmLmuA9Msh
	lreohG9Ski5H+5A5lhEhwuk4k8jCA36gwrXRU17o/QhaxVdYaxDeVB5QdH3FjrLRu9qrXtUt6YZ
	31268pU2uc9l0b3XyFIMs06EQg4jpJjnEMBRh1WJ7UlSKDy+2esR5suI1DEZtesc2im4D
X-Received: by 2002:a05:6a00:b96:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f246da6abcmr4795225b3a.32.1797839329790;
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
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
Subject: [PATCH v4 0/2] rnull: reject device size overflow
Date: Mon, 21 Dec 2026 15:47:55 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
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
X-Change-ID: 20261219-rnull-overflow-v4-554849d418bc
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Expose the existing block-device capacity limit and use it to reject
rnull configfs sizes that would wrap during MiB conversion or be clamped
by set_capacity().

Patch 1 moves BLK_DEV_MAX_SECTORS from the private block header to
include/linux/blkdev.h. This makes the existing macro public without
changing its value or C users. Patch 2 uses it in the Rust block
abstraction and validates rnull sizes.

The series applies to v7.4-rc5. Both intermediate commits were built on
x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o,
drivers/block/rnull/rnull.o and block/genhd.o. Source-derived host tests
exercise the store and constructor conversion boundaries, including
rejected inputs leaving the saved configfs size unchanged. The final
exported patch emails pass git am --whitespace=error on a clean base.

Changes in v4:
- Split the public-header macro move into a separate prerequisite patch
  and explain the API visibility change (Andreas).
- Rename the Rust capacity constant to DEV_MAX_SECTORS and document its
  device-capacity units and set_capacity() clamping (Andreas).
- Describe the constructor check as defensive validation for future
  callers that bypass the configfs store (Andreas).
- Refer to SECTOR_SIZE in the sectors-per-MiB documentation (Andreas).
- Add a stable backport request to the rnull fix and identify its
  prerequisite below the cut.

v3: https://lore.kernel.org/all/20261204145156.2564382-1-poilandgginchi@gmail.com/

Changes in v3:
- Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
- Include the maintainers listed in the v2 review in the recipients.

v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/

Changes in v2:
- Move shared capacity and conversion constants to the block abstraction.
- Reuse the C capacity macro through a public header and bindings.

v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/

---
Shengqiang Zeng (2):
      block: move BLK_DEV_MAX_SECTORS to blkdev.h
      rnull: reject device size overflow

 block/blk.h                     |  1 -
 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 10 +++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  8 ++++++++
 6 files changed, 38 insertions(+), 5 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261219-rnull-overflow-v4-554849d418bc

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

