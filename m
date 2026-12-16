Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431535;
	b=xu3o9UYcJK6a1QPdB5vJKN3fneopFzu6+e7HbLLd2HLow/rD9RWhWS9MKwAll4sIafNk
	 3L1V/MDnfk6DDFXXU6RXcNdg17zppLQzTl1PhTbQ3pgvv/fkxY7AU/lnfajX58NJ64YNx
	 b+jpMog8QLz5hQvYLT7XoSpKfnHOHPdFIFSD4hfRsHvma02SL6b6o3OG4zlY4VQQpE2eh
	 uSOCG+jNHqTQoTlQjt/Cf3y45Uzlv5x68rigxbL8iTOvALWheBhI0ZiW84APzExDCIYcJ
	 jiGHtZR9RSP9mHqf3HRRQLC5occBAd4Qjijrgc5V1KLoQRfgvzd3cnXK9XOAhiHnOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
	b=yzhR0E0vN70bBfkdkJ3JO4uHgjzSdyRG75YYayVx2intMtZWy0oQh80S4fbf4nf/yMC1
	 VQHVg8MbZ+23wWPIkDlsH3dykM5RX+irUGoB3IHNtx2h2J8cwN2IqpqiNvC5xI8DU2W39
	 xaaLOLztfeMZgCk4MU2hBeL6M/9okKLKATfR5MxgfwtH9R0ffuj6m/xN4J0GjeRQduOfb
	 ktHJuDcoAu0Gy1TfjmLVTJ9ua2ZqzI9jTdsmzp5fxwDD7aW9Gxem9wglB25kEu6pKrBdZ
	 f2dVxKHe1k2H1vWEbeevSz614aHKFYLilZlOiTtxM7DMw3Zr9W0Ok0u7GjG90aKw30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzduDITq;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E208606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E208606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzduDITq
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so190626866b.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431533; x=1798036333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
        b=fzduDITqyjKu97lg/lrwhIlbQPflmrhNRHGHot+j+Q9IVhLcC+nsUjwtlDpNHg0Kbi
         BmicOJ7lhJeuhfq7cg1IgTY+YdmRELCgDtYV//1eRzsWBr3Q+StLWZvkPy5rwLEW9pVW
         VVU5aMST/A0JBcTJaQHy+DH60X8PGYvjhqomBvky6uE3zExeek1X8wZ9kP8QgAaErUfJ
         BT6dpBXbvZNa8WoHS8qTAH0xhzOVrUomdjUSjkWLS+J/t8HJncD6HUtDk14qYx1K/y9/
         KvG26ljiAGBt9nr3fjrT36aFKB23sgOWdtLEJYigV3QKzgFWaDYyzw96uA0SciRG0tf+
         sP7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431533; x=1798036333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
        b=sh2Po/u2p2BdV1QWrP+fZEJBFmk8eOOq04jDi4WUoo/21CqFuz/bvhRlhbVD1QL7i2
         qUuX1TIGVKU43vhXC9VHumjmss60gYmZbKkWwKcgeg2ufB4c9ml0o0JY3qW3k5N22Ff3
         0dF67F1dZwFvQU+qeqq9KEeSM2EfkK65nHlL6FaQ9uGxGD6SRqR3WV57IR5BD60mG8Kd
         UxX8DSIL/dzRVVdGTNmXVYh4Dm4+HWzti9nwweDafuMeYu/0zsoJ5JhOwNCvgQW+xdeX
         3M5p682FycXDh97DSOD3hbAvai/ir22Of7vWUhasWiFNl77nCknF3HXE/7sZOGxfhQvF
         RNCg==
X-Gm-Message-State: AB4q+uEegxgVlYS2wEivZlbPb8wDTSnoEqr5Y/zRMxuUDeH5lDQG+9XU
	w4xv4tqHMcnir5LT2IwvRq6p3PDA334s8a+yp09kN0iZiNlaIeeaKuLyMgaJaC8cPMESfA==
X-Gm-Gg: AZFdTZcaBgR7mJoU0+qXY3ah0b8g4v74BraV/C2Wop0tQnCUQ9LGeVULEOtnvRpyBUw
	4JtuYXldbM6CYO20fx+oihcHMOCujde6su4AclaP5ZLnAjsYOs2I41jxlktc+C0fDsaaNy2z25P
	ZbXDPs9tk3MjzM8yE/0PklgiqojpGI7ZI3s5JEoqtBroAAzeSovhJY7Z8sHJd6RTRXRKFdvmZqN
	8rLHUXUcy0CbOGYxdAvg0+LvizfSdjgrejfa0LQjVQ50gulQm3FQU8RPeQYOzyDT1FnKhmRUtFO
	jzq9RkfVnDeboibPTxBG3RFZph5M/LG1wv7r8M91tOi2a7xKytG8jH5kwsW3t1e8Yobdq/jhrkJ
	nU8p0TIzQReJQtxzF3enN7MektlJUfx7cCxWIpHrKl8LgNL6xvl7Dp2qsfvQAeNT0ITKcjFMSTE
	JXeyuL0u37+0ro67QjR6QA18pue8E+XVBq3fTkBqx1kZhVAvRCsaPWlV8bwoxe+MQck1U5fVGFI
	0eMMtE5dOqGWKj35kVtDF5ybFSqzaIixpyAbrjR1J8FFH0G3HP14A0bASZqnefoR1ukLGuTu3cC
	7mMkMbXaRsjXxoZxQxhATqbjU4D00BSqgN/puPrBPKu+0aebhIEL8te+uCdTzZm/aL5/ebDLg1S
	fkYv7+k8+mzwg3Ho49JdX71DFIvTutgl8g0Q=
X-Received: by 2002:a17:907:3d45:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c566e264ecfmr285255966b.6.1797431533124;
        Wed, 16 Dec 2026 06:32:13 -0800 (PST)
Received: from localhost.localdomain ([45.93.75.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a3bsm82429066b.38.2026.12.16.06.32.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 06:32:12 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18.y] smb: compress: fix LZ77 match length on big-endian
Date: Wed, 16 Dec 2026 15:32:11 +0100
Message-ID: <20261216143211.94184-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026121631-careless-ascent-9b85@gregkh>
References: <2026121631-careless-ascent-9b85@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
(cherry picked from commit 9b62aa64ed00237526f4ac67358d742e192c7a00)
[ Michail: lz77.c is still in fs/smb/client/compress/ in this tree.
  ksmbd does not compress responses here, so only the client's WRITE
  compression uses this code. ]
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
 fs/smb/client/compress/lz77.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/compress/lz77.c b/fs/smb/client/compress/lz77.c
index 96e8a8057..48cbf9c69 100644
--- a/fs/smb/client/compress/lz77.c
+++ b/fs/smb/client/compress/lz77.c
@@ -28,9 +28,13 @@ static __always_inline u8 lz77_read8(const u8 *ptr)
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
-- 
2.43.0

