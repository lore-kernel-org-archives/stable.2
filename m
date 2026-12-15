Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339527;
	b=r+m+LW8WKSj8SNCuc8+haj8gEdoWPkcOi1UEgrvWrrSiRiUDzvSGE4+EzIos7DKyfhsM
	 /ez/YMQKJCItafN5NdnnTvd1gg/o/li5QK2gsN8+LL/WAYghAz8UDrvMzWkkr10ycSA79
	 dCy9O7YsdPlC57tWwRO+aGBzvbaMtiHfL4AMps2iIl1WT4Yi4C7ajLkYJCr9HmMmXqUVa
	 ufIS0LBCdXTJjo4TYP1WGL3SmNsFtFaGG8+3yhjMYPQxVmCDotwPpgaeZ0n3mPtmSvy2g
	 GX2ysjhqC8Z1BUs0r99H6wswbwEPwqBU838Wug/Kx7U5g9Bx0I5PbPIpJVQuTFaTD9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339527;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ipC1IcNNHaUF19TPI/tDXo5esFjfY+Zhwr7FTJW8848=;
	b=p0bGIVm0oNGo4V6amt/BrCFnn8LmlMAqo1Coj5VlMPsOce4oY7peMP24fiIJk5k+kwVb
	 EirPYy+tOPvNjEL2VEp8BQB7PAnZH49rDAXEPaXrqgky1nQpk/2E//4hCQxmtVufFh27x
	 KLxseWEGd5zG3ByhmOvDjWjoCxbghYbwFts22rFSI2sy7AYcjPVQoMN+BTy+hVCGRuEUt
	 XJf60ELbFqi/MiZySYEsITW5IvsleJmbZo3q/QQ+6gBDXizkJj2neRLTz4uPow/8kUXdT
	 1WiHUay9bxdo9HKW97twMlyA3eNeW4YwAGMz2eFmUA0Cf9/PEpjw8NSXNeqWZfzc4NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qx2gK2Rz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2490C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qx2gK2Rz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601761F00936;
	Tue, 15 Dec 2026 12:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339527;
	bh=ipC1IcNNHaUF19TPI/tDXo5esFjfY+Zhwr7FTJW8848=;
	h=Subject:To:Cc:From:Date;
	b=Qx2gK2RzAu5mvqrzwdTIQyirQhEX7Q4niw/KGP4mh5T+FyIkLkbJITcZ+u1Wgfyv3
	 clCMDSa3/aBmmLcA3WZpQeqvrmlDTH3f6VgFmGivjrCUP0tloVL28l5KbbutRm7x1D
	 hEYhPVgKW0jsmOT7+aAPryFZuCC8VKyVMobiVfNI=
Subject: FAILED: patch "[PATCH] ext4: return an error when a journal block is not mapped" failed to apply to 6.12-stable tree
To: kmehltretter@gmail.com,jack@suse.cz,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:21 +0100
Message-ID: <2026121521-subpar-depose-0eb2@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 2cfcd9fa8734c1c526de8a17bda00db0a454e276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121521-subpar-depose-0eb2@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2cfcd9fa8734c1c526de8a17bda00db0a454e276 Mon Sep 17 00:00:00 2001
From: Karl Mehltretter <kmehltretter@gmail.com>
Date: Fri, 16 Oct 2026 12:37:26 +0200
Subject: [PATCH] ext4: return an error when a journal block is not mapped

If the internal journal inode contains a hole, ext4_map_blocks() returns
0. ext4_journal_bmap() logs "journal bmap failed" and aborts the
journal, but also returns 0 and leaves *block unchanged.

jbd2_journal_bmap() takes that as success and uses the unchanged logical
journal block number as a physical filesystem block number. Journal I/O
can then overwrite filesystem blocks outside the journal despite the
abort.

Return -EFSCORRUPTED for a hole, matching the error passed to
jbd2_journal_abort(). Keep propagating negative mapping errors.

Fixes: 62913ae96de7 ("ext4, jbd2: add an optimized bmap for the journal inode")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261016103726.98553-1-kmehltretter@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 3de309a2bdaf..81c7e8812d3d 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -6017,7 +6017,9 @@ static int ext4_journal_bmap(journal_t *journal, sector_t *block)
 		ext4_msg(journal->j_inode->i_sb, KERN_CRIT,
 			 "journal bmap failed: block %llu ret %d\n",
 			 *block, ret);
-		jbd2_journal_abort(journal, ret ? ret : -EFSCORRUPTED);
+		if (!ret)
+			ret = -EFSCORRUPTED;
+		jbd2_journal_abort(journal, ret);
 		return ret;
 	}
 	*block = map.m_pblk;

