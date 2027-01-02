Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889184;
	b=Rn4G+H5CYnFBtATABPx3LyM4K3dy6YTszszx2PsrsX6mlTtnb61psvqNOytQJQZQFLDH
	 wvW1jEigjwno6kEc7rXOobJtCjzn1Z2SaXYSbYRdPDXRE1Mm6yGqxyopg8f686lOcg8EJ
	 JKOSEMu8BEta2hq6TLGhveQec5qCtDfFdSRZ42PQPIFhdRHdCcxLGuQeWMw8mC39VjlRK
	 U7JxVIEuRHk92c4o5X1O3ggVPzvlZV7q00stfOb2d/d1tRY5+tKvc6AN0dVltVQ75iO1I
	 oKy0h3inU6teGKPRq76mFHaJMqoGFexOV2Q94+Wxz3nUAhxdUTKgb8iqFuBg3kN6hKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889184;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ItXpPlDRxFHh0gBTmJ7OK3l7MQF2IH03UsmjuNslDUI=;
	b=vVO3PSi+xJGEDqBYVd+GzPFh2KhEnEuzr44El/OT8eKjOSSNXm1gd83xseAzNbDJokSp
	 nZqLc6vwhzqRG0h4SShzV16kNZOxZtxWrOaVEnsxeQj17vs2GVc9n9fVFuMgbTn082KAh
	 LsaBFXpnVHxaTTdC3I4KvGUGKltEeAOUoU8yNUOBtbbdqUznXYEVaq7+i6NjwUMQtR8y4
	 ZP/+0p1GuZ+pO+YTwDw4q25IbZeVNljIS4pWRI5qjnBO64RIombHp7ZckUytVsxeb6ojz
	 7hhVd0B3KusXvcwpXGAI2BBYQ6lDUjNcZc21uAOhEBHHEp1/Z946uCsxqkJ5WIGxg8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OKD+AZH1;
	arc=none smtp.remote-ip=91.218.175.195
Received: from out-195.mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2E2606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2E2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OKD+AZH1
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6fdUcxWHvZLBD1Fjggn2Dmf0g3M6HHNl/ERLpYKQ9PI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889181; v=1; x=1799493981;
 b=OKD+AZH132kFCUzE6dTy5ew1I7D3dpuYUe2H1B/XhNhJ/1PCU/ACQmmxTMPGj8iOZuNAJ0p+
 BEDRuA2dSB032jZRpFkXgux6qNTMF23uwSYTdu+dj1tvhh0cd4ArreBPZ5T6wi14d7LylFG6JSD
 RdwwvuGLBnV4rExuVGINsR1g=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 79f14f6b48cdde33;
	Sat, 02 Jan 2027 11:26:21 +0000
X-Mizu-Trace-ID: 79f14f6b48cdde33
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: allow negating boolean mount options
Date: Sat,  2 Jan 2027 19:26:11 +0800
Message-ID: <20270102112611.3930400-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151715.665766-1-baolin.liu@linux.dev>
References: <20261224151715.665766-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

ntfs_parameters[] declares show_sys_files, showmeta, case_sensitive,
sys_immutable, hide_dot_files, windows_names, acl and discard with
fsparam_flag(), so their negated forms are rejected as unknown options
although ntfs_parse_param() already handles them.  Switch to
fsparam_flag_no(), and accept noacl without CONFIG_NTFS_FS_POSIX_ACL
as well, dropping the SB_POSIXACL flag that mount(2) may have passed
down.  This is the "mount -o noacl" failure seen with xfstests
generic/696.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

---
Changes since v1:
- Clear SB_POSIXACL on noacl without CONFIG_NTFS_FS_POSIX_ACL too, where
  it made chmod() fail with EOPNOTSUPP.
---
 fs/ntfs/super.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 6d861d171552..b146c51e5c83 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -116,18 +116,18 @@ static const struct fs_parameter_spec ntfs_parameters[] = {
 	fsparam_string("nls",			Opt_nls),
 	fsparam_string("iocharset",		Opt_charset),
 	fsparam_enum("errors",			Opt_errors, ntfs_param_enums),
-	fsparam_flag("show_sys_files",		Opt_show_sys_files),
-	fsparam_flag("showmeta",		Opt_show_meta),
-	fsparam_flag("case_sensitive",		Opt_case_sensitive),
+	fsparam_flag_no("show_sys_files",	Opt_show_sys_files),
+	fsparam_flag_no("showmeta",		Opt_show_meta),
+	fsparam_flag_no("case_sensitive",	Opt_case_sensitive),
 	fsparam_flag("disable_sparse",		Opt_disable_sparse),
 	fsparam_s32("mft_zone_multiplier",	Opt_mft_zone_multiplier),
 	fsparam_u64("preallocated_size",	Opt_preallocated_size),
-	fsparam_flag("sys_immutable",		Opt_sys_immutable),
+	fsparam_flag_no("sys_immutable",	Opt_sys_immutable),
 	fsparam_flag("nohidden",		Opt_nohidden),
-	fsparam_flag("hide_dot_files",		Opt_hide_dot_files),
-	fsparam_flag("windows_names",		Opt_check_windows_names),
-	fsparam_flag("acl",			Opt_acl),
-	fsparam_flag("discard",			Opt_discard),
+	fsparam_flag_no("hide_dot_files",	Opt_hide_dot_files),
+	fsparam_flag_no("windows_names",	Opt_check_windows_names),
+	fsparam_flag_no("acl",			Opt_acl),
+	fsparam_flag_no("discard",		Opt_discard),
 	fsparam_flag("sparse",			Opt_sparse),
 	fsparam_flag("nocase",			Opt_nocase),
 	fsparam_enum("native_symlink",		Opt_native_symlink, ntfs_native_symlink_enums),
@@ -246,6 +246,14 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 			fc->sb_flags &= ~SB_POSIXACL;
 		break;
 #else
+		/*
+		 * mount(2) hands MS_POSIXACL down in fc->sb_flags as well, so
+		 * noacl has to drop it here as it does with ACL support enabled.
+		 */
+		if (!result.boolean) {
+			fc->sb_flags &= ~SB_POSIXACL;
+			break;
+		}
 		return -EINVAL;
 #endif
 	case Opt_discard:

base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

