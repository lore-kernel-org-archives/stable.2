Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086576;
	b=Ko4s1l3JOLyRFHEO0pt9oSBTC+es6zREGzQZapdVsYa5Ou/JBJ6JPv045CJjBb4gfeCE
	 np67gaI6aXBL0uwrPmL4PyuxSYUL352cGWeaQfkdEuIzsfIzFx50vOPr9nMI7iZKDkmRL
	 Pxly3ziENI/8LW34Spc2YYI4DakjLkltg2pX6kTuVFUWjhuuCrcfzeYfGN2bw2UO+okCc
	 TqEY4GEVFNBRfS99zdoiS4o4zha2qnD2m/+mFviZRHJXW88GsYGrWZLKt8LWIxw3Iy0iZ
	 XRBhTpGxDjwhRF2mMCpD5o2DiH5ZVgdQicaLLCNSelxqEdW4LA3t9Z+q2lCq1fqj4WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
	b=cDhDOov652+EvIQB4n0QbBT0jcnU23mhrRYmZGK5g9QdHqnjk7YiRfIoWOHsx04KYZkb
	 0cDg63190P5z250dnYuKdB6MttxPIWEJhk+zPleLD6IbC78lMQIbUIk5nVXfNBBZyWbJN
	 dEMcE5voK/7EoZEVVrqX4YhrHByf+wtgCYsG3Tq8xj/dVRVdztNJ5mumu7k+dU796syWg
	 tRm8k7rcws7kRb9s04ZNhixT6SbqUc2pN9yCBj/H8gN708uuVRovzRydBOTLotPyoLznt
	 ewH8OY9udqjpiUjXixe5TC7uacAYcD+8NukRfswB9ko5FmKQpAqgh5iF0AsLzpJWRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9E95CkP;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA19606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9E95CkP
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0918f9e6cso9176385ad.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086575; x=1797691375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
        b=m9E95CkPSRNB0UfLPfARxp/WYTz+SbxFI4HJy3zC1rK8XeSS/GAl4KDtb1jOSnMU5p
         Sl6v3Sp6VtCqrqlJMz132jMbZ9rothSVc9JchJQ/vYXGhWC2NfLqE62knygTLnQh2msC
         7KZK6GyDt+HlFyjskyRTOtnrOJPuXg25eLS3EwgHIggR1oaXOk+YQhTPz03YfmLVhVWJ
         3mZJwZecjEqBFlAJZvj2hs6K1kYTXGeMqxcYV/FSAxWX5X+PwX/dXAd5TCEcfxvhhLv7
         u/TdqRsP3ffxZtdV0IuuEVCg7IifynlNTkoxBiKLdmQn/vzSIyVOKGU5J3mJLIA2lOMc
         SoQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086575; x=1797691375;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EUwNZLKlEW02kmM2bkFY3AxZnFIacJLn13cP+XFI3eo=;
        b=OhmiAhpUnrh2RknBZUieG18Vubs594Nu+BZCVWcCLq+Uo4Je7D55Z1xXskyWHblyP3
         MzmoqHY7Ki10IeMnYQEmzuhd/dZ987G17u9+HCRCsCmkZy1M+gBpTXljGg5S/NQewoup
         FjoWC6nlk4bdfWUckVvOFo2AW20Cg9kT92h9o6oytlSWmTrRdLw/zwBHunC7pTm1P8o7
         rqG0dpAlxJOHUTup78l7+Yc3ftmmFpGR27CJTm6MREVQmWG9Na1GvD3VFaXnwxhreyL4
         a6dY3DJ74IumHu7p32nLYCP6PbC1Ug7a6Nf8Ytf89LgLoCmzaZjLpkg/oeD3IWfyflFB
         GWEg==
X-Forwarded-Encrypted: i=1; AL+hErFLfQpui0vkGoMx5Jl9fvxqELmGaLYf8VfdFnK2qE1pBa365hAXIYs1fI0OnYOyTq6+r/qX6ws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYYNF+hZrgEb6+AlLYow28oMVV/7RAEmDqkfxqx/EVNjpDo7sO
	69HE79FHIfXqQH4uAWCvmi1XoR8cIrBrUmjsp02K6TrYJ/50oFkttbHj
X-Gm-Gg: AZFdTZfr/Jqy7GbutghNlevrVv2ILTNh3xOFKzD1OdtQt4TKnsY7tgPdZyvaSP23Iyc
	khPhCNaYzP4wHb6I54rHB6XLF11ZQbeVkLUG2uMyfIZm3skUCTHdGiwHAgGdrAPBYWK32CKbjB1
	j0PMkJCIskraweNejiyvhEinrmS38b49AiMpLtZdtxKlP5JAvSHDOFWuSbqcRbCODKx3MT26Rmq
	xcZ5Bd7KdDAYWiuQsJe0yT4cwKjfM/z0unVZtpkwexERbXhxADviwElKzhOEQDLpgl1Znz+cTHc
	JmOxI47ubdpWqqSs0EeGjFPh3FkZCa5JaI4fPIeUBaoNKnp2dX/YxNfTOMkqDuU61Hluwl9cl1q
	o5+JsXghvw2R9ud9Fn4RIpSNbYHAaJmlPoqv9/8vyTh0BFIkwl54Ib4x2+G1XHermZ58vxUvP8R
	ww8nEuiJOBGn/rIumS9VCLtX2LPcMLuGYZOdwANjZG+zLqY1czPbhV8VSE8T4k3QSmdlpbTTbTq
	k6kmpUpVTXGj12MlrsnaYfUVMpLs2BmgVSxmoT6N191FSGHv7WCUzFi74c4h/aq7cbGzB+pqX4/
	qPd8RHHf8erKNavOn9mWW3SeCEZ5rk1JUAZ8Xuwe9FRow0W8YDyMxs7cnLLnxZaXdx0T4SxbOAN
	8lhVqqMOiTbc8N67n6Msou+MH
X-Received: by 2002:a17:903:2acb:b0:2f0:43fa:566e with SMTP id d9443c01a7336-2f49f388d7dmr13349645ad.10.1797086575031;
        Sat, 12 Dec 2026 06:42:55 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:8143:e8f2:f13c:47a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm4177375ad.51.2026.12.12.06.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:54 -0800 (PST)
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
Subject: [PATCH 0/3] rust_binder: fix error delivery to userspace
Date: Sat, 12 Dec 2026 22:42:44 +0800
Message-ID: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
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
LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory. This
three-patch grouping has not been rebuilt separately.

Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/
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

