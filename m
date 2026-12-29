Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548826;
	b=O4eOM4Y+VEneHvhqLj9DnPfOwn2k5H62iwsyB8HcGUUNUge7d2zCL0vhyiTfi3JbIBd2
	 MdtT7juAGC+130nVyJxJrFyVpBagdb1RpoE941N8FiJidwtbM8gefaXQ8JQ2n17IIfVf2
	 AmdEwJhJVPpCXaUSd99LBDTb4kLlqwY9XUAr4A5p7TUSZ9gYMYs2bW6L26HeLyoYa3oRX
	 3Cb0p7YrzUJZ487OL3bMOhO/56nElcirwvzuJj+chpFDbjXEiMqYxkRTzKEuFvaLmQs8P
	 Zbc6ARn6UGVA7/gGndd3nv7pABbmh71LqKoGBmU9qIpssF46A0ne7B62U3E8ZeVnxcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548826;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ga+t/rZzcWboE7HvLTKdtdLCyPn93Zl5E0eHkv2OTHE=;
	b=d0gR1qMKqw92b7H0J/pXjQIfaL7TQrQ2eiYQLN+sRB1AQWujuZ+CKK4KL1XqXtRxgp4Q
	 94yFhWYiJTOcoZ0nrmZW0X9SEBYTdtbErue5y+4NDn+zGY6uLsFSHPd5K8drf7QQbhE8F
	 Gj6AMilDLAM6QOHn3kkg0F2MVl0//4oP3c8shWqLGf7BaErUmnpVesddXU6c6VUDtuLCj
	 rKDhO00ltBTAV3Yo7+y27WEXpifHqIAr1S0htx30ALZfTZpa10cct1M2iPlgroIZJsVIy
	 Oz2ye4d+DbPKlh6mEfl7W/ZSpD87QGeCiUo0X0owa4XpZDoGuFviI7CRMmUthkf4uaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drTjZgPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2288D606A683;
	Tue, 29 Dec 2026 12:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drTjZgPT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548826;
	b=cAxRT84uFoYtdUW+oHlYPr/WZZZzHJr76H07dqQ/YhKT/PLApHo3+sg1WRTcHlDy844d
	 Wsg9KSkJUSibdN9f9r8kP6aDVfLClKjZY4nsg5VfHn9N4RUVRkMubMNwb2Cucj8sbsMQx
	 1sxp3U/Kz5YdoeHhjOt9eJ2LrydbSdAgPbwVNmwqhFp1W5pBV7cweauiHRZ9LFTem8Rd+
	 xKjh4wX4d1xGwJs+dLzy5sgwsu24lyllFuarIFWaGfVvCUxg+IO6qsRrewKETu6XFy10R
	 Vm2OQ+cGGSqOd8vkOsiKLNlTOCkfHI1wHq9TIoWzOguT7yxNYO2THzffHYmN7SSEaJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548826;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ga+t/rZzcWboE7HvLTKdtdLCyPn93Zl5E0eHkv2OTHE=;
	b=np0BnJ93gZo1MxOLgWXQCKYyi83QEq9k5kemkaSb2zLw51WzpKR0NYKgoOj4DDCMeafN
	 Pp7tqA/UA5z5QxBQiCu476DC399XtZuW4MncI3yAa3x46LQpRLLQ/sRkvfoP5Oy76f5ba
	 hT/YekTr9h2oG0s4Mk6rDPPO2XmoP/zJHbL/X9oarkqNIa4SGnEgmnweIzd9k6mhXNhbx
	 NNjkF/+Ue1PhPhUiq9nYZmBQBTSvaw9kIekbo/lxb2SnD/LBg1MRqV34uj6s3DB7UNh20
	 rmeDqz7e2T1sSdqxv9XGh5UCnbTM9vZd/T9rxFxZQqeWEEFdmYf9d94TL2fitAc2NTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89A451F000DC;
	Tue, 29 Dec 2026 12:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548826;
	bh=ga+t/rZzcWboE7HvLTKdtdLCyPn93Zl5E0eHkv2OTHE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=drTjZgPT1UJeThSx9oIYDzf9/f9BSQ8AIjtlBIyO7gimMjbv14Cj8TgFAnCuVt8/Z
	 YTYPLKOOcCaxZ9Pvds3p9XChZYm3x+Rx5oi5MJnfPpBr7Ee3rjUpqI3ELEBKcHPRcD
	 xmj/6T9T1Vh4VlQvQ9NWcEw9AXR7b14B8wZntb4YegdruSHLXaVCBV8AzYa//SFPUg
	 CGvw4gN9tBi1u9yBRzHUL0Tf7FEScHwuSPAnqxmgemGZY1yGtPewO4EzKEjF95eHQY
	 WjZQDx8JJwS+BVzr6VABQtASMH4fvTs6gbt25Y9/oNlSOkp9Uyex++EPGpoyVTRykL
	 8AmWjHfcBAcWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 137E25865C;
	Tue, 29 Dec 2026 12:53:45 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:53:45 +0200
Subject: [PATCH] fs/ntfs3: validate dirty page entry size in log replay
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
Message-Id: <20261229-p-15-v1-1-50729319c3f4@akamai.com>
X-B4-Tracking: v=1; b=H4sIAFitM2sC/yXMQQ5AMBCF4avIrDXpjBRxFbFAB2OBtIikcXfF8
 kv+9wJ4dsIeqiSA41O8rEsEpgn0U7uMrMRGA2nKkahUm0KjtMkICzbWEkJMN8eDXN9N3fz2Rzd
 zv79buO8HroaAIWgAAAA=
X-Change-ID: 20261228-p-15-053217e5dd21
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arad Cohen <arcohen@akamai.com>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548824; l=2768;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=OxbUbtffJ7PEAfbdnWUUdK5c/p6Xgto61yDC8E4qfrE=;
 b=UmWo7O3UEmEF25Gf1kdt6AfvunJxCDSnLk45g4vnwNqweN1RIuxE4A2qw8alys61AWl6G+A2O
 rNFLAjOyFkjCb+wqoXb+DCKa0n0ydyttG0mQ099TIz25rPVp4jHEHrJ
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

check_dp_table() accepts a dirty page table whose entry size is smaller
than sizeof(struct DIR_PAGE_ENTRY). log_replay() then computes a wrapped
lcns_follow and writes the entry header and page_lcns[] past the end of
the table when a crafted image is mounted.

alloc_rsttbl_from_idx() also follows the on-disk free list without
checking for its end, so it can walk off the table.

Require the dirty page entry size to cover a DIR_PAGE_ENTRY, and stop
alloc_rsttbl_from_idx() at the end of the free list.

Found with an AI-assisted code review.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
---
 fs/ntfs3/fslog.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index da5c4523dce8..8a87ba892158 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -916,6 +916,16 @@ static bool check_dp_table(const struct RESTART_TABLE *dptbl)
 	u32 rsize = le16_to_cpu(dptbl->size);
 	struct DIR_PAGE_ENTRY *dp = NULL;
 
+	/*
+	 * log_replay() creates new entries in this table and fills the
+	 * fixed DIR_PAGE_ENTRY header, deriving lcns_follow from
+	 * (rsize - sizeof(struct DIR_PAGE_ENTRY)) / sizeof(u64).  A smaller
+	 * entry size makes that wrap and the header overrun the entry,
+	 * even when no entry is allocated yet.
+	 */
+	if (rsize < sizeof(struct DIR_PAGE_ENTRY))
+		return false;
+
 	while ((dp = enum_rstbl((struct RESTART_TABLE *)dptbl, dp))) {
 		if (struct_size(dp, page_lcns, le32_to_cpu(dp->lcns_follow)) >
 		    rsize)
@@ -1094,6 +1104,9 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 	 * interested and the previous entry.
 	 */
 	off = le32_to_cpu(rt->first_free);
+	if (!off)
+		return NULL;
+
 	e = Add2Ptr(rt, off);
 
 	if (off == vbo) {
@@ -1115,6 +1128,15 @@ static inline void *alloc_rsttbl_from_idx(struct RESTART_TABLE **tbl, u32 vbo)
 
 		/* Lookup up the next entry the list. */
 		off = le32_to_cpu(*last_e);
+
+		/*
+		 * The on-disk table may hold free entries that are not on
+		 * the free list.  Do not walk past the end of the list or
+		 * outside of the table.
+		 */
+		if (!off || off > bytes_per_rt(rt) - esize)
+			return NULL;
+
 		e = Add2Ptr(rt, off);
 
 		/* If this is our match we are done. */

---
base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
change-id: 20261228-p-15-053217e5dd21

Best regards,
--  
Shahak Morag <smorag@akamai.com>


