Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350576;
	b=zoK21OUSChA53xQsp04mlhxUElvAvwdbQ4NdCxXqCI5tFjlMKJlBeLHhHkE1fA8QoA40
	 QoWt8DvxBNSEXReRGzCbP0A5pasm/2KEdIlECCl+e659XEyfxAkdeIcL8nzFowTA6MVnl
	 vThj0k+X+jnrVcXNZuCWb2qhD7n/Gen6QfhrEj97Lbfoft2E0vGQXFryT01O5+7x8sJjQ
	 HuVNtjtIkCNNDweG4XToBRWaDWBFtLDyJbGDI150nTTJhT3SPpCcXUdyFxq+Zwe2s969P
	 EnH1V/8kHKXnWjuoxqKZxJrbys3glmJgpLfLy4Mgeyg3FVRlxFkykGRkhqI0rRx7PeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350576;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tXKpGravL8J1RB9Oa+qTc57HyszVzxoo8eOcWoshYys=;
	b=US4OlxEox4HSDgqrx67whm33uf8kr4Pmzbrunb4utOHZJZMKc9mCDZKe5x/rpk1Mny5m
	 e9ksF8x4OvJLUlezSPAaoO0RnSm6cKNSiWS6xGFsL0y4hR2hXGvirD47C9mKUbZmrDYbU
	 5Cf9VAt8E6tbMCWSycKO5rMlZt2fTL1UhfvznfGqslBDdS90nC7oUJEYLRGUG2ymUkQV6
	 ppXXOMQggrD6e1Ze24JttErBzw7buCTKPkfkHMg6sDX69VRwbcS4uJgNH4PUHyGFjGKRr
	 xosPHtNSCLi16c0k2fx/nQawaYwImOsE4UqbLPW/koAj0uUZG5Uv/7A/JaK1ATH4C5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vr1i2lxt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99E7F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vr1i2lxt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8BB1F01564;
	Tue, 15 Dec 2026 16:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350576;
	bh=tXKpGravL8J1RB9Oa+qTc57HyszVzxoo8eOcWoshYys=;
	h=Subject:To:Cc:From:Date;
	b=Vr1i2lxtMySyiIpyfHS94UHYMufzRf8DuIJXxPT84PHdNeVimDBnATbQUKUfXAUVr
	 J9S8eVhAdMfctMtT1I066Jokz99VRLHFq8l2zY8QSkOk4qPCI2y4fplhFlKb6uTWna
	 Tys8JtyLwy84KrkoYO75oEgW3vX1cWxWM3A4ONUc=
Subject: FAILED: patch "[PATCH] fuse: refuse kernel-internal files as passthrough backing" failed to apply to 6.12-stable tree
To: amir73il@gmail.com,dmnk@google.com,ljs@kernel.org,mszeredi@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:52 +0100
Message-ID: <2026121552-sixtieth-gathering-cb3a@gregkh>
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
git cherry-pick -x 22767ac8b0a55a17e2fa50ea463c2b14e78872d1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121552-sixtieth-gathering-cb3a@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

