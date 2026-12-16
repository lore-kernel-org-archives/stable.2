Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431534;
	b=moTipTBBHv0o2YnrMKvgs2+XKKspAK7+PThVSNVSmDLAlIeeQDNKs+IqSFlNtP7mUekq
	 TDXynBRdBuK0EYWudWSlgPoi9mG5Aq32ckL3c+x89eJNfo/E1tBunvqZOJBX9DFHHJu4C
	 Yv9BGS8rCKcJ/fRuTw9j6PXG94d6Tb1bT8sH9OLgG30yIOSW2innGPtlPlfwnIUkUQ/tu
	 VlHOBlwkV3WNyBNO0Q+teNEDxePFU4f2CRok19ptA1oQtvi0nWzIH7y18IPvLNt9h+EuE
	 hfoTnglMMIEOSZVlwvniPb/Q+NqnFt+LEAul6Tfl3yHqfXydoqp6eILLl1TUDBpN2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
	b=INq6e2/YhD4hG0/MRuIk2BxkmiR4RpMg7Etqykp9jmVPRoI2Iy8GVsgQUZ3RDV84BGLk
	 tlt4A+9dfvdzQ6ip1E3oXD9kQ+Gy+DH0mBxP7c2wdCutiBfxUYgsuOdSSi7jjBCP+MShp
	 lIme6/chOKcfgx1agqbNr4zVAVt9h9w+AJKqXZDmyAcyZ4xC0LX6Q432ze4P752ZkFNjP
	 9DXk4/EIFJEoMdcc6mzM7WDT+8FWJPjeCdAB1UMsU/cZa/aHU3T2Wcwr7ge+S8GnQwbAM
	 nTH9Ye7yAUxLFPYaKj2A/9eyOJMV4aNaNt2aFqkhfNHC+6zRPAba/uI7En2nZqVoMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrMNEJFj;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF0C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrMNEJFj
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so1760543a12.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431532; x=1798036332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
        b=KrMNEJFjlpMNw6FzGRU9rnf7Jk78sT6dhBF2YSw7XxlQFRIdyPV+hNIcSpELVGIYNO
         1x+NTy5P0PfzkxmyRTFpWMkYMCpVvy6bA5oAaFyiScF0Iyi2puWSQvoNAs5BZJuZzH+K
         iXtzcTBTxy61ncBwUIcy/NzRNO7cuXSTrd0asCpt/LnofPI6czLw1SX9PAtPtMrfx1gp
         e7SgC6GzJWpUbvQIZ6Ie7J8lbfGCbnX8Yl5m9hpQpQxWoxCAi7tqrKkxQdAJdNmq5MrX
         ix9V3sE9CiiStJXC6iIfhovodzTV2sGxW6LCeMhb/D8MciVL+sGf2Vh7zwyCrD+bXVgl
         7emg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431532; x=1798036332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qjWQPxXuFUyn7N/6z0IK4TQ61u4EA9hwSYg/Hh8vEQQ=;
        b=A2QkWNyFD3OomSz2+93ApSigH82B6zxqI55OJB2ppPSHdZEbvgqZio9yKbttUpaYvR
         WZc4BDIeFxOIZgsG8zmwHvpDEeGUebcYqJs4SOSBa5BJtVtGP6zxs4aLxdpBNETNbmEv
         QRhXWKubsjSwCBAS1TZPRJYVvnRLcVWwxNaZgRCDXicpnKLSIsZNty8oySg5kDUOgG+u
         mfwftLbAuaIbGZaqJKegdoJf99TFMMmZsks7rOkT1qtcLN1o0kIWyNUKb+2Kz3SYr1Aq
         hKQkR056f8z3hK4VtHxMYTMuzatCC4NP94laVNllvOVLwS7AA3LwHTi3BvZ3CXjRX931
         DhKQ==
X-Gm-Message-State: AB4q+uEH5yLl5UUl7YhcrDzZSo/iN4Hab+PaDUrdvnBlIMaT61ALDmzE
	CHM2rRDuTJJgJHqeLNYmV1b+MyBR+yzg/joskdcYFbX1I2XOWQmI8kYxD0/GJ4TllZtS5w==
X-Gm-Gg: AZFdTZeDsWa7a+XeXcQATqzjdK4ZjmQ6MWN55/ka+DfLigMDZubPNoXVQTDZhvMgTcZ
	CaUVvPOGqw78wsQeFFI2E4I9JOjuwjm5KvLE9tlGn0suagOj1E/Ez/vg8/dhF2erOe70kOriWY2
	DgIqeWbNGGYlEYTaKmJuhjCf7Rkav3/03tDGxTjo5aE2to2jvBvg7DyDQuqWKvav4pUOSHJFDSS
	SSZmos6oX9WnExM6nNTRcLQPtfNIvquseJXxTPb5z/HkLO9HgjxeLEn188/q+t2emfWoBdE+Ipa
	cYqhSsgEDdU/h0CqSrR+cwBn0KSvkztosks+4iAKTcbD/Iihi4OZJmVS3aQRRc4Dt3SRa6NtAJN
	ka5Vj7oD/Bgs/fBEE0M1Il6MLxasDUoACrlk3M1q5fwyJUJfSWO9FXELMQAUfcT948krbgRNQoY
	aqQPw9/T+4bd5kbvAX7Drlw4FrUInDB0snjC/GdhvG2KCvhx0ml9f+W5IXwHLtJT00qGY8rvS+N
	e2b/wlrPzkxRxWC/gybVfXAlWeSLUTBU3NGYYD/Mgu4INPtFWRyACJdERb/7/kH54KKqrWxa3K2
	3slCr7BwDFY9d7p8Cq/qpDLeAEQvSVa5nQGE84MEpg94VmlH7aCAqyo5Dk93fF6KBMCRY4HTwpJ
	rau2QvLQpJtaBgk3YXVIWxKEfilpf41O4nvY=
X-Received: by 2002:a17:907:72cd:b0:c55:8b99:e616 with SMTP id a640c23a62f3a-c566e4c46bfmr276686966b.37.1797431531817;
        Wed, 16 Dec 2026 06:32:11 -0800 (PST)
Received: from localhost.localdomain ([45.93.75.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eceaa7sm88310666b.58.2026.12.16.06.32.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 06:32:11 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12.y] smb: compress: fix LZ77 match length on big-endian
Date: Wed, 16 Dec 2026 15:32:10 +0100
Message-ID: <20261216143210.94149-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026121632-snowman-shortcake-89fa@gregkh>
References: <2026121632-snowman-shortcake-89fa@gregkh>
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

