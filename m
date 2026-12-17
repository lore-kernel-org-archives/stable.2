Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474115;
	b=3A7q16QuqS0F4ox4w9Qt0zT1TliCOqtznkWKiVU/jvt73wSKTrrcD+GVbYum+wJoPluV
	 R3sz3vG47Fg8T2PoIDons3npdcT1ke4QQw9/NlQkZnqp9+uJNVMdGLWN505wr258x0xj2
	 0aG78T/DOjwwlo4g5dmNDdaR6k7JOy81VDXbFkUaYhyES7HRK1w/wrv7vtJVUtLTRF/3l
	 E5KCNYuInnemp4hz3+haoOuGawHMzGWM/amvmtiQlFCgTDxYdYjF8vFf2FtdiwYJR3RFN
	 uE9KWU0V0IsmB7thFAbeSwlZgVrgyCu8PRsV4y3EY1YXxjKy4cGBMIpDLBQqPDA6jdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
	b=NIbLGGGQpZwNCm4psGoimqJfo0to7s9gIgepCfvkY0PFqXzY58H9iYGdw397EgDDzRPL
	 4aLhIn0MRFfSR3N+KeFqNghsTvTUz6oFSlXBvRPe89iwimaMW6813Rw9VD5o+VLKdKRu3
	 EysOxe3b01I6rEwJnzlfFzQBMq/eotUc4iQltYrlUjqQbYcbdx4AZuFzLoLRx0Rs8cO8D
	 rhX7gwIFIykStJGyysuV/yNPnL8OXG7kpjeOX6FjFfBokLSokk3s7lffghYAMj/jEFIEx
	 46xUpfnAzy4cUOGxdiKeBjwxCVYyxEsPeKjry8li8xMD2tIiMq5XimVDceuL7Gf9HzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F23606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F23606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8JOcaof
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd69954c755so172914a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474114; x=1798078914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=Z8JOcaofegvdTUK6QnG/Tn87HT+vYuqq0xIiEzruNDEeBjtk8e38pPFLuyB1hPHilu
         sCFrKyhI8bRmkfWRxmq0utiav+fiy5B2b0I4+9LJbdwhUG382QaAgIUSYS7155/96A9g
         hdfb8a/bS8EUGj10nDfBoHFy3FFpDH/1d12CNETE/P7quHPD32kDVnWtZyYBeYF4Wytu
         SAH6IQpROhF4oSLayrWSu7XqmeNTp+9onMo4LcP8365/HTuSrGfq96ANjH7QvhmXg929
         F8SeNoMNbqRII22ZJgXgqrUQ/ilXJUa9tNUYbk4TOb0Frs/BBdqEXAHoHfsSdUTe0fx5
         balg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474114; x=1798078914;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rU0dQAAtPzbOtFw6uolM4K9c7HrsmlrRW5FnOx3ipI=;
        b=vLrT8AeAlt3zJLeyhPzyz0pEMqvXVkGkk1nCgqIPuRdHcyQAJPNcjuaDIo1r2v4+Ds
         dxHGKJyaKYdh6op44y12IOs5+4ok6VsO1n3J7AYyeoJHl6JSZaWkMQhLevL74eg0V+jV
         K9dm/s2k0iG4CxVDxj05/0CqppAaO7Zjhxcwp+rgHLfNsBnSc+96PpsKzUi3KQseCS1v
         EFRUb1FcoWUSochTeZ+IJDdG84WAnCha0a4M/chiJ4qrgYLFgsmRQGqRqHcn5EeBrzGY
         8Do/6UA41NX+RCvlVbOFdI8w+ap8al5Y9lrtK3yI4WFsDxGxbGyb1Db1OFjUAOohNQyv
         jrBw==
X-Forwarded-Encrypted: i=1; AL+hErHN01DikhTpL4B/d+OfYzte+Dijy32Q8GIbEVhzW6zrQHof6TrX7o3muIzLsv8kmU9EG0BvoxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAfDjYQ9LVLN0B+PXzZgKFBKeaZ0W22vGmYQfRVZsaFgXfk45E
	X2A54ACzFGifByqEq1JaXKWP697IwKTGddJXBu3dER9isSyhFkGb71ih
X-Gm-Gg: AZFdTZeHRFcXZLQs673K20afyQiA+EkwW2M6NldoYLQ0Pys0QFCa9aEWJ0Muu//OFBP
	S4fN9KA5JEsu9p3mmjTnX+eXLNFzIkrhU2zy2+MofnxvHDt1c38VhMSxSqj+SKHiBy5hIBYM1eE
	G/ODyy1rGQascXeTYRPXIp4AvH+N1r8u23A1UGbW1mdjcLz9kMnyWot9CJmW8HCnBVjyf4GLJ6H
	BldYrogG02LIJUeszJuSG2QlwtiuGomBS4ejAI2G45ikQPeOp4ZX8hbQcoj3K4G5gfYcv14Z2+9
	v6K4krhMfgu8bQMFds7fGJEppVe6qZIZmzc345qrCNgeni2bfmG0SjrCX964ucPxMQTOpROlJs3
	UMVxlvJ8RJKDss67uppYDEe1TtQEZDyV066S+3aYHkRBPD3DpgrG8+9lbNkxkY+3PIoHK+v1gaC
	wuppD5Vz04VzN3dqyDRngBdlfqOBm/1vVjnhBt98Sqewoa2NVQ4nfqnxCK+ChwobfDogA3/XICm
	mIcJ9NJexjoet/3QY/JXchyGzfLm1pmlg5OXRxKRz4HgcDhejwQ6yyLUTfzOaNYRd1XnzOWtju4
	znMGSLL92vZk42k4jb1e+AxlF62RfSocp2evkGs+nRD9iMWt70UHoQ/GOr5WPdwYxuTLUX4Hk6L
	LVlI4AHjPvQi+T7DyFn8dsvbb57pTWTZL0tk0XZrt6V2ojnwqW6NnTgUKea4ynz8ml8r6
X-Received: by 2002:a05:6a20:e212:b0:424:8077:22a0 with SMTP id adf61e73a8af0-429e88a2bd5mr473629637.16.1797474114319;
        Wed, 16 Dec 2026 18:21:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:53 -0800 (PST)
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
Subject: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing transaction sizes
Date: Thu, 17 Dec 2026 10:20:15 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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

