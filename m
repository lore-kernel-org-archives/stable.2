Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558685;
	b=fTPlLDgB12rhqGIgM1ZTkz4EQyATBrqXR9XO3D2jOYEVtNU14W+xnwnhM8Nua5HHviCQ
	 6A3GVrGB536rGBm0dbBGzpnj3g0TGWOZWiaTzv1q1WW4ZhxSP8BkgoZopROR2a1TGdWml
	 H02ZXhxFLMbHbg7ohDIDHCnQpQJNygeJ+d93QvaP6G8piVLBV5ABZ/6cg0AjxsDaJ9Mrq
	 Nq//Af0EP544RWCJ8hXw5+olHsIYw3iO2jfXIst974BfMoJ/OhUrgtLgjp3HRm14cdpkF
	 C4B4vlW/+u3n2J/sFY/WbULrcPzHuoVnMWca2nGvBlW3aCnLvI6dPUp09u8M8MWCCBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
	b=DQDFgvJ4c6jSVTuA4suZQ11Q5c3fjEZuUkxM/sr8xkRnhc//JcQHshg33nPohDVwy7x5
	 9qLv5g6f2/VLnzKLn1dPNFIEqKhqazBTz/ne+sqlWcL4RNux1R/wHqrg1ykiUt4y00NG+
	 n6IQxHaHUCH1KO8TmVTLiZP6J4bfbqK8284Q7HSfE0i0R714Ek1xyzcM3gH25TWA3mwwh
	 aUnHBkAdAkmysSjjrkSpVdCcyX0Q6ywbdfZQYkzk/LgPueWkGw2WAJO4VxwW73ERB2Mw2
	 kfxeI6B0dBPcMkh7ZyJoJZOesoSp4zgAIy8XixUvqsjg4DQcJcvYatF85DFq1uzzhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KtGa/dtt";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BBA606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 12:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtGa/dtt
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so988376b3a.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 04:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558684; x=1797163484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=KtGa/dttcfZ5YSBP3gMn0FTZOtAq2ioeKBUY+hZjH7ZafN/J/gvZvdKXKW0egGDBp4
         ySHRUdxyJDHtyAsA84WZiM6q9zNclVO3p2LixBMznjVJkWE+oe2or4Ypo0xq0VfrNShS
         /xYH4kltZfF59zTPwcRi7HcGTsuUpxqGEeasv+xwNlFuU1WXQe9d+bo7wkhuMa+Y6rsV
         51u3MTjdqt9IuO9+x4e8UVJZ7IzaZj5ZZKROV9ENdeX3yuUSzuWg55pvfkr7Op/scO9f
         c1Nx3raGzGLk69mQUJMkIH3XNuf0BJU1BPhpcySg7cEC7J3MzL0ziG6xW3PewYEwOiSo
         EEDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558684; x=1797163484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=am2D+onAOhJpCqw/lXeGNDQOnYCkSWs/uC/6o7Xh3kS7EIsDW85NktKO6jwCBzSZHy
         BwTQlwv7AcsbVEGjsDFT3VQa/psJKCn9lQKkEny2e6duZtAp9yO7hVJXvBbXTdNRsfOT
         CrIHIWd9WM3FymYPwQCf2ln3QC1Z97yaqii88TRSC75iCyFtPxH+G3vNZB2UzHZfG9SV
         DvLpLuifw1rHIq6muXT1mfiM/lt3ij5gnnlCX2es7QKgbp5hctmehx1UKQLWty4l/8Wq
         f2S5uP9X2qoamdAqevgYfdy5qtAUblR8N2luT1218PT8MAKjD1UIQAb+LhuiEX9Jx/VX
         DMpg==
X-Forwarded-Encrypted: i=1; AL+hErGUtMQ9iz0MVjgleSINYpSa0my3EUUyOzc88GOYxv1WIDRjAmbm9cFjv00ilXd6P85Cqkd6dJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/DxzxLw54zBCJPMe3/ojqTXw1j/zpogWR0RNHAFtzhdKcM2Al
	WI0VapPAQiDEiq0qzgBVzRoSDay4CIf8F+3kogioFLr2l9zEnO9Exhfa
X-Gm-Gg: AZFdTZfjwKkcABnMBGDhRiP4lJciPoq0ATyrhLY6Q2HF1ZPyBuiH2iG50qgptKYKMiP
	xJp0BYlPbg0hiVa0dsuXgHAU2W/JzAt48no9V4pG7CXsGJQQA3sPZPXRlSvuhYW2nBXhD3tFTEY
	eypi1rwuOULcUrPt+XpX/eVYxw6zcMlmKfvCvv4DmSumQi3YVU2dbWFTEyPyJkCa90wqtrdYLGK
	7DcF7r8CZsvDTkoX7rLPvV8x4X83rj978vDvnlOJDSTWXwA0C7iaZ9TvIEFT0Moa8PeS/YOn253
	fSciikPBngLrDKmlQmI9QZouyK1jBbyXKoExan7Xn2yRdNb1NfL4oJZKVU03/BbZW81S1Ak84d6
	Z8kKRSEFOZ1rhScnZbadQaVe0CriSx0wrsw36kNwBYrYz/m0MjAl8qU6t/X5Gp2p2VYAwIyirIH
	tWOWak4qcNN49hpJDGnUM18xRz0rwK/7KmWj8ZjUrLAMtvuCRSx0vqLhC8tIwP9HaPoSjgvBh1a
	woq8l7lOL49XxVlR42OOm0CCy5qN1puOgTZZTQtLaxNih5o34jUab4rKyFmlm5xGChMfn64cliY
	zcOzi7XJGOx9abkk4mNLJr+gOk3W4vhvHA5bplQHDg==
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b5e067af39mr6837667a91.39.1796558683954;
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm4726463a91.2.2026.12.06.04.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: David Teigland <teigland@redhat.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: free loaded journal descriptors when gfs2_jindex_hold() fails
Date: Sun,  6 Dec 2026 20:04:36 +0800
Message-ID: <20261206120436.487394-1-r772577952@gmail.com>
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

GFS2 caches inode metadata in per-glock address spaces whose glocks
hold raw pointers back to struct gfs2_sbd (sdp), so every glock address
space must be torn down before free_sbd() frees sdp.  During mount,
init_journal() assumes gfs2_jindex_hold() leaves nothing on
sd_jindex_list on error:

	error = gfs2_jindex_hold(sdp, &ji_gh);
	if (error) {
		fs_err(sdp, "can't read journal index: %d\n", error);
		goto fail;
	}

gfs2_jindex_hold() loops over "journal0", "journal1", ... in jindex,
looking up each inode via gfs2_lookupi() and appending a struct
gfs2_jdesc to sdp->sd_jindex_list.  If an earlier journal succeeds and
caches a metadata folio while a later journal fails lookup (e.g. -EIO),
gfs2_jindex_hold() returns an error with the earlier entry still queued.

Jumping to fail skips fail_jindex and gfs2_jindex_free(sdp), leaving
the loaded journal inode, its glock address space, and its cached
metadata folio alive past gfs2_fill_super()'s free_sbd(sdp) call.

When memory reclaim later evicts that folio, gfs2_release_folio()
recovers the freed sdp via gfs2_mapping2sbd() and calls
spin_lock(&sdp->sd_log_lock), causing a slab-use-after-free read (3168
bytes into kmalloc-8k).  Triggering this requires mounting a crafted
GFS2 image (CAP_SYS_ADMIN) followed by memory reclaim.

Jump to fail_jindex on gfs2_jindex_hold() error in init_journal() and
remove the now-unused fail label, so gfs2_jindex_free(sdp) releases any
already-loaded journal descriptors and their glock address spaces before
free_sbd().

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Closes: https://lore.kernel.org/lkml/CANypQFYTi2tsHRJX2i=KMvSXy29ow5v9xj90cB3a5B-Jd5bygg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..cb1b8ab65bb8 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -713,7 +713,7 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	error = gfs2_jindex_hold(sdp, &ji_gh);
 	if (error) {
 		fs_err(sdp, "can't read journal index: %d\n", error);
-		goto fail;
+		goto fail_jindex;
 	}
 
 	error = -EUSERS;
@@ -826,7 +826,6 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	gfs2_jindex_free(sdp);
 	if (gfs2_holder_initialized(&ji_gh))
 		gfs2_glock_dq_uninit(&ji_gh);
-fail:
 	iput(sdp->sd_jindex);
 	return error;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

