Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791270;
	b=ZOsSCnu+ZWe5/SXG40Jm4Ijuzc69SXwOZe3zbq9/yJH6+BrMamlXqhd8PcImIXBUO4Xi
	 SqssffR6YX4mEfze4yZY3OVxR/OK0ARHWMHgqYn2wuxvXbcGVg0mM68Ful/I3V01mfHeb
	 sjldnH1iIwr4UIu15TVLSWvwutxaumdrbih/BHtOpepgS0gn8cXadPMCawOX/EPBd2bMJ
	 loE9MADUBHqiQfUsr0/ZQtJGaSzO7RuaDS5C6j8WjbLHTISUqAvlT5KGiznpty3tow/NA
	 dgi5zf/xNzJ4nn+JCbD1a0LuzMabgwU/JOILNvn3MzCnx9NGmL5bN3M/TO9vEEIwtNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
	b=ehu4UM7GO4ZXy5XjVcBRUqgNuhc0AqZj5UWpojXeOgkI3J3WNtLo40th2Uq9cm/14BNz
	 D10YtaPaKBhOAZtD2oQIqeU+9vGo+hK5M/2eM2diRunMTsrApr67a0Vsis/u6L8Ja9gT0
	 7JSPoo8qWE1hzUnrpzZLoZu8bUwPxRaWV2QxRzmkYQZ3lKz1UVy3WbB934jMUra31bTOw
	 B+yGH9V+4E/8em4wmBnwahG+itTbaXxpMq8Mb6PMXwrU3UZv76u6OMeeHvKoc9dSJKAlJ
	 dakuBuey9hVvBojXRNUvxfsi774FgrDEVovVf/8T0zoTq9BbDCn/pjqsxOClf/mXUbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2oxJdgY;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C384F606A68A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C384F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2oxJdgY
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-483c607ccb4so309899fac.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:41:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791269; x=1797396069; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=t2oxJdgYZzrwNNjyqDbiLnpV/CaO2ppS9RD2SY6VSGt9ZFeSYMmNm7ebaG4nwg+u+d
         yTNTXiMucv9+qyHn4zDy1XwHKh/ELnhIfuc2j4Q0s/rIl13+n43PmVJUx6CI4/Kh4PIm
         x7A3eC4MQFW9f9dqvN7C/ZvbZ5n/3JpGyeAsT4EzBYRdED6BEHcdJwEuktKipIgIv79C
         TuXIO2q49D79Op5TPX6KiHppYgKRExHB/OBpL3KQuPTwwECfhj9yvHhdqBfOuTbS8h5T
         wW2akLo3x9d3zZCzgNwMTY1Lk/pwTEB9lrqSNJ/te0+gxRZ8u3rtA03Jp8PwxbEexjms
         EDcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791269; x=1797396069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=ijb4E2CS2/eorlemdmsvuKvgKKnY1QBn/OMlIsw0ZdViYofcy1tmEV65ohoad/ztpY
         zA1ejDJhleqXb6T+9guHdmmVX0oYiODI//ydcL/Fso6zAXGwL+7lFGZ5fkIcU92V6bHP
         +BQ6jTJIpAo88qm0lk4+ArxoognSrCGSN1zqdWc70GsA9cOBd2XMYNV7QAjnI7V+BB7J
         P/dvCWw1YrEqcmrJ6Ci0IKvaIN/0A21uZpVy7h5muAiWpGhMvJPUXDFQ2Bva9MtP+OUO
         zdrGZx95XRi5d+um16E+8Ahiwdj3qOcONDI4C/nFFidPzSxxDNnStne0gW+RqtcoPLbB
         QzZA==
X-Forwarded-Encrypted: i=1; AL+hErGJsszUHxIfxNHrx4PV4l6fEE8Z+vwMULM+KI+/6bLINU2Sa01TWEhenediWjJ5NBZMr8JtTFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVVOAxwQo3RWaEU+UGEj/9Km1tQDuHCoMFHdiow/EfGbNlkUpD
	wwTXruyvy+zSCibTT9+1W4HBN5Zxew6ZY6e3BXJYpUKfItS4iaRjb2Cx
X-Gm-Gg: AZFdTZdPxTnRz2NQoYMauSy31AeBllUAUwnGjRlzpgiQGLGF9JElgARl3KgbUmwbyJa
	rDNTJJGVz8cQkCbiMOlqU9wMO2q/Q5XIDmXGVnAMd5X50+616hQ+gxcOvuh9UWmsoPe6J/z5O9V
	qMYF6bdAVXgX/tfpNH6OkKP6iuWzrBy3a0WIGqltftegFAzl/6jPnXHU0S1+5AH5NGkdEMiJnjv
	JCDX1Z1wj3/zHuexXsaf+PGOpoLEWGNiB8roCTlq/Li5xKCZnpfTmEt87jyqz98qrG9lbAuJSY8
	erJeZVNPV57h0bvhFqBlRuqGpAaf5ODFtK1nxEazsRFW/MxcMW5a2j9Eg8JJSn8eFaps0uy83xP
	moH1RW0m+BLWE1Kdmvi2Vzj+Plw5crowIoyCswsCptEriIjucZNDBJWIUjWToNXXyrmpu7OigS/
	+DMZaeRxNg+UKxPrjGJIl227Ezuck4dKrFBiyScZEOLtwTwfLdDm0B3Oau76E1gYP7AKN3fMToJ
	rqO5POe6pUEcUkdObvIUYjJDilgT3D0tYF2wGxSCzMHRIhJyAArJ9Dtkmif6rvYIyF3NykNpROK
	HnCubMs36K7lcQM2nDYwM1rFazZ7jpWAjumnaXStfe6MabzkihqJtS4/jwx2xlj0IKuESqqAUl1
	X0YVEpAF7alwAIuM2fQkaiLTjLsdNTiwQxNSt8/n0peYwrdr5wpFrw5eCZocPeDX+sgUwYS1kaX
	ACBomRbsAhvbg1wYv4cBHY1+dkFjFiEqn+eIOx7ro5jN0QouWznBfWcVY=
X-Received: by 2002:a05:6870:7192:b0:493:5dc4:e58e with SMTP id 586e51a60fabf-4f514871180mr876473fac.37.1796791268728;
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:40:59 -0700
Subject: [PATCH v4 1/3] mtd: serialize dynamic partition registration with
 removal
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a BLKPG partition update runs while the flash driver is being
removed, a new partition can stay registered after the driver frees the
master, or removal can free it while the ioctl is still adding its sysfs
files.

mtd_add_partition() links the partition into the master's list before
registering it and adding those files. Removal can unlink it before it
is registered, leaving the ioctl to register it afterwards, or delete
it before the files are added. An update that starts after removal has
deleted the existing partitions is not refused either. With
CONFIG_MTD_PARTITIONED_MASTER, a partition added while the master's
partitions are still being parsed can be left behind in the same way
if registration then fails.

Accept BLKPG updates only after mtd_device_parse_register() has
succeeded and until mtd_device_unregister() starts. The native and
compat ioctls hold the master's chrdev_lock across BLKPG and every other
command, so removal takes that lock to wait for an ioctl in progress on
the master or its partitions, then refuses new updates with -ENODEV.

Fixes: 5daa7b21496a ("mtd: prepare partition add and del functions for ioctl requests")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c   | 5 +++++
 drivers/mtd/mtdcore.c   | 9 +++++++++
 include/linux/mtd/mtd.h | 4 ++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac7293..5bde1973559c 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -541,6 +541,7 @@ static int get_oobinfo(struct mtd_info *mtd, struct nand_oobinfo *to)
 static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 			       struct blkpg_ioctl_arg *arg)
 {
+	struct mtd_info *master = mtd_get_master(mtd);
 	struct blkpg_partition p;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -549,6 +550,10 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	if (copy_from_user(&p, arg->data, sizeof(p)))
 		return -EFAULT;
 
+	lockdep_assert_held(&master->master.chrdev_lock);
+	if (!master->master.partition_updates_allowed)
+		return -ENODEV;
+
 	switch (arg->op) {
 	case BLKPG_ADD_PARTITION:
 
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..3033e19ae35a 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 		register_reboot_notifier(&mtd->reboot_notifier);
 	}
 
+	mutex_lock(&mtd->master.chrdev_lock);
+	mtd->master.partition_updates_allowed = true;
+	mutex_unlock(&mtd->master.chrdev_lock);
+
 out:
 	if (ret) {
 		nvmem_unregister(mtd->otp_user_nvmem);
@@ -1206,6 +1210,11 @@ int mtd_device_unregister(struct mtd_info *master)
 {
 	int err;
 
+	/* BLKPG runs under chrdev_lock: let it finish and refuse new updates */
+	mutex_lock(&master->master.chrdev_lock);
+	master->master.partition_updates_allowed = false;
+	mutex_unlock(&master->master.chrdev_lock);
+
 	if (master->_reboot) {
 		unregister_reboot_notifier(&master->reboot_notifier);
 		memset(&master->reboot_notifier, 0, sizeof(master->reboot_notifier));
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..f08cc9d5497e 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,9 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @partition_updates_allowed: set while BLKPG may add or delete partitions,
+ *			       from successful registration until removal
+ *			       starts. Protected by chrdev_lock.
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +236,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	bool partition_updates_allowed;
 };
 
 struct mtd_info {

-- 
2.53.0

