Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339524;
	b=TwXZUlC+AB5jdGjrUrTykvzI0IwGizzqtcJd7TqMY4Vcco50aJvMDC+hBUkh3xReikFR
	 Cn81UvoWDaIyfj6XpJjJrCty5KQsN7u34XMiGmLAPPtx/RZlfARYAibFAht1Qxc+Oisws
	 At/JrC9jLrz21SlkyI/kIfnZCg0ZjDWV4qyq/cMUlWVcHsr1HtHVM7BLd8X2GmZzY+LUQ
	 BtnTjj9KhOtV1unLIvGlVUkTBDVjcqv3xUTvCoMllbP28S8dewsJ083/TVRXIF8Pgb9zY
	 5XoDke49xrXOb+7+/EIyZXZ4gGk52ainrTRelxxyxA+Q2ab6dPj3q0IpXdeDgwVLCrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339524;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9UMphVk1ZgzKgoB37YnJzIHXFLhTOX+/rFKi1xASKgA=;
	b=hc78ukbeB4eYJVPFF+quGmkUzzw+rgK0AFL6Jq6m33KEIjYdRdCaGSsQCRqB0xNPsF0W
	 duO4EJznwUK6cR4ieQbpiE5T5y+Td/Iv32/njLWksdHq3IRkacsVnnl+FFqb8HmXbpYYN
	 KvpRGp/8dhAaFoxvudwiyetVpcwD3DPmGKVkzLchT0fD9ZYntrUcOpVWLIw5cHCuqmKmr
	 Ah7VJO8PMdXg6C8NZU0j3W1Sn6idh+tOk8ooyeha6h0mJNR+8iqgZHp9EkYIF1cqYbvaJ
	 X444VKHn5VbMqdP7zdZ2BTZG0STf8aGzJsA1PfuUeWDBMssTZi53M2PXhM6jqssomUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=njNv5LX7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07778606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=njNv5LX7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F36B1F01566;
	Tue, 15 Dec 2026 12:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339523;
	bh=9UMphVk1ZgzKgoB37YnJzIHXFLhTOX+/rFKi1xASKgA=;
	h=Subject:To:Cc:From:Date;
	b=njNv5LX7Hc4KCq0dAhKLA/W8hStvpr4PjPxjHMUag4rtvj+ZbiPSQWiAK/JPCJ4S6
	 CrSbfHOBhcbTn6C8e0cZfZAY6tVSxov6EFk1MFzC3GgQg8FABCO53Nr30NJpxuRFGP
	 M0lIFmwMyKE9Ed+HZizNHObsVPCu2jFQnkHAi15E=
Subject: FAILED: patch "[PATCH] ext4: clear journal restart indication after inserting extent" failed to apply to 6.1-stable tree
To: chenyichong@uniontech.com,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:42:06 +0100
Message-ID: <2026121506-purr-freely-bccd@gregkh>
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
git cherry-pick -x 3b6aee59883c3056bb0a5e7491f9dc995bbac964
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121506-purr-freely-bccd@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3b6aee59883c3056bb0a5e7491f9dc995bbac964 Mon Sep 17 00:00:00 2001
From: Yichong Chen <chenyichong@uniontech.com>
Date: Wed, 9 Sep 2026 11:35:42 +0800
Subject: [PATCH] ext4: clear journal restart indication after inserting extent

ext4_datasem_ensure_credits() returns 1 when it successfully restarts
the transaction. finish_range() leaves that value in retval when the
subsequent ext4_ext_insert_extent() succeeds. Its callers interpret any
nonzero return as a migration failure, so they stop building the extent
tree and take the cleanup path instead of completing the migration.

Before ext4_ext_insert_extent() was changed to return a path, its integer
return value overwrote the restart indication. Restore that behavior with
PTR_ERR_OR_ZERO(), preserving insertion errors and returning zero on
success.

Fixes: f7d1331f16a8 ("ext4: get rid of ppath in ext4_ext_insert_extent()")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260909033542.3087876-1-chenyichong@uniontech.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org

diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 09931d3ba2c6..8ad1fe0a5d6a 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -53,8 +53,7 @@ static int finish_range(handle_t *handle, struct inode *inode,
 	if (retval < 0)
 		goto err_out;
 	path = ext4_ext_insert_extent(handle, inode, path, &newext, 0);
-	if (IS_ERR(path))
-		retval = PTR_ERR(path);
+	retval = PTR_ERR_OR_ZERO(path);
 err_out:
 	up_write((&EXT4_I(inode)->i_data_sem));
 	ext4_free_ext_path(path);

