Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994402;
	b=nGbfoNVKUeUTwwKuzL49SYgvnkBtcq/7vBQP7YNBmgbR6BVgWmZ6sRf1gqVaMTSos14H
	 01RUcEpR3r8Qk4882vk61bCspAcACzCpDa1tb8Op2bLdEyHKFZC67MRl2E39QYg0YB2yy
	 6DYwMU59FvpQOiqdR/uje4JpTL2L9tmN+0GlX1V2GcLgSUEWBocDj7tUqVky2zp82NSgO
	 TwSB5jl9n8j3vD3r9N1MiOiQVh4xzNqbALhkN6RFDbhvLbgvTbVH9tFL6xjplFDyKx2dj
	 9W+ILFnGWXxossIVwCAfJj4nJrMJ6OkASVLF6EJ/YxtXPDO5DSJhJM+13shB5Knw2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
	b=jrGDJEE4RzhEJB2T1jWLJcIHoBwoD9V6rBWsEHmY7po+Pt9eRT7tJQD+KunXsmpaGLtk
	 WMKOdGndrNrk2xBj+YU3Do9UQk43GuuAxpUWLU1PVzvqZUqyQEL7ZHpUDTteahOiucCUk
	 IzJY563mWrT1+1CaEVX1PieR8gBMYqJ9AflKrW01gv3uSo3aJ/84vX7p4rxEtqfrkh8yn
	 6R4SqxaC2fGA+m2EiQtYnvxm4u6lXufpTbDAN1aP7+1WkbMlFrkE4i+QIBWXp33tarFRS
	 i+GuA+yf04YK63N+b3oBsIyZeYcl+PrdYdZUtIcLFCpunoVefX2HxKDfr8XkatpNTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFD4606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFD4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RotQxGx0
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce14f644f55so418488a12.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994401; x=1797599201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=RotQxGx0TC62T3XtcFhCJJR2dShp6KZpZkaZauWV3zgu0dXqXIM3SOrg4s/rQwUch0
         KQR1lxT9/p/XEyJSUlMa5spw3DHKafr4PB89nTbvbeJoFEbWshhxAu4LnKHreRCfsTnP
         nO76944VsZZCPVsPdmUj51n/kAB68tFrf2maQt+8d7TEIqrNdGf/VJ/ZGDOSvjI3d3z3
         hYQHVE498o20M2bmQ9nbpjpbMruC5TZ/cr0FAu64YTeMHmt+oHBjYieqTVqIzlLQ11mG
         0f+nTVwSEIEDv8FWA5WeK6D3pP5+uKXRhF98BNu6DEvjHTr34v/pon9eC+kjKFrx+lC0
         UhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=E/YAd8oJo2mfvVGErpfcaUMJr6Z4OdaVVqkGHfMPcHn4dogRyGngYFgzamDieS2fbx
         zaDklvhypYjXaS7XdiaAszzBLQnN90pB16ot7H1tNqoICKZC5gjpT6/pudyoviVdZNyq
         mMU7WYN7kGIKDCxfsfmIlS3IsADmOT9rNdr5GkLRFAZiots3f+3mWlzGIAOqE88d/uJp
         NZfMJ5ufkrEF5mKi/YwSWWr7OienX97tQOScig6kQaz2o3nKUjIQ2T12QXNuZgMIJCzJ
         R+LMGQbljY4heLaHQeq3UNjYEI9fasjazbDsXBWWgll1Xd76YG20eI6PehEsqb2X2kzk
         bC6A==
X-Forwarded-Encrypted: i=1; AL+hErFzzgAE4qqR7XgCxo2hHf/XgpPyccb76KxDaWUqkHojpBXzysOgY5l6NhOGyHotXwWJ5JbYaPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgNy6wYHHw2YtSm6jW5U8M0QnWdcjGChtb9H9jEUDINQ4d6U7q
	dXDiGj4W+Fbl0U8npLOiYMQpeFoLyFiNxjqThV9+cew4oNlp/tpu7S65
X-Gm-Gg: AZFdTZfOfvWUdZHIAz8aI4hTSV1lDRuvq8oNKZI0FrHUwprWrdzpbwgjpDAqFnLNHCI
	5qrwONmf8qWgjwyBLrYWnSHJH1Z7C7ZoMRALF1w8ErlDUmHizWBq0UJnfZe0GkBx9AJLLd5Jqyo
	ho06CDFcESCCD1hWm9mnvsZbQmPugBaM/CGEKLY6j2ii8YBfr8/2TuoX41+9yDsILj/vIwWr302
	4uAKNlyAj2qw09t97CMdfYSEllKhIxeXYFN4AJ2Iop3qqlqJJiefRyycxTZymJQHObczY3sJ6hz
	yKKwBlEmJwieq9LxETwwPlZheNT/2DSUWhAbiZj7pZDaFyR9RJvHxP5kLqFH0K2Eb9lnXblqhoq
	agFIuak3P5gNs/bN1O9ow8mEtsgQTMiK5JC1M1yIARdz7oxdjK2sxVvXt13xZJPYeKWdJroZ3ls
	iyyE5ZNlLqdyyD+iFzW4r54GrOI4QSSMVpi7SEw3/pQUhrY311D7qb6JXKi95tqvX6pVXBLS+6x
	/dFdBrz3i1VsTIXrbLyhFnRF1elGefbhZ/W1B4nwScDpSpna7/sq4lhFlJ2DlqZS6LYFYbxF+9X
	7NOMAxN0xlC+n69OO2W5HVC70TxkH/6Xu5fIn3fPPsqyjFz6GkVoNC5Z4M3BZFcLeC2ue62tTT6
	2ak9Bf8xjdxH3wa//LBNf25vhfA==
X-Received: by 2002:a17:902:e5c6:b0:2ef:d82e:87ba with SMTP id d9443c01a7336-2f47b58e69cmr26132775ad.3.1796994400761;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm17892535ad.4.2026.12.11.05.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 11 Dec 2026 21:06:28 +0800
Message-ID: <20261211-binder-review-18-v1-1-63377603b071@gmail.com>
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
X-Change-ID: 20261211-binder-review-18-595a645ddfa3
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no
allocation was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0018
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-18-595a645ddfa3

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

