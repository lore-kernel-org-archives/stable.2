Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098300;
	b=mlWN6pCNULe2uNlAps/hKbCcpy47llo1JGF59lOLBxj+A2ZFsnecwgsigdw20bADqijn
	 TgxJxOGKa/hHptgHRGOHgvG4Xa+ZHQSDorxHB76oggXP3WDZBr115hKr2MsWg2WEW+smW
	 5rrXuxfPIAVR8kG41u1z+XVjFCLIDZBzbA2p+Xv1HeV6yugnUY2dzy2vfDCwLDD3mvtWA
	 +lm/AfkVjR6kCr0foZR1oM6NHEa9ELtOM9lrTB00pM9BIXlymE7kSCK88DMUr6ieLb5nU
	 UDGTmjYO/waI3X8/IY3OtBv+lGH8OWDI1YCM2dTDaksqP+kfRU7W0j2aGedxJHNN5Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CWblMsd/KQ1ZFSHgv4+B99ZUpmCV2ElxjJImdPTyIkw=;
	b=Kf4T2C6NiUJrQoa3gKBxp0nyJrgndgdElzJzNOFZFL4z+t+N+dlNfkRFddaU2L4J4kly
	 t6/X0P6wfJ1IdgO5LV2WBOTvH/0/BLMYKEu04HPE+2f17OTiworGle5EVfjH5NWjni+ri
	 DGDynZyqd7uVOmS/L2UrQE14rGluXhe2q3xnIMx7QvoytIVXhwGyCq3oWeoJ+iVDAx8tS
	 xvcOuxQIBN2pYSYTSeyqGK3yDqgB/+5Tr4U0QuSbZkgKDFnKzj3wjun+MaLV4ZOIyviD/
	 2WDm6dCRFb4bTsZOhwLvCIQlBA9oQ+GUhgZCFntMhRJjAySnMXfjPOq/Nd31EgNQ19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fveUKtPQ;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B73F606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B73F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fveUKtPQ
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1d18fbb98so18365755ad.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098300; x=1798703100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWblMsd/KQ1ZFSHgv4+B99ZUpmCV2ElxjJImdPTyIkw=;
        b=fveUKtPQGcIlFK6RSwoLJ4GHcokztjPczmlpeedADCh1jLXnnrY/FV3YydBjEUqjlG
         aF+VWHrqLO/HYHQaR3T7Gxo+2tiKqZHYmCLZm694TJqAV/5c6E566dmmXmBeLYaVu0qo
         5PCfxY/2hgGrWoJRTx88Pvk+bJFKwguC3GNHxMsY4c9uUuJQYagtl2xjUwWZCsTXVF8t
         8QhH8AFk6Qbj+MsI+sltgQdWvADkUn8pUMlH+LFZdUleCyqE8fXM14LIRhPmDLCZhU1F
         Zqz1j1tv+n4xaJmB+FIlsvSXlzvDxrXyDsaYjBz3+AvIVbl36m9DIdx/O01eCTMzj8M+
         S/sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098300; x=1798703100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWblMsd/KQ1ZFSHgv4+B99ZUpmCV2ElxjJImdPTyIkw=;
        b=emnZ41UMsiILsB5ioI0XsoPC0MIFLIfr6u7k7Vj9Ox6CWYPc7R55P7lj2rVM5es2fB
         136B+6enHROKTVeQn7+p1oABsmrRkcuFNEh0ICpdu3cmNeARp/Kj1IOAoyqhZ4J9U24f
         NQjyQkb8vl0gTOIvBST7xFHks/d8g62QgSZjOc2XVm0IyMbb2USk+kePqi3I0LZ3x+Ct
         dKGiepydQd2RQ6IZ461JybTn76/eb73al7vA5rJPYhsT6FR0gCBW0U4aPvvHjDb4mkCK
         u1bXXA5rlusITwnT4gUtNxb4nd4NTUNoFuZ+QR+jHnotS3l/2GCG0jqP035fjGYR3wtl
         ESLA==
X-Forwarded-Encrypted: i=1; AL+hErG/5gFlKwBjo3rRCFmqqjjH0dcyeBm5gAr3mri4Nvn5EJTSWzbRaM+E8zy8gBht9t4ahN++Rio=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZEmd+0CtN4u/WzPztMNoHbDXYnCQ/XrVCA4uqkOAMzrn79NTy
	kYw4lC4nYxRgee1+tFEIljKdsjVCzQFRUd2RYSj4Ag52VJjvYnjTiTx9
X-Gm-Gg: AZFdTZdhYY7DnubyZHtUXLsSg1oqDSl0+jpnZyYxXfD6ghXxMquflS2C81TCERb4VM6
	RocJEXE2bGxB9qlXYGrrgwS9a+ycaWMzlAP/EVMhXW7cP580ODbYWGVfYKkiFSWGS8Md+CXEtR+
	mGDltgEg8nRsxdiVOZiGqFQihWINkHNOPoY/px+5QYI+fO2fpwnrJJwDTUJjYRAvlF6XDoF/y/j
	kGle76MjlMfWYiKc5nzJnmubQFWZvUrfnqdsmFYNY2aksIRyXnKy4TU4xK65fc6dYzENPrkd+QV
	fLXnG4+q7SNtVBHLNGG1uh77ZFwkyqrdP/PHxWBOMaY0wPj5jJOYsnOb3f6BQZLGoabrcRyXkbe
	TjvnxUSL3w7YfE5nuqfLJncPj+LtfKXAgpfFvmyVha/7ontPderdkM0K1w7tkfg3ilfemuVWgmA
	lpHleXto4a7ISf09kF6ZVmfg74pm/YJAGeKsH2w74rnOd73kp2Rud1YI08FQYYEr842Sq44U6L4
	FXgNRKExun2LiiKSg5k61duCZqqYtlFqsRI0gYNnoWDo9Q3prgG12G4Eax2CtdERcXa7Z40fbb7
	2U69UiXuK1E+gT/HAFqTNMUzC/k2tLjOTNY15WBj2HG2eZP1CcHdh6jYEoLHqviWGWAV0SCqHZc
	aPSuCiZsbSJ0y
X-Received: by 2002:a17:902:d585:b0:2f7:427c:97dd with SMTP id d9443c01a7336-2f772270ac3mr64902035ad.59.1798098299772;
        Wed, 23 Dec 2026 23:44:59 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm79632135ad.35.2026.12.23.23.44.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:44:59 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Viresh Kumar <vireshk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] staging: greybus: authentication: fix use-after-free on cdev close
Date: Thu, 24 Dec 2026 13:14:52 +0530
Message-ID: <20261224074453.263279-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

If the interface is removed while its char device is open, cap_release()
frees struct gb_cap on the last close. The cdev is embedded in it, and
__fput() still uses the cdev after that:

  BUG: KASAN: slab-use-after-free in cdev_put+0x17/0x30
   cdev_put+0x17/0x30
   __fput+0x278/0x390
  Freed by task 75:
   cap_release+0x1a/0x20
   __fput+0x23e/0x390

Embed the struct device as well and use cdev_device_add(), so that the
cdev keeps the structure alive. Commit 983cc2c7efbc ("greybus: raw: fix
use-after-free on cdev close") did the same for the raw driver. The kref
and the lookup list are no longer needed.

An open() that races with the removal can now succeed, but its ioctls
still fail with -ENODEV.

Fixes: e3eda54d0b5f ("greybus: Add Component Authentication Protocol support")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I don't have the hardware, so I tested this in a VM with KASAN, using a
    test-only module that runs the driver code on a fake connection. Closing
    the device after the removal hits the report above without this patch.
    With it there are no reports, also when open(), ioctl() and close() race
    with the removal.
    
    An LLM was used to help with this patch.

 drivers/staging/greybus/authentication.c | 114 ++++-------------------
 1 file changed, 20 insertions(+), 94 deletions(-)

diff --git a/drivers/staging/greybus/authentication.c b/drivers/staging/greybus/authentication.c
index d8f2cd43201f..55683919f6aa 100644
--- a/drivers/staging/greybus/authentication.c
+++ b/drivers/staging/greybus/authentication.c
@@ -24,14 +24,11 @@
 struct gb_cap {
 	struct device		*parent;
 	struct gb_connection	*connection;
-	struct kref		kref;
-	struct list_head	node;
 	bool			disabled; /* connection getting disabled */
 
 	struct mutex		mutex;
 	struct cdev		cdev;
-	struct device		*class_device;
-	dev_t			dev_num;
+	struct device		dev;
 };
 
 static const struct class cap_class = {
@@ -40,48 +37,14 @@ static const struct class cap_class = {
 
 static dev_t cap_dev_num;
 static DEFINE_IDA(cap_minors_map);
-static LIST_HEAD(cap_list);
-static DEFINE_MUTEX(list_mutex);
 
-static void cap_kref_release(struct kref *kref)
+static void cap_dev_release(struct device *dev)
 {
-	struct gb_cap *cap = container_of(kref, struct gb_cap, kref);
+	struct gb_cap *cap = container_of(dev, struct gb_cap, dev);
 
 	kfree(cap);
 }
 
-/*
- * All users of cap take a reference (from within list_mutex lock), before
- * they get a pointer to play with. And the structure will be freed only after
- * the last user has put the reference to it.
- */
-static void put_cap(struct gb_cap *cap)
-{
-	kref_put(&cap->kref, cap_kref_release);
-}
-
-/* Caller must call put_cap() after using struct gb_cap */
-static struct gb_cap *get_cap(struct cdev *cdev)
-{
-	struct gb_cap *cap;
-
-	mutex_lock(&list_mutex);
-
-	list_for_each_entry(cap, &cap_list, node) {
-		if (&cap->cdev == cdev) {
-			kref_get(&cap->kref);
-			goto unlock;
-		}
-	}
-
-	cap = NULL;
-
-unlock:
-	mutex_unlock(&list_mutex);
-
-	return cap;
-}
-
 static int cap_get_endpoint_uid(struct gb_cap *cap, u8 *euid)
 {
 	struct gb_connection *connection = cap->connection;
@@ -182,22 +145,8 @@ static int cap_authenticate(struct gb_cap *cap, u32 auth_type, u8 *uid,
 
 static int cap_open(struct inode *inode, struct file *file)
 {
-	struct gb_cap *cap = get_cap(inode->i_cdev);
-
-	/* cap structure can't get freed until file descriptor is closed */
-	if (cap) {
-		file->private_data = cap;
-		return 0;
-	}
-
-	return -ENODEV;
-}
-
-static int cap_release(struct inode *inode, struct file *file)
-{
-	struct gb_cap *cap = file->private_data;
+	file->private_data = container_of(inode->i_cdev, struct gb_cap, cdev);
 
-	put_cap(cap);
 	return 0;
 }
 
@@ -292,7 +241,6 @@ static long cap_ioctl_unlocked(struct file *file, unsigned int cmd,
 static const struct file_operations cap_fops = {
 	.owner		= THIS_MODULE,
 	.open		= cap_open,
-	.release	= cap_release,
 	.unlocked_ioctl	= cap_ioctl_unlocked,
 };
 
@@ -312,15 +260,15 @@ int gb_cap_connection_init(struct gb_connection *connection)
 	cap->connection = connection;
 	mutex_init(&cap->mutex);
 	gb_connection_set_data(connection, cap);
-	kref_init(&cap->kref);
 
-	mutex_lock(&list_mutex);
-	list_add(&cap->node, &cap_list);
-	mutex_unlock(&list_mutex);
+	device_initialize(&cap->dev);
+	cap->dev.parent = cap->parent;
+	cap->dev.class = &cap_class;
+	cap->dev.release = cap_dev_release;
 
 	ret = gb_connection_enable(connection);
 	if (ret)
-		goto err_list_del;
+		goto err_put_device;
 
 	minor = ida_alloc_max(&cap_minors_map, NUM_MINORS - 1, GFP_KERNEL);
 	if (minor < 0) {
@@ -329,35 +277,24 @@ int gb_cap_connection_init(struct gb_connection *connection)
 	}
 
 	/* Add a char device to allow userspace to interact with cap */
-	cap->dev_num = MKDEV(MAJOR(cap_dev_num), minor);
-	cdev_init(&cap->cdev, &cap_fops);
-
-	ret = cdev_add(&cap->cdev, cap->dev_num, 1);
+	cap->dev.devt = MKDEV(MAJOR(cap_dev_num), minor);
+	ret = dev_set_name(&cap->dev, "gb-authenticate-%d", minor);
 	if (ret)
 		goto err_remove_ida;
 
-	/* Add a soft link to the previously added char-dev within the bundle */
-	cap->class_device = device_create(&cap_class, cap->parent, cap->dev_num,
-					  NULL, "gb-authenticate-%d", minor);
-	if (IS_ERR(cap->class_device)) {
-		ret = PTR_ERR(cap->class_device);
-		goto err_del_cdev;
-	}
+	cdev_init(&cap->cdev, &cap_fops);
+	ret = cdev_device_add(&cap->cdev, &cap->dev);
+	if (ret)
+		goto err_remove_ida;
 
 	return 0;
 
-err_del_cdev:
-	cdev_del(&cap->cdev);
 err_remove_ida:
 	ida_free(&cap_minors_map, minor);
 err_connection_disable:
 	gb_connection_disable(connection);
-err_list_del:
-	mutex_lock(&list_mutex);
-	list_del(&cap->node);
-	mutex_unlock(&list_mutex);
-
-	put_cap(cap);
+err_put_device:
+	put_device(&cap->dev);
 
 	return ret;
 }
@@ -371,9 +308,8 @@ void gb_cap_connection_exit(struct gb_connection *connection)
 
 	cap = gb_connection_get_data(connection);
 
-	device_destroy(&cap_class, cap->dev_num);
-	cdev_del(&cap->cdev);
-	ida_free(&cap_minors_map, MINOR(cap->dev_num));
+	cdev_device_del(&cap->cdev, &cap->dev);
+	ida_free(&cap_minors_map, MINOR(cap->dev.devt));
 
 	/*
 	 * Disallow any new ioctl operations on the char device and wait for
@@ -386,17 +322,7 @@ void gb_cap_connection_exit(struct gb_connection *connection)
 	/* All pending greybus operations should have finished by now */
 	gb_connection_disable(cap->connection);
 
-	/* Disallow new users to get access to the cap structure */
-	mutex_lock(&list_mutex);
-	list_del(&cap->node);
-	mutex_unlock(&list_mutex);
-
-	/*
-	 * All current users of cap would have taken a reference to it by
-	 * now, we can drop our reference and wait the last user will get
-	 * cap freed.
-	 */
-	put_cap(cap);
+	put_device(&cap->dev);
 }
 
 int cap_init(void)

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

