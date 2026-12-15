Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339530;
	b=Nywtl8Wxu/VxMJ+ffgstl+LYIEosszTHbwpHCygzjCyCCLJ1++elhasmHs2aXapMu332
	 6etOm0p6OPAvrG+eFuwIuV/2GPynBcOnwxrl4ivk3XiHPPnQZF9LWQD/u8zasEx6+5Yh/
	 QEqrNj3qs6jHM/F8qbIEXWaJtM3xVT0fehsjgpWBZOY3bWyPZUcg1cmItjNH2KTSz84KX
	 Vh4CJywksXMhKYzcymdu7CIvQgnXhi9riNMS/It/dPEQ2PkJNxYb/WBXsZzYCANIS11FE
	 Y+mI7VSrRweEu1uDnHLgeebgHsXAuHmmkkYPHfhfQjMQKnYtiXv9Yk7wDThaWgLsOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339530;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jfZJqj9atRdOsMGJng3ERL3ZoVUpvfEuLtrMMci5wE8=;
	b=PjsEMV9aDvd7qKp/s00v1igOttan3HcRoQtH8i6In4q0fwm3TPKw9IPETnxnjW9xFDdB
	 xprRfDW6hRcMm1lpnrEWNfwtfaz/lFKTFsubgEcJ7O5lPSdzg5LF5twEUtJoq9Z+Enelb
	 CP768MNV3IVgcPbwkM+oY/Jz+9k8wbtbdXnzKu7K5CO+KWsAjBv0rBO5il4aTRH8LAewS
	 /nAmZpRlFJjKO/dflXimJELAvo2R2OpZ49CTbIOwhT62gQGboejUW7HmjxF/HMziuRK9b
	 9wddImWLy8BV1O8iG+oZEZZUO39CmsUprfUtdZUbJlo385sLIkKE9dOSqXm+MOk55sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l0IT9oi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C598606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l0IT9oi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB541F01564;
	Tue, 15 Dec 2026 12:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339530;
	bh=jfZJqj9atRdOsMGJng3ERL3ZoVUpvfEuLtrMMci5wE8=;
	h=Subject:To:Cc:From:Date;
	b=l0IT9oi661FSKtTvFCpSDlz7Kr+dlXJyLMvgrfjrpFvpR99zXio6u8coOkSgLc+aH
	 Zg4XvaAbPaLoWuh1sGbKuXliWn+18t/uSu+Sph5HgdQk1Wf7TSAS3vVXtaKFz2jBZB
	 WZqQmEdt1+LPSKxqEzkB4Zoo0XSz1fktOUHNJbu8=
Subject: FAILED: patch "[PATCH] ext4: return an error when a journal block is not mapped" failed to apply to 6.18-stable tree
To: kmehltretter@gmail.com,jack@suse.cz,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:21 +0100
Message-ID: <2026121521-pulsate-unreached-34fb@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 2cfcd9fa8734c1c526de8a17bda00db0a454e276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121521-pulsate-unreached-34fb@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

