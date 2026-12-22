Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899137;
	b=fSv2nyeiPOzvmI8IiiqoFNpIOHubcX5ufytak0ZRitFfyuFErZ5lNZPy1vWOoYPVxLgb
	 jljjpbC/CSj6daOn/yjBPIpbrreoIIMi/JjU+HckVg+/UNHxXHUbDg/PQzqnBYiCHcvYL
	 fS32so0q30OPwFAkbqI9J8wGzqVvw3xugahVed6b5hpmmc5dNBVxmZvyA3bG9YEHA2dmN
	 ca9t+My21yHEW+eCe0e6EOKBfn6OZIg3bnf0HRIZikdMp5egc2GQFT58YRuNGKmeb960o
	 n+bIMbUzoH5zXnQq3nVlnFHrAI8gkgfIxUEHjmzDKn8noCcNrTAVeTzWfmQeggb/R7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1otKmGl5t6d5DGZd4LGAuo+o15AfNvBjD/My+NefBX0=;
	b=ZduDuZZS8lBAQQOyu8fE+wksQOwaseTtwxyp3Y7J7mZIvekEbhSP3QGzEw6bfdQOnhQO
	 jTwT81zZah5SUMiZvKQr4PhoOZhBptstc5K9jBJfKywxgmb+Scqbs67Zz5Ri+hq+5qC7Y
	 ITWH6VxZy7AGUKp/AwVWNGgUwC7T+Py9Yg1+t5wqfpz4ryg9wvzAaTPnO4MejJrwFnGGe
	 FDskp1JvnpQ0A83ADXFKNpyJFDwrlPpBVutrwxA3MAoe7N5OImOQnSNAEPQiVXciR4U1N
	 r/Mu8eeCSVJzFV1wAXaFHPkHVWURAgrO2f//fb09cyY/AqVT3Z9B5v/0wmuwokmYTkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq5zK8Y3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5728E606A336;
	Tue, 22 Dec 2026 00:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zq5zK8Y3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899137;
	b=NERX1WYf7kOESDlDuKN6pYTlMUdU3GeydMBjDqvWTZyNyh3X3m7/wlhPHO46DuacVNoG
	 oMHcOhEwbFvpHupdWiAJok/bDgpwvsfwPbIeJGqPM0KBrZNWQFLVAw7zbN9sjeh2ZKtRI
	 rBy/sd/wEBqMFiDpg0psZiBsoiC5uvr6prhZ038n2J1AlYFQO530E3zirxerBnNO11sup
	 AKWUTTZYnsLYshdYqXRWwUOCoXXXVxHRjZRfj2ujByEgQ8Pvz+JHfVTcuvhRB5ODckkBn
	 s6ZII2uoAM+k+4LyRuk3McF+Ioyr8Xw5IIQPHzjm1r+kccf2EbvUsQoNi4L8JGYFyGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899137;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1otKmGl5t6d5DGZd4LGAuo+o15AfNvBjD/My+NefBX0=;
	b=M1EeDqsKGCgf+ARYE2+/VxxSPFdRrT9xyQh3TnuJkoVRY9CKp+xkL90IxyXDa18neIei
	 ldheMbDWprD6yH0s4v//NmXdyFiGHDtSk9dWdlbo9/uK8JcZFDWsUV24fmGvobJF+cJAy
	 HRPqhSaNnOMdbyS137/HOuFrzok+InS9lofd2/iC8ND3OQ01l4N5W6zpLD2SwuUBvsmOr
	 gMNOhzaO8JeyuOWBNoeti+uQ1gNKKk6bIJtrozSgVaG23XKdmi1fewxa6Yw5f7Dlv3thA
	 PTjxyh6I/0veRVSlZgRchBPZsX4oABYaxpypqd6CwOD5TxOxkxH/DJXVIJtWf+pD43A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9F551F000E4;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899137;
	bh=1otKmGl5t6d5DGZd4LGAuo+o15AfNvBjD/My+NefBX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zq5zK8Y3q4glwTdDd1UJu9F5nvD3v07FJa0kSxFpBWebgh+6cQ8QCBPWcPdJ8Mw0/
	 N5V2A6NHw30/+L6rkm6oR+qKxw6z74PMu1w2I+X/+HpFOCcxZ4J+1xreNwS2mRdz8a
	 YBBx9C7k/C2sQAkXuydpb+derHtULvhZagAB+q9H3DixUa964E45LZxQLlJVCR81ck
	 uRFHVgRU2P7Vm9oc4+TWsgl/X6M9RrMeo7KqTzSZGlwuldRpZWdtdIxzBRs0DtG9A7
	 E5UqrY78thtJ9gdUwMlLUeoZruz3n1EMCD5t190AdUl20c57xtkeMdvaNpRgjErHpm
	 dF00lxRw/6xgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79EB656543;
	Tue, 22 Dec 2026 00:25:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:39 +0100
Subject: [PATCH v6 10/11] ntfs: check that a one-cluster extent covers its
 attribute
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-10-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3725;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=LV+UFZeUM33ujW8nzX2zJq8pzKOV+ZzQiD8G+nbMcX0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw9XVx+N/2KlxX4l1P9hjdFSObWPjo/4OLbs2IZN/z
 75vZv/RUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIm4GDAyTElOf5759MP0+42q
 8z0mSklHTH6/xOjf1cUlzAtDttRZfWT4Z3hJtE55nf3Nk+aiv//vedpl0h3MKBn3oV0k4Y5vbvB
 HZgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_mapping_pairs_decompress() compares highest_vcn with the allocated
size to see whether more extents follow. It skips this when highest_vcn
is zero, and ntfs_attr_map_whole_runlist() skips its own check too. But
zero is also the highest_vcn of an extent of one cluster.

When the mapping pairs of a damaged attribute end after one cluster,
its runlist therefore looks complete, however large the allocated size
is. Code that trusts the allocated size then works past the end
of the runlist. A compressed write replaces a whole block
of 16 clusters, which leaves a run of negative length.

Treat a highest_vcn of zero like any other when the extent has one
cluster. If zero stands for a longer extent, require that the extent
covers the allocated size. Writing to such a file now fails with -EIO.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c  |  2 +-
 fs/ntfs/runlist.c | 35 ++++++++++++++++++-----------------
 2 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c7c23bbe531..362d0d32b4d 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3540,7 +3540,7 @@ int ntfs_attr_map_whole_runlist(struct ntfs_inode *ni)
 		ntfs_error(sb, "Couldn't find attribute for runlist mapping");
 		goto err_out;
 	}
-	if (not_mapped && highest_vcn && highest_vcn != last_vcn - 1) {
+	if (not_mapped && highest_vcn != last_vcn - 1) {
 		err = -EIO;
 		ntfs_error(sb,
 			"Failed to load full runlist: inode: %llu highest_vcn: 0x%llx last_vcn: 0x%llx",
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2815989a7cf..77650c2af51 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1034,30 +1034,31 @@ struct runlist_element *ntfs_mapping_pairs_decompress(const struct ntfs_volume *
 				vol->cluster_size - 1) >>
 				vol->cluster_size_bits) - 1;
 		/*
-		 * A highest_vcn of zero means this is a single extent
-		 * attribute so simply terminate the runlist with LCN_ENOENT).
+		 * A highest_vcn of zero is right for an extent of one cluster.
+		 * With any other length it is not set: then this has to be the
+		 * only extent.
 		 */
-		if (deltaxcn) {
+		if (!deltaxcn && vcn != 1) {
+			if (unlikely(vcn - 1 != max_cluster))
+				goto mpa_err;
+		} else if (deltaxcn < max_cluster) {
 			/*
 			 * If there is a difference between the highest_vcn and
 			 * the highest cluster, the runlist is either corrupt
 			 * or, more likely, there are more extents following
 			 * this one.
 			 */
-			if (deltaxcn < max_cluster) {
-				ntfs_debug("More extents to follow; deltaxcn = 0x%llx, max_cluster = 0x%llx",
-						deltaxcn, max_cluster);
-				rl[rlpos].vcn = vcn;
-				vcn += rl[rlpos].length = max_cluster -
-						deltaxcn;
-				rl[rlpos].lcn = LCN_RL_NOT_MAPPED;
-				rlpos++;
-			} else if (unlikely(deltaxcn > max_cluster)) {
-				ntfs_error(vol->sb,
-					   "Corrupt attribute. deltaxcn = 0x%llx, max_cluster = 0x%llx",
-					   deltaxcn, max_cluster);
-				goto mpa_err;
-			}
+			ntfs_debug("More extents to follow; deltaxcn = 0x%llx, max_cluster = 0x%llx",
+					deltaxcn, max_cluster);
+			rl[rlpos].vcn = vcn;
+			vcn += rl[rlpos].length = max_cluster - deltaxcn;
+			rl[rlpos].lcn = LCN_RL_NOT_MAPPED;
+			rlpos++;
+		} else if (unlikely(deltaxcn > max_cluster)) {
+			ntfs_error(vol->sb,
+				   "Corrupt attribute. deltaxcn = 0x%llx, max_cluster = 0x%llx",
+				   deltaxcn, max_cluster);
+			goto mpa_err;
 		}
 		rl[rlpos].lcn = LCN_ENOENT;
 	} else /* Not the base extent. There may be more extents to follow. */

-- 
2.56.1


