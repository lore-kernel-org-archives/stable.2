Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582613;
	b=SV9CpsJ9II1vYC7YHm3Udh8YK54erlZdSdl12Iyz2iJFcwZzv0lTtS7PYzz4sDGluRhD
	 ywxWCKyogUFtOaUvoruAdM505my6Bmj6yS46juISXmnq0+GCBoOOZH/qAsjuk/DL1rc+b
	 OLN3BqVS/yiUNchNqH1bxbN33BnliMIH3QLK9Okg2JpC17WXiyVa0yOWanDicyJPMHe2p
	 nF0bVovm/OrbG2+STqasC6/DQBWqA3VItiOGLNPTURV34qxuShFO9stYwXzMk698g1g8X
	 o5Z2dq8gEPXfsQ0YyV/jlwa/ZFl9QZPYBTMcjGUOVllfvcd1Nx5xdb3Qq3S9hf7rbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
	b=eHATRB7jiTxn500NmRzClMzH2gG1JX3vKM0ERDi26p/HoOjXdJWI/FVA/gAOAnq9c5p8
	 /RU34m4TFZojc/4Lqy5fqK4vCpJP28Mt3a0Up/eOwvD89dNCvlFShS9wGTK7amkGKZOGG
	 ljs3unps1p3VS3TYAf6UkOY/KDRPMTATiX0uO32uINnVVjfqOmEECAPzBYw6zjcsSy/NM
	 W6qVijkyiNH151iRz1q/XKY3p+q68kYjcH3xDkbbbZ3CdU7XEVNv+f8VlUY0DRihrJKyq
	 xEhSomjz0g2dYsbNwrWKOD20AOW0DhKCtipMTJv+WWNbbESnxE8WLjKEi/WSJA78MsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7AD606A337
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7AD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhLYGlKv
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f22973cad1so322896b3a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582612; x=1798187412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=nhLYGlKvHasuO/vDcHCxumo2QZ6gri7ganNx6sFTCKXacvgk7o2P3uR09og6Dqlrmb
         zOWRq3AIPoW4gfcLfHVJNsCD+YrZoJh2re8m0EGSojY1J9UhdzIq7btyp+wniJyBGK6o
         RcsnL8Ff8MGQcAiL+Bb0MfmA3d1tb1TEuz7r+2xvZ3HylDGli1vWBiCgypyJHgRW0eAY
         ZwSqUOj1OCJy+nZoR2cLKnb1S9AIYxhpiAY7He/HmevJN0+OE9qpUeC53gfxT7rnIdcn
         1gENYQFWE2OeWlKcQ4GCKsxt6Bu0J+5HMhIjqOuGd6L7H2nVWGtYtLJ4kM35REVJa9A4
         EnZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582612; x=1798187412;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j70WuBSjkBFOse/6PfQC0cIuOw6NZ5ZB3C7/iNbCVtI=;
        b=Bn19hQg2/fmO0wpXONSQPHDLxQNJBDVzpQeoSkrxHN4aeaKkMQv2K4fwcy+2Uw8nRS
         q/C+6jzlgq1y6WpuXpeb1jjxfJFBBH5GQvbYt5Kq0fFCdP6FMD8W3FEXeUfRBGehuKbz
         1XLcfyfbbWgDfQtlGK3GxOQwqKQUv6k2d2EU/p4EI480HKpw/8hYoVKDjahF2+04CIhL
         KPzCGdj3YUGWD0vgWY58U4s1DNVeXZxjT/sBUZL0f0LbhTpbtwScdBf4RDwpa7e7m23G
         bpFkTPG20U5nudUPrH1FgedwnlmM7KY9jynvOBfQO+FO4Q8SCIEcjv1iAee+C9uWJTVR
         BvfQ==
X-Forwarded-Encrypted: i=1; AL+hErGwRSyb9fXCSSyb9rdeGj1vwAu/tbkdzVTkzRUfo58zJ71j5ICc94GQXCzsHpTmPuno7VaqW58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOFxVVoN/dd/w6xkhK0oTjl1UDH0/yH1KhIsdfV6UkrdplNy7L
	mY63J2QeyCU9w+fjEk17Da8z5WHYGXyOGQs3sDo2PbHGNtVRH6RK2aTj
X-Gm-Gg: AZFdTZeWLIduP0QmoIsE1XJw9wh4kHDsXLkC1Rrl47i73+L1uXcnD4dY6uYMmIBrkev
	XsV3KfeDLIcJxVLYoZ8nACI4nOEKGPgq9bx3J/LvavG/RxKn9QiCrlX3TSDeq1QGKbARSjH8pkh
	hCCu5XrkaEX138v5spzyBx/B6e+Ujml5nvrnGJlW3AdrljjGz2/k1X9WmwXqXnZ8HtA+6l7qHHH
	AMhGA5EywwoEv1s7DGaI1uOZIbq2eB60jkj5MSqnTUPqZRKIF2ZRH7QE6JqF4tf6U1Zw9r1HAIp
	4EpSSlQMEWXepLKGK/tGKNPpxtEzihfvTNDUs6PI7eVD0drWZZm9/LPplo0ugNLSF3t+dc08pAb
	VPDPMJYbKaxhqze3lIxv8kEwKrN2tloNQIrI4MFe0Gb/5LA0BGexudpm9LiiHW+1GukjAVfJdpe
	3wObh688+a6Oy01ZR6kM4UI8e1MV6IRId3iVlwoxragXEJxLEab8le8fFlX7GGCzlg8pwffkesj
	KC3qYeIVAPUdcZMqMkAUnmp14TkkEz5khVwmh4/8sw9MxqrE5iyL/up8Dews07cJKT3sIJLf1eq
	tfMYcfSP0TNJJPnEJ7iuAfASvNn3DdhfcGa5gLGvENTqd8nZw9bbAwMUPyaxNf/YUDzHrBCb0TP
	v691PFtgJCGifl19a87dmtUBjwTAr36WzDo6ajmTb8nS3GdM=
X-Received: by 2002:a17:90b:2811:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b96f59cbaemr3361896a91.4.1797582611624;
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:11 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>
Cc: Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] rust_binder: correct binderfs magic and transaction input errors
Date: Fri, 18 Dec 2026 16:29:33 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Change-ID: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These three patches correct the binderfs filesystem identifier and
invalid transaction input errors in Rust Binder.

Patch 1 uses the UAPI BINDERFS_SUPER_MAGIC value for binderfs.
Patch 2 returns EINVAL when the transaction-size sum overflows.
Patch 3 returns EPROTO for transaction-stack protocol violations,
which are visible through BINDER_GET_EXTENDED_ERROR.

This series applies to v7.4-rc5.

Build-tested the three-patch series on x86_64 with LLVM=1 and CLIPPY=1
for rust/helpers/helpers.o, rust/kernel.o and drivers/android/binder/.
Seven source-derived host tests pass transaction-size boundary and
transaction-stack error cases. A source check confirms that binderfs
uses the UAPI magic value. The exported patch emails pass
git am --whitespace=error on a clean base.

Changes in v3:
- Drop the ioctl copy-error conversion patch and retain EFAULT (Carlos).
- Add Carlos Llamas's Acked-by to the three remaining patches.
- Respin the series as three patches against v7.4-rc5 (Greg).
- Rebuild and retest the revised series.

v2: https://lore.kernel.org/all/20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com/
v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (3):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 3 files changed, 7 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

