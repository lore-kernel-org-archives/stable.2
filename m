Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259372;
	b=Dgzxddsw1TYVOZJimQpXHgHinnZPO5Du1Djgicw/rjLgLz6XB9al3ghvZgo0TfJZzKTZ
	 j6CsFtxWIzisoQWEobEQkymiWZ+3C9Qk2Vap6gLP0C5LOwWWQfr96uCbQk753vjA1aJT1
	 v9sS8kESJxXqi7RKvJZVZasSm1vNBi+i0ytmBqJGQ5wpwnlQ4QZuil+m33kr3fUZT2dZA
	 CAdGgn5senPWXtUrZlPRPBxe0N1NXFCaf/mLvLqISVh2tmGTn/cC5XUD4l0y0rHcZKl3k
	 Cf0ilTzfC7P3QRyBiWUjbkQoQqlDSWu/QZnQKuf/uCfgdMKAxCAKbYxwKQzXK+mweNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
	b=FPVCIKkDd1YHA5RetYUnyDypoCOrRGwoP5LXR6f2NywZmGmW7i5fk6/J84PZLyRBJSwO
	 +vbwAPfRsRLtFt0z+V/VTG5/NbM86sN6w4GWbh/WDK3RXO+Uvo/BJIqAMEJGManZgeq+2
	 h3oa1NCodivrSSuECfTshUTFsMyBYpHnx1rtep+EOZHap2bm00F1+U9JuwR0IJ6wPcTd3
	 HwtyabA+8xzpIhAiSFjLvcGU1ZyHHJyLf5WHzZDW9bZ6GBY/FJOWP4bpzRQYyDuUO5HV9
	 lbsk089+6XG9WiyrSHg0Wxpjd+V+l+93YvMUnx39NXw6ZaYHxou181ifAGMvKXIRIxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EC6606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EC6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yft98sWf
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1370010a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259371; x=1797864171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=Yft98sWfrabkBfxKOlEFAvzJIc+aqfjl0412i+3PtkDbLLG6j+mC2Zhv23GSc9r5GA
         5CPQID1DKGnRyYJzEDK+XCkCrziXU2s/DXwca6en8cXPhWgvMHL7n3b0SDEhTGWMMWJe
         A4aZ2kJhdCJqeTnV3aWEtWhsYONR6G6d2JND8nQaPbxO4f6Fb1hiDxxRpJ7U2chiP3QE
         b21SZfPiHvdcj5v0v9NdrkfhYT86HsE14SuoJbi06jrzekejj4FuQy1uho3C60P9eCWx
         GPc4ksO4cEcLp1pOGn4H/O+eEufTb5IhCCCwqek61ekwOJKCsRtDlP0aIm7rilw5E3vC
         dF8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259371; x=1797864171;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=90IVn1qvrWp+F3oK91SFJFccO4NTUNnOKDcGeILCQms=;
        b=FBEdVCGzR37GSbsnxlnP/x47dIgAOf7NrgOhb7r7WgiJXths5FgFOzwgS3tWBzPLG3
         MgLdUGuYt8nwIXEPz+BP/y4w4FyKdVqe2UW8y4PuO0vK0e+FmZp14CpNxh/B+tFbR9vy
         eKzOHPvtcy9dpVVnq/DleW/lXt/i31XAcnsh3hzZ7sgyRCrUCCsaBVQcZ7Bzraj/n5tw
         0fAtYBuzGiSmhRFyoVhULwXk2kl2eaA7ENZ55/9mjfnyeFZJ7tIPOCeqrludi2BYYfN0
         8TD9e8jT0HOZWTllNElCcL98lwZEyBQ/y2YdNrYaFRhCwii40aWjSn1IueVEmW3VDinN
         WWrA==
X-Forwarded-Encrypted: i=1; AL+hErFkO90bduNAnylOhpqsuhnEkvZ7R5qh9ir7Bsfujo8S22Xwa4aZJwcR1XAj5W3sRbvGVcjC4sQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKWapa6DWLFgXQqNDmSLJyXjPCCSHxjxFd8M+xp2DkL/oz5Hya
	i1d/l082KR79m22ItBx+WysA9eoa9J+zOCqD3SKOB8N+1yJXHVrQx8XL
X-Gm-Gg: AZFdTZcJI+L8eiJo7ubcUqcZy7DUodVr+QOwZoqFuahI7HbmZdTDpQy/DtFEAJRxDEg
	Qm9yy8my9SBHMcdvZoMUhgNmG8sdV990v18H1dXqNwMR1u9eA67PYU57XqEEb1vF4pKaBGgYYf6
	HcdbkrrAARYlUQrd9XbP8zd1ZOV74rPP3PUkUj61ZugdjoSo+D8DT7V6KODTRXi1lekDQju6gj5
	P9xEByT7BKllVq1G7o6uFcesJ9B8jAKEwoYlsDQxrMD4GzFaH3ZuZS7VjZbgPxp1QS5lvmhZYTp
	39OkdqmQ2MkMMEnL9pl8EwVJh98WUvxqQFZX1VVytrq1XfqZVqOTJdpSxvG7SryexF5CX+sOpWu
	YWAzAT2AGS3djA8P249H3rYXYHaYYJwrlSHcFurLUhVZ8jWOY/2CUA5X8Ria6UvZ+7TsiDmevyt
	CV5V+hgpmzkMAjT8xLFf453FHokXvWQKajAlfE1hyq6ghNbEoFBXCYF16xEdXIW7OUeoh2tPD8S
	6YuZUs3QpvWy5a3HDSvWGTmXANaV+zFsPz2Ajmvf7pcLzggzp/6Ip6fClQ8taxhhZ1OrakIr8L0
	xwnc2Bk8swb0nld7ReOTBIUpLDkpL4Y+XoeSs3He42WHXfwYiX1l5uJDbFWlVVrf9nq8ZKcROyn
	st+tMn3qfCOS3plaSDOKLSzugyNiz03H/ZAMkX2d5FC2PtKs=
X-Received: by 2002:a17:90b:3e85:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b8ea024a3fmr5220940a91.67.1797259371354;
        Mon, 14 Dec 2026 06:42:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:42:50 -0800 (PST)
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
Subject: [PATCH 0/4] rust_binder: align userspace ABI identifiers and error codes
Date: Mon, 14 Dec 2026 22:42:27 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

