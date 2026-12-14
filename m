Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259414;
	b=dXrHXfKF31BQoxNeb7WhEFhyVIuI1gIGO6272Xz122EzBYkl61APlZfv0I0/2rTqVtc/
	 W38VEJ0N2z+zYLZ+RmJzyjO5TB/f1uYb0v3uL6hTUfe3dg7Rta+bcJ0WKanj8HOQzuuXK
	 nS2FxFx91PG/dQiJZoPPK8v9iptZStJ4IGg9/8xtEylcgJQJ3oHQ6RYD1w49eN1OF9Zio
	 MZqJKZ1zC8J8Z1/K1fPp1WHH0HOOg0xpkPJBFuEZcSx/8XSP06w/89rf75M8MhPPq9MMZ
	 vHgjzi3kZnjSErAzwGPby4BqAemxJcTiCMLv5vZo75lRvvTWY9jxbKvk+YQafvdpyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
	b=Wn1q03XD7nz2t5Yx8yVq1uqKtYDdufKnrsYKCBFs52Dy+wBA8ci/erImSYH/AnHHSRGQ
	 k/Pz17dFVqcYTDRuBossVHo4alZZ9IZ4HMiM9AjFmI9Iys1e4YDbei6/Utx3cKiG6hi+5
	 wl8FVOpVE25YFlx7istzfPdm4nTpA9RNOFKI53hw5R+B2+4miHGQ74cKloPzvDqX4zrRf
	 /kVkPYaJvgzcYwCdsMLdSqceeEtjOayWVXjMno432TRkawmYaGivm3zT52FQnBLJVIzHv
	 OkqrV0z1NGG0kptYOdHS+RGzhjmJp9H5Scr6ia2vAqJ0ye/+H3Qs3IDejg3Uyr7onng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C01B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C01B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS3Uxo0f
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so1480597a91.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259413; x=1797864213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=JS3Uxo0fdVudVXAkfLHih6xqrmycWZI+yJcHkQPNdMrf1QXZLDzNYmttZbuQW2+N3p
         ai0FlWuWatb/8QdZNq0XpOjPIawB8C728yeX9124thiRnC2HL5Uhihwk73OQsCxylIsk
         0LRzJclF3JF6SXlKojR1tLnO8JrXMgI1X2NUBWrdBAEaGlDKNKZzuzQ673FYITuKiCz2
         9FoOPff8crUoIs1DLZiDsr6L/2RYgqH67MDINMcGi23FJvXLv2F0uWFtEpZoOQES33su
         AR0xnllFcY62OXSjOxWPx7Hv4pJ7bI2247B8I6ikPEj+r7wBcWVs9lTWs7EhgYj6a3wZ
         r4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259413; x=1797864213;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bA/BKsYLn7ctyIJtqgrpGHCbsdOwvJhStir0/wyj0G4=;
        b=pO+MBA4oLtusiJ7LwVo6RttsgwkGetUksbNH522Oipr6Da/9gMqwfrrXfDxyJdduHC
         WgIHbubYqs7l2INvQ5Sco0PuGmNakY5RRdm4W+QB26PKgZb1QH61cSEZp5XfVHhtVYGS
         1TCDuYWcOhzPt9tmA/G5scax37R3rBBQH2oJBvHNZebwFjKGvhy6/bKUE7SYP11V487h
         7tSccqV4jk5XP9CQOMCt+84PedLuZxY46yccjzfxJQUIcCoy85dCPrhDOMulab6J6FoK
         9z6TrNNcMre4sxMxGXmBySo2V9BW31Q9E0ZTWFrXyzY3gkWWf7sxTlewwf0RFjEQOpmy
         aH0Q==
X-Forwarded-Encrypted: i=1; AL+hErHQ4r4650THfCXMA3wjwbAb613IPaM+8JS5JGZGCMGOKDDGj45+YoQB1j4TIOWzETrBCiDLSAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN7Ag7xTTtW8qiySRYJpVhSRX0xgYG7rux3L06Q6/9bG9Jjgyq
	bpDMFevgycXnM5NwG4wARBWFEotHMV9X++1r9jA8ReLgIHqIECRM08g4
X-Gm-Gg: AZFdTZcSD/7OAmNedVlNZM7Qrs1IHLdbtd88vRNASOaF/2/xSoulw8537IjRENPlWf6
	+B9Vxc7/b2kOHAlw43eXPB/W4mlD6ZCPb1sHmFV4hVTedyLBWY0Y630WOYcQYm7vE95SA9Toebe
	FjRaSFRB5uaumGckej1cMB/neY7v2lgBCf1Hga4bLq4xJWi0x1j0v833KWSAP6yJx9PfLBgMk3o
	tKjE5XKywnWj9qtjv6PtvQ+ihLx52hPTggitoSp5O7qIKZTqlUROkzXggTQCYGWGYVty2NGxz3O
	BIY7vIA3M/3K4L5iBPLVr3+zWYmJ2o2IHmCt2bWnyPF9zpfxq/9fJhf6QorUyVMIAk8ZfbUhZdI
	if4Jl7n6oTAsJCL4/LQQRggVb2HGwhhR9tt6LGu5+f5Vl4K4h3M5ZAIixiKQ6aoJlOjrPMk7ogo
	mVeQSKPhDbfE18sNBSpZ2D5GZTJAS6VD+lIZEXY3nz9Bmp0T9s8emKH1X9hAsjyHvBHsjVrj6yD
	w4O7YqHTOn7PsmHqM+oQY2xv1IYQK3pczrzm5/LlkT1eXqkadTUiQOVpbGHnymDAh4TZ8kGBd/e
	qb8eDx4loU1EGJxriCmsH7HjoYOjxCj0CwXpkAIoW+u0q++CB0KLKPHS0haJly9P9UdmeArYvrY
	a16vaTGhAEmGMWgy63KFz/1Nzag==
X-Received: by 2002:a17:90b:254b:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b8e06be074mr5258671a91.35.1797259413281;
        Mon, 14 Dec 2026 06:43:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:32 -0800 (PST)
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
Subject: [PATCH 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Mon, 14 Dec 2026 22:42:30 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-3-e9727a54c222@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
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

