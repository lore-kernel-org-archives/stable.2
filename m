Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407435;
	b=Y13j9sllAqm9x2MTlI8Pmq1VHYSD4EwdD7r+VxTr/sl3+aZLRJqfSt8PE5WmRPvWy6ei
	 zClzQp0A/cYrSIyIrPUxelVx/G8QqoX4uUpCEWDwk9mZ51KuDXbK39tocD8fEQ/KFxSIe
	 VkdFJ8tDEWLAqhBjjTbnJmhbmp9deZmGlrFKI3yrrfFoVENjLGuyZ1ZFeOlHVZ53S+0Vd
	 xu6rnI+Qx+b352BTfWLuqOx2Sn2U/dkTgLXRxDwX+rjSg4wMQNSWt+hEILMBam7jfKRJ3
	 DGcakwzcR6DrloMu1ULEJam+NoG64ZeB/XsN34Fkag8CtIUH6sYi/ovResFLrBL78AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=G6k/FxpiEBW45D33qIlI3viCsdFVdD+1wwDTdDX4zbE=;
	b=qsGPVzq7hjwYMDR84pWj0KMcZu+MYoZAfHs9aSgXLS+7JVDqtSvxBiEjmKuvHN2hz1jW
	 LDViE2diuGTUhuBq7Xbuf1lEh6lfv5U6Ravwbrzxp2JRTYfQ3SSquLYlCQMokJoUejnTU
	 3RVagFI5PAw/lxYwaumMsAcPXlLwyK1E9ys+GoAeH56EZLLt1TFARNpVRyhx9n7IMKR14
	 QSnFwlxlrO1tNmvVPVJW1YTWJg3qbXbbegkipwenHr2O4Ait7jSJPQcRWiuE0OI4Re3bj
	 +6p+UmzaR2ViiE9P1syWpqDsCPP/hZdIlExJIipfmFynhPDvp+ivwU4Ru9W5x3IiHrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=rLaeHU9W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9909606A32A;
	Sun, 27 Dec 2026 21:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9909606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=rLaeHU9W
ARC-Seal: i=1; a=rsa-sha256; t=1798407405; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=L1Ep9yZWiUtzEbTHAdimS286DohQWch6KVy2E70gSbA07XNX4U2GyK+O6JQ3td6fRRBnAuoDBLQxEnsj2RaEDVhql5K0Hz4l4Berf3clURxMytqf0a4+LUIsRzBW6Tg4/bhptClL24pLYG/FPFGn4FQXyUWvyzszqGKLwuKGJ5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798407405; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=G6k/FxpiEBW45D33qIlI3viCsdFVdD+1wwDTdDX4zbE=; 
	b=V/FaxWZWm7JZXnXgtBB08odkLo+eC3rClRXxDtvTkbIG4S8wNDo7I1IrGF4/k8ZEI/t5JWgXFdO2iFIsfTVUKeN9shMxTwWikMstHZU6rxIkWBqpPlFrGj+CD0zKfVE/V+46j0IN3T/nf7lOVVUcMBnQdygCg+cxilQs9TW6gu0=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=rLaeHU9WyWwO6Ky5qBXuFzNU2YIUYUiqy16rvu/3OOCzaz1NAqR7CYbAKsoVJ8vHU/Six+ZQiLrjgziKBMcwQ2dqHaW9Yz98EgINmn88IpBfiiC5twp8B/RK56qZo3VCNgSSThEDOrevgdKWsxsS7GQHiyzyOj9iDHM71tEIjNo=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=G6k/FxpiEBW45D33qIlI3viCsdFVdD+1wwDTdDX4zbE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798407403539840.2497603126071;
	Sun, 27 Dec 2026 22:36:43 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ntfs: refuse FIEMAP on compressed files
Date: Sun, 27 Dec 2026 21:36:41 +0000
Message-ID: <20261227213641.1851627-3-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227213641.1851627-1-luciano@lucianonery.dev>
References: <20261227213641.1851627-1-luciano@lucianonery.dev>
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
X-ZohoMailClient: External

In a compressed file, a compression block that got smaller is stored as
its compressed clusters followed by sparse clusters. FIEMAP does not
report the sparse clusters, so the block looks like a short extent
followed by a hole even though it is full of data.

cp from coreutils 8.10 to 8.32 uses FIEMAP to skip the holes of such a
file, so the copy silently has zeros in place of the data:

  # cp /tmp/m/text /tmp/copy; cmp /tmp/m/text /tmp/copy
  /tmp/m/text /tmp/copy differ: char 8193, line 1

Return -EOPNOTSUPP, as is done already for files with WOF compression. cp
then reads the whole file. ntfs3 refuses FIEMAP on compressed files for the
same reason. filefrag then falls back to FIBMAP, which needs root and still
shows the clusters as they are stored. Small files whose data is in the MFT
record have no clusters, so FIEMAP still works on them.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 and Mythos 5.2 subagents.

Tested in QEMU on a volume with 4 KiB clusters with cp 8.32: the copies of
three compressed files (text, text mixed with random data, and one with a
real hole) differ from the original on an unpatched kernel, and are
identical with this series. FIEMAP works as before on files that are not
compressed, and on a small compressed file whose data is in the MFT record.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
Applies to 7.4. 7.3 needs a small change of context, I can send a backport.

 fs/ntfs/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 2b13a00572ea..98be4fb299d5 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1315,7 +1315,11 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		u64 start, u64 len)
 {
-	if (NInoWofCompressed(NTFS_I(inode)))
+	struct ntfs_inode *ni = NTFS_I(inode);
+
+	/* Sparse clusters at the end of a compression block are not holes */
+	if ((NInoNonResident(ni) && NInoCompressed(ni)) ||
+	    NInoWofCompressed(ni))
 		return -EOPNOTSUPP;
 
 	return iomap_fiemap(inode, fieinfo, start, len, ntfs_read_iomap_next);
-- 
2.47.3

