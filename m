Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339534;
	b=JlMygnfrvsdjngtkSwefnvxs1ArWMlVjDlNWUDsrmXbJhW0yhTUI//0tagAVGe4tdxKB
	 k7bkVZxVx4s7Quen/Zybko6M0x7Ey4XHxmhtVkMRxbjEBJ9c7hq4oIylTS8pu/FwQWkMW
	 eC6r15Flr69XxEAVjagyHeJuPdcOdJ80u3gAPmn5yWBd45T6k67bplEHQyHw5+lnd1zQk
	 bi8jEbRuObvIJKvEQNqcktBVHxoTwlxWCauWNPTwV/U7HsJTbfRpGRWRaUvpC42+JS+EM
	 7RzqITK5fHnCLIZUwduKgB6jGQcCqvy0Js94+tgO3D2jsYfvlJHPOFSEwOoAy29KIwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339534;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xRmN3jjizJpU17ENQzFdkK9k1KtnwvDr/6L+mjY48fg=;
	b=L98EeBPwSvZhfx8648UWP4KkSBSFsJregLckfNNbdawlH1l680CfL4U2CaNro96Fnx+f
	 6Yd+y3X3BJYfiGnW723mUJKxidktf6gvNvXjVMPBLg8cnmpNbWz+o95V2cnWwj9LCccKn
	 0vgAILO5QaZkEuhE5V4rrHUDweONfz8d38+D+lNrpcriUwb6DY8Lgtl5YjrNPGgmgyhCA
	 9QUxuVJHDNolvzCiDESWOexdUDuQTJsuEDAO2nZU+8bMIjynWZx8o3mSnPlN882WpHBsY
	 Fhtw9jKIB5uK3h4JOuDCvJVdrZt8TH5pPhqZ1zZcjMZj3nzqMoOjdAl3/cjQORgz1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gayUKIog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ED1606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gayUKIog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F157B1F01567;
	Tue, 15 Dec 2026 12:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339533;
	bh=xRmN3jjizJpU17ENQzFdkK9k1KtnwvDr/6L+mjY48fg=;
	h=Subject:To:Cc:From:Date;
	b=gayUKIogQDuORZ34pWzf2nm+HBzrV/XXmDl4KQCWx2thHQ5YV+2vZYO/XyWGBT71Y
	 kzg2AZlDnLFhbUSEDGbbV8Ql9X7/bH3b0RqIhraXG2FxfST7vunThB4S9q2KCtSskj
	 R2S24Cx30QJ1jmxnsJg8JjXsQvRIeUte2rKOGYzc=
Subject: FAILED: patch "[PATCH] ext4: return an error when a journal block is not mapped" failed to apply to 6.1-stable tree
To: kmehltretter@gmail.com,jack@suse.cz,tytso@mit.edu,yi.zhang@huawei.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:43:22 +0100
Message-ID: <2026121522-qualify-rejoicing-c2d3@gregkh>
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
git cherry-pick -x 2cfcd9fa8734c1c526de8a17bda00db0a454e276
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-qualify-rejoicing-c2d3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

