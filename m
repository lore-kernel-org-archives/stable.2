Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125445;
	b=SU/5cIxdjXtE2LCMnY4UWop8XzP1O6daZBsmJ6jg9xKEsSoyXdZ5B5fAcBoYUuc9ZaAe
	 uPEs8YKiAjqHz2SIBeaupk357m+RO12IThbCWKkV3y312WNuza35yO1WdmkBPtAZi9Bb1
	 sgsq75zYhcocZqFgtc1fCj+QTex66vB1VgnwK3/3dTJIu8ET97iEjLAtB+1V1DJBhW3PE
	 DLI5ZlAAjZqkujSif46Zn81bh9S2POW2zxNdiKTJo2vl/gffCR/vBlzPyHTVq9t2tmkWS
	 J+aWVVIa3Q5xJGgA5TQETF9qmJbthkFV+vyjfxey0Is/pHhR/mLW2D4/cghquE3B42g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125445;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3/gwHFEZORViiiEDllPqGLwEEer21r8a6cz6Hv2qmdg=;
	b=0JWtJ4JH/AjXP5VmuE8NIRPBN1PxzE94nINBoaAiFg2RS1h0ZyaGe2AS64gWNTS5W743
	 jw4ckp9uaKPxckJJ3T0QYeMZe47HwlYlhDFOOzRmFo/a57FetHmZwE9SEFSCFuJ+JgTTw
	 bkt674sWwYLn4tOKYgcekkbRzrx+oxvgDDYu+5/rQK+cleikxuuU4B4/FOLSChrNOEEZ8
	 0vlnGc4nIvPC2irNHZLvwmYDA5k+FsqmdKX7Fvj+WBtS+vlWxaShPMhjTisN02O6hQEmI
	 USXhVbNkhUz9A0fZ0ZFzgLGbsaECoM72ZVx94gE2xxULLiX9C/bx/QNa550lZ2aPLYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pAxZ16e8;
	arc=none smtp.remote-ip=95.215.58.217
Received: from out-217.mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D52E606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D52E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pAxZ16e8
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jGZrcaoz7qORN9SxL579a9R/7lTIUkjQmG5YY/EOyio=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798125442; v=1; x=1798730242;
 b=pAxZ16e8aMK2CIuRBKegW6OmXEMHFqOQ0xnselBgUvtJVc0E+IhDbED/As9NTn0eDslrw68H
 0fDi5OfFnQLoPIVBwvq7TkbhplLfye6T8WWUd7oaCC2QfLSPYA9WjWStZK6S4WMgdLOJVgURaD1
 9Sz3ryWd/bkB4+L0d8N5EME8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f647d07e9989da7a;
	Thu, 24 Dec 2026 15:17:22 +0000
X-Mizu-Trace-ID: f647d07e9989da7a
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: allow negating boolean mount options
Date: Thu, 24 Dec 2026 23:17:14 +0800
Message-ID: <20261224151715.665766-1-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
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

ntfs_parse_param() checks result.boolean with explicit enable/disable
branches for show_sys_files, showmeta, case_sensitive, sys_immutable,
hide_dot_files, windows_names, acl, and discard, but ntfs_parameters[]
declares them with fsparam_flag() instead of fsparam_flag_no(). As a
result, their negated forms (such as noacl and nodiscard) are rejected
as unknown mount parameters and the disable branches are unreachable.

Switch these positive boolean options to fsparam_flag_no(), and accept
noacl when CONFIG_NTFS_FS_POSIX_ACL is disabled while continuing to
reject acl with -EINVAL.

This fixes "mount -o noacl" failures observed while running xfstests
generic/696.

Fixes: 6251f0b0de7d ("ntfs: update super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/super.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 71c62314c226..8b345467fffa 100644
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
@@ -244,6 +244,8 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 			fc->sb_flags &= ~SB_POSIXACL;
 		break;
 #else
+		if (!result.boolean)
+			break;
 		return -EINVAL;
 #endif
 	case Opt_discard:

base-commit: ac9b790b8ed2d225382caa0d815b68bcdf4bac1e
-- 
2.53.0

