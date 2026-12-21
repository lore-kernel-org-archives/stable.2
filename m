Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836558;
	b=d8HS40jr5rCIxpGkxlq9qLFSRjkCJ94SLFQQFS15SdKZUjfGas4qwBSKNacOue3d4Y+j
	 i4Qpng6TrZOzTwf4/WMeZv8JX0tEPnjVA7UtlkF1cFrQaD47SQpHKxRMkye08YzwIGVDj
	 UCfs1pi3dyRqjHJ5psKzfLW6h9/6kocEsdCzeNskOCGIqpEWTcx17FcY+UEIp1KvmeqBP
	 paFpW8xO2JjL87CGZJByeCKVhhNpdHURw0tOpfJMWkBeVFWZdZ/FVIhWIWtNVUGefOzgL
	 MKrw8i/gnBOSFZx0nGAEyxdVkNVhCWLLyXDL42KhMkQ1zn712prc17/YcVyg/pxkL+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=huatmDE+ZjiEIu/JND07LR4b+sqYp9Y8OAo3ekVTSlMSnAB92Z3wAt2YjZoSiuOa+fbt
	 TW1InCvk8o455gyDs48w3mX6KjtXnLEKagFfzoofOKyIcbMAhOD5tjBI51cHGzEeRaUxu
	 a2g2w5RXgG+A1vvhlUUFAhCTwkFzS++oXLVv7RluzpaGpNhC+xGkUvQckX1ihDvYQRkVN
	 +KMlgfzT0TakPixTF3il9eg+3hr0vpgnKxysqLCvUXVXFiDrziNxDESOvWUYSdnj+5P6Q
	 cacS+eyodXRWDZpUEJzVximqK3GaDuMk66KZykE9ymsICYQWNpebrV6ndJCurmjvLqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSSUjuDu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BA7606A33A;
	Mon, 21 Dec 2026 07:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSSUjuDu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836557;
	b=YlUJiAgbZSDnZ8oxrnTcFubeSaVKTUUCYMyq3kaUObe1L/MeEBiYuNPFNwJ++NQW3rP/
	 +KQOvWod43aYrHiDhGJQwbqXrklLV6wuZM1HfDLMo6hUfXtaExcV46axfWpovtKoDuNG3
	 ZfBaecRbz/HwokWS5UVL1qkf/QqpezPxSySrFSPpQ9PCsAMZzWXuaOLh7iP32tRD5AoG8
	 11ZOQqj3kUbLYTqNBUVXDwvd4G3rTJbDqhpxTlDuJHXFedWHaU23MQeIw+nOZFsHqPPqZ
	 LCZ6wmqwuc0zGZa6BEdY82bP+Auq6miGj7IN/I/eb1B/DM3gs0VuZHSuk+JQU3tyLKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=vXeIAUzp8Q0hM+2VA0yOBAr/RqUwi6JVQuH3fLh6EPwlI5NDomz26D6QjjwobNtBb4dc
	 Z6b3c90YkDfG5HZy5SV12h0x6jr+IQ/a9HVxGjn0APBrpnzBdcK3IX/YwLIe89B5vaCFO
	 btMcvB3/POSCtKLHx+4dcxak/4PFpeH00/4HmMrk8dLrAp1wD6ePK13jUJNzT/kcoo749
	 Y/4/P2ZVFFRQoaAIkdhFfdGCFzHq0PV+h9AeJ7SPYblEIqNYoN7r9wICJJPLQQUuG0f+l
	 0NS4LrLrqhd1NNjA+vx0w17I+X5ulJ8Z4NhSCjS7sflY4KiZ+6+yzl1xMCZOSC175fg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 322171F000DE;
	Mon, 21 Dec 2026 07:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836557;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eSSUjuDuKgbkm5BiDlC30fq5+SX/6N6uwcl/AOc0KV6F16NqgQnBSPdMb6jKpG7zW
	 6L2qxqodD+hnUSBqZISRQKA4wgBN9/KOXqG+VeTZgplIffYGBBuwimTQ3UdTNF+KUn
	 3ICoyF2L+g7Wta/c4LPLaase89QcNGiAxKdvaCAb0ODBkdo1CMHwgLTOZYOuO+9xqa
	 VA+6C1tvCperL+mQSiHgNpP0N8Pd4eO0w46lRvFBVkCvQz/VYVHLx+wX1LtOlIN9SL
	 Q3aw62leLDpBpz7Y0Lu25ip+PrVKQ+8DQcbezl+YtJC3RKlduNp5kXDwHTdp5FQmSq
	 fnnjHjDZNWNiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2B4C55F74;
	Mon, 21 Dec 2026 07:02:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:02:36 +0100
Subject: [PATCH v5 4/9] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261221-b4-ntfs-compress-fix-v5-4-517df975741c@proton.me>
References: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
In-Reply-To: <20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2125;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zEloWFLjk/88ISIeQoVSBcFZdU7DiicnahAUfyv1Pzo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN85yfZ30/Z/plYmC+Mbv4pt2rdrc6h980kDoVNG/Jv
 LqLp6KndpSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiPD8Z/lmv+rs9IObwzY8c
 Jk1vDaZo2tTcnLfv1JbPH9Y5r5NlYy1g+J+iG2yadfGO4/Md1f/XvHBawrBhtl61RP6fs+r34hL
 ePmQAAA==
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


