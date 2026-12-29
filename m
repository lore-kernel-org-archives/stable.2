Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548709;
	b=mzHbfin4FMzRmkpsyeuhtlb2KH6hdZ1SDvslM9WDDBBPis6+hrQRx189vB322wAFkFl7
	 uSSlQn/pQPJNH540IX63HPaVVwNobhRLIJQu9Z0DScXceJHbRKn9/ZtiZzYqj83JUltJ7
	 +PYTgPRLShrJRzDQ7A/IPHp6Rw3wtA3dR08Ur++27OpVYmz76Wk1KwJuxvpK2vFSYhsse
	 +Tcw+oQB/CDtPqkBI7BUfSRM1h9H7BTPa9jhNEMa3SVt0QxuWJuHWrg5yP4uBI3yHiSPa
	 VNPG2MrAypBsSuV7M+lXbZ4kEdEwnl1xUGxaSuK1JR19dnPpD/XbZnSBQlrG9gq4zIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548709;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jkvUg6OqhSrqWqcmIuDmgWfTKhh80WpmmMnA78+BXGY=;
	b=Nvo/f7VJHKmXfVN6rgJqlbdCMd1T7dKxbVKbk/Lix4O9jskHaoGvx1k7d8J99EwGYRAQ
	 T1nggcnvocVuTV+JkSQelZnLysFeIW0ADl6/NGPNhMzuNwh3qb99IlPk2pCExX0ZXFhPC
	 UtHmOqgVjqPPAA5HRy47bcnH0dvoeGhX2Bv6MbQLwrodrOT4tNFavC8N2mqoUR9yC9EHO
	 jqUmnVhBoAAAwD42TsaBDMQeuuEbMiDijwvi6geMxC3HKBA9beWoM4O9G1hCYNmHdHG2A
	 0k+7hllPd0xT8s7aytjhe/EGZoDCFDhy3EhnoPQ6aanmdTlUa4DO+FQAvNSdrdSLWzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez5jbQKH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBED606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ez5jbQKH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548708;
	b=FFHIjjXLSOM+f6v7xl+CYiVKeX3GiraC3MBRAHYCkmhn0mp8kuHFdOD3URtEMOmeM84f
	 dQbYTLfJ0NyjBYU+wwDdv2rHKeCexLDh//qfNJJMtrxFPX8YiKLI463HM21Luhl3C7Dl6
	 JzM/T+vifYyBITG4Yahl8v0g9R8PtPxiI/B1td1wzTv3ETa9BqGZkHN48/xPJzL6WTxYL
	 PVmvhDEnIQVfsOHxHGDbICMHktshB+TfbSWzqRCOv9wz8xdSOT76eqIxZl8KOaPJNoSL8
	 JoNfrt+l6BUJooQmwyi8fTTcDCo/DHnEGUDYRPzNul1dtuZP0ai3JKoi2Y6ETBO4Rew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548708;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jkvUg6OqhSrqWqcmIuDmgWfTKhh80WpmmMnA78+BXGY=;
	b=PYehC1P/JSVsjE/BV8awWP2XJezscEhU5DrEiPCrpdUfZBP7NdQbRYSl5bc3E/BX2BpH
	 qibdnS0+C1S8oQQHzWSVyCF6iUToCDCIwQGWqhfHxZ7YOspkL2vBnBgU52pEQm5pw3Htx
	 S9+AeSLdwoRwQBlPfBobuXYAFP45HXFcTbOA8fRGJ9ZREFoag6E1025s69kateCAu0izC
	 nAvrGpB6esO/PBcM8gD1YG1beaynL3E1R0+EnKuYc1FgAk/zNiN9FVdRrXDtkzj/tPfEW
	 vntqkim4X8TrMozmvXgSlONes7VnQiLCPdNFqswJFMu+NZAtwCPaANQS2YGaVoSn9QA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7C7341F000D9;
	Tue, 29 Dec 2026 12:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548708;
	bh=jkvUg6OqhSrqWqcmIuDmgWfTKhh80WpmmMnA78+BXGY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ez5jbQKHWojH0+9UGLGoTBv9RTIGhm7f0cD4f42+u+XvzS7KDC5L5w01Nt3GBwhuf
	 RHUa6OWk7U+J39VFFUOhTJxMjdXcdtvKFPtg9/kdAMlQwgolEK7en0cMRpfKFi6rwP
	 D1nxWoqZaX8QCZWm+4OG/a1U4k4O/dEukm36for+otiAZVMzFQ/4TyZmHhRdIEYTiV
	 mlRq24TOOZ8zR+7bOQJxtKC2RF39qaClPjID0pkVdUi00Y5pPnpahSkZ1wYRDmClF1
	 C6Hxl8qsxAxamSUz6EZ2anxBUXPZvYvsVtXEK0jhkxEgTh4v6EYKLu3mz4lLtaOGYv
	 5gtWbfyHdBc+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D27E58663;
	Tue, 29 Dec 2026 12:51:48 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:51:48 +0200
Subject: [PATCH] jfs: validate iag agstart in diAllocBit()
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
Message-Id: <20261229-p-30-v1-1-c41e78c099dc@akamai.com>
X-B4-Tracking: v=1; b=H4sIAOOsM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdYwNdQ6NkQxMDcwPTJCNDJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAE2qsdRoAAAA
X-Change-ID: 20261228-p-30-12c140705b21
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548707; l=2631;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=S346tca568prT/txpU/WnrGCyfywgGuDtyAZj7gcTN4=;
 b=uxIbnzqk/5wOgnw3O25Fo7HlZB485wLnT6T6v7hZKkAMfjzL3+o5ge7kqj2g6Y4PrjFtNdrFg
 rIFtAHzqwoIBvCqCdp+BGD5RdFMu/NESdOs72TRGH0ZtryPBdabH9ui
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

diAllocBit() derives the allocation group number from the on-disk
iag->agstart and uses it without a range check to update
imap->im_agctl[agno]. im_agctl[] has MAXAG entries, so a crafted image
whose AG free inode list (or the parent's IAG on the hint path) points
to an IAG with an out-of-range agstart turns inode creation into an
out-of-bounds write relative to the kmalloc'ed struct inomap.

diNewExt() and diRead() already have this check. Compute and validate
agno at the top of diAllocBit(), before touching the IAG or the AG
control structures, and fail the allocation with -EIO if it is out of
range.

Found with an AI-assisted code review.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN/UBSAN kernel in QEMU with the crafted image; not tested on real hardware.
---
 fs/jfs/jfs_imap.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/jfs/jfs_imap.c b/fs/jfs/jfs_imap.c
index b84ba4d7dfb4..fab5a6f8c4e3 100644
--- a/fs/jfs/jfs_imap.c
+++ b/fs/jfs/jfs_imap.c
@@ -2013,6 +2013,15 @@ static int diAllocBit(struct inomap * imap, struct iag * iagp, int ino)
 	struct iag *aiagp = NULL, *biagp = NULL;
 	u32 mask;
 
+	/* get the ag number of the iag and make sure it is valid, as it
+	 * is used below to index the in-memory ag control array.
+	 */
+	agno = BLKTOAG(le64_to_cpu(iagp->agstart), JFS_SBI(imap->im_ipimap->i_sb));
+	if (agno < 0 || agno >= MAXAG) {
+		jfs_error(imap->im_ipimap->i_sb, "invalid iag agstart\n");
+		return -EIO;
+	}
+
 	/* check if this is the last free inode within the iag.
 	 * if so, it will have to be removed from the ag free
 	 * inode list, so get the iags preceding and following
@@ -2040,10 +2049,8 @@ static int diAllocBit(struct inomap * imap, struct iag * iagp, int ino)
 		}
 	}
 
-	/* get the ag number, extent number, inode number within
-	 * the extent.
+	/* get the extent number, inode number within the extent.
 	 */
-	agno = BLKTOAG(le64_to_cpu(iagp->agstart), JFS_SBI(imap->im_ipimap->i_sb));
 	extno = ino >> L2INOSPEREXT;
 	bitno = ino & (INOSPEREXT - 1);
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-30-12c140705b21

Best regards,
--  
Shahak Morag <smorag@akamai.com>


