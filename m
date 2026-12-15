Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338408;
	b=zAmqReVeJBKPJsghpYe63dQk33wkPbi2sxyBCOaB8k87c6negjZmdbW8/OIAloAo8mvx
	 HC3W6YRbUKe2j53ZykZCBjyHdVXDRtX2N+NAa/4YdVTwme/F5TuNXJS5uu9/HKZ4kDj/P
	 69x5JY8w33YBTGQug5gjsrwOwQ4aTw5N7znshwnrDx1P885BM96gp2FWzigffYb1qnZjp
	 0xzhksr6ZRwq05iZ1EA6J4k8TA/DfcYwKXWKLmziFtihCnn42D9ZqfQ+faZPKNtAiCT3V
	 3LeUDu63+aiPaSLGOVFnm0HxjauBL06RMitMyMYzS8iLQU1H8t8W3+72Xt530+QNa/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338408;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IF/xC/MzLxRywRToh65Bv6M+14puk8/wfFU+hLo5sWc=;
	b=XTh6uHOhNOSfWMo/Ts39xDyAgUXQwoYB8JX3RWyppl5iGdCpEcUuHINtcOSL7/4hi44C
	 tUwU+/Kq0T8KH/N9lhb7YWQuAmm5ZVkxpUwjMmZS1/nFiC/zDWRNkztaocnVu7EEjQHzl
	 OlixEqT1IJKTQSrRU5+G8rpci8yfc/p6Y6VUPvZmASJRU6HVkReJprnQUScSyH9j1Yn4d
	 J2E8J8Wz8ky7koZZiDGh6eM6yI2UUIORX7jQ73xMZuZKsqQyRUoMCk1trqq30J3DbWARl
	 hQ5gULjuf8dP9Zx4Nc4qg//BaVz6gTeDR4v1z3aA5zqdaCyBpX6dfrqMSdDI19SV48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KaQxFn+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132F1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KaQxFn+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5891F01564;
	Tue, 15 Dec 2026 12:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797338407;
	bh=IF/xC/MzLxRywRToh65Bv6M+14puk8/wfFU+hLo5sWc=;
	h=Subject:To:Cc:From:Date;
	b=KaQxFn+IOMbCFg1hRcx0rqZasGw5zuLIOI3XANNJfREzKxlAkbwVT5gZHnLxFWvph
	 y3HGX3LoF1Mnn+XD9R7UZ1360V0hw00synaX9IZix5NvHuA3MD0Rl02bIh46Y6fdj6
	 bUDllkfYu30OKEjxsdojrpY8KvWCEx5LZrruN8XQ=
Subject: FAILED: patch "[PATCH] ext4: don't cache unzeroed blocks as written after a failed" failed to apply to 6.1-stable tree
To: daejun7.park@samsung.com,jack@suse.cz,ojaswin@linux.ibm.com,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:33:20 +0100
Message-ID: <2026121520-guy-doubling-046f@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 79906e00636e7e7831489e9c6a53dad1ec7a3399
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121520-guy-doubling-046f@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 79906e00636e7e7831489e9c6a53dad1ec7a3399 Mon Sep 17 00:00:00 2001
From: Daejun Park <daejun7.park@samsung.com>
Date: Thu, 8 Oct 2026 10:25:36 +0900
Subject: [PATCH] ext4: don't cache unzeroed blocks as written after a failed
 zeroout

ext4_ext_convert_to_initialized() may zero out the blocks before and
after the range being written and convert them to written together with
it, instead of splitting them off the unwritten extent. If
ext4_ext_zeroout() fails for one side, it falls back to splitting the
extent, so the blocks on that side stay unwritten in the extent tree.
But zero_ex1 or zero_ex2 keeps its length, and ext4_zeroout_es() still
inserts those blocks into the extent status tree as written.

Until that entry goes away, a read of those blocks returns whatever was
on the disk before the extent was allocated. A write to them is mapped
from the cache and goes in place without converting the extent, so its
data would read back as zeroes once the entry is dropped. To reproduce
on 4 KiB blocks with -o nodelalloc: fallocate 32 KiB, map the last seven
blocks of that extent to dm-error, write the first block, restore the
mapping and read the second block. It returns the old disk contents
instead of zeroes.

Clear the length of an extent that could not be zeroed out, so that
ext4_zeroout_es() skips it, as the comment at the out label intends.

Fixes: 308c57ccf431 ("ext4: if zeroout fails fall back to splitting the extent node")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20261008-ext4-fc-zeroout-v2-1-55cab1e24fa3@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 453c4492805c..c8fb68bbbf74 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3755,8 +3755,10 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 				ext4_ext_pblock(ex) + split_map.m_lblk +
 				split_map.m_len - ee_block);
 			err = ext4_ext_zeroout(inode, &zero_ex1);
-			if (err)
+			if (err) {
+				zero_ex1.ee_len = 0;
 				goto fallback;
+			}
 			split_map.m_len = *allocated;
 		}
 		if (split_map.m_lblk - ee_block + split_map.m_len <
@@ -3769,8 +3771,10 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 				ext4_ext_store_pblock(&zero_ex2,
 						      ext4_ext_pblock(ex));
 				err = ext4_ext_zeroout(inode, &zero_ex2);
-				if (err)
+				if (err) {
+					zero_ex2.ee_len = 0;
 					goto fallback;
+				}
 			}
 
 			split_map.m_len += split_map.m_lblk - ee_block;

