Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063229;
	b=YY06N1cEzITL+slkxZsCReojbxbITl38FfKKTAtHrq92zaji/lB9lnWdIHmkZP5NJkAf
	 aWq4WJSs2HclEkHG0y7ndJFz68yky1uOilXlzlLSS6K2E/LbwO4CPyLfmU0O+3W52rjjW
	 aahjnlq0Va46hLKWx4WVK0pcdmSfpgwfXTPdlRGFlb8sX8yHwV+ca67E82xgTwTrQEscu
	 0cK7VdhqryElRgoadz9n0zJTXTvgXCb/v83GJVOyPYs1n4JaCWW7bhOuIIwTK2fa4tC7e
	 UdlQhvV31iu0RjhIpE3b+MrfQmDGKZlO3YzUm2icY5GAoJpALWYzPHmJMc13cHhNcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
	b=lgVJ8AKt2b7Y0YloGwPzsWNVsOYpbryk7LqBg8ThnAxf/A+wuWPIA4cpXP0xJ2NrtghT
	 tzfQPXPD8m8R8nrmK9hIyuvzgbohywDCgZcu/7vJ0osCkGLrfSX56mpCIgiQ5UGPpd0fB
	 qQsdfR/ZqveCFLB5GmgBoiInKMJQj+G97OI68Xq3Ut2Wjh+ixA09yzIK85ltGWDl2EVOt
	 vL2x8XiSdGscFUkKMCJIRZkwMElGy77f6uwO8duaUjaBoTl3h3j9k1s8ViBJ70ymZAnXH
	 TcXloUOXNoAd0B7PvQVftTkniOMA6oCJIbMpEBGcGJkKmH4txS5NKuc4EQEybMOiVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b="X/8JgMsd";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C9CA606A32C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C9CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=X/8JgMsd
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492690dd5daso8437638f8f.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063228; x=1796668028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=X/8JgMsdo2U1bNUC63Y1RxyIm+YJTLyYLevW0UMCtJvd6bQaZoPPbFnbuW3a6HG/p4
         IRsVuJmSgI+TO8wgenMjO3Er7ZGfFqHr23SeI2gQFikO4+VMiSy6tE1dolCwdkEnMore
         j8V92DDZv5NjdesptvnqPXXBLtyVyl+6mVaDwvkwv1C8qpvypy41JwzxFCa13Bjzoaot
         QtwAU+IVBlM7DNmtCD9Xms4Ar1M0q9c2IhaC/O5QFaHwWsy5wLL86tu2M1J1tXPWKBnJ
         bP56iybcVJ4mRkc/t9354b71ZlBU80S/ScBIIdqNGFTXq4vN4GRj9Xg9BHQb12KZd9nE
         GSGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063228; x=1796668028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=Vo2vxa2u1u7wIxOAdzJ02Ca4CNHPkiT6Am1ucLj6klAf4l4VB/OvbOOoIjdKuyGZmo
         Tp+s+GD96qAGjzZHCIRI1A8XcABmwdzV3E7s+WPEUNZWHd8Ntcyyz4spc+VY3o/CNpI+
         8ZIvSyrX5Hg5u7FkUn+LNJ89W3TEvYiDjwZkvtFDZgJxJzp2Tw/i2wdDPBMJd1GY6z4z
         7mbvZ1KzsaD6xshJfFsfTb0UZcNtUFKmFZu9I1C3xBP84xq41CpSf8Aj0B2d4yGwJ94o
         SmqUXBYrp4PrK5n5Bnvz6onsMa4YnFpO4Ac+PFJVj0LDsC8jW5dOW23hSHpp6CjNASjC
         qH1w==
X-Forwarded-Encrypted: i=1; AL+hErHJEZv7m7nmejLN8UVkyeWAMGiigTx8C1WzMk6hohaQE+l3v0efvwwjDDvxKqI0N6O7cBq3W+A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6pEg2WMaB9808dw77Rw59b8q6hTD6UCxQ3qaP+5BiwbTzlVh8
	WflDPBhb41gSsaWbk1aBXLL1+W0DyddeWCD6JtIYwGr8LQw5gCryYJOjH6SZambH0fQ=
X-Gm-Gg: AZFdTZcr4Eth2urXX/RtJrm0pweqjqjjSldiD+l4a54kV+Q8C96OI8jjWQZ1qP4Ibqr
	04Jbn0/RhccvWBV7RltcuYgCUYvDmFa9G1ywL3uBa0ILyuN54vYvWvU01LWgye8WzpFMK4+Zc0a
	as6o6ZU1OZqisX6p34KDwC84yBWtG46PCcz8N4m6Pf7Q/gcetFIZNq76oFdzF4GjEHk6ykbEmch
	CLcpo5h5Af6KFeKcN6ec6TFWPp9YKyj/LUfbOyelxo+6Emg9dxL/SNVKiwCI53eOlMJjthsgxej
	1s19nG3AqFtFCBnIo6LLTtkhXSgaiueI6HXiKDpk0gC4FoHXjn7Y+hoDNF7ISYpBJLo1KcK4jvL
	M3aY711nzi4HRHNRVHuWT2LudraGdvGCfUF9lc8ounTLfjvcyro/U2rHm61ZjJ/eXnHg5uJO0nm
	zgFg9zwjamhWcxbp+yYcxgaMzXtaRTNcDZ8p0FItcla8TnapFQP2g5McUeZKCv3ECS/TpK57929
	49bCIH/VIilrYdXuvV0m+udPLTmGi0+HYZk+pWZYA8SoPBBaCh4J2ydjNt34UKBvQAPvFZaGBU2
	C5vUV4R/BYC28ohnmf5sPStCUbU=
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr54153575f8f.27.1796063227702;
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 1/3] dm persistent data: put back the reference a failed shadow dropped
Date: Mon, 30 Nov 2026 19:27:01 +0100
Message-ID: <20261130182704.2728591-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

__shadow_block() drops the original block's reference before it reads
the block, and every error return after that leaves the caller pointing
at a block the space map has given away. The block allocated for the
copy is lost on those same paths.

metadata_ll_commit() shows what the dropped reference costs. It stores
the new block in ll->bitmap_root only when the shadow succeeds, so a
failed read leaves the space map's index root at a block whose count
has already reached zero. Every commit after that shadows the same
block, fails to decrement it, and fails:

  device-mapper: space map common: unable to decrement block
  device-mapper: era: metadata_commit: pre commit failed

The metadata never recovers. dm-era reports "era Error" and fails the
writes it was tracking, which takes the workload's filesystem
read-only. A read of a metadata block can fail for a transient reason,
and one failure is enough to get here.

Take the reference back where the shadow fails and release the copy's
block, the way dm_tm_new_block() above already does.

The decrement of the original stays where it was. Moving it past the
copy would hold the copy's write lock across dm_sm_dec_block(), which
starts by shadowing a bitmap block of its own and so takes two more
locks, and the targets size their dm-bufio reserve for the peak
without them: commit 490ae017f54e ("dm thin metadata:
THIN_MAX_CONCURRENT_LOCKS should be 6") set thin's budget to exactly
what rebalance3() reaches today.

Fixes: 3241b1d3e0aa ("dm: add persistent data library")
Cc: stable@vger.kernel.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/persistent-data/dm-transaction-manager.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/md/persistent-data/dm-transaction-manager.c b/drivers/md/persistent-data/dm-transaction-manager.c
index 7401add01d12..90d0a95d940c 100644
--- a/drivers/md/persistent-data/dm-transaction-manager.c
+++ b/drivers/md/persistent-data/dm-transaction-manager.c
@@ -299,11 +299,11 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 
 	r = dm_sm_dec_block(tm->sm, orig);
 	if (r < 0)
-		return r;
+		goto out_free_new;
 
 	r = dm_bm_read_lock(tm->bm, orig, v, &orig_block);
 	if (r < 0)
-		return r;
+		goto out_inc_orig;
 
 	/*
 	 * It would be tempting to use dm_bm_unlock_move here, but some
@@ -315,13 +315,20 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 	r = dm_bm_write_lock_zero(tm->bm, new, v, result);
 	if (r) {
 		dm_bm_unlock(orig_block);
-		return r;
+		goto out_inc_orig;
 	}
 
 	memcpy(dm_block_data(*result), dm_block_data(orig_block),
 	       dm_bm_block_size(tm->bm));
 
 	dm_bm_unlock(orig_block);
+	return 0;
+
+out_inc_orig:
+	/* The caller goes on using orig when the shadow fails. */
+	dm_sm_inc_block(tm->sm, orig);
+out_free_new:
+	dm_sm_dec_block(tm->sm, new);
 	return r;
 }
 
-- 
2.55.0

