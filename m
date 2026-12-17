Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474045;
	b=Iv/7Susw52MIDDsH9VUXxqZoIeG7pl7udUBIhqhHykwZGZ9DHnQ2lOL1sf7XYSfqAySy
	 ukUwrFuQkPEV2nO/3aWLvRzeQJkHQWlBDV6O4qQegWoy9sUT5oU4zDlTeUabwjfpbO2KB
	 +chvOzUaiuk/UAU/a+9miJothiNi8eXo46HULJjgJpIPGDiOaXeo+DhBjDRBKY48rIGLL
	 NW54RrOSHh/OZOoWeAeZeY38BWfalQ6sEJ9GN0B/w8thQ+p3BqNcqfEzherMCH5avGuC4
	 k8SHpEJ7vZ79979UJ8jLe1hcTWR17kPVtAEzhPpqrYQL/FaThWBqyEi6OiXyI/zelbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
	b=eGtXytNFpO5HiJ5fEerHrMPPmaxHZr+PL9ECDrGEEV68bsjkkz2bA7WTaCIrhY+swJWE
	 rhtoMSknwATw+/Dm9sn/+XNh/pUbf/1w0kyms/jBfCSMTWmasg+8WICvOhhdBpf+sXT9e
	 qlZGOekBB9Ybq9lW+5FSzgk4JkbLmvAi/eTHG7/8+WzGzpjx3cLVCnspFMvZlQwafBkCa
	 5z7TVCBceA+XimSHNi0gQNCGKfT0Hi+nRGDM8BUB7VES64nUHUQpl1TlXhwdhiZu1RrnZ
	 XvqnHHkZwCej+lgjdY8p2rpvZFiBqGdOG5Qgf5Ocn0AAOhEk/DuPw1C2kQESWwiUbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC74A606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC74A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh6hd21d
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so86997a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474044; x=1798078844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=bh6hd21d/ZagK/qXB91ONI4HOz6vsMuBte+eU8YvBfQT5dmh+WoaRLbf/iw0C9yuvS
         FuoPx9AfHV3KK6HCBn4XNjqEnfhT6F6mZelnporW6t2K/DBuTqb4LT6r3dWRa1wFooOI
         XUZK7vJvPDCbGkp/lJ3LIHusGLBGkKRWQtjpyjctXkPGbs1I0E54DvOAfA1fWAfk4Nat
         wcDYs4BVtOdS28R9cg8avLtbFzt9CHCbPnYBTG+V4dOtgd2MOhpThuS6AT4fiSUGaIu4
         KDTf+TVw+c5y9B99aUQaXStbpfPqcY5vV5elmCUS1rz0xr30Lg6Nx1j6KTOTDip7MiTg
         kc7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474044; x=1798078844;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qrw0eLem/kHYAfrUyPI1/3Y9tP2zdpZCLEUgx1Cp6k=;
        b=WOskFECOFIywPs8QNP2W973GCgI/LgwrS0AjP/j+vrx7vEOFCSeERnqUBymPfo3GMW
         WDc+Gqhi8UIz2Rdwy7hQ0zBKa49xTTqmvCla3csoQiSaj+LmjqTy8zJzn5ztmiowTtbv
         X36BpNex1xMm+OHq5Dk816RegoAMlLSsSQcif5qyiNh+NOwYd0QJrcXTI6REA8bePtkM
         mFYPE3bumZHCpzEx398m7bE7Ffkb7owgH9SRsRfVcbiNor7vU0jMXk3hGz+MQqUq3F4C
         EHbPX4z0Q9qTE0QaoWlOLIUjt7m7tu3DYigftB82xvRk7xl7iWOsKe/zg8ZqumkLEnpz
         qECg==
X-Forwarded-Encrypted: i=1; AL+hErE00P2KzheG5mFefcHllqACvJyel5WulzK+d+yN+ihrk5OeRon6lPlR7lOQmD7IVUhAy7tlCyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbyKCuZqjguDkv2N5p9I9x6YKcmZDmETT0J9mCiFMf5Fsq0A1Y
	GBVI9pOPPIUd1AH65BZvMWWBUALqK6lknZEUPrgsFYOoCzHLhUWm54lJ
X-Gm-Gg: AZFdTZcP4ny5YafZiSDH3N6Ex+ZWmElhU1vZYRIC634aCUfJ23kB1HZzv7QN1r2oaSe
	++7zatSOdQGU2Uebp6tRwWXTG2sKxf8U2AY7jg/l9k1CZ8i5TwnpuLgxxsxokuPu6tF/PP6e1AX
	7R4BpYRSkmwTxhdbT9c6zqinsyVLubO6MQTC+NP1FMmDZRszFJ7kMV/sZ0rTWoNCkKPSnxr7ixg
	HjeUKTBphrwiMUv5gqM/OW4pfxD0B5jvBoG5yTTTa/tJPFnRayrNktddeIK5hIhxulbDbd8Cu3E
	cdAcVk1bnS3EQ5b52g1O5wwlCHtmMQphbJKp1klNpTUnhDMyZMBvuU/gUY3A6v7/YDg9fxu6C2d
	P8k1ekf2obrX/KAsiYF/ojor2800Gcee068QBux0wx4vDJnZYidr4vrtFQbzPWQC5oHB+yJpoyU
	NnP0Om+Rm62fe58EhscR1Ob09fh7QjdwkrkmhrgnXunSaa56/oyMuERa9ZGQvjOGfSLxohOTanD
	f7am57ASWTakqsV3g7ZJ3MXberWUyn4nTMqhyYguYgGSPnqnzMWuMMyr/FQCq+wWvjfA6SNE19w
	PBUUeTrdNuoAjW4X2zAaLfSywqj7NXMW94Ox9xI5uFNLbq8qd6E+MQ5Lht1Nj2+eMce9KMSNubF
	r1vqoTVrsUndQj/i5SKjRE4WfzHa/gJA6P7HLq9GXIT5lVNI=
X-Received: by 2002:a05:6a21:8a92:b0:3eb:37a7:12a2 with SMTP id adf61e73a8af0-429e84b1748mr505589637.33.1797474043953;
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:20:43 -0800 (PST)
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
Subject: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Thu, 17 Dec 2026 10:20:12 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

These four commits align userspace-visible identifiers and error codes
with the existing Binder interfaces and corresponding C implementation.

Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
validation errors from set_as_manager().
Patch 3 reports an invalid transaction-size sum as EINVAL before any
allocation is attempted.
Patch 4 reports transaction-stack protocol violations as EPROTO,
which is visible through BINDER_GET_EXTENDED_ERROR.

This series applies directly to v7.4-rc5.

The exported patch emails pass git am --whitespace=error on a clean
base. The same code changes were previously build-tested on x86_64
with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/

Changes in v2:
- Remove empty lines between commit tags (Greg).

v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/

---
Shengqiang Zeng (4):
      rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
      rust_binder: return EINVAL for failed ioctl argument copies
      rust_binder: return EINVAL for overflowing transaction sizes
      rust_binder: report EPROTO for transaction-stack protocol errors

 drivers/android/binder/process.rs             | 10 +++++++---
 drivers/android/binder/rust_binder_internal.h |  2 --
 drivers/android/binder/rust_binderfs.c        |  2 +-
 drivers/android/binder/thread.rs              | 12 ++++++------
 4 files changed, 14 insertions(+), 12 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-2-functional-v1-20261212-85b8130c7a78

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

