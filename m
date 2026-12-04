Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388309;
	b=MZqzxeAS2z3oKZ9R47mj+7GZyO9zAYC0MEtM/1hK7l9OQDdJO8dubg35ciKSpB5RzhYd
	 ZFZZLo7vAvGfgGPyZMo/AmLlZMJ5RKTSlVg8JmWpZU5VEXX1hCpZnTZatYqDJZU6TlhV4
	 WeNNPnnxDH9sNFHTPIoG33Hi3v50S8ceTFk/MTn6bO4Iu69CG/nSxT0MrIf0vsADftTFh
	 0n946BxgKNqFnAP8rnR3QU+cxZcX/VExuYi9PBwzqIqHTi3bLaFGcFg+c0RqOHdEpeE0+
	 RhcxGIl0iksC4f/N2jwEvVTmgjDVuoTU2ikcyM4K9OTKRMYqX+bqaZwgPqJYq+iv+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QpArOzs0J+6xVMrxsKdVO3gXk+FYNKwmZgGa5PV1LBw=;
	b=g/ckzluFDkzmVwoQax6YTwDS2N9Fo/Dd2bvBaF17tWqT5Jzu1HXiEfzV0u5qAtLDuzi4
	 oDGRjORoX/ps7aEbeoHWjoZmHnAyC3wZrqru2pL6cFyoatJeKFgARqrkwRowHxd9DFZfV
	 OCEk+lNn5STdljmQSyHgVcRL5af0cN58cUkArEKbwzdZW8eteHv3+/HT3JBBHwKC/FYQs
	 MbgnuVUQqA0Zuf6H3PfnRlt4LBxMuyFSh/xQLUII8ZumRYiC1xNKQ00M99hc7f1IbnakS
	 mGGiiCudjczG4Ezglyh/5497m1K/oHdcS5Hpvq3NyWnaLF6ejsRGLFydEbUiU6oNoTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chWFxa5k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F234A606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chWFxa5k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155601F000C2;
	Fri,  4 Dec 2026 12:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388308;
	bh=QpArOzs0J+6xVMrxsKdVO3gXk+FYNKwmZgGa5PV1LBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chWFxa5khLC1IPCPF5FhsGkw1PA+0MydqN7E1GVVxtdT/F7apUs7LsY7eptL6ZvM/
	 sZQcDjR8oRZBhgVJgUVAeJY48VINqkhsfBMzhb58H//bK8uedaH4YOvkzGRnlSe2BF
	 ulrsxed/TiYv5VewtjrtZqi62FWMWB1z0j2aX/nuDJNtfEkUHwzCsdH9k4knYxdjkt
	 uYgZKq8wT2FjAtYTEJpVr3zVaUwoN2DfZSf69e4+7PpD+TyMIurvTvM001+Wgqw45t
	 YcHqWD39EKsfLAvI4KoIMXoBmqsp+b2wDM0ukIIuMun5tkhee+cugEVFpx8GI9koIG
	 CHwT+aY9zNG3Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] smb: client: convert path_consumed to mount charset units
Date: Fri,  4 Dec 2026 07:45:05 -0500
Message-ID: <20261204124219.3046182-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204124219.3046182-1-sashal@kernel.org>
References: <2026120225-banister-race-ec5d@gregkh>
 <20261204124219.3046182-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

[ Upstream commit 3a191eec3627acd558640cf4092e9e337aa15291 ]

path_consumed in a DFS referral counts bytes of the canonical path,
which is in the DFS cache charset (utf8). dfs_parse_target_referral()
applies it as an offset into full_path, which is in the mount charset.
When the mount charset is not utf8, each non-ASCII character in the
consumed part that encodes longer in utf8 than in the mount charset
makes the offset too large, so leading characters of the prefix path
are dropped. For example, with iocharset=iso8859-1, mounting
//srv/dfs/café é/sub yields the prefix "ub" instead of "sub" and the
mount fails with -ENOENT. (A single accented character only worked
because the offset happened to land after the delimiter.)

Translate the count in parse_dfs_target(), where both strings are
available, by matching path components: count the delimiters in the
consumed part of the canonical path and find the same position in the
mount charset path. Delimiters are ASCII in both and are not affected
by remapping. If the consumed bytes are identical in both strings,
which is the case for utf8 mounts and ASCII-only prefixes using the
default backslash delimiter, the value is used unchanged.

This assumes the server reports PathConsumed on a component boundary;
a translated value that ends mid-component is rounded up to the next
boundary.

Tested against Samba on a KASAN kernel: with iocharset=iso8859-1, links
with 0 to 3 accented characters followed by a tail, a two-level tail,
an accented tail, a link in a subdirectory, and mapposix with an
accented name; iso8859-15 and cp932 mounts; and iocharset=utf8
controls. Not tested against Windows servers, with posixpaths, or with
reserved characters under mapchars/mapposix.

Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index 06d9cac3c686e..c440f2e380f88 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -82,16 +82,87 @@ static void set_root_smb_session(struct cifs_mount_ctx *mnt_ctx)
 	ctx->dfs_root_ses = ses;
 }
 
+static bool dfs_is_delim(wchar_t c)
+{
+	return c == '/' || c == '\\';
+}
+
+/*
+ * @consumed counts bytes of the canonical (cache charset) path @cpath.
+ * Return the matching byte offset in @fpath, which holds the same path in
+ * the mount charset.  Offsets are matched by path component, since the
+ * delimiters are ASCII in every charset and survive remapping.
+ */
+static int dfs_consumed_to_local(const struct nls_table *nls,
+				 const char *cpath, const char *fpath,
+				 int consumed)
+{
+	size_t clen = strlen(cpath), flen = strlen(fpath), off = 0;
+	int ndelims = 0, seen = 0, i;
+	bool ends_on_delim;
+
+	if (consumed < 0)
+		return -EINVAL;
+
+	/* Identical bytes in both strings: units already agree */
+	if ((size_t)consumed <= min(clen, flen) &&
+	    !memcmp(cpath, fpath, consumed))
+		return consumed;
+
+	if ((size_t)consumed > clen)
+		consumed = clen;
+
+	for (i = 0; i < consumed; i++)
+		if (dfs_is_delim(cpath[i]))
+			ndelims++;
+	ends_on_delim = consumed && dfs_is_delim(cpath[consumed - 1]);
+
+	while (off < flen) {
+		wchar_t uni;
+		int len;
+
+		len = nls->char2uni((const unsigned char *)fpath + off,
+				    flen - off, &uni);
+		if (len <= 0) {
+			uni = (unsigned char)fpath[off];
+			len = 1;
+		}
+		if (dfs_is_delim(uni)) {
+			/* check if start of next component */
+			if (!ends_on_delim && seen == ndelims)
+				break;
+			seen++;
+			if (ends_on_delim && seen == ndelims) {
+				/* just past the last consumed delimiter */
+				off += len;
+				break;
+			}
+		}
+		off += len;
+	}
+	return off;
+}
+
 static inline int parse_dfs_target(struct smb3_fs_context *ctx,
 				   struct dfs_ref_walk *rw,
 				   struct dfs_info3_param *tgt)
 {
-	int rc;
 	const char *fpath = ref_walk_fpath(rw) + 1;
+	const char *cpath = ref_walk_path(rw) + 1;
+	int rc;
 
 	rc = ref_walk_get_tgt(rw, tgt);
-	if (!rc)
-		rc = dfs_parse_target_referral(fpath, tgt, ctx);
+	if (!rc) {
+		struct dfs_info3_param local = *tgt;
+		int off;
+
+		off = dfs_consumed_to_local(rw->mnt_ctx->cifs_sb->local_nls,
+					    cpath, fpath, tgt->path_consumed);
+		if (off < 0)
+			return off;
+		local.path_consumed = off;
+		rc = dfs_parse_target_referral(fpath, &local, ctx);
+	}
 	return rc;
 }
 
-- 
2.53.0

