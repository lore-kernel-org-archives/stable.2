Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086617;
	b=QMsZJZ4ADg2Y3JeG/YXcHZ/p+srPk0gIU/iKDOEre4cuk3cJswskPs5h5ftDM5x0Xcsi
	 LCSAKeMHajQR4F2B6EvqxoQjLb0qjMJqav3VzDM8IuQycK8mm05IFIcFPI2shO/jIMfKZ
	 k/Sy+3Jg1RSolU08r+Cx39wbkSfAAFpm2r6OuTtC2r+n4rIW11/d0XSl34mu/K6kuiT6r
	 XELs6aYquev+cBNe4KKpRgUsVuJXSUgeIOVZCxPSFgSd9fzePp5OwpMAOzaxu0Zwa11Nq
	 GFJ3QLBDmsky8wNQODIPtMFmRZSJJJdoT7lwHb8SqDOjDzg0+jhs3Cb+TEeTXsnShsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086617;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=RaH03JQA9wakeZbDt/rwWiFsqW3gg/WMDdY1o3cRm1c=;
	b=MYO6kb7P0npWA/dgThFHk6NTBHlN81Qps+t+3hoHynpefhWlWgGxDgk6DCGAfU3N9nxn
	 9P8O2e9KA+Y1k8EW7zxL7eXr4h3R8HhuLhw/BK2WAKqnyTKRrSfYlSClrZfaRBapaXhnb
	 Fh3s3XfN9rf79Paz2+l2oW9dS3TsefzPR5i/edoBpNTmRxtCSnbryy3DmBpp+D1bFtfHI
	 2LfBSCbWAnys4O5N/TKK+eamhvoU/fygtrLza7L1k1hnalUEWdx/cs6g2+A9HiIfv2sF6
	 YdX7LDC0BC02F1+B1W9RuLk2bGrSuBq+Ja0kVkZw+qotIsot0OGGjFXtnCX0PBoHcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ln79+wyD;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A450606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A450606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ln79+wyD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ra
	H03JQA9wakeZbDt/rwWiFsqW3gg/WMDdY1o3cRm1c=; b=Ln79+wyDzhaXRwsdwu
	Ey6NUCwhtHMViwKkM3iLVlXI+A+VJeiEhQ8ZTwNHHhzquj1XQihO24gll+clLSMr
	nnxcuK6xKbC0QquPGUEoZ07DcLB8udv2aCyT5gw0JHOFd34W0E9UgF6p3IYdjGVz
	jNl7tcQgS90utZzqZeeCV8jV0=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnD4Wgnyxrd3rDRA--.12211S4;
	Thu, 24 Dec 2026 12:29:26 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: eajames@linux.ibm.com,
	ninad@linux.ibm.com,
	joel@jms.id.au
Cc: linux-fsi@lists.ozlabs.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] fsi: i2cr-scom: Fix device lifecycle on probe failure
Date: Thu, 24 Dec 2026 12:29:17 +0800
Message-ID: <20261224042917.2824306-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDnD4Wgnyxrd3rDRA--.12211S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrykGw43JFyfAFy7JF48Xrb_yoW5uryDpF
	WUJa45trWUGry3WrnxZFyUZr1F9Fs2q34fJFWxG34SkrnIqr98trWvqryUtF1rArZ7AF1a
	v34UKrWrur45J3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi3l1PUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9gb2Amssn6Y6uwAA37

i2cr_scom_probe() initializes the embedded struct device and registers
it with cdev_device_add(), but the object is devm-allocated on the
parent FSI device and the device has no release callback. If
fsi_get_new_minor() or cdev_device_add() fails, probe returns without
dropping the device reference from device_initialize(); the remove
path also calls cdev_device_del() without a matching put_device().

Handle the device lifetime like the fsi-scom driver: allocate
i2cr_scom separately, take a reference on the parent FSI device,
provide a release callback that drops the parent reference and frees
the object, and route all probe error paths and remove through
put_device().

Found by code review.

Fixes: c0b34bed0bbf ("fsi: Add I2C Responder SCOM driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 drivers/fsi/i2cr-scom.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/fsi/i2cr-scom.c b/drivers/fsi/i2cr-scom.c
index 8b3e1b3f4c06..2aba405cf432 100644
--- a/drivers/fsi/i2cr-scom.c
+++ b/drivers/fsi/i2cr-scom.c
@@ -6,6 +6,7 @@
 #include <linux/fs.h>
 #include <linux/fsi.h>
 #include <linux/module.h>
+#include <linux/slab.h>
 
 #include "fsi-master-i2cr.h"
 #include "fsi-slave.h"
@@ -14,6 +15,7 @@ struct i2cr_scom {
 	struct device dev;
 	struct cdev cdev;
 	struct fsi_master_i2cr *i2cr;
+	struct fsi_device *fsi_dev;
 };
 
 static loff_t i2cr_scom_llseek(struct file *file, loff_t offset, int whence)
@@ -80,6 +82,14 @@ static const struct file_operations i2cr_scom_fops = {
 	.write		= i2cr_scom_write,
 };
 
+static void i2cr_scom_release(struct device *dev)
+{
+	struct i2cr_scom *scom = container_of(dev, struct i2cr_scom, dev);
+
+	put_device(&scom->fsi_dev->dev);
+	kfree(scom);
+}
+
 static int i2cr_scom_probe(struct fsi_device *fsi_dev)
 {
 	struct device *dev = &fsi_dev->dev;
@@ -90,27 +100,40 @@ static int i2cr_scom_probe(struct fsi_device *fsi_dev)
 	if (!is_fsi_master_i2cr(fsi_dev->slave->master))
 		return -ENODEV;
 
-	scom = devm_kzalloc_obj(dev, *scom);
+	scom = kzalloc_obj(*scom);
 	if (!scom)
 		return -ENOMEM;
 
+	if (!get_device(dev)) {
+		kfree(scom);
+		return -ENODEV;
+	}
+
+	scom->fsi_dev = fsi_dev;
 	scom->i2cr = to_fsi_master_i2cr(fsi_dev->slave->master);
 	dev_set_drvdata(dev, scom);
 
 	scom->dev.type = &fsi_cdev_type;
 	scom->dev.parent = dev;
+	scom->dev.release = i2cr_scom_release;
 	device_initialize(&scom->dev);
 
 	ret = fsi_get_new_minor(fsi_dev, fsi_dev_scom, &scom->dev.devt, &didx);
 	if (ret)
-		return ret;
+		goto err_put_device;
 
 	dev_set_name(&scom->dev, "scom%d", didx);
 	cdev_init(&scom->cdev, &i2cr_scom_fops);
 	ret = cdev_device_add(&scom->cdev, &scom->dev);
 	if (ret)
-		fsi_free_minor(scom->dev.devt);
+		goto err_free_minor;
 
+	return 0;
+
+err_free_minor:
+	fsi_free_minor(scom->dev.devt);
+err_put_device:
+	put_device(&scom->dev);
 	return ret;
 }
 
@@ -120,6 +143,7 @@ static void i2cr_scom_remove(struct fsi_device *fsi_dev)
 
 	cdev_device_del(&scom->cdev, &scom->dev);
 	fsi_free_minor(scom->dev.devt);
+	put_device(&scom->dev);
 }
 
 static const struct of_device_id i2cr_scom_of_ids[] = {
-- 
2.43.0

