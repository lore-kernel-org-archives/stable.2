Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762237;
	b=oML+RejYrhJhrcW9G1kAf98o7O3AM/ks/IkWPJJIxyLUT3ZcUNbuJKVUXQF+5gZzpEEJ
	 jNjIqcs/UMZWhQFG78d8LsTYz/L6sJNmRFvBRIZvtbVWHdYkKOCFvbV6oKsGPPuTwhC10
	 oB0IYLDUsgZpYi9kH5RFZ66AvGadYs3rupaknzM5zKMsf0MObPvKB3RBCgo2J+m3jlKPr
	 jQf/3gG7WnU+6hiYF+J9DBQdEGPYC57iHjHfsnWhjDrHowLuyRKqvWszpcHUJDJxjLmaf
	 isewc4X4RhsvOfAeIQUO0n32tD76bWe7XODjVVCGusHOQ/RljQOA/uwiQmbTswAdnTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762237;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=y+9xirmAHfWtyyojCwiu/DEWz4lABShiPacNX+XpvnE=;
	b=cMgJoKI6lCYnxKEZAcGKPi95VYY6bkkgTZFbPNeUVGiS3gcndtGM/Opc8jxhSzLB7lnD
	 aUuE4fimgxaZtjpAUKpZ2lGz0zMs8qmSS53cnOqCDZZstvmTCxXNH4LDg8kKtlkPy1BqO
	 Gul0I1TS+AK9iFx39YC20BXYM5/4NqmVYgFjkNL0bhe5hIEH1emN45popsaIY2zLOS1C4
	 M9JMTKbIgvlObsbwLKwHbDIwzKx84cl/1zgyAKRRw9497XmSiFpFb5NEFW0vlRXbO34NJ
	 JptzSJerGdiHqNB0gzo7rXVZXKR1IcWKjr3ivaU+tjhs2e/eTNtzc6jQREOSX7njTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Bz6RsRmO;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F1606A31A;
	Sun, 20 Dec 2026 10:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=Bz6RsRmO
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190e21a6;
	Sun, 20 Dec 2026 18:23:47 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Steven Royer <seroyer@linux.vnet.ibm.com>,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] misc: ibmvmc: Copy user data before acquiring hmc->lock in ibmvmc_write()
Date: Sun, 20 Dec 2026 19:23:45 +0900
Message-Id: <20261220102345.4081305-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292fa9d7a03a1kunm60a2fe8dab92f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUhCVklMSx9MT0pOHhhJQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=Bz6RsRmOHNKOs2CuUk6BQoOLoEKvmqgtvh78lpKXw8iubTvOHjcYGgauMzT1PW7vrPJuguHAAyLGjnNnPuUuXjTaohBS13TbA7U8a5OwxzR+rre15uYW6/Ey7SEjQJdFfRttxkXjourCxQmUdGFpR2WAdTyNzkS3OkWjvLOPuBM=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=y+9xirmAHfWtyyojCwiu/DEWz4lABShiPacNX+XpvnE=;
	h=date:mime-version:subject:message-id:from;

ibmvmc_write() acquires hmc->lock with spin_lock_irqsave() and then
calls copy_from_user() while holding the spinlock with interrupts
disabled. Because copy_from_user() may page-fault and sleep, calling it
in atomic context is invalid and triggers a sleeping-in-atomic bug.

Dropping hmc->lock around a copy directly into vmc_buffer->real_addr_local
would risk a use-after-free if a concurrent HMC reset frees the DMA
buffers under hmc->lock. Instead, validate the write size against
ibmvmc.max_mtu (bounded by MAX_MTU, 16 KiB) and copy the user payload
into a temporary staging buffer with memdup_user() before acquiring
hmc->lock, then memcpy() into vmc_buffer->real_addr_local under the
lock and free the staging buffer after unlocking.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=powerpc pseries_defconfig + CONFIG_IBMVMC=m
W=1 build of drivers/misc/ibmvmc.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 0eca353e7ae7 ("misc: IBM Virtual Management Channel Driver (VMC)")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/misc/ibmvmc.c | 51 +++++++++++++++++++++++++------------------
 1 file changed, 30 insertions(+), 21 deletions(-)

diff --git a/drivers/misc/ibmvmc.c b/drivers/misc/ibmvmc.c
index d03aeb8dea8fd..d35c0342f1fa3 100644
--- a/drivers/misc/ibmvmc.c
+++ b/drivers/misc/ibmvmc.c
@@ -1036,7 +1036,7 @@ static unsigned int ibmvmc_poll(struct file *file, poll_table *wait)
  *	0 - Success
  *	Non-zero - Failure
  */
-static ssize_t ibmvmc_write(struct file *file, const char *buffer,
+static ssize_t ibmvmc_write(struct file *file, const char __user *buffer,
 			    size_t count, loff_t *ppos)
 {
 	struct inode *inode;
@@ -1044,12 +1044,9 @@ static ssize_t ibmvmc_write(struct file *file, const char *buffer,
 	struct ibmvmc_file_session *session;
 	struct crq_server_adapter *adapter;
 	struct ibmvmc_hmc *hmc;
-	unsigned char *buf;
 	unsigned long flags;
-	size_t bytes;
-	const char *p = buffer;
-	size_t c = count;
-	int ret = 0;
+	void *kbuf = NULL;
+	ssize_t ret = 0;
 
 	session = file->private_data;
 	if (!session)
@@ -1059,6 +1056,22 @@ static ssize_t ibmvmc_write(struct file *file, const char *buffer,
 	if (!hmc)
 		return -EIO;
 
+	if (count > READ_ONCE(ibmvmc.max_mtu)) {
+		spin_lock_irqsave(&hmc->lock, flags);
+		if (hmc->state != ibmhmc_state_free && hmc->adapter)
+			dev_warn(hmc->adapter->dev,
+				 "invalid buffer size 0x%lx\n",
+				 (unsigned long)count);
+		spin_unlock_irqrestore(&hmc->lock, flags);
+		return -EIO;
+	}
+
+	if (count > 0) {
+		kbuf = memdup_user(buffer, count);
+		if (IS_ERR(kbuf))
+			return PTR_ERR(kbuf);
+	}
+
 	spin_lock_irqsave(&hmc->lock, flags);
 	if (hmc->state == ibmhmc_state_free) {
 		/* HMC connection is not valid (possibly was reset under us). */
@@ -1107,22 +1120,17 @@ static ssize_t ibmvmc_write(struct file *file, const char *buffer,
 		ret = -EIO;
 		goto out;
 	}
-	buf = vmc_buffer->real_addr_local;
-
-	while (c > 0) {
-		bytes = min_t(size_t, c, vmc_buffer->size);
-
-		bytes -= copy_from_user(buf, p, bytes);
-		if (!bytes) {
-			ret = -EFAULT;
-			goto out;
-		}
-		c -= bytes;
-		p += bytes;
+	if (count > vmc_buffer->size) {
+		dev_warn(adapter->dev, "invalid buffer size 0x%lx\n",
+			 (unsigned long)count);
+		ret = -EIO;
+		goto out;
 	}
-	if (p == buffer)
+	if (!count)
 		goto out;
 
+	memcpy(vmc_buffer->real_addr_local, kbuf, count);
+
 	inode = file_inode(file);
 	inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 	mark_inode_dirty(inode);
@@ -1135,12 +1143,13 @@ static ssize_t ibmvmc_write(struct file *file, const char *buffer,
 		goto out;
 	}
 	vmc_buffer = NULL;
-	ret = p - buffer;
+	ret = count;
  out:
 	if (vmc_buffer)
 		vmc_buffer->free = 1;
 	spin_unlock_irqrestore(&hmc->lock, flags);
-	return (ssize_t)(ret);
+	kfree(kbuf);
+	return ret;
 }
 
 /**
-- 
2.34.1

