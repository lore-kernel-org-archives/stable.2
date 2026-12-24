Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109326;
	b=u/mEoioYykieL5+zbfRYQpLB11DVrJL+p+DlTstW/FG+0IuGvlRbVR/MqMxcHNqimUj2
	 j06nQcqENZYClmNUWPNrCl3VupI1XbXufSvFCsdJRkHpfoAE8IiJ0bTCkKx6XXVzAxLEk
	 A9wllGP8DcWTEKoqSj3CeqySThfK91yacQRSPfB8n1xxWRlOnxYeOUHWryh5PymeICfoR
	 cbmhg2RMv9oeGlN75zGvGgZqSjjHu/TClp3V1qx4JVyRLAk8Q7VuU2WvtIxm0dwo1zXMm
	 YqtanmQsGiEO64kZBw5P2MyL9p0/L3lofPNvtcLZQy24iN7BI7x2hIoRdE3a9PeL4Sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109326;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=;
	b=K1w1+mear6KGlZmv8ocbPfkewE1GE50yc9LSN4aeYtDyzYSsgX3Tf3BC7w+pbY2KAUdj
	 S6PmSRvk9UI1smGujTpaaFKID8wsFHe+jg6dI8UojoQsUM9qhXe5WI48B1hkahoJEOcMz
	 Q13M/tM5J4kbj0rH3TKD6PX/BSsKpAMsLEciP8O+vEJ6YmpQVUqZao2PmJjyiSXeJTu0w
	 y7BvTS+H2r22OazBGW6vzYSelPuIAcWpE1s8fPLxo1ESHMFvEK5tcnyPIOt2c2GwMnLTH
	 UyyFghPsZycpK+z45Da7VLcucY05GtE/2okRUnZUAXOI9xJtm/vZwzfnSy6wxyVF0Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF8dIQWJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F2E606A320;
	Thu, 24 Dec 2026 10:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TF8dIQWJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109325;
	b=VSck5aUuccI7I+61EwnB37ZY+XdraJs+/Ab+INKDk25tRMQKA0o0WmRtF5FIUmezGILU
	 MpUl7BxKGQYRXQODBP5dS5eKqfQofNTrNPh0w92VVMozddWzkwzSRxyMN5a2QNGXDe6oK
	 PkipKjmuhvBIi8v+hBorvWP4IH3TGRDxKlT6xHgwPAHfA/fnRHGwfHb4gnP1NjIbkV6wE
	 p/1j4FNwJQlqBVtshCpSlYW/A+Jl6RvAzg6WeMRASfq4OyLRV3OZ//aUAxfVsiNyqPtoD
	 mD8O2axUrnFupIO9iBYc61J0lmGsfPPyRV19bVJCaKXe8GSk64dXk8b3txQxi264sOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109325;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=;
	b=NY0yr9+tC5L+wgkxZBjkxV8XGRUt52697tTfvWXj5PXTTnwP2V18nD1PN82kkevj2Vf4
	 nsvPRx2Bq1hhVgtRp96txaMZCiT7wUImi7bChNgme62QwBPrH2+dU2XeADUlCvhFd9tab
	 +7cfIdc2cvi6dyg8GyUAnketRBpS+9gapKeQ+fZuUQGVooUHuRMSgEKQ04RpTHr1XUT9g
	 7b4namlIOsS3V3RgTDPdYsnqVxFI+/SPSYoQVmrTP8GVGycJlW+NPWxpGBzpMWveMPHWF
	 L9qhiYP9zSr4QCzJnpsb3xZ9zTg+vBN9alX0NiD7eT59i5wynb0grl7U55M4BZ3pM6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4894E1F000E7;
	Thu, 24 Dec 2026 10:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109325;
	bh=uMj8CyhlkLnOtZVxJrd+nQxivseEs81ZXx94YwQpnvg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TF8dIQWJ9m0CxF1UvM0hJytwIUCXGtX/LTDtVuj6oLcPwF63mCxLjMJ9K470JWtNX
	 VWuB3vNVanOm6OfpUpm4w4i4fSozQbYl38afLvnzLgCxa+nsbUVU2qCeC8tvIz9vPh
	 bUxT6G6z9bHeKxaqkgb7wywA8tiEhqzBMz/CQgrNHMxbvzKj3y21poSY0P5pYQf8I4
	 Tnrt810oApYzYiyGZ5HGvG+h4wTfieicBymsFcRYAdqyNkh5UlH3iW1Lo9UzcPQq1B
	 sHWB807pdTtv6+olRh2TUZfuftYt7C13FzBYEleV2OGlH0izzneKxB8EUEhSEPSh7h
	 74jUzpP/vC9bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCC94574C3;
	Thu, 24 Dec 2026 10:48:44 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 19:48:45 +0900
Subject: [PATCH] f2fs: mark the device of blocks moved by move_data_block()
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
Message-Id: <20261224-f2fs-gc-mark-device-v1-1-468f612d80dd@samsung.com>
X-B4-Tracking: v=1; b=H4sIAIz4LGsC/x3MSwqAMAwA0atI1gZqlApeRVyUNqlB/NCCCNK7W
 1zO4s0LmZNyhql5IfGtWc+jRtc24Fd3REYNtYEM2Y5oQCHJGD3uLm0YqvCMI4+mN16cpQBVXol
 Fn/86L6V8cdSU6GUAAAA=
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109324; l=2028;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=RjOCCW/B2l1wCIJ/i/aK4MW6g30XWx+gLwr27CeHF8Q=;
 b=2U8uz+cgYRLzTn9MVUJzz9pASCXIfCLZJb3E1mDtJTXguULWRfRiAUo80ffjBDfyHfbesM6gv
 IxIbNNODbEbAdm41le//wIgGR8Nwo8qHzuA2PTnyD/KvgyFaklhZpsA
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

On a volume with several devices, fsync() and a checkpoint flush a
secondary device only if it is marked dirty. move_data_block(), which GC
uses for encrypted, verity, compressed and atomic files, sets no mark.

If GC moves such blocks to an unmarked device, a power cut after fsync()
or sync() can lose data that was safely on disk before.

Set the marks as do_write_block() does. fsync() with fsync_mode=strict
and the commit of an atomic write do not use the marks, so there only
sync() is fixed. fsync() also still does not wait for a write that GC
has not finished.

Fixes: 39d787bec4f7 ("f2fs: enhance multiple device flush")
Fixes: 1228b482c4ee ("f2fs: fix to flush multiple device in checkpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
Two null_blk devices with volatile caches, an encrypted file of 1,598
blocks on the first one. GC moved 960 of them to the second one. fsync()
or sync() followed 0.5 s later, then a power cut of both devices after
another second. Before, the 960 blocks read back as garbage in 6 of 6
runs. With the patch, no block was lost in 6 runs.

fstests in the default mode, with mode=lfs and with fsync_mode=strict show
no new failure. They ran with my other pending f2fs fixes applied.
---
 fs/f2fs/gc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 2d2d26eb60..6fd3d495eb 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1527,6 +1527,9 @@ static int move_data_block(struct inode *inode, block_t bidx,
 	fio.new_blkaddr = newaddr;
 	f2fs_submit_cache_write(&fio);
 
+	/* fsync() looks up the atomic file, not its COW inode */
+	f2fs_update_device_state(fio.sbi, mapping->host->i_ino, newaddr, 1);
+
 	f2fs_update_iostat(fio.sbi, NULL, FS_GC_DATA_IO,
 					F2FS_BLKSIZE(fio.sbi));
 

---
base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
change-id: 20261224-f2fs-gc-mark-device-7e7030cfa62d

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


