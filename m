Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425573;
	b=ARzIutBz0VLzZwmlqnSiR1YH/ZuQhqiilU+uBs5qWJxBvDyMNW8Y3x9NYI8eDinyHDY0
	 70NsJun0KzvC9MSv9MJW34HcM8423jPDOZl3xazrrx7reK7oLX5oFn1K/RVlrG/PB+1OC
	 XkqL+V0SC4mz4bjQumnhCseHyjwq8pEF9aDs7sVVjz3UMPpoUh7QPe8v0IuUXYusR1Xl5
	 Fyo5UC0RLSXKE7PqIDgZ/EdbBnIGnMEiGrujPvJQ22Hl0OVQwgf8OHv4euRcZHW8LqYTQ
	 eANiT3a3NrF1raO/W/+n2tFO0NftJZN7tR5K3w/KuoAd4NdSAaW1B5uUhwcZ1hfDaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425573;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IEBVbNrdvFhZmuLOAg03wEDgR4qi5ky17trP/fC7bHc=;
	b=znaz+ovtmyNRWmldid+Pn224gZFK0dRIDiMIJvYo/eHJ/FXRJvWKVpucdeDEKubLF1IC
	 byKlbm+Mzvf34Gbb/aY8J8e2wNpKoWtt2ghbUAWjkfLRFSJQHC9AwTq5CivmAU8IgJ3JT
	 AnS5sMZGPo+n1lVnLmQbuhszQzMMRcIRDX+KsA7iGN3ErQl5LZunJf+HdNwvRSXjSaPIv
	 SaGKr5pwuKKvuZ/iIX6hKDmos3w3eX4MPkrRZcx8DRo2B1mi5d2QkA3ZFKr35Abgb2Z76
	 2AwBhF0qBwjr0eXYGlm+NSp/i7Sth8EfBzAbhP3cyA9FzfepHQq1aAQAdYNBstced3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGtaKkIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F47606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PGtaKkIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4AEE1F01565;
	Wed, 16 Dec 2026 12:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425573;
	bh=IEBVbNrdvFhZmuLOAg03wEDgR4qi5ky17trP/fC7bHc=;
	h=Subject:To:Cc:From:Date;
	b=PGtaKkIw6qgOU9UJeEOEfj3XpQTzpXnUs6/Dz2zgauXJdsYkhjushkNipecgE7w6+
	 ZU0B6j06F+Q9UllwK/fjZ5OMpYCq3NnXAWX9S2WU6faQ6gBXz/niadebctNXios6x5
	 StyiIihrXg1nK0jA0wU5PaQs8wY/3L428eSzwqP8=
Subject: FAILED: patch "[PATCH] smb: compress: fix LZ77 match length on big-endian" failed to apply to 6.18-stable tree
To: mike.michalo@gmail.com,linkinjeon@kernel.org,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:06:31 +0100
Message-ID: <2026121631-careless-ascent-9b85@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 9b62aa64ed00237526f4ac67358d742e192c7a00
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121631-careless-ascent-9b85@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9b62aa64ed00237526f4ac67358d742e192c7a00 Mon Sep 17 00:00:00 2001
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Thu, 3 Dec 2026 22:50:13 +0100
Subject: [PATCH] smb: compress: fix LZ77 match length on big-endian

lz77_match_len() XORs two 64-bit words read with get_unaligned() and
takes count_trailing_zeros(diff) >> 3 as the number of equal leading
bytes. That is only right when the words are read little-endian. On a
big-endian machine the lowest bits hold the last byte of the word, so
the result counts equal bytes from the wrong end and can be longer or
shorter than the real match.

A longer result makes the compressor emit a match that is not in the
data. A shorter one is worse. smb_lz77_compress() only checks that the
first four bytes match, so when one of bytes 4-7 differs,
lz77_match_len() can return 0, 1 or 2, and lz77_encode_match() computes
len - 3, which wraps. A length of 0 leaves @srcp where it is, the next
lookup finds that same position, and the rest of the input is encoded
as one match at distance 0. A length of 1 or 2 is encoded in 9 or 10
bytes while the input advances by 1 or 2 bytes. The main loop does not
check @dstp against the end of the buffer, because
smb_lz77_compressed_alloc_size() is meant to cover the worst case, so
input that hits this often writes far past the buffer.

ksmbd compresses READ responses, SMB2 header included, for any client
that negotiates LZ77 and sets SMB2_READFLAG_REQUEST_COMPRESSED. On a
big-endian server the header alone usually produces such a match, and
the response does not decompress to the file data. Most of the header
fields involved are copied from the request, so a user who can write a
file can choose them so that the compressor reaches the file data and
overflows a kernel heap buffer. The SMB client compresses WRITE data
with the same code.

Read the words little-endian. Little-endian builds are unchanged.

Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>

diff --git a/fs/smb/common/compress/lz77.c b/fs/smb/common/compress/lz77.c
index c915b114a05a..6460a4489171 100644
--- a/fs/smb/common/compress/lz77.c
+++ b/fs/smb/common/compress/lz77.c
@@ -54,9 +54,13 @@ static __always_inline u32 lz77_read32(const u32 *ptr)
 	return get_unaligned(ptr);
 }
 
+/*
+ * Little-endian, so that the first differing byte is the lowest one set in
+ * the XOR of two words, which lz77_match_len() relies on.
+ */
 static __always_inline u64 lz77_read64(const u64 *ptr)
 {
-	return get_unaligned(ptr);
+	return get_unaligned_le64(ptr);
 }
 
 static __always_inline void lz77_write8(u8 *ptr, u8 v)

