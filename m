Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339537;
	b=3i4rDUCDj5hyDr32lHuUbLSZILGOsy8YgYOlFHNT1t/rTmifJyOMzJKPzQ760TD4HdcN
	 fCOgz+srgMHyF4rpJc7KqUZEVr+ikwkBBvB/VBfZ1hIDkqmv9Gbk7l3CEstd8GzFFJ114
	 FO2vsUz1JRsqDRIMcy4RZkZIy810gMiLdRFYRZVi8lv4M0YwjCYGG3eLYzkQs0ZYYDt0Z
	 7s6w3/6KVRcOsSQMEPDbrrVoi+S+9qAq/I3oy/zLfThCEJQWKIty+uhYbR3NqM0w3Agmf
	 w8gVovivpz29B46GSw+tkcgWmNjUhUXK5WpMiBUYWT7eg7BUPykPKwRHoVtdxeHmxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339537;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=d3jyC04JBwAhAaHtR1WaUgmGssTZE5ktKBLSkFYkxYQ=;
	b=KFmTMlk0W2BBOqwbJK56OM2yJX2S2VBnz+y11DnRS39gLWbEt0Iu5bPNp9SdtGCkYwsO
	 6z69bLZ545L1Z2BWjO7to3Kencsh4IVIaJUlmpKRvQ8C8d8QJivrsMidneplvqo6gsDD7
	 NdxQ5nU5Msu+dFC1sdudlDUpC4N0bJWlCA/CsnvOXUaHOw+oyvwdiNGOkMb5rwlpFCvNw
	 caxErsSFPTIh2xG/A3jdJB3KgvyRmZhmcm/ZC70ZdqP2tmJ1lW0ijrOkPXWNYOAFP6Qa5
	 z4TabzYNoCPPZDTt4Ca65WqiWyV8VfvX5R8ZC+3Jox00zwodm4ez3Uo1O2yr+B5dTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2vebww6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1304D606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R2vebww6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF081F01567;
	Tue, 15 Dec 2026 12:58:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339536;
	bh=d3jyC04JBwAhAaHtR1WaUgmGssTZE5ktKBLSkFYkxYQ=;
	h=Subject:To:Cc:From:Date;
	b=R2vebww63HOg2fVMx2SW5B7jPElge+nG56b0Unr6/2khzq4XvZc6FzwjhjvvZa4NU
	 K1VzauYi2AU65l/AbduSqer+aN+b9UKKqAEyDlwuanGFTbixx+CLTOOvnQbWiledhW
	 D3U+kRFJsO+Xi2GwQYrx1vI9dHjmTAc8f3Qxu1IM=
Subject: FAILED: patch "[PATCH] ext4: return an error when a journal block is not mapped" failed to apply to 6.6-stable tree
To: kmehltretter@gmail.com,jack@suse.cz,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:22 +0100
Message-ID: <2026121522-rumor-showcase-c619@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 2cfcd9fa8734c1c526de8a17bda00db0a454e276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-rumor-showcase-c619@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

