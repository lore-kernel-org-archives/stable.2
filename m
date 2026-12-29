Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548735;
	b=OlPMPMOl4kjXri3ZyzofpScVlo1V2TosgYOlot1uE1VthS5/USD6hR6w8IZOq/zVQiuV
	 MT3JzknjRIYpWhqiU/Knp/Fj4dv7H8GzjkhmXD8qA0Fg5S3Wv1PNNs5wZkZIbDboJsHU1
	 iZzZfFtKWmNa+IUZio+S2aLSwarbi5sqaAgl2t5HsaL9YOAehXyykKvSyXtsC2h/K82b4
	 5vYE1T4pu2iqgxAKvVlh9fXwgFwfQj3ianvcT2sShrlxTQvi9Uvrs1yiSAfQHcp0An9uw
	 NBRsXjaAzMmmgrbwSOWYU3+KsCXkyYDbcyAwX2flKf7W2XOeX9lhZOxBW2taWD6LUeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OSMgOh1ioeDd1LjvRaoGeT2nfVog+6tWoobhRXcfdjU=;
	b=KJcEg7wkmcuiLudqQR1MzfUY9grnMawGSYozLnCbzBzXD8NUzPjImYyW7e4j2NPpqptr
	 pzXsMuh0IKVbNrQnD3dJ+6ieHudyeMZxR1gavd56SdHhgMHiMhKi6ZYuDD/rDJK/RwTbC
	 f5YBOBZ/H68xVUkMW8yHlQvbxTjdtR0uQxgN4T3Q0GxV82qydj9AfxMWhzET/MkDaJyka
	 sRRwDdtJsyzYcqkWAVNR5g/0mPB+RftTQi19ZQVPPBK18vDF09UlkVJ3i7py8ndVMYZex
	 X+ixaMZX/pkGt31vebx0k4ijYL+jzoUve2U8S4j5FwgMgZasHQ6yOHnlOVY+wNkLPxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NczfZBgh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D36606A31F;
	Tue, 29 Dec 2026 12:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NczfZBgh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548734;
	b=K4jLSXp2YNKuj+J0yV4/Obr1vSYTajA9iv6Ugrz6xM8OXxdYRQw7MlEyytSU4UVhV1ik
	 W451EQn5BMafYv46LsqgW0tWTnomESiHp3iLBWmk7e7RVUXYlPvWeebAUVwxQY5dnrIF+
	 VBu/KTiPrbYDDQB0yzIzG6CIZ5lqHbJxM6nM3T9jGJPu8RFvfyyBBz+cAc21d4lNNDiC4
	 d3S0Z8BDn7ivRimVwxo0xHVo/gsJQmw1xZVv7AP0gVSJkTaId5GKQFoNNFiB3gwRwVaUb
	 T3Rf89Hf9OV9B6a7//GSKLaK+M4u8CbnraITArjvb4w2l645B81VGp/ptGPEXvxPxyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OSMgOh1ioeDd1LjvRaoGeT2nfVog+6tWoobhRXcfdjU=;
	b=IhFilPiEOmEIdMgS4RrKIBjs0yyS2Bny4J5Rhcq0pXVGWizasPNxgtr/u8Eja7uINF26
	 CRu/d1n2rl46G801mnrLYwEKY2gBBP2qBJE0jfJtF/gd6nJJKVmEc/GNtTXzVBJxgAFvk
	 rPBALA/2iLnySNV1WYUJI1XMHNyNfusx0CSqFVXm0w8HEGIfUha6Y79coUKCfNADhWXCf
	 LFuCgtmtifZ6MU32c4NmWhvrDRF3L5YJK7gqEZbvqGMjRD8Hau5/dyCxaH8SE5Q65fCxT
	 yT/udsMTsQ2S4AxUuK1AIFr4P1Y32mGuVch+Eon2UBgqiwKOXDufgqqiBbhZ6GjDI/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59F3B1F000D9;
	Tue, 29 Dec 2026 12:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548734;
	bh=OSMgOh1ioeDd1LjvRaoGeT2nfVog+6tWoobhRXcfdjU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NczfZBgh98hDTxMmaPRJAs+HsG9pWWUAmfDK97jnjBHINxt5SBUJ0UIr2qs+fhaCF
	 ZOwkJ8uZ46M73PtKhAMWIuTXOpkBSeLpqphYX3vtOan7uHA4EqDrjUpT/3SExVKk6n
	 holmyzei5Q1h805zrDsgC3Q7SAVWk7zLyyENwMK4bYtsdTkJWDTVpyezK9r+W+LMdZ
	 Ys4uIKzO0wbWJ6zI7h2m0FEim5eDenFS7SNibniGeHMI9ol0XDWX+U5hyUU4OLp9cd
	 3nfRavyGTRSr5t6qOJ1URAgPdYlPUN0zrUBcbHKE7pWoA5pfRcO005uYThTgKsgpG2
	 8dagZ1bfNdvcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE75B5865C;
	Tue, 29 Dec 2026 12:52:13 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:52:14 +0200
Subject: [PATCH] fs/ntfs3: bound restart area copy by the size of r_page
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-13-v1-1-a3b2a573d6d3@akamai.com>
X-B4-Tracking: v=1; b=H4sIAP2sM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdQ2NdMwMD47RkC8tkU7MUJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAJdv8i1oAAAA
X-Change-ID: 20261228-p-13-6003fc89c56d
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
 Yin Xiujiang <yinxiujiang@kylinos.cn>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548733; l=2705;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=41hpbsZBzs9LOFYcjmjIbFvPw6HNIcBunbEWPYT0L5o=;
 b=l7sBuUN1NmbhLSaewSMcqCnJAKuv30+93pITcezSqASvB0VHuBV114pVZ2W4SWNvTDmLDB70c
 kx/Z3vY7F+3ALm0me+febTEGmNVQiDJG9vhR7xyI1QQ6xpSuYf4+7E0
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

log_replay() reads the restart page into a 4K buffer (rst_info.r_page)
and then adopts the on-disk sys_page_size/page_size, which can be 64K.
is_rst_area_valid() bounds ra_off + ra_len only by the on-disk
sys_page_size, so the restart area copy (memcpy(ra, ra2, ra_size)) can
read up to ~60K past r_page when a crafted image is mounted.

Remember the size r_page was read with and reject restart areas that do
not fit in it. Real restart areas are a few hundred bytes.

Found with an AI-assisted code review.

Fixes: ecfbd57cf9c5 ("fs/ntfs3: Fix slab-out-of-bounds in r_page")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN kernel in QEMU with the reproducer;
not tested on real hardware.
---
 fs/ntfs3/fslog.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index da5c4523dce8..ad9ff954680c 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -4150,6 +4150,7 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	const struct LOG_REC_HDR *lrh;
 	bool is_mapped;
 	bool is_ro = sb_rdonly(sbi->sb);
+	u32 r_page_size;
 	u64 t64;
 	u16 t16;
 	u32 t32;
@@ -4293,6 +4294,13 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 		goto out;
 	}
 
+	/*
+	 * rst_info.r_page was allocated and read by read_log_page() with
+	 * the page size in effect at that time, which is not necessarily
+	 * the on-disk sys_page_size adopted below.
+	 */
+	r_page_size = log->page_size;
+
 	/*
 	 * If the log page or the system page sizes have changed, we can't
 	 * use the log file. We must use the system page size instead of the
@@ -4356,6 +4364,16 @@ int log_replay(struct ntfs_inode *ni, bool *initialized)
 	log->data_size = log->page_size - log->data_off;
 	log->reserved = log->data_size - log->record_header_len;
 
+	/*
+	 * is_rst_area_valid() bounds ra_off + ra_len by the on-disk
+	 * sys_page_size only.  The restart area is copied out of r_page
+	 * below, so it must also fit in the bytes that were actually read.
+	 */
+	if (log->ra_off + log->ra_size > r_page_size) {
+		err = -EINVAL;
+		goto out;
+	}
+
 	vbo = lsn_to_vbo(log, log->last_lsn);
 
 	if (vbo < log->first_page) {

---
base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
change-id: 20261228-p-13-6003fc89c56d

Best regards,
--  
Shahak Morag <smorag@akamai.com>


