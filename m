Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686805;
	b=WL5vdpkQeCzJ61dpiC/Z4EasDz0vMFoyyzjg52n10iYYiE50uia9uGcdIuC5qmUExlEe
	 Ikh/WKMJpA1nwzLVlFe+B02cuDo+bZ8bC1mbWgAKbGW9tlTdlPErHNTVgByvHXCtGKZth
	 yITDQMCrx0MXNn1DapaRSCgpbKXnldijYETaLeG+JGn2NkKo29jXz2bpIqK1uXUviovgS
	 79SOXJ2EnBpaBEOJhIwvS7uO9CLaYg+XZv8GspPOa1xb2bwZK8UukYEvgMf0BwV9PL270
	 3JJcKZNc+vLTG8DYIcLtVGyI8LF+IF5xrbrXjzy6bEuGzsYcHVoxzYgvQmTXOV1m7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686805;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LZRp1mID+X8RXkT2gEevOv63A9kz1XTPIo2Kbq6F1pQ=;
	b=aWwVb2rre9g0xdksb3TqEgkHQfUYP1uLcIytZuzwbodcY0t52wCejnk+tGuFghaoXgTU
	 g990BDzmXnvow5I4/HaT+8PKm7Ldv1fL1ivvif1pS4Exz1fG9qGbagfakbg9m54vQbrmv
	 jcxnPG9r+mnkQGg4FdIXTlhgJ68YW3KJuiG4Mkqc/KYS+8gfsMQ2b8XXn8y7PUd0MCA1M
	 2/+G60CCuocYeE8JJrAsgy2ITFgNUdl4cpigth0/xScp+u7rusGwCTunRKdaOdhuM3IxA
	 qrNRP0IV6VBrgGZqQcmSEwiL4BLNIkTJ4eWzm7mY+dcUP9DgscGfL/wg54s/SOWgaEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owQwDiyy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22A0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owQwDiyy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95441F000D9;
	Sat, 19 Dec 2026 13:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686805;
	bh=LZRp1mID+X8RXkT2gEevOv63A9kz1XTPIo2Kbq6F1pQ=;
	h=Subject:To:Cc:From:Date;
	b=owQwDiyyGC6E/wddygmAzqF/9DXXFDft7b03D3WwHbe0m/Ni0mASNS5Hxnssws8CX
	 duVkfQua1dctqxOFt9XXCIuOUqYSEyH8n3rNXcDW0h+ejRP4Mbx5kDI39Y3WaQpWcQ
	 uLTPILtoOVv7ovgDO3CDtg+KM8xINqlU1mV9gJUA=
Subject: FAILED: patch "[PATCH] ovl: do not revalidate disconnected real dentries" failed to apply to 6.6-stable tree
To: imeoer@gmail.com,amir73il@gmail.com,brauner@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:20:32 +0100
Message-ID: <2026121932-cacti-footwork-e862@gregkh>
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
git cherry-pick -x c2531939d5b959ece481f2c9f062cf53fe8a59da
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121932-cacti-footwork-e862@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c2531939d5b959ece481f2c9f062cf53fe8a59da Mon Sep 17 00:00:00 2001
From: Song Yan <imeoer@gmail.com>
Date: Sat, 5 Dec 2026 07:14:28 +0800
Subject: [PATCH] ovl: do not revalidate disconnected real dentries

When looking up a copied-up non-directory file with a lower origin
after dcache eviction (e.g. drop_caches=2), ovl_lookup() decodes
trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
stores the resulting disconnected dentry (d_parent == d, d_name == "/")
in oe->lowerstack[0].dentry.

On the next cached lookup, ovl_revalidate_real() invokes
d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
dentry, passing d's own non-directory inode as dir and "/" as name.
VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
lowerdir this fails persistently with -ESTALE: since v7.1 (commits
2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
immediately; on older kernels fuse_get_dentry() invalidates the entry
timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
-ESTALE without dropping the overlay dentry, subsequent accesses keep
failing until the overlay dentry is evicted.

Reproducer with a FUSE lowerdir (index=on ensures origin decoding is
enabled for FUSE's null s_uuid even when redirect_dir/xino are off):

  mount -t overlay ovl \
    -o lowerdir=lower,upperdir=upper,workdir=work,index=on merged
  echo copied >> merged/f
  sync && echo 2 > /proc/sys/vm/drop_caches
  stat merged/f   # ok
  cat merged/f    # ESTALE

Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
and return 1, matching VFS behavior.  The upper dentry is still
revalidated as usual, and a root or disconnected lower origin dentry
has no parent-child name binding to revalidate.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Song Yan <imeoer@gmail.com>
Link: https://patch.msgid.link/20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab1999d3..94e1d00ced48 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
 		struct inode *dir;
 		struct name_snapshot n;
 
+		/* Like the VFS, do not revalidate a root or disconnected dentry */
+		if (IS_ROOT(d))
+			return 1;
+
 		if (flags & LOOKUP_RCU) {
 			parent = READ_ONCE(d->d_parent);
 			dir = d_inode_rcu(parent);

