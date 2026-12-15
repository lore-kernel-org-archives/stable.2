Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350579;
	b=Qt6jwu1Wf8B0gClhJOV0H0KViGqFR/8BXMaPd48HEPC8SXTvJnYMnNbGTfeoUudcLW+c
	 JA//f3RwbumkrkKP10AmgqxrcDdAiob9CdHi1LI8PSAg/7a3Yl6zwuA7oPk0OW9nFGT47
	 vHGk45Ohr+TMvcPAnGBWpOKOnJt6LL6sB37HDRN0Mwq9HqVW52stsymuSIq1F1LL2dQLD
	 6JC6r6C0bRLBabd0SM6Mj0n6PlGC6XYV9PDg2kkUtAdxhp7kKa+rNTSrnzqgUv4VxOhov
	 ZL/2US66PQqq+Th9l3z1kJSCEd5mH1G9LdqYcs8otsQqAtEFmmEeWIzdQ52eCVXgNkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350579;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n7/54hD1qdTt9wvBUkLzxUlPKVyrjmXyWicYh//ialI=;
	b=ZLXAqtJvQuCF9wfSaobDtjl32azJp2uFzyQHJ5+cuVM2FWH3a+/PVjdIQ2lE/+54RG8G
	 mbuPt+iO76nN1Mf26yFLArvMr4NhaeWHZ6h69buKiItAdv9GphXBkM2hVXlRMHLNtocAc
	 iV5YAXvLro8m2UJjs5K92cMG8Tj0mDab2BVVTxlSSxBq1mbDvNXxkhqI+ETIu/eZB6tAD
	 G4x1z25Y4XXmR+pgzSOT7+deV3iQZujjXsijir1yNJ8vkO441PqIFwPceynx/ubmhkfWJ
	 1318hUxKcXQvphAIOXm9WUhburgPARC9p6i5qO871FG4WmJX6SgsthUaHwAAVut7Piw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrr9E29k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7346D606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rrr9E29k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B43331F01564;
	Tue, 15 Dec 2026 16:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350579;
	bh=n7/54hD1qdTt9wvBUkLzxUlPKVyrjmXyWicYh//ialI=;
	h=Subject:To:Cc:From:Date;
	b=rrr9E29k4dxI74x9Sh9rd5MI99Rx+Zd3NaHLz0LlJ7Y4Bm4bbxYDlGYWWihGuiKwz
	 H6UfPhmc3vIcjkpotiGLxB69jFOd4i27A+axnwr/YKxC3ksIuo9A2WeOdNUyyfeNl8
	 3i1FOuBiVERjL+gjoR7ki6L1SSAQuU/hB1n9InDw=
Subject: FAILED: patch "[PATCH] fuse: refuse kernel-internal files as passthrough backing" failed to apply to 6.18-stable tree
To: amir73il@gmail.com,dmnk@google.com,ljs@kernel.org,mszeredi@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:49:52 +0100
Message-ID: <2026121551-pushy-breeching-a085@gregkh>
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
git cherry-pick -x 22767ac8b0a55a17e2fa50ea463c2b14e78872d1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121551-pushy-breeching-a085@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

