Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425609;
	b=P/BXPns4y5E4PzJfzk0yPN0Kyf4SIVKrhA4rzpe/ylNt2Pre7H236UCQBKiXlBv7hWVG
	 cBj94U5Z+XXSZdP42x25jgKqRBXfkdSrWrDu3dTmsaLIqmbFYTi3NAVOdMDnjzhCqGwqH
	 MR3MIe7hIe8VH5q9mF0x6xhpVuvvhT4JtyVY2wE4IxXmccECvFH1DXjek2z7OiD8onztZ
	 vPmjr36zU6wcVnuumQ/Km/P5Z4nPWdhq0ADGEkubZ3C16Av4il9/FmC1v48427zsUZ7hn
	 82ncjsFcBKZQ490nJi+Vr0jG8u6sP9f9BKS7lip9siucVG7W3h+LBCHRPyQnfs3sT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425609;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hx7wo1GE3zekRj84pBvVPD4qsWHiy8cwWa2SZL5yZfI=;
	b=R67Y4beqqR6804SzrBHnzbEc9OG8Xp+AoSu49Qw1D/NskUYubfX+1ela79++wbiuGhca
	 rqagsxdr3aLa042Sizk/cuF2p5MUwpFLneJjS6oBOckdB9R3rQUbm8mInbeKW3dBeT+US
	 m50XSh7IFUiKrJW7K16fuf1IxssEVPuVeGhmKxYfoPm635pmrCT41wxRZ3cdONq0vI8wT
	 5vLx3CyRFkT4FG1Xx4CGCPCFd3+f+ssTgK2jP7Fsgky+3C3eFCG2HEJV23Lq64iO4IIjv
	 Hcuei3C8MWvkMVZuRtdB3y2ba2AsikY0M4to9jAgu8ZOsSRIoqiJGZxvOkoE+AejSSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wraMQvMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA2C606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wraMQvMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10EF1F01562;
	Wed, 16 Dec 2026 12:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425609;
	bh=hx7wo1GE3zekRj84pBvVPD4qsWHiy8cwWa2SZL5yZfI=;
	h=Subject:To:Cc:From:Date;
	b=wraMQvMgbTM0PxC3UIclf9TUb52Ir5Fbpk1+Y8FauzPvt8UA3i1coZXHbpaq6m46b
	 4ybvq7xc7/K0tHa1WkYXvGxEIrkHA4vpNFmUwD2Rd2eo2GXPlndSEHqLXb0W8c6HaY
	 WOquQ0xW+676osTCo1bgiXCtwzdINysD9AkvrSUA=
Subject: FAILED: patch "[PATCH] smb: client: convert DFS target node name from cache charset" failed to apply to 6.1-stable tree
To: fredric.cover.lkernel@gmail.com,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:07:56 +0100
Message-ID: <2026121656-delirious-lustily-e6b1@gregkh>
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
git cherry-pick -x fa72921a0c9b1ec3d1bcf07a7003cb239a39705c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121656-delirious-lustily-e6b1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fa72921a0c9b1ec3d1bcf07a7003cb239a39705c Mon Sep 17 00:00:00 2001
From: Fredric Cover <fredric.cover.lkernel@gmail.com>
Date: Sun, 22 Nov 2026 04:58:40 +0000
Subject: [PATCH] smb: client: convert DFS target node name from cache charset
 on mount

parse_dfs_target() converts @path_consumed to the mount charset using
dfs_consumed_to_local(), but @ref->node_name from the DFS referral cache
is still encoded in UTF-8 (cache_cp).

In dfs_parse_target_referral(), passing @ref->node_name directly to
cifs_build_devname() and smb3_parse_devname() copies UTF-8 bytes into
ctx->UNC and ctx->prepath (and mixes encodings when @prepath from
@full_path is also non-empty). On mounts using a non-UTF-8 iocharset
such as iso8859-1, subsequent path checks re-encode these strings to
UTF-16LE using local_nls, corrupting non-ASCII characters on the wire
and causing initial mount to fail with -ENOENT.

Convert @ref->node_name from cache_cp to ctx->local_nls with
dfs_cache_local_path() before building the device name so ctx->UNC and
ctx->prepath stay in the mount charset.

Tested against Samba with iocharset=iso8859-1 and iocharset=utf8 for
both DFS link referrals with a non-ASCII target subpath and mounts with
an additional non-ASCII prepath, including reconnects.

Fixes: c870a8e70e68 ("cifs: handle different charsets in dfs cache")
Cc: stable@vger.kernel.org
Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>

diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index ee1503d0217d..f5d867ab623a 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -23,9 +23,10 @@
 int dfs_parse_target_referral(const char *full_path, const struct dfs_info3_param *ref,
 			      struct smb3_fs_context *ctx)
 {
-	int rc;
 	const char *prepath = NULL;
+	char *node_name = NULL;
 	char *path;
+	int rc;
 
 	if (!full_path || !*full_path || !ref || !ctx)
 		return -EINVAL;
@@ -40,7 +41,12 @@ int dfs_parse_target_referral(const char *full_path, const struct dfs_info3_para
 			prepath++;
 	}
 
-	path = cifs_build_devname(ref->node_name, prepath);
+	node_name = dfs_cache_local_path(ref->node_name, ctx->local_nls);
+	if (IS_ERR(node_name))
+		return PTR_ERR(node_name);
+
+	path = cifs_build_devname(node_name, prepath);
+	kfree(node_name);
 	if (IS_ERR(path))
 		return PTR_ERR(path);
 

