Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547586;
	b=MasM/Br9VoqvNHp3WQ1I4gG7YRUHvyyH0HlUZXpmOqWjtwGVsfAWtDIs+wApWO/1h8Ub
	 YKuOk6ccepLusyFdOaVmNxjbSsbegtJ/clmLawH3NjYFwZAlkP5B0UakBB/4chnX7W2Uk
	 jDL+ktla43mK8L6PQYjMRxQ3wZj+VZR01pGjcizSyiB4EPJsEJpKQJNLxltfM6wosYK2F
	 07oXDyODMWs52f7JOBFgijhJRBXwlp2umn69y3a7hDp3w/HilgahzywNQgH46LLR2zk6H
	 kZrG/BVo189f92m71GQd07JiDqTVZCGFA4lEqDOkpBDK6eTYV4EnENHCCcILav2KEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zETa8JYVjKGrsQoONMDRXRVe85aA9ryPJBPGP2zzxMA=;
	b=mwsfh0JhjGOtivGNWCMXOUY8PhWOApqX+r8kdR1p850WTAc1FuT+iGL12yoE64q8KrQP
	 asNakl/ZyUE/Dgmz3JFnbvAwlux96QgDTmi1pcuzXmDQYwc3gjlsIUGsGKkxia6t3ccbw
	 Y/poBAg7TvcSIPSzuYlcVYrLUTRhmAw/+kVzv1H77+40qjd3qjHsmSxa/efawclSri3tO
	 6O/7pQ9FquDC1UAaEt5plECEO28BrIWbdRS7/d8bhhO7L0dBoOIhxaWy6N4fGfJ7Jklm8
	 i8m71PffRoJWXAKYp3Tn0X+mmc0FbLTbRZj4xN/iv5m6gJyfGeDnUTwrYIUis2O70tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjJUhDaZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80630606A33D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjJUhDaZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFDE51F000DA;
	Thu, 17 Dec 2026 22:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547586;
	bh=zETa8JYVjKGrsQoONMDRXRVe85aA9ryPJBPGP2zzxMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HjJUhDaZtxndhhnnED1IxpcTChLfRruTex2Qr4sCfEoFlUYPZYPizjKpI5ofJcpdm
	 G3QfwioLTG+/TME9gaHP7GIQ+uWXdIv9rjqKvrfkMAkAm3YUmo4v24C+t+BJZCPXzk
	 kXOq5AjlVkjSg8cNXN4bnWp6HswA7dyHpgbYH7BA2U12fonOnTBq8J49HZQKa5ivBE
	 ZZbVtQ6Wb0c33yql4A25qtYh8Vlhl/e+kg8tjA7j3E5Q+ZsUJI9T640Aj1dT8o+Yh8
	 y28KeRWTstDOu8TZ4g+wAS3WBh+7sY81j+KGdMl/LhRnhr1018BGHomyNbyUIARrNg
	 pyKdqBRONB1Zw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fredric Cover <fredric.cover.lkernel@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] smb: client: convert DFS prefix from cache charset on reconnect
Date: Thu, 17 Dec 2026 17:46:23 -0500
Message-ID: <20261217224548.1008818-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217224548.1008818-1-sashal@kernel.org>
References: <2026121643-bleach-matcher-af8d@gregkh>
 <20261217224548.1008818-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs.c       | 22 +++++++++++++++++++++-
 fs/smb/client/dfs_cache.c | 31 +++++++++++++++++++++++++++++++
 fs/smb/client/dfs_cache.h |  1 +
 3 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/dfs.c b/fs/smb/client/dfs.c
index 7b14876b0c195..0c8c68101f93b 100644
--- a/fs/smb/client/dfs.c
+++ b/fs/smb/client/dfs.c
@@ -401,6 +401,26 @@ static int target_share_matches_server(struct TCP_Server_Info *server, char *sha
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
 static int tree_connect_dfs_target(const unsigned int xid,
 				   struct cifs_tcon *tcon,
 				   struct cifs_sb_info *cifs_sb,
@@ -441,7 +461,7 @@ static int tree_connect_dfs_target(const unsigned int xid,
 		rc = ops->tree_connect(xid, tcon->ses, tree,
 				       tcon, tcon->ses->local_nls);
 		if (islink && !rc && cifs_sb)
-			rc = cifs_update_super_prepath(cifs_sb, prefix);
+			rc = set_super_prepath(cifs_sb, prefix);
 		break;
 	}
 
diff --git a/fs/smb/client/dfs_cache.c b/fs/smb/client/dfs_cache.c
index fa62d3d14ab74..9d6a2f1cb5e0c 100644
--- a/fs/smb/client/dfs_cache.c
+++ b/fs/smb/client/dfs_cache.c
@@ -105,6 +105,37 @@ char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp, int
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
index c99dc3546c700..636eb15543114 100644
--- a/fs/smb/client/dfs_cache.h
+++ b/fs/smb/client/dfs_cache.h
@@ -53,6 +53,7 @@ int dfs_cache_get_tgt_share(char *path,
 			    char **share, char **prefix);
 char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp,
 			       int remap);
+char *dfs_cache_local_path(const char *path, const struct nls_table *cp);
 int dfs_cache_remount_fs(struct cifs_sb_info *cifs_sb);
 void dfs_cache_refresh(struct work_struct *work);
 
-- 
2.53.0

