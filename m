Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582714;
	b=oXkW1DJq2iFVhGuCaFiiZWgngZXDcrDiz8hd9rulBbKLtQzdNQcpzh2St7halMRma/p4
	 YdSBPKPPIO7YEc9+zFvPECYmAAk6zvioZ8WKvllYxpmFmhrB0s9M4aGzgBf7ZwvhkWv1F
	 fmoegb6KN4YtZGn7l5BrwknCHX9DjpYAbcvGZI65iwihmy182/tk6VMKLfRtV6Q4v+4CY
	 b2gdafRLehSb7l/xOIo7b/JTzplKkxy39g1ZZi5Qi4YSq6IeOu+m5+LCpBbov9p4XDaY0
	 6c72RdFQVyKUN+BnRZ6bdmQhQcYb6+V3XZlYHxmRa/g5JYV/ctSZfY5VPSsNkaXherA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
	b=CtICxdr/kT3JSQAJyCXjwUexc0x/nBXl5hl/Zj24LYPqaQiNH0znGaWhS3HmIzI43TBW
	 IdoCVV/rrhm/W8l1Pc96hamrpWFSTgQaxsQkFVJ9OKnVgx5QDZUB7xnCNf4o3S7xNRiCn
	 Xq2cHSjH1sOO7GyVeFe+87j9+bhkTTDg7VF45xPmPwvH6JCWtV8VIE/jE51cFEh6tqaXV
	 ihM6GtdWzRz5AH2nWOWOcbf0H1xH+DOHiJeYUQ6toyszkj8HavelSJLoSbji8a+ltQ7V1
	 BGThz7lzx+UZFqFd1EI3aMOEM7nbk9PE+iQkEJ8046zVviwYIIX43/dvaZSsnYd79Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLR8hfYm;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7F7606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLR8hfYm
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so820392a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582713; x=1798187513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
        b=ZLR8hfYmF4hy8F1WE7yWHfU5yI4Lvz+4pMTe57F0eeiwo+P245v9GoDS4YY727EKqT
         P9v4Tk3+tIhyRfEshuZJMXyKbIoUTpf/ZpmpvcDG3tXZIejsg2Ajgmlm2VUmwWNm0KBi
         ++cunX95mxHE5pm1KG15+R6WrMrjQaoh5kN4fpJ87j9699O8MmYtYZwrePSo9NVWscwb
         8o0cy5bQ8m5DufR1J/Dd28I8F1YeN8y2vVSaDPubSeASTOZc+v4nUMVUTmVweESy/PvW
         5xKX8jdDWA82elUsNqLhq6pxpweb59xw9M4yayl4h9xMsfbEFUxlPWl0VW8VcjQDPBJP
         g8mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582713; x=1798187513;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FKjFOWkgGmbolF5/R2+h1DWdWB0RP9PwGZxB0yx0/x0=;
        b=pCUK0/9LY8wlrsUfuJbCXTTvF4SmvsONVy7EP2/Sq7f7nHmeX38nqjszFJkp0kiAmf
         3LXyxnN2+0fXPvbYHz+OyQi5FxpF73z/LPKJTnWPN5Tlr47d7KxuOke+t4xDKlxJGe+W
         PZdv/gv1OKkkbavwZsfeJCpW20t82M+0uaJQL2SLZUKvBsrWvfSmqudh/rBMwrVYMPbR
         Njku1tDu/BeSYmA+QCJdrRTvuwGrHDh3asb3400B1A1RXwKpFxLSQTh9IiS1T4JurXC1
         uuEtRXOtUdEhLuiM7LvHqE7RXXceph67ogtGgLDQQqyBH5AYuqLve72CFXdp7WoTu1pC
         aliQ==
X-Forwarded-Encrypted: i=1; AL+hErFXe2qxgv3/Gqlij8/uCaiTQ4q2dVpKBHOGuTsM/qd6j6f3zIOw9R3kgKgPVYT5c6zByI71o98=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxTxZ5mJ6JapCtbgLLmmlF0UKzv96vEzVKrqhYQqFsM6HOHC5x
	dke7l2fltKbGNvpD75qd89zY9nyWzrQJYSliEAAxjHTYBzMqtaQI9VGg
X-Gm-Gg: AZFdTZcfxcysnt5LE8T+y7mK4Fst5uGIazPdH2st4JhhM327Lf0VqVTG9iID07Ee6p3
	iK9s4tKNCp2Md/NCy6BUPEvNXfghcjbzl7bL9HYxBT5QHJAmGQ+jVJLKrFN6FVUf+QjD6HpId+k
	dNgB59cqaJxJiRUc84qk16TLfUAOhQvb1WqWudJglVWLYUdWEBCZKSsugikSopQDmvFJKZ6RL/v
	9B11luxQH1Iy4A26lAMaIca3cNYlr4GwKaeo52qFt2U1vXuMJZDlPXpeErgNtU4oj0TJY9Aqzo8
	VAiwzFUcXZaJ3YuLBSOLumvFIarLdzHbVNCgzIx+XRN5ov+OXd2hoN7vgo23G34s2i9YgfY+yOC
	2s1qWuGgTCSExqvyayUjdB+bUGNWdAosv3iW4TN3aYuwXuk2DrwvoIUOgEDeePgKuwNdxmhrBu5
	2dwMFgBxNCI6qjsz2DRHlbjUNMgK8foH81wqnF2BfjhCGPlSA3q+2r7aN6RI9KIxkBOZqx5Vcn4
	p8rEZav5sTX6A8cpRXtWiDYBCkgiXGE2bAVUGw1IaWcYgIzU7MNA594tphegNCGR2vAoUMR8nyT
	2onMpals3pHQhS3OALB2L+DZMoOMqBTuNrED0Ne5JXkuAStZLAerg7hMeFPN6XEIn2kJGaWWqnv
	E/UcHD99+yIl9/YL+zxb8i1fvX7c1/dEeZWD9bYsWVpaV200=
X-Received: by 2002:a17:90a:c10e:b0:3b9:4aef:68c2 with SMTP id 98e67ed59e1d1-3b96ffd7085mr3725304a91.47.1797582712494;
        Fri, 18 Dec 2026 00:31:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm20085767a91.3.2026.12.18.00.31.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:31:52 -0800 (PST)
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
Subject: [PATCH v3 2/3] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 18 Dec 2026 16:29:35 +0800
Message-ID: <20261218-binder-batch3-2-functional-v1-20261212-v3-2-512a2b726c6b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
References: <20261218-binder-batch3-2-functional-v1-20261212-v3-0-512a2b726c6b@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no allocation
was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Acked-by: Carlos Llamas <cmllamas@google.com>
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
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

-- 
2.43.0

