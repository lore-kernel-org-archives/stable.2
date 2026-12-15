Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350573;
	b=MXCv4v8LVpQoR3ZpKhVlDAqdi4Ckuog/vJ3nG3s7j5OuMvmplEaZFpbZzkTvAapJ5oSu
	 35EaH48roA7H/Jr+WZQGzv6sUw/qlY/7rEgzaRw60FXI38YduW5IOOvpnb+52a1onekN/
	 EmCjqbtUHNRW8b9tFcg6w9MMIY+AL8Bud3Y2SukkTreLC+49glKJsY1cpUTXBh79nGSIv
	 vfKuOSOLPuvIM5cBlgZddZ8UJ3KkhUdbuyGlXEXQmgXfFYw0X3S+xMumHvu6IZR3KhDeZ
	 k6sWyDrz10se8CQ3XP3y6lR+SZ+20GF/bFLsC2H08idGbj1HCmnsWbLbgALJyPbcMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350573;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5dTBf2ULkck9lHk8WOJYgwxwRnG+9uVgvOI7vwRQryU=;
	b=c2u7Fy8kVNqKneC3bg8mJ2AjkiM7qV8ASIAoAnVmp7y/3UbSbeNT8Uvf6UCH20RCJzRY
	 DTsGQfX8O8468CnH+Ux3YTQGavHhE/Sv5igpzcNcHbGDl0nZU4kTeWBI9oEomycgiB8ho
	 7P4AOF2moN64WvOdd9h4xBuoRuZR4JDNC34uXZhEfJRYzY/RSsRClteQKboUrrqXsHc/k
	 wVllBRDR/LlkCL0SX5bZyiXtnOY/PF/omv/KcZUI/3z8YCotO3uI5zz67J9UVBOt9A9J6
	 +4on30op7l/6alw0W0LTrzZK8h3C4JOOAWNlccEuNrkHFbstb472dF+igYjRCFKSG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ktvsHt/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A2A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ktvsHt/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E4A1F00936;
	Tue, 15 Dec 2026 16:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350573;
	bh=5dTBf2ULkck9lHk8WOJYgwxwRnG+9uVgvOI7vwRQryU=;
	h=Subject:To:Cc:From:Date;
	b=ktvsHt/dcWyuq89CPmCgIzsCCcqA6MolxTo6G0LS0XoIh5wZFXig3d/travCqldzm
	 Mxp4ETia4AFKdmlE/pNzlHlAjlgadNSD8Wcd3PddFZb/DN/qIh3QyjE8RVlHjevqB/
	 TT2DhicMpwYI3/WRAR9/fXRh0qhccxWRGPl9c1pM=
Subject: FAILED: patch "[PATCH] fuse: refuse kernel-internal files as passthrough backing" failed to apply to 7.3-stable tree
To: amir73il@gmail.com,dmnk@google.com,ljs@kernel.org,mszeredi@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:51 +0100
Message-ID: <2026121551-carless-whimsical-1dab@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 22767ac8b0a55a17e2fa50ea463c2b14e78872d1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121551-carless-whimsical-1dab@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 22767ac8b0a55a17e2fa50ea463c2b14e78872d1 Mon Sep 17 00:00:00 2001
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:55:00 +0100
Subject: [PATCH] fuse: refuse kernel-internal files as passthrough backing
 files

The fuse server can register a regular file on a filesystem that only the
kernel mounts, such as a memfd, as a backing file. Such files were never
meant to be passthrough backing files, and some come with semantics of
their own, such as memfd seals, which passthrough does not respect.

Refuse files on filesystems mounted with SB_KERNMOUNT, as is done for
files on pseudo filesystems.

A fuse server that wants to keep the data of its backing files in memory
can create them with O_TMPFILE on a tmpfs that it mounts. Such files
cannot be sealed.

Reported-by: Dominik Maier <dmnk@google.com>
Closes: https://lore.kernel.org/linux-fsdevel/20261203020416.3569911-1-dmnk@google.com/
Fixes: 44350256ab94 ("fuse: implement ioctls to manage backing files")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Tested-by: Dominik Maier <dmnk@google.com>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

diff --git a/fs/fuse/backing.c b/fs/fuse/backing.c
index db2a093752ee..4b6159d6448d 100644
--- a/fs/fuse/backing.c
+++ b/fs/fuse/backing.c
@@ -137,6 +137,9 @@ static int fuse_backing_open_file(struct fuse_conn *fc, struct fuse_backing *fb,
 	struct dax_device *daxdev;
 	int err;
 
+	if (inode->i_sb->s_flags & SB_KERNMOUNT)
+		return -EINVAL;
+
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFREG:
 		/* TODO: relax CAP_SYS_ADMIN once backing files are visible to lsof */

