Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297160;
	b=3dUWbjBAAOWD2iWusIYNfcVWxtr3THqBunSl6dBlUy1Bs9KKkZ1EEJLCrZ1MNxuMi78h
	 7sx7QybViSgiiP7uyHodjNjlKZ3xTP6qpfEqGEKw80a1xwO2Of85yCcbQfYS2UroEIAhj
	 e4vN28mGK9xWWa2N1+hPnv1ceMmtZ0hHflyR9AN2gezwJAj8U17mtCU7acT4WRs6SOq+c
	 99RhQwekLcQ5zP0VLT1QyLglv0TGBU9YR8JWutjQ0mOoSV0cGjiSZ4cKwinlgGqG1KIlo
	 50EzYmh7B22HFZigJUcBZ7P5rhLp99Z+iadnYk5tJ4ULVRk5SZwOgzpl15x+A0cYkMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=hnBLsx55oiVlGT7Ivs+WKm12oshkrvkvCFHodyuJk61LI3jUbFb91rxf0Gln1J8RSU1y
	 Dk9o76jtofzXjRKQ1wZeLrmDeMVxDqmgvMV7c1/7xuo07cFQIR6V/yN2pRuSbSJsiVUIc
	 2ZI/pzBmQafCYC9Y/9bXZv1cjHz13Xn7Jgjw129wZdsSOUt7BsBbd1yMPapMgozEtpd0K
	 +kXMy366oNbwhGcQESeJXllRzF2Uc8Rl+T+aAK+0jxgD+UPQbHo/knLAGXIh7GSE9WBsL
	 3gSJdEsGY8MLl2xqQd6N2VJy1VtVVPzxOMHQDHpsI4PH/VeqROIcHp9dixA9AaSfpRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3dKpFc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7956E606A31D;
	Tue, 15 Dec 2026 01:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3dKpFc+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297160;
	b=tQRcc4kvrjC5w1mt9c505VSk5Y3bSqLf2n+FuG5/1H10J72GaXiNpDnzODW/YLZwHg1L
	 oduT5FIhxjGjkbIMIF1pkyVGvcSLZtn1avdepmQX5+G1XlHdMAFDxkWjfHaoDODL+mC0O
	 62w+41lOaSYhrlE60Shdl0exdmDtHhyHyzWi2NrP1oAilh6oWYdjXU9Jy+noabDZ0qRGp
	 v/957RjaGuAqj08VdC7+M4caTN6ofHsgJiAvxKmgnNhs8lyJEXI0TCU04wv18srHMCSK/
	 AwOnCsmubs6P4XaqrnbT0i84k3rutGFFrqyd8ApAlXgu4nrV8M+x8Uz/gLt2Rkh55XQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=uU6D02+oyo4Lf3wFfxPs3hq2s+8tCml7fJlew261azaCHzJf6z79biU6qx4bYAxwk0jv
	 kpEvHoynMdJCcYdKvwXOFjJEG9cIUxWRxcczrY3EQwrwhZEvDcKPmbSo+3FYhA0CMxMQ5
	 bEPen7QHAEinHIGwu5dgvoAhj6tSCXNB56PxtAqR6XJzf5T1MSWs3gtzTU87Cproj+GMa
	 WmPuhnuEwz+a2hVH7qiowzUiovuusRxGw+UP42uLuSBdujsSiUxIYkEqO9KLzVAFyoK/Q
	 hVaN1KCWWF1l8ia7AyTxcQSk+40BZay4otMSrJZTmDSlls3S1WlbAb3RXu/HsbHyckA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CA8F1F0156A;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297160;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P3dKpFc+3ANqXqTItBtSd1P5lEl8yiGaFPKDdmrCW3IKEp1kDsfOZL1iEnSGFN8nR
	 A7/b40AnmG+O6rB3KVeOeLElok7Vg2bdwKe7Gcyd2v2f02SLLffaICma7sZrA/We9j
	 17iL6wz0GMlxvxwFN6NoZ50ZvW5u3eyzyV3nRxcbzQpGoVARmre7Mk/3No0cvvv8Ov
	 RZv11wNVW/vRq9jcdiUm6dk47d9s8ferDc0H/FerRSx/YRBMojcQe9tgBLl2DrIOFQ
	 308YUJ5HGuj29Xxm15RCQKHs52pnp6mxVHlu+L7mwLsAeQ4woQn0nhGER3RFP3KDEe
	 9KRqWJzBR8urg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACB7753E7F;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:38 +0100
Subject: [PATCH v4 4/8] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-4-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2125;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zEloWFLjk/88ISIeQoVSBcFZdU7DiicnahAUfyv1Pzo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSwWWX+Px5t6nbz3aI9U7cTjd7U4umUEL3qFqT4Wm
 zSVr5yho5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABM5pMPwm33fU7ust7wKjP5J
 kxucNYIsisMllkxc/qG3sU3o9uykiwy/WSr/MjzZcGS5+6W4zWuknk2R54g7fMaLyWYJt+bBwFW
 VbAA=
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
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 080bfd5e111..b0483b1311c 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1366,9 +1366,13 @@ static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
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


