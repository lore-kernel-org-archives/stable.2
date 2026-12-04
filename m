Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363727;
	b=cTDXCgfDJcvz1mI/lOQSsy9zh6OYHQAi0FGMK+Db6/HhlZ//JF8o0ilmaiszQHCU8CeB
	 ISv2O5CJ5VMApCgyjy9qOnEa5sUP/4BBLOkmanGxo4t4+ZFjw7VZEAF/XeJasb7rIoWf3
	 0JCOwEs67Cf2TXC1croDJG8jBZvmYOhQ+x4/50llgMi3SlRCk9Cma5OzjkjLc9p4DS5uq
	 NGiNM30MzT0UsxxnXvu0fTedK5udEykHV6CVkJmzM/OB4TbOmmuzrPPT5ZRiw8Z5Raueo
	 svivyoR3HoP+lYtLhtNp0BVqkajcE/MzfRsvnnkIEzQe4W74r4Xsbm3/ZHHTXJtkAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
	b=Yc57Kbg/SvfNLWiK9Q7hW7ReD2oQR9FA96uLlShetsDvk1elYiLdCJ7kM3yJ/SD3KKp6
	 aRt8Locgthmmca/fzTw7sYY5J1GwEwDJGt+D064fijFUAdQAyQxleQY8VZ6MbA8CzCE+2
	 DV/UdWbjSB569bDLxDE/kLf3DwHz1lp2DRhi1kilx5BXucRR9GwuR2v9rgir6HrhfQ6Qx
	 akPqw6Hog4vbx3OxTAgWhLyxNMib9sp31It3EMAKas545e/+K5ldKhcM2Q/0psn8EhdE4
	 6j5y1p9lCQIH1/Kyn4fl4Srm1/he5WTBYIsufSf4ROgadc2v7phgzowN9PZjhsQ+JAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kntHKLUS;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBB1606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kntHKLUS
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so4411205ad.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 21:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363725; x=1796968525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
        b=kntHKLUSScsXwrH92eXGZcWeKbH7E5QZvzc+XRwm0UgyEFWNvKUrkUH1sTJKZ9YK/Y
         Mdt5UCrnMbG7rgkh290i/o6TtMZEmkXfupvo1XaBao6U3wpoRdFcihFg7438tZc5y52a
         t1VB0TosDd8YHaT9/3pFdntlpR8gTdsO5AZhu1DNGHapOIlDbQQ4YNtdYbqcvyFgFswD
         mYOlEOmLtB2Q/beZ/WsoRtxgrXqNIrMxkvOmzZqUsCsC86oQf1OkmGU95iyaKrMuefml
         y0oCmOAsCi8AYRGYvCsLw2Yc3CxHLevjtLQYHGot4hTePSgLMrFottV8dVO34Y/NAvG+
         OPpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363725; x=1796968525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2QWwhUvgp92ZhNp74xeT5Lo07vkTT37BZPF1t+a5A8=;
        b=eILE6Jn5WHjjv4wqU3ERc/SBLWvwC94E3wVRZ5GX6Ro74JGhHzuJfAshuNrgzQQFWt
         xvd41gUjJf4gotRAV/TUobJ+2agxrk9JuFr07R5JWegI4fTUdcNNTbEYAzNATLx73sRW
         L2Jjioz+ugmR4f9xIgN9Og3i0QjTXq9pbOpImqf/SwX39rzHoea9zpmETlyJAC7+1X2K
         a+lfLZ4y83mLKChsnrRKMHIlvaCU6PatdYtHjsLcS54e+/ymB0x1HjOPz1F9TahZB4PR
         G2ubjB7x3cMDswQlivJXrjV9i3Vm4f8SxXZWZc+m/pOWp7GaB7lrbDHqYvxr9iYd41/D
         mKkQ==
X-Forwarded-Encrypted: i=1; AL+hErErHxlGy0revd6VD6a31J1PHw+vbITTznaGfwVSs7NduFrzYwPDNun7kjxauamx+IFE+3WJ4Aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gFznNzd6U7uVLdPGHmmdeQQANuULzbAT3mHFBO2ikAE4ueN0W
	W2cPK/yDBZJtYdGoiogb5XAMZOGBX0b9fcG7VSSm2bpl6BKCQ72NauEz
X-Gm-Gg: AZFdTZdI91Noj9dtXl995zX+Sj1LTNLTGnA17lV6OeMbvRzxNPTwzVbdbOQyVoz6+5e
	JSsTLEcm/no+xRSPMfgOsgJwq+gDuENTy/aPMC7uX413/l+ZxCdV0IW9v/D7tf1jlfdkN4Rhliu
	7WZBFX2sidgjtn7EP0B53904X1J69OJh6pyqE7Vo0R3pZC9ixbbCEbRUwtxaTNQAM5qBebn8jER
	FyT6SridDzW+oOOizzO6wNC7kznXG8kpn9A23uRrjBxzWHh9kZP2luuDgUBegwlbWiJauV4PlXk
	FvYa8TaO+QDW8+ZbJhQkTGQnF47Fhpfuz594rFEib9sJqBxqx2Dri7anHQfJLLjeDbrqUJYW5A/
	Nt95BQvsq+N3MVSwR17n2qpulI77jX6+4zF7O+dfx3VXySG1M6exgC2rv3cAHUy4GDLoMKr6yfx
	jUSY3Z+MBxDGIRR1n3/10kduW+siWXFnxZiAKPnCyHup7brQkhCXkIYamcT2yLMOJOXkb1hpf7k
	9rmUHwfjhheR0fM/pbVQ256vK2OfQ2xdJmMXuW62Ov5Z5CTWcX0l7L+H1K2bwkRNFCrknE1+XUa
	MuGAmeJlHbkmQtyfLj4KgLlDacYU3KlS3P4yNsFEh2AftPAIVx4VUU+zyZBKCgO9/j+5vG8=
X-Received: by 2002:a17:90b:514d:b0:3ad:4a8b:c6fd with SMTP id 98e67ed59e1d1-3b5e064cab3mr775667a91.28.1796363725179;
        Thu, 03 Dec 2026 21:55:25 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:24 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 3/4] ntfs: zero hole-filled pages above initialized_size
Date: Fri,  4 Dec 2026 14:54:41 +0900
Message-ID: <20261204055442.3619912-3-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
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

The sparse, hole-filled full-page path is the only page completion path
that never calls handle_bounds_compressed_page().

The omission is exposed when cb_size < PAGE_SIZE: an earlier compression
block in the same page can fill bytes above initialized_size, and a
following sparse block then completes the page and marks it Uptodate.
With initialized_size < i_size, those bytes surface as live data instead
of zeros when the page is read back.

Call handle_bounds_compressed_page() on the sparse path as well, so
that bytes above initialized_size are zeroed before the completed page
is marked Uptodate.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index eb2538b4c713..b3fb72761c6b 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -709,6 +709,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 			page = pages[cur_page];
 			if (page) {
 				memzero_page(page, cur_ofs, PAGE_SIZE - cur_ofs);
+				handle_bounds_compressed_page(page, i_size,
+							      initialized_size);
 				SetPageUptodate(page);
 				unlock_page(page);
 				if (cur_page == xpage)
-- 
2.43.0

