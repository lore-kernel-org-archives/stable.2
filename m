Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028282;
	b=4C1M+d/Fn3dWO1lN0O+pBxqbkTaKm8uWydINEtEThMaG+V2WeFCj0YklfhaKhmmh2Q/E
	 tKVxEbpvSlxsNz5N5AWSyV6ujKc1rtpXUd8K3Alv1QHdmePQdzmIX0sokyS8b8U+kp0KK
	 OBcgKGV5YuGXPsNKDQUH88IoF723bN7/5Lj36b8S8/GVxxz2a92mDqMGuyq3Wi6FR2gjF
	 fevGYd2n6kMZe8rB7JFw7ZeU/akGJY8FxZhwBDxJAPKBfh2FJfyIOFM1uNCarrGV1RQ6W
	 vZv9QhfXouqkfXbl0Ng6kLEdxX7bNM6F/FvI2rxMXeCoaTJgbwzpIH6j1CcC0x2JnNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D1NgYqRDJshVVFjpUobt0L7a3Oj3YcUjyc58dyMS+/U=;
	b=RUcUgjKOV8X+/+VbG7RlXvEt14Drsc7r31LvezQaXPjTQuUjpzVP/7xjzqpDZWt25SwU
	 hMmkh+bdyOMdiAvhd/0lcrO6SEi5GXYfGiZYjhpDZA9Q5zPcva2BZPR9WoFwi5G+D3yCJ
	 cTVxF1TNjaicRy/FxUakObMH7yygq+/efiQ3LcjzzjG5maKZUCujaafq7vb4WLkA6tq2X
	 egllJTo9Y+EpaFfm2NSWQB8/khxuQ4Eaol5gni4yHBkM/XRC9pPCUeY9WEHTq13qxPnBz
	 2iCntnBccczmcLR24xTvnf+ZgndpoVnFgViwcPbWFa8AsVRjxVtOzzrFjIbuTOUi91A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvq6oJHv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA03A606A331;
	Fri, 11 Dec 2026 22:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dvq6oJHv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028282;
	b=uVyEM2kJtf5VaQbH9UGTFR1LLN15r78EPou+Wdti1qZK62uA6flQEj0Gw4/wW0+ofPKp
	 DZkZ+g24N2p22fG+D04k2iNUm6gQPwJrsDbS5HZKl6JCMhHbR7hVghQ9s3zXd/5elF4wr
	 /2oFqziKSjCeCxkLrl3wdU8FXUwXVaMjSmxLiq/BesU/SNFof4/skvyB6pADR8y7114Y2
	 uH/yxN9h1bRJMaiw0ut6ZA7lI8eeTQSFjyWYR+p5vtCf/Dkqd4xtGpJCMFMSjaxLNT0G6
	 epOibvdcde7L+e4RKWnelVpcGb5o2oDLrGefTX0dExd3T8aBKBnThWE1O15uPDqaRCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028282;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D1NgYqRDJshVVFjpUobt0L7a3Oj3YcUjyc58dyMS+/U=;
	b=f3HrzKwu39NerziTwcKasm8Q90F21DklaN9aJPsTu4JazYvzJff9jl4SpchUY/+wjZm4
	 xmhuhcUhG8YZ/C1weW2v2S//zX+OyKJKqIHmw5mJR1ONRifOdaM+5Y8oIKrB09Ij6RkJ3
	 vcenUxs6tI5YeJVuzkoWA12KISGF57gCJJ7638NXM8R2HFJZVX70GcUzl4TCy/2gjbU53
	 Y0bzDbIDyyOjI4rIhwkb3g26td8bbdssus7cJEzzFBXOsD2lKTbIJbqZNwfH4qe8OlUIf
	 8JAUeTafzo4ZZ+4a1KyX1bseKEj7hp7oE9Q9chFI34BEaVcwKAFIP2YSXMBXtmDvKXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC3AC1F01568;
	Fri, 11 Dec 2026 22:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028282;
	bh=D1NgYqRDJshVVFjpUobt0L7a3Oj3YcUjyc58dyMS+/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dvq6oJHvLOuh6nWp9+o7f75Oji6dQRcEXP4rVXCQ8FLw2jJVIj0DrX35rV9JojKSB
	 S5wdXUFtG5adGoDafN4v/om5v1sySzcymjVQvH7gidK+Eyn52ZWI9QxQe3f4BmIpI1
	 RvuVOE2wxrHrFMeAWQ3XCZWJLvHqHcHdqzhbzDm8uTLzSZeEjhvHLSHz5G/OqLn0HO
	 +wV4Ue5cLE85ePsPe7XHjT+1+F/SegPSnPVHtCYhZehoZCEFhOkhZr/YZw//h+PCrq
	 HZKGpfLkB3KEQbW5I5SLAH1+bjHIrHaejTXfRkw5K9WnEqokklNyljtzxpKZamfexq
	 8sW2/gdeMd0wA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 347A252B53;
	Fri, 11 Dec 2026 22:31:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:31:22 +0100
Subject: [PATCH v3 4/6] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261211-b4-ntfs-compress-fix-v3-4-bb0a356aa6e2@proton.me>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2077;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=BGy8DeuwKlZZwMqTVS9NorkpibLFSP5mLOiS7LKiG4w=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZyu1xckdevPy8aa+t8NzGam63JVPNuVXjp0XbJbJ9C
 zlwiDO6o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABNZYMzIcOjb3MCQbZe7L7Qe
 zNnFu6pa5/COgi0793Bmf+h8/6fp1HqG/w47E7TX7io38OpfUMuXt04qlLEr94av4Zqi8EDN5L5
 AdgA=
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
index eef9a21ac80..1ddfcc395a4 100644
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


