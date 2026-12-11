Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011556;
	b=t9+L+kaFErNzO9raCNY3rXSJTotrHqBcNF1WKQOjZuKhcTFewo3J4c+UO0tczRXYP6kB
	 SrFlZ89MCzVlMZZqeeQmgIr2YsjPZ8W+sb/teswpUs2OZwuVE06LoMPBlN0r9VsEDu0jV
	 sMpZAtZXyId3i6SL8sp5qeZSzi8Ufn1ra7Q96Rns24A0cWEmT033SCviB1Pvn2LGGSrkY
	 6GR77B4xaUBnAlCfeUOsO8zvnxG9YU6j+b3SOBUSn0hGUm1rTtufBXhzwMPTAYNQvckNZ
	 OATE5JNaglVlmWGgkAwTLWZW6HrczaJCQygP1b3oX1SLZAiN2FY8l5azlXcJRgeJvLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011556;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u4m5ILLN4XM/xbNYOARdRTi/9izuUtaJAHkiJlOL4qc=;
	b=nKoE7p45pW8QEEZG86ipD1+VI2pbd9rYJsAs2ogcjEi3NUj4dK6rfiCZCmkRMk7hPZaD
	 xMJ4/qVk66EAKSaB7xo6l1uPNQuxUxsqgPqqZMM8Y27j10LZpR/aBkL1kxtx6vGWsDRdq
	 BAVmUThA1hJBG2V5frhml2hPmzbYQ8etk6bNDLoUMk6QMVUmZHEZvpC18J1FqZqjGzmeo
	 XfD+YsKOmohf9PDpfEnnBUVmc9XriByyTMYNOVXGMuWdIUBJn5C4qZs0ipPeQ9GuUQW2r
	 hmSgofKnrvfnbraOKzHS+e7QwArUgs9MA+nTnwqRInKOBrkSiwNRd/p2EqrZQ4wR5mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEzgULTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE61760A261B;
	Fri, 11 Dec 2026 17:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEzgULTW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797011556;
	b=P07WJfgyV8gAyRvgcWi0M3ahdTur08Rtdf7Q4g3ia1T/0ZmCaWSRNKoPvHz+DsyiO5jJ
	 5Tj3COFf3ZQRVDD0reHPTxekHX55VY8Qyd0qKfVtVbn7y3c4IFBdQN6Qppo4u4jSI1yLn
	 hDjeJdgyHlxbHP0xWUZeII57jY74n16GlnOLcP9mCAeDBPncDjBN8khPGqw9X3VK9ovRL
	 etytWtPmX415/VMc49dLBAx9RCBmA7p45AomPa9icNgWLelLH/KPV0J7gpTsdNfDNX5rW
	 /jLl7sp96xQgEAPZrWs7kWwmURv/ha6WqoDU54+g6hNQsXqQ8dNA0KbtO6MjEvCyFcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797011556;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u4m5ILLN4XM/xbNYOARdRTi/9izuUtaJAHkiJlOL4qc=;
	b=ktjpAkGb4gj7Fsro0lnx0CQZ6vsaFfQIp6UjENma6Sql+bGpTChgTj1p1Bb1vH7IUt6D
	 EmObEMPSkJ4F+sU6ZtXv+4CvHLVUVmWtKJWXQyAZPCdwP9l3Z252fcG0J2H1GH5fjqtAk
	 NqgfjrVCsi1AxnH4sfyYHlWqW3wbYyhXwWlLE6lU1bbhtTValAGmXjW0sIRL2q9K7Jm+b
	 dU1MR/Oj3zV+Vu4ndPLiD7AvrOK44WdltlMD4dchyNnuJY7kAP1LQtQvXAEL/MuGFwWnP
	 2K8rkcOy+0gUTN87/wTH4fcs3ReuJDGNNBpgbHdv+uz75DF5hexpSbSh1gn41DG7k/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D18B71F01566;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797011556;
	bh=u4m5ILLN4XM/xbNYOARdRTi/9izuUtaJAHkiJlOL4qc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gEzgULTWbZuiGoUOtsXoB9MK0GpIFYKFJY6h/8puCNyxWpagSa/DNzJGEb8Xlu7wH
	 r1mLbDZVAqL6EZeTi+vvJwqtMyR+D2c6RDNfkYvYSwGI3gRYWJ8Kgk/7Zml98QCI4f
	 HDmud5X9LFWKiLWDhFgGSs8HKcOA9a9NlmHyBREVfeZlANLnNDkdNs1cjzD03tc6qQ
	 kuS2sMmQC+lwKKtYqMocuZcRleJo19FpI6jsiYhpDwR2ziszECIyBFFs/K808Xgr77
	 W+Zlb2g+QyLVoREjACximiGQ6UT7ykGtVcVvryWIP7npDcuxgJO6alSCu1gfbNi44a
	 Kile+K4706l/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B63652972;
	Fri, 11 Dec 2026 17:52:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 18:52:35 +0100
Subject: [PATCH v2 4/6] ntfs: do not consume delalloc reservations for
 compressed writes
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
Message-Id: <20261211-b4-ntfs-compress-fix-v2-4-58a968045aa7@proton.me>
References: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v2-0-58a968045aa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2077;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=M8feRkFe7iVY99UD+FqsibK4uwy4bLP1LYdQT5lzsaU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmwZi4QP95rdmtnWJmp4Tkpeu8zn5pUNzqcVpr6y2jBj5
 d1X7TozOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjARTR2Gf4qvvIoLHnBe3NHo
 NbGxb/7ppHoh42tl/Ze3tfIdXBwZH8vIcP1R/YkN31kV3igd4TXM1bmgMdv+VCpHf5X1/aoY06n
 d3AA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_cb_cluster_alloc() passes true for is_dealloc
to ntfs_cluster_alloc() as if the compressed write were writeback
converting a delalloc run. Writes to a compressed file never reserve
delayed allocation. They go to disk right away in ntfs_write_cb().
So the allocation skips the check of the free clusters against
vol->dirty_clusters, may take clusters that are promised to the dirty
data of other files, and then subtracts what it allocated from
vol->dirty_clusters, dropping those files' reservations. Writeback
of their data later fails with -ENOSPC and the data is lost.

Reproducer: on a 64 MiB volume, a buffered write without sync takes all
but 16 free clusters. Then 512 KiB of incompressible data is written
into a compressed file. The write succeeds, and after sync and a remount
448 KiB of the buffered data is lost with 4 KiB clusters (504 KiB with
512-byte clusters).

Pass false for is_dealloc, as other allocations without a reservation
do. The compressed write now fails with -ENOSPC when too few free
clusters are left outside the reservations.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 98c0e81930c..f9b3bbedece 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1365,9 +1365,13 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
 	if (!rlc)
 		return ERR_PTR(-ENOMEM);
 
+	/*
+	 * Compressed data is written right away and never reserved delayed
+	 * allocation: the clusters reserved for other files are not free.
+	 */
 	while (got < count) {
 		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
-					DATA_ZONE, false, true, true);
+					DATA_ZONE, false, true, false);
 		if (IS_ERR(rl)) {
 			if (n && ntfs_cluster_free_from_rl(vol, rlc))
 				ntfs_error(vol->sb, "Failed to free hot clusters.");

-- 
2.56.1


