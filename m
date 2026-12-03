Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275833;
	b=DkoBvyNRNL+r75tun4DOpSoiyLpBBiEJ/LRpFZv2R+x3Cgzc7Pk8t62vL+TBf+C4CPZC
	 Hvuu2DdENxfBgjpP5zhoT65/yjT3JeLWj4ma4VtN79/2Kl9vwMNyP6StxlG239ibG11eL
	 5CsAv2Z7GwR+aYODtvclW173WX8EfJ3sprRSTd0aWa50wHU+tvzfSXOcTgLHdaaAuMK7V
	 kc36zVgP5Njpqd8N9SymTMu9PlMKi/sN4XDTJzKvkE5hjcxUop1dYCLo0kBfT2SSSqxiQ
	 ncI8yUnfIigX13KZCmDvN83JEB3OlupswBKNaAi5JJoS76gUq4Fl72KtSUCTc7nbUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
	b=Yg30PI+8/c1xYEIzP/ROTG8cW2CDidorUZsAf1XPVcYY3PuyFOyFLXKo+1oDcrUPgvAi
	 7gH7P2o+hj8Ju6auR/zUtUa2bj5rXS1WTBxB9T651ivx3YQfuvrs84vdc7Rm5bppatJIe
	 39s93Tvz7SUlmuX9zsmgPKQCNjbRC74KWyqLSekNkVFucJ8C9LJYko/uff+5xrQfU6rp1
	 9Oo5lZ156rhr4kJKyROSwq5YpKXF++BUYIJXy/xlKfd/1UUAuQeWHzrstlYHu5WPzXbYn
	 PvzBSXMevpkaKSi2s/DgYHwGhmpQh0nKcOTIMM62d6VbjFLO1F+wDWmp1cMj+Q2Uu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUUdG4aH;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A04606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUUdG4aH
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02ee04378so108129915ad.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 21:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275832; x=1796880632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
        b=fUUdG4aHP6hb1A7e4unW+clEaKabHuR3qiCAromLhLliSl42CrkmZCSztnp+y8WXbR
         pp/gIGBX+7gioHoVTTZ0KgJsWQhPECVU+q3fS+JRYpjflV7y+wJ9YIbzc3tepbIctwFd
         37ThkVo0CsMNbqwyCn5sBEQ9Y7XbT4rNtFACkgZWw0WmcZTe6lnpyDRkAN8Od/kJhK37
         aVUyJ1MPE2Bn1JgmRBmvpfznF4i539t3B/Chsp/fEMs4/qXKtiGuLNfzV1vJKZVN/BE+
         2x3teEc6x3xFwZ5tkFADblbFR32aJuuKrLKzrph+19yHsnbBtH4OGp8ivNLZMGEUAZFd
         KP2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275832; x=1796880632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
        b=Pxx8Qq29eOkxohgjheXSojTEC5q+gULEjdB9vX2VjSr9f3TtOsIH/7gB/5G3ZTNf5R
         jHCzgATkx8dAkPwHVEPvjHKiexKC+/WTIxI+4KUJmmbDZ7MaMH8Jkf2MFjuPrLGvmJB7
         TzYEj2bzxcfh7Bkb6Z/F1MQHOn4v6BsTfR81/LG9xfRe1KfkMXlXwVXKSjZhwJyCxHPT
         ux8TNjYfv4NJ5yqewpRVkj77Aw17s2pBNBC5ecf+fqmdHnDmR0PTEip6pWS43NV3EvGT
         Z1l1RzTu+2gGrAFPQ9xNPRWdUFqKbfEaCrayqu16/PsnPuR4wKPJQG31KPyHIgO4/Viz
         z0lg==
X-Forwarded-Encrypted: i=1; AL+hErGMxiJoZGrOO6OpcRjHzc6K5Tu8xEflKuvYozVFdfVygBqjaEVTiV7qWlCQaTkSCKdFysDLM5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T6J9ySpOLeesW5Vlh6xaLw3k+2F3PQEPJJsB3HCFmAux8dTxj
	BKU0RcGxYkQlrOa5NjkHKgoKcT6oLNAaCRkaeD9KO8eOHiZJ1sw7Mii9EBi1wQw5
X-Gm-Gg: AZFdTZd3L3HjAzQkzLGSzs9WTAwFwUsUoSzggq/YV6jVx4OC8nhWjU7l8qo7OGyfNw6
	KJnJkDPObT9ypb1Chze2FzYmsuf3b/l42mokSOGX6PAfkroBFWnFAqRVEXgZ8GFqTussKHy2UN7
	WsyABc0YmHvLulW654Vz01XnWqksA47IyjdahOq6BJAKoGqi4KAZWUIwVsw1RsWnjVn2c+0bAqi
	X5ULhEEoG1NU9368/GHuO0NVAGYZghS7b5WIDi+cImUoDVv6Se1+zl679pFWQ+mp+lW+bY37PV5
	xvZxV+STohFIRM+MbsPye4ea5UAGfxb/7aM1wSKr9BdIAcOfRgXRuHRCkSnjZ+7UvVpKDadoXzb
	1vAH4N3C8Dw11Ut1H/vcCxSCdYeUj0AOaIIcQrb5audVYgtwgi8zjmZBBQqLZkVA7gxaB/EAFjm
	MLuS0ZFUPzkz8ihHO+dbxR0TZfBbwq9qL08gknXk/Q7BGnkhfrhC+rDxvkUymqH0zlLenGDOROY
	VCoAmPrjD51R6rjaC6GRKFTwOYnToWaQwV6LeqpJaNyVhVOXJdoBxggNeRAv1aWWtHCL417gOE9
	V8G95hn56Ca4snkmp/H1GBF01s52J7kMQf0=
X-Received: by 2002:a17:902:ec8a:b0:2e7:4a2f:68e6 with SMTP id d9443c01a7336-2f03f2160bbmr498560335ad.39.1796275832537;
        Wed, 02 Dec 2026 21:30:32 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm205731015ad.34.2026.12.02.21.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:30:31 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ntfs: bound LZNT1 input to the bytes actually filled
Date: Thu,  3 Dec 2026 14:30:07 +0900
Message-ID: <20261203053010.1836576-1-hyc.lee@gmail.com>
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
Content-Transfer-Encoding: 8bit

The decompressor is handed the full cb_size although only the filled
data plus the two-byte terminator is valid, so a corrupted sub-block
length can make it consume stale bytes from the shared compression
buffer into the page cache. Bound the input to the bytes actually
filled, including the terminator when present.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index c7c520d31c53..d08abde85f58 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -477,6 +477,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 	struct runlist_element *rl;
 	unsigned long flags;
 	u8 *cb, *cb_pos, *cb_end;
+	u32 cb_filled;
 	unsigned long offset, index = folio->index;
 	u32 cb_size = ni->itype.compressed.block_size;
 	u64 cb_size_mask = cb_size - 1UL;
@@ -670,6 +671,11 @@ int ntfs_read_compressed_block(struct folio *folio)
 	if (cb_pos + 2 <= cb + cb_size)
 		*(u16 *)cb_pos = 0;
 
+	/* Valid input is only the filled data plus the terminator, if any. */
+	cb_filled = cb_pos - cb;
+	if (cb_pos + 2 <= cb + cb_size)
+		cb_filled += 2;
+
 	/* Reset cb_pos back to the beginning. */
 	cb_pos = cb;
 
@@ -782,7 +788,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Found compressed compression block.");
 		err = ntfs_lznt1_codec_ops.decompress_pages(pages, completed_pages, &cur_page,
 				&cur_ofs, cb_max_page, cb_max_ofs, xpage,
-				&xpage_done, cb_pos, cb_size - (cb_pos - cb),
+				&xpage_done, cb_pos, cb_filled,
 				i_size, initialized_size);
 		/*
 		 * We can sleep from now on, lock already dropped by
-- 
2.43.0

