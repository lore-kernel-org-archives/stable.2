Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772926;
	b=qQoS6VA5oZ0Yh7jwz25kcOn7C0TagbarE4qEgwL68oS0zlMDsLafeAr1sN9mIAzVbjOp
	 uwfJ3VvoqdYcZqvzid/qDiKQP7xP+zEQgcgkEgC+iOt0nNRKBiOno5BRZalmiQTnqFVNF
	 83SjPFhcl9bQpNyp4WjIix6wUCvBjrIXC8xfUAaAx46I17lgrrzRw1DQwyBAVF5/MUc4g
	 vUPGetxHI1jNk3jH0lI/T53Cpdr2Wc/TztR3Azs8HrIKj3FTp+CoytChf+uAVCJVO1rIj
	 aTPSaqUJGoHSua4m6zIw/geOEU9eh5YvFZ8wsK+c5eCCx0PD3yGFByNcbShdKt5J8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772926;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=8+99AyEKMh4EZlgKv0A/r0a+kNS/hJulvtZ+sJpmpNg=;
	b=d8F0XQoPMu9mk5A1PQ3TskyK3lLJPs6AY9fRGxcmQMMfdxQ46AN9h2/lvakT3hblKzgi
	 NKjaOLa1GsjaJfs3uEA8RZ4d+Eek8qSeYFXmO91FphYlCK+gxT1r7+iEfddPtSXwnvVbD
	 2249ZR010icW9Tz6XCgxtcLyPtLvCOhFiEViV2paP2BEh+bFDZsaU5U13puryLE3ETiGF
	 rFcW6QscXbRVOxAumiF6AJbu1/yvNuimr147LtjMQcyYf+P8rM8exyv20fEj2jxmvN8U2
	 aIcZttdfLw2IFV6Bk99o84iYxGtj+KdLLsiJsaIN//anZLJBxC1mtRG/ruyaiDCrajQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ldLqy+t5;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99097606A31A;
	Sun, 20 Dec 2026 13:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99097606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=ldLqy+t5
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192353a6;
	Sun, 20 Dec 2026 21:22:01 +0800 (GMT+08:00)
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
Subject: [PATCH v2] misc: ibmvmc: Copy user data before acquiring hmc->lock in ibmvmc_write()
Date: Sun, 20 Dec 2026 22:22:01 +0900
Message-Id: <20261220132201.4162990-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa2939dcc2203a1kunm38d4f5eeb3f40
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0xJVh8aHUseTU4fGkoeTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=ldLqy+t5OFQ1rGWt/6h/zD+N8WvFlSA8pvMCNH7X1fLaJcEr6HSqPDiHbAL+IPI2rOCryK4skYmi5uiZyiCBSE7AE9yLjPRkizyO6sBfaA7W2+fH8YX5mXLOXr8xM6LSvJcGB/OHIiVKUJxr6/KJSDB8zT1+zvYOUI2gDZ4TIEk=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=8+99AyEKMh4EZlgKv0A/r0a+kNS/hJulvtZ+sJpmpNg=;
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
lock and release the staging buffer with kfree_sensitive() after
unlocking. Pair READ_ONCE(ibmvmc.max_mtu) in ibmvmc_write() with
WRITE_ONCE(ibmvmc.max_mtu, ...) in ibmvmc_process_capabilities().

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=powerpc pseries_defconfig + CONFIG_IBMVMC=m
W=1 build of drivers/misc/ibmvmc.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 0eca353e7ae7 ("misc: IBM Virtual Management Channel Driver (VMC)")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Use kfree_sensitive(kbuf) instead of kfree(kbuf) so staged HMC payload
  data is wiped before being freed.
- Pair READ_ONCE(ibmvmc.max_mtu) in both checks in ibmvmc_write() with
  WRITE_ONCE(ibmvmc.max_mtu, ...) in ibmvmc_process_capabilities().
- Link to v1: https://lore.kernel.org/all/20261220102345.4081305-1-runyu.xiao@seu.edu.cn/

 drivers/misc/ibmvmc.c | 56 +++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/drivers/misc/ibmvmc.c b/drivers/misc/ibmvmc.c
index d03aeb8dea8fd..83a72e1400e0c 100644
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
@@ -1072,7 +1085,7 @@ static ssize_t ibmvmc_write(struct file *file, const char *buffer,
 		goto out;
 	}
 
-	if (count > ibmvmc.max_mtu) {
+	if (count > READ_ONCE(ibmvmc.max_mtu)) {
 		dev_warn(adapter->dev, "invalid buffer size 0x%lx\n",
 			 (unsigned long)count);
 		ret = -EIO;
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
+	kfree_sensitive(kbuf);
+	return ret;
 }
 
 /**
@@ -1724,7 +1733,8 @@ static void ibmvmc_process_capabilities(struct crq_server_adapter *adapter,
 		return;
 	}
 
-	ibmvmc.max_mtu = min_t(u32, ibmvmc_max_mtu, be32_to_cpu(crq->max_mtu));
+	WRITE_ONCE(ibmvmc.max_mtu,
+		   min_t(u32, ibmvmc_max_mtu, be32_to_cpu(crq->max_mtu)));
 	ibmvmc.max_buffer_pool_size = min_t(u16, ibmvmc_max_buf_pool_size,
 					    be16_to_cpu(crq->pool_size));
 	ibmvmc.max_hmc_index = min_t(u8, ibmvmc_max_hmcs, crq->max_hmc) - 1;
-- 
2.34.1

