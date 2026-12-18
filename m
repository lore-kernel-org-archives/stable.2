Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555985;
	b=ox2b+BpCCKBFYxISzgN8+hg6AFXSa1TDlJJJ1NwLFtA8e5F7hwTiihjyw9dXxaFcSWk/
	 R/WhCVc0IKgZeEOVuLPNR4p+cWAZ4PrBIKc2MHXxuMuSQ/Tk0nKdU5ZDYdkPx2j/HXKrl
	 9Y0xpQx+6eHEwxfhf/P2h9/VL/os4kuy+MrAABUOXnMOnhm2W23mzttvZoNFz68ey4NUa
	 1umYO214C9mqc3Qpq7+08jxT4ay3vYUeUi1NShJ7TtNWrj5d2TbHv2TE4/8Kk0HVdKQuK
	 VS65GELwiRdS9FCgY3FHWgqKp5aekRFrDg5IYuiVOODfMYLzheRv8P92/M3S6fCGDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rGARXaIfXfeONWfuwQs1yNmHdjIZxoy2kKvLqtPlh70=;
	b=lQ4siS1u2mnXw7HB30+SCG+kaj4w2MvjV0b0Kx5IGUt4Wjx67wwDlDO7viH4pv8wtuz5
	 C/JsCTQJ3699LRIRhQ/CxeI2foaMtbEb//CtSFvNKtt74+jlPbJDCM6oMBq/WLpeLoXLl
	 79tZtlrU6e3OlKxAjXY0xBzW0ylxCj103nMZ6MEfbBb0n45Raa+cdoA2Lugl86sYgGq7o
	 dGKLHkszBAHWeLAqWyNZqXi/cDhcXEspwgFh9dnDVzfum6Km691vta+Re0+G9E/ovVXM7
	 EaNfr5ZwLJJtXZGkh77Hah8beBd+bMoBgcFt2VGLaFqKHwJSoAYzSq35v4RHOsXhaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaBp+N5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC2D606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaBp+N5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0630E1F000D9;
	Fri, 18 Dec 2026 01:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555984;
	bh=rGARXaIfXfeONWfuwQs1yNmHdjIZxoy2kKvLqtPlh70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LaBp+N5wD31i5n4H4/7p6bk7dida3PmThQ6Jyrj9CORRLs84bgreWgoTp/IAljBzL
	 hE6Y6fhJC/2ajaq/GjmQbhq4PxyTl4rIAvvkExa5qkWnNvtBjyVtebjuP5ys0CRpof
	 33cY1iRcXNgaTHnuchtnHGH+y4Bry3vY0Q2Ag4lU+0WzDC5XRA1Do59tG2YBY0EwyQ
	 EvCmLcCfhWLXhAPM+MXPqXobNsIOuz8y2q6u2P2z4P9eTd6BUsiaNGvsP36uo4mEnb
	 K5Jat1j70sVFbQ3/untjbaTzQ6nZouvB/bqIT+NIM/MeJtMPqu5rZrf3cvoZfLDmVw
	 V/vtM82d+FK3Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] smb: client: convert DFS prefix from cache charset on reconnect
Date: Thu, 17 Dec 2026 20:06:22 -0500
Message-ID: <20261218001523.1013943-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121644-garland-grandpa-7934@gregkh>
References: <2026121644-garland-grandpa-7934@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Fredric Cover <fredric.cover.lkernel@gmail.com>

[ Upstream commit eaf10afc0cb3103bf0601e7e227dceea526363eb ]

The DFS referral cache stores paths and target strings in UTF-8
(cache_cp), whereas cifs_sb->prepath must be encoded in the mount's
local charset (cifs_sb->local_nls).

When reconnecting a DFS link in tree_connect_dfs_target(),
dfs_cache_get_tgt_share() returns @prefix in cache_cp, which was
passed directly to cifs_update_super_prepath(). On mounts using a
non-UTF-8 iocharset such as iso8859-1, this overwrites
cifs_sb->prepath with UTF-8 bytes. Subsequent operations then
re-encode cifs_sb->prepath to UTF-16LE using cifs_sb->local_nls,
corrupting non-ASCII characters on the wire and causing lookups to
fail with -ENOENT.

Add dfs_cache_local_path() to convert a path from cache_cp to a
caller-specified codepage via UTF-16, and use it in a new
set_super_prepath_from_cache() helper called by
tree_connect_dfs_target() so cifs_sb->prepath stays in
cifs_sb->local_nls across reconnects.

Tested against Samba with iocharset=utf8 and iocharset=iso8859-1
across multiple smbd restarts.

Fixes: c870a8e70e68 ("cifs: handle different charsets in dfs cache")
Cc: stable@vger.kernel.org
Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Applied the reconnect change at the pre-refactor __tree_connect_dfs_target() call site. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/connect.c   | 22 +++++++++++++++++++++-
 fs/smb/client/dfs_cache.c | 31 +++++++++++++++++++++++++++++++
 fs/smb/client/dfs_cache.h |  1 +
 3 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index a04d502d454f5..239a4f3197ffe 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -4715,6 +4715,26 @@ static int target_share_matches_server(struct TCP_Server_Info *server, const cha
 	return rc;
 }
 
+
+/*
+ * @prefix is in the DFS cache charset, the superblock prefix in the mount
+ * charset.
+ */
+static int set_super_prepath(struct cifs_sb_info *cifs_sb, const char *prefix)
+{
+	char *lprefix = NULL;
+	int rc;
+
+	if (prefix && *prefix) {
+		lprefix = dfs_cache_local_path(prefix, cifs_sb->local_nls);
+		if (IS_ERR(lprefix))
+			return PTR_ERR(lprefix);
+	}
+	rc = cifs_update_super_prepath(cifs_sb, lprefix);
+	kfree(lprefix);
+	return rc;
+}
+
 static int __tree_connect_dfs_target(const unsigned int xid, struct cifs_tcon *tcon,
 				     struct cifs_sb_info *cifs_sb, char *tree, bool islink,
 				     struct dfs_cache_tgt_list *tl)
@@ -4787,7 +4807,7 @@ static int __tree_connect_dfs_target(const unsigned int xid, struct cifs_tcon *t
 				continue;
 			rc = dfs_cache_noreq_update_tgthint(server->current_fullpath + 1, tit);
 			if (!rc)
-				rc = cifs_update_super_prepath(cifs_sb, prefix);
+				rc = set_super_prepath(cifs_sb, prefix);
 		} else {
 			/* Target is another dfs share */
 			rc = update_server_fullpath(server, cifs_sb, target);
diff --git a/fs/smb/client/dfs_cache.c b/fs/smb/client/dfs_cache.c
index 21c49b94c0d78..e9499ac8dec4d 100644
--- a/fs/smb/client/dfs_cache.c
+++ b/fs/smb/client/dfs_cache.c
@@ -217,6 +217,37 @@ char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp, int
 	return npath;
 }
 
+/**
+ * dfs_cache_local_path - convert a path from the DFS cache charset
+ *
+ * @path: path in the DFS cache charset
+ * @cp: codepage to convert to
+ *
+ * Return the converted path, which the caller must free, or an error pointer.
+ */
+char *dfs_cache_local_path(const char *path, const struct nls_table *cp)
+{
+	char *tmp, *npath;
+	int plen = 0;
+
+	if (!path || !cp || unlikely(!cache_cp))
+		return ERR_PTR(-EINVAL);
+
+	if (!strcmp(cp->charset, cache_cp->charset)) {
+		npath = kstrdup(path, GFP_KERNEL);
+		return npath ?: ERR_PTR(-ENOMEM);
+	}
+
+	tmp = (char *)cifs_strndup_to_utf16(path, strlen(path), &plen,
+					    cache_cp, NO_MAP_UNI_RSVD);
+	if (!tmp)
+		return ERR_PTR(-ENOMEM);
+
+	npath = cifs_strndup_from_utf16(tmp, plen, true, cp);
+	kfree(tmp);
+	return npath ?: ERR_PTR(-ENOMEM);
+}
+
 static inline bool cache_entry_expired(const struct cache_entry *ce)
 {
 	struct timespec64 ts;
diff --git a/fs/smb/client/dfs_cache.h b/fs/smb/client/dfs_cache.h
index d94326091e078..40acc6909f678 100644
--- a/fs/smb/client/dfs_cache.h
+++ b/fs/smb/client/dfs_cache.h
@@ -45,6 +45,7 @@ int dfs_cache_get_tgt_share(char *path, const struct dfs_cache_tgt_iterator *it,
 void dfs_cache_put_refsrv_sessions(const uuid_t *mount_id);
 void dfs_cache_add_refsrv_session(const uuid_t *mount_id, struct cifs_ses *ses);
 char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp, int remap);
+char *dfs_cache_local_path(const char *path, const struct nls_table *cp);
 int dfs_cache_remount_fs(struct cifs_sb_info *cifs_sb);
 
 static inline struct dfs_cache_tgt_iterator *
-- 
2.53.0

