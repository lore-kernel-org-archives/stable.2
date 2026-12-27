Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407436;
	b=4hkonQXUbxaDzg8g2MxJgGp7JM72zax6pUuI3NTf4m1tEI+njQfYN0C14WVVIEHe6Wbc
	 4KQVWYDt9g2VkGSDmV9OTLV2bLAKyRivV0vaVg5Ybv4rJXInnwtr/XWm03h0l2y2V0Gqz
	 HIujVw8T49jO7X30ejryvpcSVgEv4w5g3fx7D+8vOma//6dKmKO6UFMOAvQLnacElRjUA
	 m8SAqctbzVEmDT/rpovDf0ZUYftX1N0caByoIpTjUR8v0TL0p8VIkkr/9r1IBXPkB5rkd
	 VyUI9z+VScnroqyxg0sGjf9Fr+c/j43ECY1Hpd8EpaGO5AAXCoFPa+NaOjorxbbULKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=IAZMNqgtbyZaDNtMenQaV5t3mUUZl0si6X7B8BYUwV0=;
	b=Vp9jQs+AA13sei3kogDhBon8SOT3uahxEUjOCc11sNpKBS4Bs4iTQg29y0VzM9vvD4OV
	 qgUt23rNHUcZjg8OPOQ87C2AKAzMUdxLEPUqph0igLzSouaz9y+Z2AhtCiCfdDpO6dUTT
	 FDdTeMvHcCcN5ta+Eh7sfaBRGS20q9JRcctOy3an1n3e/FEWeW6XZ4zgL0NikHtZW4DQ5
	 15DKIb12psOCWJfmVF/+e90XLI0XTDyiGwXCJ3qKgNeL1A/+cqjx1OnU+PBgwhQDVeq5M
	 cP56yMLVURozqPRCgGHFbhzbK5IUmMsbarxaHrK5yIjw5Vyip6NimbMRSRpWA07r8kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=qJ+3XNbN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF75606A32D;
	Sun, 27 Dec 2026 21:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=qJ+3XNbN
ARC-Seal: i=1; a=rsa-sha256; t=1798407404; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Lo48JzBhDMcC+u5acyUWwAimFLrO1Zj9Fdh5BXS06bgwLNBF2kA6UrbUJTHunBUwycsm0ynzsVCKnpqN2NkzBLqylEhpPF6+7NUfL4sz27q0gLQNObMV0Cqp/nJIWSmPXsIJpxLPPzTySpWe1vmiwFobypqDdOix3nhQFELRfM4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798407404; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=IAZMNqgtbyZaDNtMenQaV5t3mUUZl0si6X7B8BYUwV0=; 
	b=YYCz8CvE5VnfahUrFGsyr5AY+gUpRGK4NrN6ShzH/qFFPx0DQE1DLoxd8O2GY37xHsZgRno5BmGwNLJRSB+/s293W697419YiddJq6ZTKZv331TmgAeQSteyk4efU+OqpGLT6rCWaY7Oh55CEASmXJiC5MFGPdWPm38xLPp1h00=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=qJ+3XNbNYYUktwoMFe+GLMFmBaddj9E4+ASVGwx5YbpJcHy6hjfQpiWH4FCPqkABNaFwCzAtECAwyfyPT3Sl6qaLCbN/pcIoUrA+HYwJ8OtrnzCPXEb6y6cYaXCYgLruB93L6XKcklht8UBq5Q++mXQh2lpBYg9GjFh+64J1d/I=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=IAZMNqgtbyZaDNtMenQaV5t3mUUZl0si6X7B8BYUwV0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798407403087399.13070347762573;
	Sun, 27 Dec 2026 22:36:43 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ntfs: do not report the data of compressed files as holes
Date: Sun, 27 Dec 2026 21:36:40 +0000
Message-ID: <20261227213641.1851627-2-luciano@lucianonery.dev>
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

lseek() with SEEK_HOLE and SEEK_DATA looks for holes in the runlist. In a
compressed file, a compression block that got smaller is stored as its
compressed clusters followed by sparse clusters, and those sparse clusters
are reported as a hole even though the block is full of data.

cp (coreutils 9.0 and later) uses SEEK_DATA to skip holes, so the copy
silently has zeros in place of the data:

  # cp /tmp/m/c /tmp/copy; cmp /tmp/m/c /tmp/copy
  /tmp/m/c /tmp/copy differ: char 4097, line 1

Treat a compressed file as data up to the end of the file, which lseek()
allows. This no longer reports the real holes of such a file, but the
data is always right. Finding the real holes would need a look at the
first cluster of each compression block, as ntfs3 does.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Mythos 5.2 subagents.

Tested in QEMU on a volume with 4 KiB clusters: the copy of a compressed
1 MiB file differs from the original without this change, and is
identical with it. So are the copies of a compressed file with a real hole
and of one that mixes text and random data.

Fixes: 9c87959601e8 ("ntfs: update file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
 fs/ntfs/file.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed348be..2b13a00572ea 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -720,6 +720,17 @@ loff_t ntfs_file_llseek(struct file *file, loff_t offset, int whence)
 	    (whence == SEEK_HOLE || whence == SEEK_DATA))
 		return -EOPNOTSUPP;
 
+	/*
+	 * A block that got smaller is stored as its compressed clusters
+	 * followed by sparse ones, which are not a hole. Only a block that
+	 * starts with a sparse cluster is a hole, but iomap does not know
+	 * about blocks. Report the whole file as data.
+	 */
+	if (NInoCompressed(NTFS_I(inode)))
+		return generic_file_llseek_size(file, offset, whence,
+						inode->i_sb->s_maxbytes,
+						i_size_read(inode));
+
 	switch (whence) {
 	case SEEK_HOLE:
 		inode_lock_shared(inode);
-- 
2.47.3

