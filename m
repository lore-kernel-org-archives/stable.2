Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798737102;
	b=uA4Q4k6UkI8mGsT//vKj/gEqd3vTMnwS+sypPUl9bqnR55StIqYLUNXNG0ovqVtwfZ42
	 L/uWqqytQw1J5B5YBtpjC7gOpJfuZhNZAn15IDBEdXz3jQC6fFM404AdqA9dOSwwWFdgz
	 D4ThxHmaLnbAwJsIWBN4vxJJD+7DGa9//X1Ol4Qq4exsAHcCxiRNfYnXml3rwr3YkyCxA
	 N3GyQgfZGul1M+k6+cLNEZNU0tvHfxLIeim86vhFuRWuuqvAN++hwdHoAOhBrFTsvinhP
	 2gTGwOHJPV6WcnHK1I9yy7HLu0YuE/MoiQ0jbwpUp+n/djySbDqzMcv+Sz+By2hwyog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bAXTfRQuOyNAItTwJFeTqCy8W9n2g3W7TI/LFy3LMYY=;
	b=frK7uz7E0bpOldy4ThnymWD+d8wTZZEGdDBN4JRXf56dcSNGIqddmYLIg5vZIFur2V2Y
	 /10Jh1jGSv32CejaNe0Swk4qxyYo/aBcfj5NVpeyluES33N+e1MijLsfODZbKLfwjqh8h
	 JvxT9ESX8cRMOLVsKqMqPTrUN3G2+9HmdngEg7pe13m9IN6+bcGY2f8R2WvCduWZ98zOX
	 gsLMorCOuYbeSqd/VZB+Ynbpsr7ymU1RezMEVC2BlyImOVwAp6ufCPTHTJWBQVTJfPPYd
	 VTKI96VV5sVm6lasleP4KOf9kLnz0sGkrwo0YpLIqYZsDNKio5kAMivj3TtGqEpkyxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EXvF/+RR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FD9606A685;
	Thu, 31 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXvF/+RR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798737102;
	b=DQ1qpV8C3HCGO/t2Luj6z6EjJZKA6udXZMksHr2THLPQtvAtzuT7r647ZxwrSD8421xc
	 5a6WCgcHRnEXnLs4aRHP5dDULOyucw/W1ErjzJcI78ZJs/a0FEDDGzYLkPslRN0bHCJf1
	 vHx4jK2VEIG7zTy+WSr9X2brYfXQGySOC7AO9kggAo0qx5g0nBcZnrkLraTL6kRXmB7DI
	 GFixL48+e8wCJLwoQFEFzXshOSoMO2gWvdnLeRaHyK1ipHD2rMN9+uZcnRNNDy7SLTECg
	 Zr8RWrbOIct2d1gEMb3I4623nQdeXBqefRkB6SdKwkz8unGPRyGS0uw0zZPglQeVjmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798737102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bAXTfRQuOyNAItTwJFeTqCy8W9n2g3W7TI/LFy3LMYY=;
	b=e5QefIBM16arvWNMscZAnvdSvRvPits6z/5KIk/xvNOM3y35UtEY4x8zqV9IML/AtWY2
	 KlaRSXAPueQSN6tJ5RtYENLc46pUsi7OcUsBPzYjvsksWPKux1TVbQ+xmgnV/qN7/xify
	 29n/htebOqilFIETeU2L3hc6Iizxmgqcw61oMYeDBETrg2YdKIr5b9dwENaJawZhQ9piN
	 rynG5OAKteMHacssnbvUR4Q5Xc/H/CSomFH52kXrhRCeciA1GmtrlkRpGKyIKWnMJYLDO
	 JBHONttTahBYxkFvKlvkPzUQa8zM2SNNd4cKXX+kli0J/5g4tMkHts1nyzmsJYt/NOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C834B1F000D1;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798737102;
	bh=bAXTfRQuOyNAItTwJFeTqCy8W9n2g3W7TI/LFy3LMYY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EXvF/+RRyJtY3XQ67sY12jdzvwPmzvjXusDtPc73BsQWBqwk2T2B1JD1cy2wj/2Qu
	 zg1WW4sh7TBNQdRgqcxs9XV6juARaDTsDivBrhqqvYev7CnWvBYv05RtMLdxT3FUGf
	 pvC8QYbA1ebPMsea4pCxRDXE8ofiUYy/W2Uln6z77bFdjBBmNZc6fEr3rtFKXhzsqC
	 tWmnL8XGqO/0hrnHfl3wK1Cl1+Xw1U2l3CyydeazzTK9UzsOSR593V574etPfzmOgd
	 gIqNvzHhUg7KU1aQMJWmxQWqLau2+Imqn59nB/GSrWvcxJ8EN4h11oTeHLOiVedjJl
	 LDPBEKo9PmBag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58F2354E28;
	Thu, 31 Dec 2026 17:11:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 18:11:43 +0100
Subject: [PATCH v9 11/16] ntfs: refuse a store through a mapping of a
 compressed file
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
Message-Id: <20261231-b4-ntfs-compress-fix-v9-11-42fb848c3f49@proton.me>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1653;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=cK0h0mjILPdINHPlQeVtPv9ILA7qjvXt+BfVrWEngTg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyznuN3b3KxnV/Syh/3VGVHu/vubyXLtTbsu7Rzp3PO8
 egjco8COkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRm0oM//PDHWYomgRd3u6a
 6daW9jio97PR0YtHtne/fv6xx/Zz/yeGf7q/nG2jpiSVR32Tk/CcsZnz5uTwL97vXIO2+plr/2/
 n4wAA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs does not support mmap() of compressed files. However, an empty file
can be mapped first and marked compressed with the system.ntfs_attrib
xattr afterwards. A store through that mapping then dirties a page
of a compressed file. Writeback writes the page as it is over
the compressed data, and the block cannot be read any more.

Refuse the write fault. The file is empty when it becomes compressed,
so no page can be mapped writable before that. A write that raises
the size takes the invalidate lock, so a fault that finds the new size
under that lock also finds the flag.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index c3640e7e465..7ffbff08292 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1255,7 +1255,15 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
-	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
+	/*
+	 * An empty file can become compressed after it was mapped.  Look under
+	 * the lock, which a write takes to raise the size of the file.
+	 */
+	if (NInoCompressed(NTFS_I(inode)))
+		ret = VM_FAULT_SIGBUS;
+	else
+		ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next,
+					 NULL);
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
 	return ret;

-- 
2.98.0


