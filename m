Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275846;
	b=c0FqU1wOtl1KT8foJU00B+YyVS36NjpZYNAOVFAGxbMjbB4uU3mbWBKwU8JmQxnI3jjH
	 6ghQweVuUgMcJNbg12GcpOicoFexxxx409PDC/N4y+olA68ZJPRwYZ5IdCjF7D9OUzZbN
	 urF+uuwJ0UNkqpaCQjmSqjgO7+wN8bJJ91vOnBOGiERkLnMB9ii5SSENqv3fqGaiyTw4N
	 GBkGC+N4enG/aXd4q897ilhAS/IVEUAelnzLRwOKvgB4io5DtLwoOT5FkAMKuykSLzJWp
	 PfrmYLVE5lC4lEhdljU68+DcNysYAZOBEOqvEqu9haFSpCo6fO3xJBQ0Q5/0te61IXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
	b=HLI3aIAPwvHudP8AFvgpO9DsFlpKhPXxpgsbn9cqzyEQFe/fvPhMhudCzIpRQdL+OHXd
	 Dy3GMvZw+lGuuCRsEccG4wMrIYwjV6H3UsB4Nl/wDxpQco1o+rRqgC7A20Cu8ZES6nN/0
	 GvNLZI1dwIq6CRf02F5o4dQP2wbl7dPQZ10rtzDTpxz/Z8T2GdZJ+nmL5aUHHA3z2QmAI
	 dCs3OtvB5vJNJ7G7QU+M8gjkqQKaKA75l+Myc/eZ0noDxSh7Ik6MvwugBLWLgHdbK9riL
	 saS+Gd8xBGeJ3EzVxUARU89EwNaaL6Hhv9pyobgSqUDMJNOxp5Mz/XVrberlDPErhtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1OodcvS;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F911606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F911606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1OodcvS
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso69291125ad.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 21:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275846; x=1796880646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
        b=l1OodcvSI/c6kPPBHjXT0v0dEp1ipiCIoFIgGTKmwHMxDcUuXmPigNVKgs49CxfNfb
         VGDP7PNm3nJ7oTp3MNs66NF1+WM6l5sXbeJ4oEUKt4sGMqJZZEaFVATr/FMeOVMqMX5i
         eBMOLgLOwPfNJPBoPm2hb1mQY34YBfQr4c9u4L4oXf9R9IHdvx+FbZWv8YH3bS7MaSl+
         VChrQeXLVD9k5f+gXO0myaWxcFZDZuZ21YUJHsz2bygGAsnjUYhfKLVWaummKlh4Yn5o
         hkDgRq0Zr/e1adfnea2LVs1G4+NzAqqxOt/2gmASuhT3FeUFTBGdGrSCTarxMLQQ7RRz
         ehsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275846; x=1796880646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqgm9kMd2r2H165jOta/DUXSepbp9/S7BhvdwbSrh9g=;
        b=zX9vPdMZAbva/XWSe4FptSrzrXwElY0NQT41Ye3xpGRvyAGZD4lwCrvUHfF+1E3QBS
         l7xfKGq4/pMBOzB5b6MT/GJ30xbl1DQi9NiLWjRyUhOzpeD39MVZZ2lf/VexDMucln5K
         b1VnsdBqN3QxMwjWYdsX0/g6srfkfF5kD3tFdxri0YhMOcpnOSeE8b3XSNYp2caKjEnU
         uWRIlf753r7sxGII7Xhgajh7yNty9Q5aa8ODoR4LVVPDF7Zp4B6zwyEkzbAA/XJPboDP
         0WKmmjYIMqm10SoqP9pT3tYkU5SUnq4lUkJI9mfe4TSNCWkNum+Y1QNaSq1ALDMtsRqp
         zjqA==
X-Forwarded-Encrypted: i=1; AL+hErGuxldgjertFEjEgHAwRo1CtqVnbyHnohqTksihJQXGNGJFs9aBmrCXNYhi7LUdbHY/t8KrXv8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m+jWMOppPUhWOWHkWOmVSXS8W9sYZzHJpQJs7edsAx2UCT72J
	P+M1gzhB3wVShMBwNeL1ivl5WOooEFR99j4HI2/ErRGps1c9gHJmNmjg
X-Gm-Gg: AZFdTZfcN/4AamGnWk18h+8CYVGYeAAMWUt6yFXsa6bSL0qJBcRAh0UIu3ehUZsQQa8
	C12HVM+QKWNTKv+21BAFaQKu2mHeZ5EBxJuu86EZCIeEv3FC/GzIOGjtCP6r3SDa14z4HG62zoZ
	4EE0c01cPRTs1s3qN/m3+jx5Ak/+39kFTt2rq8pSH6HlXmG89daIS9r+Hyb0DeqbUM5Lsn9rtRb
	PHrHqPhjhFNzpEDgVoIIvPurbh8DUPyS9O6C2JR32r3ekf0kshh3SE7X0781Os8McN3DuY+ZXOt
	ZKHjzhz6/tnq9+vuJ0UUdgyxSH1XCwaCNMxHkB2TExPxqRJ0n8M4udChEyYA0LrHu6jpPsyY2it
	6kUVRkOHzdYudgs3hj/jEiXuv6eDPU08w6x5mi1OY4yct76RnDe1T5Nr6fIN2a/7AMkn3HtQUM5
	qWDCVH8MBaglaPN8/caQuH9JwhlhLnY3qbxpeYzyyoC1OGPB0A88f0i4m4EEIrsw2WdUlP75ATJ
	O+XBafr63OEf3Qof6IjtPSoZ/8ZPc8SEOktNtBmaeyJEBb39TozfoSH31Ouohhq45t39uS3h9Y3
	hzRJjBRtFvTBrv50eyRiEOfffAZolWp4wWY=
X-Received: by 2002:a17:902:e74c:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f03f118b18mr427842215ad.14.1796275845640;
        Wed, 02 Dec 2026 21:30:45 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm205731015ad.34.2026.12.02.21.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:30:44 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ntfs: fix premature page completion for sub-page compression blocks
Date: Thu,  3 Dec 2026 14:30:08 +0900
Message-ID: <20261203053010.1836576-2-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053010.1836576-1-hyc.lee@gmail.com>
References: <20261203053010.1836576-1-hyc.lee@gmail.com>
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

With a compression block smaller than a page, cb_max_page is already
zero when the sparse and uncompressed paths decrement it to exclude
the partial end page, and the wrap makes the unsigned loop process
the whole page: pages are completed early or stale buffer contents
are copied into the page cache, so later blocks lose their output.
Only decrement cb_max_page when a full page precedes the partial one.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index d08abde85f58..1ebe1fe478f2 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -696,7 +696,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Found sparse compression block.");
 		/* We can sleep from now on, so we drop lock. */
 		mutex_unlock(&ntfs_cb_lock);
-		if (cb_max_ofs)
+		/* cb_max_page can already be zero when the cb is smaller than a page. */
+		if (cb_max_ofs && cb_max_page)
 			cb_max_page--;
 		for (; cur_page < cb_max_page; cur_page++) {
 			page = pages[cur_page];
@@ -734,7 +735,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 
 		ntfs_debug("Found uncompressed compression block.");
 		/* Uncompressed cb, copy it to the destination pages. */
-		if (cb_max_ofs)
+		/* See the sparse cb case above for the cb_max_page guard. */
+		if (cb_max_ofs && cb_max_page)
 			cb_max_page--;
 		/* First stage: copy data into destination pages. */
 		for (; cur_page < cb_max_page; cur_page++) {
-- 
2.43.0

