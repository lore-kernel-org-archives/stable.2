Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812254;
	b=hu/UHISQM0EwjROL2p/7gCVVzIyhbpedGLoJ4TCAgkcLJNqQw0OkXPrCXnqtyyoaTZau
	 pf3msgLWyVwYYRiBQe5Zo+K7Vu9MAe4hTgYkgi8WLAcHTCdt00/ycNkMjUQ+ad+hzolkr
	 TLj1gJQEoqEPMOaXXlbjFvAWHf+oaqWB2C9GAUnac4G6/IS3VM1gezq8COKDvdDmYvwNw
	 igQiLIC2HoTtyAeNaGIgxmrVKl+gAIiMhMfnu1VPF0G2srHFp26EDVo+WbK3D0New0poI
	 4aL8V3r2LNQRgfwAuflQJJ1fn13QJC0ChtyArosrgT+fieSe7TZU8d2rk6EMmk++ddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812254;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w9fKM/4R+lsoxue/tv4YEA8iDDXrTnHoDz6OYRP3fJA=;
	b=u5OPgFyHYVr6RFeblWTOkIDoFOzr4mA1SW/pKLx5dxO9tG9isFwTRCVU7rd3Aril5RNn
	 i4X/xMTyNo21tfZV9w1kNQMJUbubK2NlQ/xJbcd3EvGt6iTF3igHlcyAwtjWqAU5pG6fm
	 bNjn3n2LWe+QL09FxkhbW7uv/OSr95USlj9AKgPl3ITLPCq0VbQkLWRqzdvTJSZHqMZ2E
	 AB+v3PLEdJpoMlXIRqNcA6MT50lXsITZLG0hU/dQsWoXDd6FEMYSNVG8X5MYfb+Pf2fvi
	 /YJ2IMNutltOMvGwQ+EpASMR1oZbfjpaOS/TFh/rsCXdIm/OqiPqfRRwmutO2RPztYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhE9GIps;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF465606A31F;
	Fri,  1 Jan 2027 14:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF465606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhE9GIps
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=w9
	fKM/4R+lsoxue/tv4YEA8iDDXrTnHoDz6OYRP3fJA=; b=ZhE9GIpsIgS2+59WWQ
	HzBeFtfRa445sYO1DfQjSLVTcTDUiXAygNKLKIg930DmaIBoTfHuB0Pq0kIL+sYX
	Jy1RyD1EUC9Igy5ku6Fs19ebK8YkhKOi0xBR8mdrl6uiXQHp/Kxzz98PAVTJHjzZ
	qMgoWtx0awuB1QcLVOA4fQZe0=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3_yRSsjdrVpj2Sg--.64627S2;
	Fri, 01 Jan 2027 22:04:03 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: krzk@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] w1: use sysfs_emit_at() in w1_master_attribute_show_slaves()
Date: Fri,  1 Jan 2027 22:04:02 +0800
Message-ID: <20270101140402.3171297-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3_yRSsjdrVpj2Sg--.64627S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr4rJF45Cw4fAryxuF1Utrb_yoW5Jr48pF
	W3K3yUCr48Zan7GFy7G3W7ua4Y93y8WayUKFWfK34Skay7JrZxKr1UtFyIvw1fGrWrGryY
	gF4kKws8urWUGr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jw8n5UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3BNp-Gs3slO8lgAA3N

w1_master_attribute_show_slaves() tracks remaining sysfs buffer space
in a signed int c initialized to PAGE_SIZE and decrements it by the
return value of snprintf() for each slave in md->slist.

Because snprintf() returns the length that would have been written
rather than the bytes actually written and each slave entry is 16
bytes, attaching PAGE_SIZE / 16 slaves (256 on 4 KiB pages, possible
via w1_master_add or raising w1_master_max_slave_count) brings c to
zero and returns PAGE_SIZE, triggering WARN() in sysfs_kf_seq_show().
The next slave makes c negative (-16), and a further slave passes an
out-of-bounds buffer pointer and a negative size converted to size_t
to snprintf(), triggering WARN_ON_ONCE() in vsnprintf().

Use sysfs_emit_at() and sysfs_emit() and stop iterating once the
sysfs page is full.

Found by LLM-assisted static analysis.
Tested in x86_64 QEMU (KASAN + lockdep) by attaching 260 slaves via
w1_master_add and reading w1_master_slaves (vsnprintf and sysfs WARNs
before vs. 0 errors after).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/w1/w1.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/w1/w1.c b/drivers/w1/w1.c
index c16946642789..8ffcf3148c4c 100644
--- a/drivers/w1/w1.c
+++ b/drivers/w1/w1.c
@@ -359,23 +359,22 @@ static ssize_t w1_master_attribute_show_slaves(struct device *dev,
 	struct device_attribute *attr, char *buf)
 {
 	struct w1_master *md = dev_to_w1_master(dev);
-	int c = PAGE_SIZE;
-	struct list_head *ent, *n;
-	struct w1_slave *sl = NULL;
+	struct w1_slave *sl;
+	int len = 0;
 
 	mutex_lock(&md->list_mutex);
 
-	list_for_each_safe(ent, n, &md->slist) {
-		sl = list_entry(ent, struct w1_slave, w1_slave_entry);
-
-		c -= snprintf(buf + PAGE_SIZE - c, c, "%s\n", sl->name);
+	list_for_each_entry(sl, &md->slist, w1_slave_entry) {
+		len += sysfs_emit_at(buf, len, "%s\n", sl->name);
+		if (len >= PAGE_SIZE - 1)
+			break;
 	}
-	if (!sl)
-		c -= snprintf(buf + PAGE_SIZE - c, c, "not found.\n");
+	if (!len)
+		len = sysfs_emit(buf, "not found.\n");
 
 	mutex_unlock(&md->list_mutex);
 
-	return PAGE_SIZE - c;
+	return len;
 }
 
 static ssize_t w1_master_attribute_show_add(struct device *dev,

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.54.0 (Apple Git-157)

