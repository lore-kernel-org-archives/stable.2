Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758453;
	b=rAKlk0l2PRIMdGKKZRMKZ7+EsFemKgttf8BU8mzrocP0BKuLB52Xn+AlirHswkJFWILw
	 MPao09MMyTcdmYD7Buos/UyaC5xHFFvO/tPZo089oE2Al4uV9Y8r2KlWZpBNEiVg1AtuS
	 SsF64WDrECPNv/5AW00ch0I9SeYXZky0ENHpZwPAy4nQ6bGcFg/1x8JryEXCpxrktQrch
	 /Cs4VXtWRhkBceLgGBJ6QVk0VzDokBeYVbsXM47dx0qdxSLPdNRoe3dvrxobARY2Afq8G
	 Ni6nrOdsDbLX312Jkxxfld2v3qy+0Behqj8sjnz4Xo344DnxPTulqSlOCkj0pH2tl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5DIrAAyTS9AdP4xr1b65zOeQGPmQlGJnLAFiJ7upY+0=;
	b=IaueMPVx12EJoH9V/0wqsdLwaq5zaJZBeZreQFa8lV+g5LQfXUpgwo+sE+v1lwh+6f8K
	 CuxNftM2ZLjo4fuP1FERznTemFF8Gu4ijW2kmU1ccUen7t0z+DrIfsneTFt5J4vztmvHv
	 TdeXTJiPWX7xXnVP8iEbMb5KCJz3Y6CXaR6/xFVcZoOalq10CVgIUD/Gdmz6tfk/rbNKZ
	 B2VjfEDh4TQ9wFFatA6hfYBT5vu3mX6zJINPlq9EUl8cPicGSo3joX9T1MzeoqWxYMZQc
	 0VqCKc9/wE5DEUQG001RN7o1V2pVPIoYBvadtgh32GqYp4IWw5QggV5YRBc6uckJeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVGSP+K3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9209606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVGSP+K3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 919771F0092B;
	Tue,  8 Dec 2026 19:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758452;
	bh=5DIrAAyTS9AdP4xr1b65zOeQGPmQlGJnLAFiJ7upY+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QVGSP+K3dgqmbT9IbjOIZKKQItgzbRKn+BzPPNiMQ9tKvzjxNYucEnRECMdwBrGTr
	 rfadYog3f06Oybskb+YkbZDk1QFwqDbkVufedq9zBNMbJU6v5rYXj1xO4Q2u2FTbfC
	 CdguoRFD1Fept1S+bOL3Ik4zouu9aieHNv77a3wgGrmFqQVRLtOvt9gc1pljQmzPAY
	 2iqno4S1wOFIgz9HEeGyi3/Bnuif0o+tE5Uuw38uzJ5tjOvYSPXang5rzqQl46tTbR
	 AsqHMkycY1TgPHW67pY+9s2QBMvAmbuQ0jl0GeCB+J0gAqCxOZNJaBsPfHP2j62PVt
	 JI/d3i7JGBmfw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ming Lei <ming.lei@redhat.com>,
	Kundan Kumar <kundan.kumar@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/5] block: fix adding folio to bio
Date: Tue,  8 Dec 2026 14:34:06 -0500
Message-ID: <20261208193352.3547890-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208193352.3547890-1-sashal@kernel.org>
References: <2026120848-retake-prize-6a37@gregkh>
 <20261208193352.3547890-1-sashal@kernel.org>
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

From: Ming Lei <ming.lei@redhat.com>

[ Upstream commit 26064d3e2b4d9a14df1072980e558c636fb023ea ]

>4GB folio is possible on some ARCHs, such as aarch64, 16GB hugepage
is supported, then 'offset' of folio can't be held in 'unsigned int',
cause warning in bio_add_folio_nofail() and IO failure.

Fix it by adjusting 'page' & trimming 'offset' so that `->bi_offset` won't
be overflow, and folio can be added to bio successfully.

Fixes: ed9832bc08db ("block: introduce folio awareness and add a bigger size from folio")
Cc: Kundan Kumar <kundan.kumar@samsung.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Christoph Hellwig <hch@lst.de>
Cc: Luis Chamberlain <mcgrof@kernel.org>
Cc: Gavin Shan <gshan@redhat.com>
Signed-off-by: Ming Lei <ming.lei@redhat.com>
Reviewed-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Link: https://lore.kernel.org/r/20250312145136.2891229-1-ming.lei@redhat.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: f6ce3d09d648 ("block: fix discard alignment for non-power-of-two granularities")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/bio.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/block/bio.c b/block/bio.c
index 14aefb1905454..addb13a7d3654 100644
--- a/block/bio.c
+++ b/block/bio.c
@@ -1119,9 +1119,10 @@ EXPORT_SYMBOL(bio_add_page);
 void bio_add_folio_nofail(struct bio *bio, struct folio *folio, size_t len,
 			  size_t off)
 {
+	unsigned long nr = off / PAGE_SIZE;
+
 	WARN_ON_ONCE(len > UINT_MAX);
-	WARN_ON_ONCE(off > UINT_MAX);
-	__bio_add_page(bio, &folio->page, len, off);
+	__bio_add_page(bio, folio_page(folio, nr), len, off % PAGE_SIZE);
 }
 
 /**
@@ -1141,9 +1142,11 @@ void bio_add_folio_nofail(struct bio *bio, struct folio *folio, size_t len,
 bool bio_add_folio(struct bio *bio, struct folio *folio, size_t len,
 		   size_t off)
 {
-	if (len > UINT_MAX || off > UINT_MAX)
+	unsigned long nr = off / PAGE_SIZE;
+
+	if (len > UINT_MAX)
 		return false;
-	return bio_add_page(bio, &folio->page, len, off) > 0;
+	return bio_add_page(bio, folio_page(folio, nr), len, off % PAGE_SIZE) > 0;
 }
 EXPORT_SYMBOL(bio_add_folio);
 
-- 
2.53.0

