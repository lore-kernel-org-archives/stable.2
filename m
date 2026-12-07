Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627475;
	b=HAcO19cLOSgH7JZtnv5XpLY8gIt5I6zseT1xwjmVFyV0nyygdT9+MS/U1Yvv1hMWyeFe
	 HSx+81eCSBFKe0HSelO6aczGzXvitZJ/qGn+GSwepyFuVFnupGl3w05qdZeqEhURCNfq+
	 Jz8JUcgy0fqfzJKq/Ft4RMAL4jnoFO1y9UwYBl5Uw5gwb3uUnL9MdhmNKjt1LhazMF1zu
	 klqeNPrmspRPB0vz/8mo5Buj1OwipZ8zDVEVtKlr+XQb92707PjoWgYvfaKVKW4gLo61E
	 0jPQANMPxurTOduI3J3W0vFJ5YX/nb/1X8b5m7biNxUY8mjIlpNa8mEWSNq9760sDGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qqeXMi80X9wcVetVnLFlwuBMQWveWyRVDBZcftG52hs=;
	b=NJ+p/N/c4Q/9m6DLySrICnJjuf8ZaXI0gNoaqjncWQqFyeLwDncGxEqEPhX3BthZGBBv
	 10F39Q2ZqPHDr99FKWq2oKzY/q6lCHXahynbUJEIDvAKXoNsBh8qgAY8MxelYiG0po4Ii
	 tZlXy4k9mVE8/cH7HQPvaz8HzpaUWDeCt8jQ+MRAhSe59qEcHRC8KkIRpoBMbg/w79FTH
	 xArnqJWImMawPyBabNYfpQJKMh+lLnazLdixYOO6cRt5bGypCr6aGrDLq2GDRPU6bOw9z
	 wydKkntygUPtNL9CfdGWnGCTEqj8K5z7cudvPmZEeyC2ZF6h0x5Rbmklze/KVhkQDkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ypv6dPgQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CB7606A31D;
	Mon,  7 Dec 2026 07:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ypv6dPgQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D6E1F00A07;
	Mon,  7 Dec 2026 07:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627475;
	bh=qqeXMi80X9wcVetVnLFlwuBMQWveWyRVDBZcftG52hs=;
	h=From:To:Cc:Subject:Date;
	b=Ypv6dPgQy+joGjoZcLMWGaSdwiQ2qQZnQuB7N8idwGdwYnIVpn752s0pR41iwu6L8
	 ui1kqO9q1F9881GoZiGfeNT6S/MX6OR7me8QBUPGYRpvzpGU+TecXXQ6lQocSHxlqY
	 M+PAvyZ0qPsjYD9k3vtC2aXcrUNI3lCtZB/ZCW9BrlqPGX6ROwUC9wl/YgLCn7vHvs
	 /sa49tn5YcktBNFr9dI0Le3nIKJ1O50qYACSiacAHZ5KNmgZszAmfO86kxF0BK69kk
	 t97xNdrZAoRHIXM9UB+4i35LWSQWZeU2tnAWZczMZRVFVKtnphW6p0CPETQMpW5rlE
	 SiXHqnC9kwX9g==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH] f2fs: log the inline-data inode before dropping its reference
Date: Mon,  7 Dec 2026 07:11:05 +0000
Message-ID: <20261207071104.3790955-2-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

From: Wentao Liang <vulab@iscas.ac.cn>

gc_data_segment() calls iput() and then formats inode->i_ino into the
error message.  If that was the last reference, the inode has been
evicted and the inode number is read from freed memory.

Move the message ahead of iput() so it is emitted while the inode is
still pinned.

Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA flag in inode during GC")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek-V4.1-Flash and OpenAI Codex
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Reviewed-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/gc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index efa62c733e02..eaecad5e63e8 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1743,12 +1743,12 @@ static int gc_data_segment(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
 			}
 
 			if (f2fs_has_inline_data(inode)) {
-				iput(inode);
 				set_sbi_flag(sbi, SBI_NEED_FSCK);
 				f2fs_err_ratelimited(sbi,
 					"inode %llu has both inline_data flag and "
 					"data block, nid=%u, ofs_in_node=%u",
 					inode->i_ino, dni.nid, ofs_in_node);
+				iput(inode);
 				continue;
 			}
 
-- 
2.49.0

