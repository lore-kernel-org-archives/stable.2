Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797701896;
	b=srNPR/q3pX1kuLoUI2FHPSdVZuJ6uwg+PqFpaq9vA5Fm8p93d6eNZPhQOUkwKS9rRFi/
	 mEDBLiL3y4u/SRV0i89HihVpt989RUN6kFkm3TdGCF3RZmc5kXavnlqODxmmwN2lh5sEC
	 Cd1PgtOQ3Tb525sCEQO/r0FaBUrLYHerO7S31t//yZ0PLtldt+pQXJDlRTmp9nITZ1Gcd
	 JRWCgrbdHW6CAlSF7RZWvwzPXCmCs+kNHf53u9tWvOEWlE8xge3P8mUw/nWQqbAHLyJMW
	 NX3dRM3klda4DuHmn4/ERifBXAdnqIL8eObNHWd5oP/okLN9qBLTuRRFdTH+bXOfU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797701896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U3FJ24V8hyrAImwqyQYJ7wCegLxWbW4VIEgiEJoutYM=;
	b=fKvN7TwrUkTdulEpIpCW/j2ymdllK+9dzgOs7gtRvg4bKzSOqa8glXhRHZbGrHHB0mpT
	 KDgt2PjbV+EdgwwggnZKY4zyD20q8LQd9vw9dNUH4yDDwXXOyZjwsCyZoUBKrwfa6fdgh
	 FigQkD1N18TWi6hFF7ujHeUAnR+SbZEQfJH9Ie9S9oWYgA/lVcYwMWmEc71sLUeWzLl7f
	 Aab0FucRV/BAD7FdQ2WB7TE4DbtFuAgoKEIsO7bup202sPRNMeGWEY86mR5CgY6UZRXnk
	 sb+MhCz3afzYynh0ECAL5vNUviM71XIpHVLp+XTjefle3GuyYZj60NtVnwxjZgqRprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otZpKCp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04804606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otZpKCp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20FA81F000D9;
	Sat, 19 Dec 2026 17:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797701895;
	bh=U3FJ24V8hyrAImwqyQYJ7wCegLxWbW4VIEgiEJoutYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=otZpKCp32km17UWUYiK0ymrocHrNFviubDCHGMNVMneaDjZ35ulzv2Ra9PXLVN3fE
	 MzV86Jye/qscs8noNsOdiX9A9kRE4TazIgIzspicHLD9Z/FKeY0j9Q2+aET/IXuRZj
	 9X0/W7LRnanq2foDvuntLdgfh+vPdz25cRMvs04FplT7GaluHmfmVVFlewCH5Cq9Yq
	 Uyoh/G+lKMWeRPSnB2tiChZSuyA6BamwvTZCCbumsoimqHQeDesxEw6zSw/Yr1o20+
	 2qB4cRd0boY4AX1zfIoZJMtJog+46bOPp8neWfnmlUr89WLSrGcfZHBB30g/KNf8+e
	 +2Bn1Nd2hUO7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jiale Yao <yaojiale02@163.com>,
	Kameron Carr <kameroncarr@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
Date: Sat, 19 Dec 2026 12:38:14 -0500
Message-ID: <20261219173753.637510-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121903-greasily-blinker-6101@gregkh>
References: <2026121903-greasily-blinker-6101@gregkh>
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

From: Jiale Yao <yaojiale02@163.com>

[ Upstream commit 3b82a2c423180456a2b0c18510d00a63caebdc75 ]

Dynamic IDs are freed by remove_id_store() while holding dynids.lock, so a
pointer into a dynamic ID entry is valid only while that lock is held.
hv_vmbus_dynid_match() currently returns such a pointer after unlocking. A
concurrent remove_id write can therefore free the entry before a driver
probe dereferences it.

Copy a matching dynamic ID under the lock and pass the caller-owned copy to
the probe callback. This follows the lifetime handling added for PCI by
commit 3ffc4c9690c3 ("PCI: Fix UAF when probe runs concurrent to dyn ID
removal") and for USB by commit ef8154d8b52d ("usb: fix UAF when probe runs
concurrent to dyn ID removal"). Document that the ID is valid only for the
duration of probe.

Because matching and probing perform separate lookups, removal can also
happen between them. Reject the probe if the second lookup no longer finds
an ID instead of passing NULL to drivers which dereference it. Keep the
hvsock exception because it does not use an ID table or inspect the ID.

This issue was found by static analysis of the dynamic ID lifetime.

Fixes: fc76936d3ea5 ("vmbus: add support for dynamic device id's")
Cc: stable@vger.kernel.org
Tested-by: Kameron Carr <kameroncarr@linux.microsoft.com>
Reviewed-by: Kameron Carr <kameroncarr@linux.microsoft.com>
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
[ sashal: Passed the non-const drv pointer directly to hv_vmbus_dynid_match() without a cast. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hv/vmbus_drv.c | 34 ++++++++++++++++++++--------------
 include/linux/hyperv.h |  1 +
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index 69d80fe35bafc..52b2066836ac4 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -669,21 +669,21 @@ hv_vmbus_dev_match(const struct hv_vmbus_device_id *id, const guid_t *guid)
 }
 
 static const struct hv_vmbus_device_id *
-hv_vmbus_dynid_match(struct hv_driver *drv, const guid_t *guid)
+hv_vmbus_dynid_match(struct hv_driver *drv, const guid_t *guid,
+		     struct hv_vmbus_device_id *id_copy)
 {
-	const struct hv_vmbus_device_id *id = NULL;
-	struct vmbus_dynid *dynid;
+	scoped_guard(spinlock, &drv->dynids.lock) {
+		struct vmbus_dynid *dynid;
 
-	spin_lock(&drv->dynids.lock);
-	list_for_each_entry(dynid, &drv->dynids.list, node) {
-		if (guid_equal(&dynid->id.guid, guid)) {
-			id = &dynid->id;
-			break;
+		list_for_each_entry(dynid, &drv->dynids.list, node) {
+			if (guid_equal(&dynid->id.guid, guid)) {
+				memcpy(id_copy, &dynid->id, sizeof(*id_copy));
+				return id_copy;
+			}
 		}
 	}
-	spin_unlock(&drv->dynids.lock);
 
-	return id;
+	return NULL;
 }
 
 static const struct hv_vmbus_device_id vmbus_device_null;
@@ -693,7 +693,8 @@ static const struct hv_vmbus_device_id vmbus_device_null;
  * If there is no match, return NULL.
  */
 static const struct hv_vmbus_device_id *hv_vmbus_get_id(struct hv_driver *drv,
-							struct hv_device *dev)
+							struct hv_device *dev,
+							struct hv_vmbus_device_id *id_copy)
 {
 	const guid_t *guid = &dev->dev_type;
 	const struct hv_vmbus_device_id *id;
@@ -703,7 +704,7 @@ static const struct hv_vmbus_device_id *hv_vmbus_get_id(struct hv_driver *drv,
 		return NULL;
 
 	/* Look at the dynamic ids first, before the static ones */
-	id = hv_vmbus_dynid_match(drv, guid);
+	id = hv_vmbus_dynid_match(drv, guid, id_copy);
 	if (!id)
 		id = hv_vmbus_dev_match(drv->id_table, guid);
 
@@ -823,13 +824,14 @@ ATTRIBUTE_GROUPS(vmbus_drv);
 static int vmbus_match(struct device *device, struct device_driver *driver)
 {
 	struct hv_driver *drv = drv_to_hv_drv(driver);
+	struct hv_vmbus_device_id id_copy;
 	struct hv_device *hv_dev = device_to_hv_device(device);
 
 	/* The hv_sock driver handles all hv_sock offers. */
 	if (is_hvsock_channel(hv_dev->channel))
 		return drv->hvsock;
 
-	if (hv_vmbus_get_id(drv, hv_dev))
+	if (hv_vmbus_get_id(drv, hv_dev, &id_copy))
 		return 1;
 
 	return 0;
@@ -844,9 +846,13 @@ static int vmbus_probe(struct device *child_device)
 	struct hv_driver *drv =
 			drv_to_hv_drv(child_device->driver);
 	struct hv_device *dev = device_to_hv_device(child_device);
+	struct hv_vmbus_device_id dev_id_copy;
 	const struct hv_vmbus_device_id *dev_id;
 
-	dev_id = hv_vmbus_get_id(drv, dev);
+	dev_id = hv_vmbus_get_id(drv, dev, &dev_id_copy);
+	if (!dev_id && !is_hvsock_channel(dev->channel))
+		return -ENODEV;
+
 	if (drv->probe) {
 		ret = drv->probe(dev, dev_id);
 		if (ret != 0)
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index 43f778b6b9cda..24f4776caf1f7 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -1288,6 +1288,7 @@ struct hv_driver {
 		struct list_head list;
 	} dynids;
 
+	/* The device ID pointer is only valid during the probe callback. */
 	int (*probe)(struct hv_device *, const struct hv_vmbus_device_id *);
 	int (*remove)(struct hv_device *);
 	void (*shutdown)(struct hv_device *);
-- 
2.53.0

