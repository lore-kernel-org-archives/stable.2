Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984218;
	b=dqGg5m6gQVdir5IaUvCermmmXfDblFCENWoH64FBNIwKrRevZQRubckIVAGZxtqJDoV1
	 dc6RgvnRrKqPEVHjvtZcqiXNVO9vCtqxyQPtGuPGsqopwSqpR32uWIED/lJca8HVbrnYo
	 XPFHRivXI/4Hwk5q4wH2Zdi4cyBaGypMaFu0jhekXNeiuXOW4UVmRVEC91o8DS3/aKchi
	 j2rs7Vh5zmTco0qnkcr5+HELmW8RPlxHxekX56813P+Tg1aRBOcWHFnRPyxBJNBnFOqVw
	 JtIWbxEsFNZSz77j2VYeCBeGB6CTR67izW6OmWINXdjMFDOjeoM/wS2sPqytTik3XHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984218;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jFbdiN0VJHXDeW5Du0vAbTjUuJm/5W3GOOgMzsP0VA=;
	b=ZeDPiRWVdOTe8Al1BUXUcea/f4Bd5KYwL06vNBhnuPlp1EQoSeftdmP8XqcVt4ahN+qQ
	 ArloIEmwGur9DWlNPAr6CJn99Eew5FgjfE1g6aaXh3GlYerkarz5Iou8wPvUhp9QuqoSO
	 GJN8FomJKco7VHtNQDzJZOUk8rmt9HLOdx/shVxlLZxQ9cjl6ae6ddGQt7siXZETzvttN
	 TSUIts02s5Z5PIPWotr3jV2g6UQuyvsDF2YJ0GN/RsDkaJsLQmkX3euxrpe/BcZ8qZa5w
	 n191AG0mPkSbVdYslybomo0s2Npf/kyVjjqmZqfIPrH+CMatWtgqfmjyPQWuVmBgZNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=I79ah+nY;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFE7606A329;
	Fri, 11 Dec 2026 10:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFE7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=I79ah+nY
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984210; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=1jFbdiN0VJHXDeW5Du0vAbTjUuJm/5W3GOOgMzsP0VA=;
	b=I79ah+nYi8T5CLBIRlfgYZjM9iWFDfgH8U2VGfa1otPX2cRCikaAJtJx09tHWX43K6lAGMxOD1g2YwGyPBNpcPYn5CNlo88QYvuz0GOfAXZn1t6oNbcKgVzLP/ig54nXjvNvwafN6Beg8Oh8HfvBH5kk3aDnKZaAO2hLJ4LJ6dA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07655135|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.012581-0.00508193-0.982337;FP=16237790082615527135|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kLbD2RS_1796984209;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLbD2RS_1796984209 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:49 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: akpm@linux-foundation.org,
	bhe@redhat.com
Cc: guozh23@xiaopeng.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] fs/proc/vmcore: refresh elfcorebuf pointers after realloc
Date: Fri, 11 Dec 2026 18:16:49 +0800
Message-ID: <20261211101649.1859747-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

vmcore_add_device_ram_elf64() caches the ELF header and the first program
header in local variables before resizing the buffer.
vmcore_realloc_elfcore_buffer_elf64() may then free the old buffer and
allocate a new one, which happens whenever the rounded up size crosses a
page order boundary. Both cached pointers still refer to the freed buffer
and are dereferenced afterwards: e_phnum is read from the header to locate
the new entries and the program header pointer is written with the PT_LOAD
data of every device RAM range, so the new entries end up in freed memory.

Recompute both pointers from the current elfcorebuf once the reallocation
succeeded. The header contents are copied over by the reallocation, so
e_phnum is still valid, and the new size was calculated while the old
buffer was still alive.

Fixes: 7ad4d1f6e6ef ("fs/proc/vmcore: introduce PROC_VMCORE_DEVICE_RAM to detect device RAM ranges in 2nd kernel")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 fs/proc/vmcore.c | 3 +++
 1 file changed, 3 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires a kdump second kernel with device RAM ranges; not exercised at runtime.
diff --git a/fs/proc/vmcore.c b/fs/proc/vmcore.c
index 1fe70c4ecc54..68638f533f46 100644
--- a/fs/proc/vmcore.c
+++ b/fs/proc/vmcore.c
@@ -1623,6 +1623,9 @@ static int vmcore_add_device_ram_elf64(struct list_head *list, size_t count)
 	/* Modify our used elfcore buffer size to cover the new entries. */
 	elfcorebuf_sz = new_size;
 
+	ehdr = (void *)elfcorebuf;
+	phdr_start = (void *)(elfcorebuf + sizeof(*ehdr));
+
 	/* Fill the added PT_LOAD entries. */
 	phdr = phdr_start + ehdr->e_phnum;
 	list_for_each_entry(cur, list, list) {
-- 
2.50.1

