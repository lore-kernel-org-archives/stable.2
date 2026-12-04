Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387253;
	b=UD2wkvj6l6NeiJ/dlPuobAX5gK0aT1CDcAWtpITK6cdoSNdWg9E49s9SwjxEgbKB6jVN
	 6AhCKW0FDL6DnNr3A739+3KAKYbuUT2k4VG+6tzptPEOVf2aw/iOg9ElvVRL18vO30bOg
	 Iv7eqmExOoSFPpzwAiQ6LPQjQDsv/7MyWHelkokZPP6Ot9GOevVvzIeVROp87f0BS6baf
	 yJ/mWXQOQGfQQZO6uENZwTq8D1ipW6MFtbAGFqLE/XB+Ej5Reh0VskyymOd7X++x4QSAA
	 zFYHFs742zvaTXySFQJUuFANDitgOhFq+T6ksmkAHYta8hJ2LWHelqUidZ4FrKqvEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QpArOzs0J+6xVMrxsKdVO3gXk+FYNKwmZgGa5PV1LBw=;
	b=qVn8OkvORykLzLOXC/2V4GQk3oYuqtGJeIOonrZHThf1XDMSpz01sPMmm/JyzoGl/o42
	 XP3RKlNkt3osmeSk7Im7o+ahh3cPx7MRTq97YhhlSohsRlcecnrI+a/Hd0/Vv6t+wLqhI
	 PeCeDjwhYTst0xUMBdb9rCJnhLViZjyumzHjcuL0G7am1HlGk2VZHuOHzRVKfTZOTPI5p
	 rVLGspq3W1LbKpUHw1bxEyq6HnicGt4so/j23Ewh0QGUwxdC+qNjPjFKIXMNMkJVemaqx
	 qrUcujzYnMItbnTUHsfmuWUUkm4TjQAjx7Weq5UVeh/dIA0jFErms0VAUv8NxeWz31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgGc8Rms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B498F606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgGc8Rms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0F21F00897;
	Fri,  4 Dec 2026 12:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387253;
	bh=QpArOzs0J+6xVMrxsKdVO3gXk+FYNKwmZgGa5PV1LBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bgGc8Rms7P0uhbQuojX/8RDRVUgksjz+yFobgc6a6xexy/SaWWd1ObJfRQk6Reo/u
	 h/pPqZvcX8XImX+4Y4pN1HpP0oGJejF1ve0Xt2+KLIfgttY5Psy8oK9x3RfJnQF2Cl
	 8PNPmphMETcbWc3BMSIzH9V/tw34GkuajP3/VLEqdZIz5NgMpyhCqHh+Ov4J2lY1xS
	 a11wjJr+ku6dc6mEzBOfym7QTM6QILbTCI3vsDOVNHbaKgK+FOHg9/+gy57CPWc8fN
	 la9LqqA7wFQEzakMer9FybAheymKZBsIqDO/ep+Q7tc/YeV5QYB2TteyzFJolHwuqc
	 8YnRriVQ9mZTA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] smb: client: convert path_consumed to mount charset units
Date: Fri,  4 Dec 2026 07:27:30 -0500
Message-ID: <20261204122650.3025946-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204122650.3025946-1-sashal@kernel.org>
References: <2026120224-sensuous-enunciate-2483@gregkh>
 <20261204122650.3025946-1-sashal@kernel.org>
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

