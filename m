Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899135;
	b=LblE9Cl05Q8P7gfXiuv9/4j5AESeB1nsy0jouaTew925+PBmhJ7vCworEGvUIQzC3Vd7
	 sUwUbGxtDLEz4r1U3975WjR19xQqBo+e9GAw3Oi98SbzQqulW8ouiLGIK7FM+s2TQTg1k
	 5R4SeGGtpGyzMxHIftFCN47roZ4b9y4EI5OyU+mTloDiWlWUmCsPOPNDWX745dQvjuJti
	 QCvsSG4+Wua01J1AtC1hXAldU7zUj5Fef6rhOMdP8GaUJKUHu3pLgzFbGCtbndUJoEphK
	 5e0BDBb+bmdFc/vcewEaT1ogYQd5yEZsv/2JxJXDXnRS6BwQsLTR3evTrNyvDXfb6oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899135;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=PDlaiFxOD90JPLliGchyQzulUbMKKM2G8GWIyqESP+gODN+eU5yXPAL2RxzxgSyIF2aI
	 w5UmSO4o7mybLR2g5zFels7W6ZQCq9d/iVm/R3cyH1Rs25Uk0eROHJFALPu9kf4f2jbVE
	 +MvWctN2eqRvUB30Jbb4Ekn8+kuau9S36MG6CuoK8oKfjkDkHiBRbybryHTfBamLcdsib
	 LOvwykJdMH7VymHixuFvAvNjn1lExQL0o9xK+H7gjVGczPWjMUK65tZNE5ib6/AYlB3DI
	 cu8zIrDnj7W6GjDA9YaKYC7q2NF5GuwcZYPMdbORjQ7B2owYsMEuZ9e5rn7MZMrxOEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f14lj/37";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2975606A33F;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f14lj/37
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899135;
	b=meHkMJ3qHwg5k3HSM9XQfw12hHl5mlrIxTCL/h7ymWZITPgMOmSXNti6w4Z/rnOFamWA
	 FfYRwV5KFMrHwdsyZQrNQOD0OBSCb42hnfQ9sa4yYzKmLnDYe9jhcK3zjJyZ14doldqxf
	 08A5EOoqYRRIkowGBgM1SzhxmBmf/od3WHiY+J1kQ+fwBeyAFfB8P+rYcQVqHaR+WBEU+
	 6SHA/ojh0lk3OkKIGdL+W4HHbw9nBWQf1iTG0ZwLuryQuEIcNg380n77LQuYT+ardnEMO
	 k4xuZH5UhlDxz0zHJeeMNOue1CT+KQhe4Y85M1WYfnB4i+4bx1AvOjjru8/Xg1RvfHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899135;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	b=KnmnW7SBkJ0D2e4pnw6gN54KkoWrYR0/RffyFiBbWsQ5wtGM0+k5osw41dQpybzuQb+k
	 fzi8l6zX9RyEuCYgmFxwS/Sg1zuHQJkA8jluy7sJm1/3OisbRtSRL9ICVpSGYRhMNKLbr
	 cNOAxVNGcd6LiYgvwkF2ZrEhOIF+8KhWHEeNj7t5wcJDdxhnanRwM3hZkkf4Q7RW2GG2B
	 biy3VZxM6yvw3YSOvYWalqwZ8AZPyikxavX6kGB7xYiVUxKTLF7E9wdXbO28QGdvsMlTY
	 HYWdLwkOVGzaqHA0qsXxQdcRV2jK915sBxxv3ugtbE17b4LdY9PgIhVeDAxNnqWoC2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CE8A1F000DE;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899135;
	bh=SprFalO2ndvVFPCMqsrZnTtLEu1H0AuK5+RPdyOsuXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f14lj/37a9j5PyS9i6ZfaDOmIPImkhxnMgfaaLLfHKGEcKxnnixIPsZngVHwPo67s
	 uz/xCOBxxm8ge7dyt050RfnCs+PjLW441wFGoWhsWSMd9MGDXKEWozAcpjkgUXljS9
	 JEFMdc6sIZ+CmtjD2L809t8a0Q4+X5jGxKDZ8QiXOKKB1eYN5m+Arm8YOvx1gDxmSV
	 9eYADwWFpi8Mt+Ub/NhFXUJxtPmX5hQ1+igKU0lk1CBLBU/Fh77eKii5Ptshm60+nh
	 YjK3k+JxKgWVZNtvFAek6cnbZnBJkG0dIC5NcsTWIOb9X8E1BHRCQIl9Ms8cqH8KF3
	 CtWmtmMOpnxiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 140795652D;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:33 +0100
Subject: [PATCH v6 04/11] ntfs: do not consume delalloc reservations for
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-4-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2125;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zEloWFLjk/88ISIeQoVSBcFZdU7DiicnahAUfyv1Pzo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1UG+4ruRP5Ozg5/dDXR9KvaPdk7E3Q2ryopzJG5m
 KF9Xz67o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABMR/cnIcH/bsT/7zkyqzVmu
 v2TT87ycNZabdv/K+/qCcbX2bSt3LmlGhkcyLN1vvlf5iH+c/GFd8To2wdwJ56cfzGC2mTtBnW1
 ZMS8A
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


