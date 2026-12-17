Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474071;
	b=BfBwpxTr3iUh3JDCdiNVHRHga8omZ8vW1GkkZAJLFJPoq1sKjjwM4jysDKz2n3BtSvIQ
	 D6Gd6oHHA97lBTX99gpCeJwPaLa/zvyBsovl1vdMjILUORmsy8/cKRz32ecZMtW9N4r59
	 dFCXvZYaeCnDeFweUhiGsCHTt9X6vp74ivJbD9JZ4QxumdCM6C4FrWLX0COm1FMaVcGqm
	 7AIPyCsVLdb3sPfmvdt0R4ZHWoqLo+M2yvSsQ8/sTANJNiUIJ0o1sREktyKTM4xEsnf/k
	 KhB0lz1clWrA3jnEu4oWqohb0Pm5FqEuRS6rgJfjDc4WMcyZrxpZkQYFwzvN4ntNzqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
	b=2MPJrT8BYhm0TzI40KzitKiJGUe7hHwmKbgbJHGGeqmR/HcGp7+WE060aP2CLoS5OqpY
	 sXHjrVWXXGBd5wl9YKq4yI+OlmSbwGBzKr0sToYNX5fcVfXxy5HFwdcfCfcaDIpFsJZcn
	 svojUS68x3hHeD4vheUcwzTopf52Xvi3RiC0dZpFSAlfqp6BUcYrCcyGm28p9+e3M9c+w
	 d5BP4AxfBMCsVvbTWnLD6h/JWTj5L+diO+uXDA45gqpzhg1EWnx7VsW7VYMTftxdUS0d+
	 ODONjwzPjlf87yotXK7i5jn+FtwfDKT9wRhyR+pV4SI4saCM6A7EIZb3asjcXb5DqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1728A606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1728A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTL7Ki3D
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so150243a12.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797474070; x=1798078870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=HTL7Ki3DAjnr3L67aMqBJq+7By1YeD9NR/g4xIM3Oogw0z9CXK8OkFBq0btiS79MsJ
         gEnhAfCUeiMcrp4AgXWF44UUxynx2vDYw9PBpelP4xJyQ8BSQ9zpHjX1ZIzUCb1hpmO4
         UfTjcfwj/oMxoGmBdYUTZrIgjtbFsE3z92fWFdZ+Qlrt9gjCdPnyHrMxbCuShAeg9Ue6
         dOXHx3yCEVdMZoBMSmBlRewgmE1miPiotG/SfUJ1pIpqwRVDXhHrsYoUzSRuXRVpdaF/
         nWHjuvT2UXZvHWbWZQhduLSP5jJApUiVz/N7f1y5zem9ED4qVaUPeOe1eRlEdE3EFzqk
         gLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797474070; x=1798078870;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/i4gb3t0qAgIvEDEOQKrz45EJRGwR5OZVl6GpnCVb0=;
        b=AQ0mOFsXDc6dCmFqsZ55hidZ8tgzUa0WOyC0Lr4GtaCcl9l+oscMbWuXCuQyKDSxna
         wEbrxTTlr8RMva1/u/48pqU51vydaFQwxfhVZpJ9t6o7CxcDnkl55ohjHCJLeAlnqVjf
         a4Ujf4aIie6w/joF/1H43/wusqRQWe46qdS4M1rb/cTCovXgd4SNQ6DIB4KUcbfon1WK
         TKZbDav1RUCjsO8rs7xzWIfOdfQg6NpPMDOT86x2p+EjgM5rpI1iksK3+mJI1DsSgVZU
         mIXrkJH6CoITfbjHDEHu3UhR3YSsgu0OHk2gk2zLm+R7N6XXTSqkdQliXioOupaoKIMc
         0snA==
X-Forwarded-Encrypted: i=1; AL+hErEytSQ1dJp0P9ytBxDQVBF+/TINqLqNrzCbHv7CqekBiCRuRKtSjDD5w1JiZUbJ76NXeV5MJn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ/1hYPJqlfox/o+DkeMNfAP6/NSrQDNx6C0vD5OscmyuKP3jH
	zBxA+UrELFKiHngYjU6xIRBrrgZN2ZxFJ6hxpVo6eVMDOfbs+xgeaCRQ
X-Gm-Gg: AZFdTZe0oM/Yo+qW7j40eaekgTZtGfBlk1fH8hJiV7ugIi4sNz9f/XfT+lgl7KFqMak
	yJJPrLaSMjX/iqSzCWwej/10x0yHkk41kw/HyiGQzVSPcrrhqyOrB3NP5PV6d/EAATTW8zLbLjr
	pmYqBKu7tRaX1FGzYJKR5VcTX48OmXNojz5fSFwyPD+o3hwyDkzPqLVM5XpFPDkRUBhr+iBJmh0
	54o18AYdkv9WxpvuumIuatnH2SZafXLbpWs402hL6TJgBkdVtlVxk8McedVsyqriP4y6KGA/QRB
	N7s806jqsPEj2qQftd2c4wF1sAimOWKprLSfjBkwvp7qWCCYjW1XM4jT0G1VAVw76K4FEwkX+mH
	Ny18AXcZhdeE2K8RGP7Mf2P9d5g+Bs950hh1mkD+hTD8hV1vF7wYRhmlNT6h/tJw07lg5/IOzQR
	No2ai8SgMG5ng1/pGKf9LmxmYHpcDdMbgoaBTSen8n6j5T53eDcltbggKNcftNPuRmFKT5K6OxL
	y3LfbJu0qWXx0vb73lNZwErPez/EGN35ZzBNxlthsozSQiNWh9BQuZK3q6m4NCtATjcyCbHHAV3
	Kk8Gr5/HckcVXxqXq0XjTa0hiOBkhArOADD+lGSF5wx9hxNuMdpK6SfhaCtgA11JAnxYgLsdg0H
	30nbgJzi9p3wHNmOaXWZSQcY3ktxXqtr9czGx0xbcRMbNyHEVzg+WY0g/3iILsCiIN5tK
X-Received: by 2002:a05:6a20:7fa1:b0:424:8d3c:a246 with SMTP id adf61e73a8af0-429e9a9e104mr529877637.62.1797474070388;
        Wed, 16 Dec 2026 18:21:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2665181a12.15.2026.12.16.18.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:21:09 -0800 (PST)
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
Subject: [PATCH v2 1/4] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Thu, 17 Dec 2026 10:20:13 +0800
Message-ID: <20261217-binder-batch3-2-functional-v1-20261212-v2-1-3508f53cb975@gmail.com>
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

