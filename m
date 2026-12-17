Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473985;
	b=TC6NqrzoZKMvblRjQBUEZoTlQ2Okw42TMKPnKeRk4e/xR657D3ig2XmoobLicSpMMdaP
	 DB4JZ9gE+oxBQdvSHz1Bb8JwmNrLbnokHjXBMjajCE2ZHTbbFvm83CLFQRDB7pEuzDE3P
	 /D8FSTbiAN3r5QPW72E5pCryN1tLguHxJdl0dtS+6SyFPgOSo5vFnVozjAhQjea01HWEO
	 djXGAXPwKFojIFQS5nin7hQwKbwWPdqwlj1dFEAdk8ATKKUo4PzzrDSfKNorZSQbhwvZ0
	 QPPZU1sUnrPCc17SY0MCKMAhbJDDXY+5XUTZSM4JrDWskdEbRvTKif50DJT4/DDWZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
	b=SsZWtOwyx//MCYeWp3A7TxblhqU4/7H/uwqQ7HVPli4aY6LEuF3xwTtVaHknaRJGBS3F
	 OoXhncPZqYBUm9xzRuEW89DtsmeEYQoXZhnFLSOJx/EbEITbDTrJ6P0XqMT2bajHNWH/J
	 Q7QCSwZbLqy77o17Fhu2bH2v6hQbxGFi9rWaH5OLXA7MxOsMH2mXC6rZMCBVe7ZXN402C
	 IRzRkuoikW08fTsZodtCgTW04A041+JhyQHmU1ayKHM5XPsXSw+vi+Qxnxybb8pZGaaQq
	 MQX7cpcQcBJjGtMg6zprbE5zgg3SvTjip26p0w8Xy5nl7sHhfR0LoNSCjD5sDiJyJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X9s3oq0/";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E5A606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9s3oq0/
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso1401845ad.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473983; x=1798078783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
        b=X9s3oq0/7rqR4w7pc0wEnJj5dTnSnlO+duHAzjJxUzKBdmrNBBlfymzBbX76w+8Aox
         sfvGDjMbqhaqtf3QKmk77cRSp3gQkmws845W5upSojzyg30e8m6xoSCf66xrw57eVgEP
         PiOfW2vXMZHi0i01YvFWhYKB1A6h/T4RaixOqswwkHqeGrrDdcOeR/LQkJ7a6DlmbltH
         CepgtJzvAKrfwYyHZLBUuJ2GS93n9eGy+j2E7tgL1FV7dYhA3uy00aymCUb8si187MIR
         aOiegTyJ/G6ikNiraWOP3yl40OosKC0004Si0xrZ+d/6LvdRHHfJHE4+RFdah9EhaTmP
         hz2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473983; x=1798078783;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+okfRjauOlpx67oGuoLJJNkXLg5+XWrCbkS7BQa6HA=;
        b=AyyvtysCJtLo9GCeub9TnJDKiV5YMBBn8Yu4mA06i/R15PoQVsgjX2xFiqszwlJ3/L
         EceSTPUlYAPbhvyOCHZcEsCdh/lOAQYvua7u7umgBFGI2eCAjQN7jQgP+nNAUMAZocSA
         OO7epdJJRNbtsAVk0b3BuGueja0f9QGzuLKrpEwE+ALv5gNj24mwpra47QQmiiymyuDI
         5fm8+8aevHvdrMkjG3sVq98eSSa3g/al+/dbI05Q/tB1Bc6l2RaaaIqODCfFNm7wl4+P
         ma39meAyZlUmhDvdz1Smu99fomsnx/vjOQLL5jkHRoWEnJ8lv84Sa0GNkm6a+cxbjVIc
         4tuA==
X-Forwarded-Encrypted: i=1; AL+hErEH/VatzzHrrLPaAjPHbSBusSmeG5UnijITIF42O3B1z6GvoNOVmNwN1eIUqGpC6K1Bev0kaVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhPWBsRD6FOhx2IBfmvytLGVLidkrbq2biPT0n/pNj20oTryYl
	1zuecocGe0GfOaAWMh4uhdYhelYrLrvito4b2t5g+0ctQe4K0GGx0t5Q
X-Gm-Gg: AZFdTZddM0vjShFMwmWzQboYzuDHVk0vdtWe9nSzj7dvzZ2BS2OyhDxsPUmli/DhbIv
	UIsEsgLB60C9VtpMS2iixbKwIYaSJ5OUGiEottbEPJs3JWH/b+R0UVEid7n/M/QND1AcqRVNEU8
	ejCPJHn3kA282RLiq5R8bJ78we+RuOOKHNqL5bf4neMBNlCnvx7R/pdZKMB41An45i6xxkHwvB9
	P3kTWJbfEw8wBG5dNEOg8JNbe6de1Q2xbANjeAFVF6L9xKGzsRBp+VBTrsyq2SIN4VF398QM6Jn
	U3EAJX3+sDoyj22JpqKb8zV5pzSNdpzjJ0iIVPjXOIB31z1vVxc2xKbJvMstC9c+CYr7S1HGPab
	XjVPqpp1KQgDIcIOp2k8/0/Q/F7/5SG0cI+eV8aF1DTf4jv82OjCT4mYGkIjZfXhvCoNlNB/D+J
	vMevkgH4Cbp1kbVoRBJ5yhbeIh/uPC/ToVF+WE6KUq9PfbN08OE7+s4Db93DE4/v/D77EDNyNGd
	UBzlfcluzkdr7pqzpMbr+KWO+e3fHsgEaneAcnlhyCfGewwGkcx36DJjbFP9yDLh8cQoXkXNYv2
	bsKsValOUfn/eOrPArSeDuVGyLHef8ftCYkWE8XQJ5gBYfH6V/HO9yUxiIOdTy47b2WuDdNz/PP
	qA4gNRhSJrp/fsw4m5JcN07ijNgKXuBRUnme3ogIcG36dP5RyOY+UJJeHz7ySdO0Vl/gW
X-Received: by 2002:a17:903:1b48:b0:2f4:2a5:ddb2 with SMTP id d9443c01a7336-2f548ff0762mr3836705ad.60.1797473983214;
        Wed, 16 Dec 2026 18:19:43 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56c2fsm65400405ad.31.2026.12.16.18.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:19:42 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>
Cc: Paul Moore <paul@paul-moore.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] rust_binder: fix error delivery to userspace
Date: Thu, 17 Dec 2026 10:19:22 +0800
Message-ID: <20261217-binder-batch3-1-functional-v1-20261212-v2-0-c3e885630874@gmail.com>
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
X-Change-ID: 20261212-binder-batch3-1-functional-v1-20261212-2866e46ad0d8
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

These three commits address failures that Rust Binder must report to
userspace through the Binder protocol and extended error interface.

Patch 1 reports death-notification allocation failures through BR_ERROR
without also aborting the ioctl before its read phase can deliver it.
Patch 2 records failures without an errno source in ExtendedError,
while retaining BR_OK for queued frozen transactions.
Patch 3 delivers BR_FAILED_REPLY when reply fd translation fails, so
the waiting thread receives a failure instead of losing its reply.

This series applies directly to v7.4-rc5.

The exported emails pass git am --whitespace=error on a clean base.
The same patch changes were previously build-tested on x86_64 with
LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/

Changes in v2:
- Remove empty lines between commit tags (Carlos).
- Add Carlos Llamas's Acked-by to all three patches.

v1: https://lore.kernel.org/all/20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com/

---
Shengqiang Zeng (3):
      rust_binder: report death notification allocation failure via BR_ERROR
      rust_binder: record extended error for failures without errno
      rust_binder: report BR_FAILED_REPLY when reply fd fixups fail

 drivers/android/binder/process.rs     | 6 ++++--
 drivers/android/binder/thread.rs      | 6 +++++-
 drivers/android/binder/transaction.rs | 6 ++++++
 3 files changed, 15 insertions(+), 3 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261212-binder-batch3-1-functional-v1-20261212-2866e46ad0d8

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

