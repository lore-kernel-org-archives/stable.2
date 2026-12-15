Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339561;
	b=hbU/+EuHsQ9rzKi90TLs0rXr//P82XEZ+mGmEVfiLZC1mhrK6+aDzIpy8J3yONGiajfg
	 Fo0/5u8byzqdHfhsQoNbAXf+jff5TanNkuiJrj1pNgKkh0MYBSNkX3upkNZluu6v3CeX1
	 XtJeYNnyDvPQlDd5NwClZmyK4zLE8aTdeDnx/2nKyt/WAOrxAXphCgxEaa9DqONc5nOwy
	 +EjX4JAMDtKzZXeqPuTL02dCmE0Khn5e0frY3ZULaXiB+kpnrDLyAGom06jBNikUOKM8S
	 yva3wFKd5E1Tz89KS2EQNGBGLHcHewlZBs06JWQDMxuHgVWUeq41mCT/kHonsal5sSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339561;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EsWw/ovO6ofGSRSUUT5bTht/7xgIbVM1ENCyRmtYDCM=;
	b=LvDKpZ0QGzLhK02YEMLN3Zob24hSyn9zuScjLhv2yNbMNVzB9YRtQNR3EDt/3rA9bq2G
	 8icU1Brafc7YtAIckb5S8el4YpbrLM0sjraj/nVrTJmI+RxwGrWBxMtmzR0j3xCge/3bx
	 4dfU6DVzmtbDh5S/HKQDW45Q0jV9zdO9nVexFMRbyvQRRjfIpUjgqbNdIuzawfzLC9XlO
	 fvmIhI8khBHyLG/PEGB6Z3j83DFBf6XSkHNXSvv5WSe3LPcFFXFburtV7kj1gx5qy065M
	 Ob+mo1rg2Or+ky6+QQRz0Skwcc3Z1F49AgbTtLw+5Rk6OgBzt8xaKVulrG5Uzo+RhMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxL1CakZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC64E606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxL1CakZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A7F1F00936;
	Tue, 15 Dec 2026 12:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339561;
	bh=EsWw/ovO6ofGSRSUUT5bTht/7xgIbVM1ENCyRmtYDCM=;
	h=Subject:To:Cc:From:Date;
	b=bxL1CakZ3cHi+WJW440yYJqiAT3NT1PRYFxdr4ajgF8E+dpnaAUM+TuTy15obR/Oj
	 82cxHf256Wn9eqdK7TdSaqClFZ8xJZyN04zUwj+xDJxep8pq4ay/nt05+B/xxs4iON
	 gl/vD7t+q2gqEs8L33KD8g639j4oNarhnJxd7Vak=
Subject: FAILED: patch "[PATCH] ext4: fix WARNING in ext4_journalled_invalidate_folio" failed to apply to 6.1-stable tree
To: 1289151713@qq.com,farhad.alemi@berkeley.edu,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:44:45 +0100
Message-ID: <2026121545-heading-overtly-f194@gregkh>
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
git cherry-pick -x 263f338d312a7a57ce50591142e743e5782c628f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121545-heading-overtly-f194@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 263f338d312a7a57ce50591142e743e5782c628f Mon Sep 17 00:00:00 2001
From: shuo chen <1289151713@qq.com>
Date: Tue, 15 Sep 2026 00:41:44 +0800
Subject: [PATCH] ext4: fix WARNING in ext4_journalled_invalidate_folio

Call the ext4_wait_for_tail_page_commit() helper before
ext4_truncate_failed_write() from ext4_journalled_write_end(),
which avoids invalidating the folio while it is being committed.

Closes: https://lore.kernel.org/linux-ext4/CA+0ovCgxFN3TLpdS_O_Z48sARuQ-WR-JLDCqQWEmd9ELtkzddA@mail.gmail.com/T/
Suggested-by: Jan Kara <jack@suse.cz>
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: shuo chen <1289151713@qq.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/tencent_87F5A404ED65B0B1349C60E830C485716705@qq.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index f3c3e6d03f52..6cfd22874b1f 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -57,6 +57,7 @@ static void ext4_journalled_zero_new_buffers(handle_t *handle,
 					    struct inode *inode,
 					    struct folio *folio,
 					    unsigned from, unsigned to);
+static void ext4_wait_for_tail_page_commit(struct inode *inode);
 
 static __u32 ext4_inode_csum(struct inode *inode, struct ext4_inode *raw,
 			      struct ext4_inode_info *ei)
@@ -1723,6 +1724,7 @@ static int ext4_journalled_write_end(const struct kiocb *iocb,
 	if (!ret)
 		ret = ret2;
 	if (pos + len > inode->i_size && !verity) {
+		ext4_wait_for_tail_page_commit(inode);
 		ext4_truncate_failed_write(inode);
 		/*
 		 * If truncate failed early the inode might still be

