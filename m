Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259386;
	b=MLBxgIwnp0WTIpsOBc8Z6S80lPH2P4nqbS6LLpeayhG7f+wRUcximo6xIQsgigRFK2Na
	 6EBpennfT7L/ytin0lo/SPSxusi3LJztq+WULj8iLwPpyDzqVTsPpTCbf1NIGl+KoQDAh
	 jLE1G3hrVBzCCYlTFzXxado2FQ/ZXitJrQx1R6C/8mFDh2Ow2cNuu2bCgylRyG0Ms/EjK
	 m2g9bf+K51/XRTX9kHhZD21efeZkoAEbUOXTwT2jrE8mYp7wKAmXJksYrTuBZjIAx+1Bt
	 gN+siUzCUIG8KLRCKEDVTcEuhvxHLM1+5ZRE4t1oqDuUPyVxvoXKBdg6xME6OFCu6Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
	b=GzCIuR393CjerOmiVUuHs1qzhMx2uenmGNSe+jKpVlN9YCDg/E+IGVAhJq6ckuPJcXuE
	 rPevbkaH9OR9LYGeAbau69prNzfg6eVGQXHbEHNDiZ8PawuIPx1f8c1NfpzdCE74+OGrA
	 hsOl5Ov6sdOWVAV8hoHWnS2OdzS2u/9EAjdYodS7XO2yYVx+DjEBMZDLm4xXcqsDWuHEA
	 SkLZ79gVONuCthURnQDEZTtnjccFngc5AtZ8o5nWh1vxtPrzOuVXXkHyyCb2lr67ESo5P
	 7Luxcfwp+KwL9qMwPecrq2mG2vefE4wJdqqcwq18dhFki283MP2KJ4b2zfUmai7QFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwERDuP4;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89D7606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwERDuP4
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so116544a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259385; x=1797864185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=LwERDuP4NDxF91AjLQj70KCpEPXKIrbgi6XUbG4ghod8IpHZ9y8gPbYfLwhivOnYb+
         Xh5b6FjclYn4JfmlWXnzi0by9WEm1FAhI904EuHqQyuJ4Uga3o+AGayGTpInyR8r3ows
         NKc/LYqwV+i9IZ8WfJMBXoXITV6FzoHSO0C68+osoEpHsJoNSamUjwHQlWzEy1MFyOCt
         hFWInJ1JCtUzxjjfwuy1W6ul2nDBwBuVdKqby3daxafQnmTaFM9ojd/d0tubkc8o+b3x
         Isdy0EF1ouJDF/S4kqZXLfXQ2Nhb5S0HPz8RzDQhm0bqFP8ofleGy3sSBvEZLVh1aV2n
         beoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259385; x=1797864185;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=MrRvO2lg+16cuBiZk8CWGPykqUSa/IZ7nUPXsCbuMVC504sxZt3le1PYUf6Rll9l64
         qOV0+o3Q0H63bLco+5GtDzC8uRsKY5pIhPeuvG5Eykk2ihcMKH/2SXxyRqVDLbA6eYp9
         sSVMKcqHvcQ8ofJqf3ULBEFQhwWx8JMbpYQTIM5S7dO8cvaWYSu2ZdkOYnZRBWAzrMoR
         q64UDZkQ3CHY+AVSIw6tOIwk5CCCcv7Lscq46/zZlToIn01vZ9pfIKxnUBHdunhxFbbP
         to8lsza1T4AIkiIPYRwwbUPfVfHUiKnWuglIjKNMBi9wgZ1UgqMXBdxSWQikyKsOuOVv
         z7sg==
X-Forwarded-Encrypted: i=1; AL+hErE0mnBY1Pe/FFmR1QDpI8V8m4+Ub3IW/3yafKGf70EXomUi9sz2ssGw9mSfOyyFls8u+EsJgSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPYbsZCXrCTj9r38ONIoWJ5p7O7geeD0JuC9g9ZhZZ33jSLd8t
	m9Nwc5M4YYfjdUkjc5BBKbGBf1miCP1iJzvjzfW6UztXceeZh29iomox
X-Gm-Gg: AZFdTZd91dXiSXFIDnoOZ+rJpqryhphShIHMFzj0X4XRlxK+ch6fadq6IrTAamaKrdR
	Jb367fqDUXJBIneiDYCDCgBzQj4bA4pyLIZL21tvV9oOuLPVW6YWxfxiXMQk1ltBuRKmpI6R48B
	r44VWKxoRjDGQseehu8XdEANbPkbwu0XcX8n9P5msHvOikAwuY7fSFX0BrwtlMzhW7k1BXp6PoH
	xbeHwQFBIZh/Dmb9l2WQqE+JNDcb3man80lKCFMUm+uDoIJAsH+D3m5Pav5halNzufYD8TM7To4
	FcqBByn1Kyf1q1/franlh3vIjGMJo1jI4eOa1Kv+iG288gTw8qO8+lwRNCt5dpNAzUb0HB6S3ih
	zBEn1B0olrcRe+cSKvMm7oBQ8HxiMZkvLgGmSChPD/5rYWQuWZoZ7XwPy+kKYbhSv03lSJg7xAV
	Pg74nklwlHHgbD9h9kDXwKTHT1lWaDPYsRRlqKUW5uco7+0nHIl7t/KVfENSSi7QvZcT8C8nxBk
	ug/Z+un37tKdYD4fbOZ4HSddGiakPkSZy1VgYa09wFM7JJ8udt5QJHsKoqC/B5uXty9p4LHdgB0
	0zQ02Jng90n0noHeqYMCy4vRWCOyxcPiLWmWO9iOE7CoVlfI6ddtC+5M7PnGvqpQhMraxyeIu6+
	MSoal8cc8tbJEPyYgv+glhlhfzA==
X-Received: by 2002:a17:90b:2d10:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b92b40e487mr151123a91.31.1797259384978;
        Mon, 14 Dec 2026 06:43:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5af653sm232799a91.17.2026.12.14.06.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:43:04 -0800 (PST)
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
Subject: [PATCH 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Mon, 14 Dec 2026 22:42:28 +0800
Message-ID: <20261212-binder-batch3-2-functional-v1-20261212-v1-1-e9727a54c222@gmail.com>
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

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

-- 
2.43.0

