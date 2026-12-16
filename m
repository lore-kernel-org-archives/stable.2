Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426179;
	b=Kq90mBnDcza4uW0fIuBnSGmRIihU2CiajtskyL0j4TzTL1te5ZOTEsGON12ZC91JpH5T
	 g5gH4bG9rZZbYapSA2ux0hDu6Lep3zQ3Gkc2uS6NXZ8ehdOb9pQ1HhKt59zedxVdqVBbv
	 gy3SmDXgSTeEzN3+ldPmu2oHKmYqHy6FRyFox9JzeKS99Nt031sw4Nh1k6aUJP5HSJPMz
	 riv3l7PLhBCYCpxM3s/J5W0nWjYGksQBE8KGiu48l6wScd/IpyBHpDmo5ZIVaZ4cE5rfI
	 o2rnQUe6C0Rz5Rnc6nME9fDC7OBSnCBQnpNDXZ8wSEFLB62A08ZWwI5a5xqqUCuIVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426179;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Eqv/1h0WNVs19yV8pPjGexd9FpNNVnw6lkZWWL4e+Y4=;
	b=cQn9BFaFiSK168gIQx5j26biZSaWHf0FcJ85SttuHPY0ZCwFwMTQBopkiRzdCiJpF4Z/
	 14/qg8q17gsoR3R48qo/t9w/Zgm/+X5CQTkFo/Xf2pfkPofdwl+Bj7LBEspRp7ZooPiHS
	 b4bt7TKXF5C9BgMhI6BIEEDpnmFMdrr0MRwK2yPz/NdJpudvCK8t2rOHpVbSwFr9Dmohb
	 SIRCnpgrdCegVsOfjrwLY9Qwdf5Q9HWrOhF7pblkJ8p60XXvwbQVIFDnT3g204LRTinid
	 VmaVNQIwz0ATAcspeFr0zj1vNiaho53BSrZupKywSDGKSLdTYxfsoRI3EKaN1qtnjiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxmjxPz2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A489606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxmjxPz2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576F91F01562;
	Wed, 16 Dec 2026 13:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426178;
	bh=Eqv/1h0WNVs19yV8pPjGexd9FpNNVnw6lkZWWL4e+Y4=;
	h=Subject:To:Cc:From:Date;
	b=MxmjxPz2CscLPmH1jeRvNdDjuW8yoVjTdEC9zKbL65c7oWSBzDSNAvR/ycp03gVfB
	 c91NpUmRDhhm4arYwc4kc/IOgurj3Sq/wAoYaSYEiGShdwP+YZ3AurMZzvIF0t4SX5
	 nJndwpc4vKEa9dqSOginLkvq3xkbAvPi/F/flplc=
Subject: FAILED: patch "[PATCH] smb: client: convert DFS target node name from cache charset" failed to apply to 6.12-stable tree
To: fredric.cover.lkernel@gmail.com,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 12:59:57 +0100
Message-ID: <2026121657-resale-eligibly-317e@gregkh>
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
git cherry-pick -x fa72921a0c9b1ec3d1bcf07a7003cb239a39705c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121657-resale-eligibly-317e@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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
 

