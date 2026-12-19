Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699739;
	b=qj+NblwO+K0D1lR4dRScAaCpBPbBrqmVz1YEIaR1N+SJcQjw9JJIAkZl263uqgvz5snP
	 qUlsfqjztFjLWxVJUZ25m+gaX5IaWsJRSAJEtbd3oWc07+wt6w3OOizXpaDNpLEYBq/kE
	 kpQHwNKD9HexYgh1dRsGqetnR+8EpFm5byA1uutG6tGVrSA9BIqmB5yUdCn3MWRPLRbW+
	 ScuXmrGScGN/Lzrf8jr42y+wXjpsFjAVKfaaDw54Wfb+a7mk9VsgpS4K59Ry33/4oTh4U
	 jxB2a19O79vbu87v5LjzEVl5Z51/PlQJH3sXpcvCzLHEXYlWTT6n+1POtuFMi1pvz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=R0ZMVX+ozTMcBPnHCOn+hoYln+I0mU/T4rDatiut1iU=;
	b=pmiy8up34MdmdL3FdEELXJWbO6PKiDsPO7l3oxVwmjtEV4KOnpk/QkwJD/XzpO/QF6ox
	 dOdUR3BU913UqtX9ZmBHEL+BWbw2R5D/BOrPYdJezFITPulZ1/PV0992bYhE3YtHOfX2x
	 28S1RoYMVHDcPA6m0mW83ITI6biz7qX7qK4JFY4sNmIPgUN03nxSHSJMj3+HKX8TEI1kK
	 h6XkTeN6f1i7Abv7+5wxha2qVH6/5Gbbu2tCEJDx7q2bGVETKlFzO3OdS/pqLms27tQ3T
	 V4zyHj/lyfSsuYWcWHlEn2aR7kcal600zoQAXfTjCaJj55rHFYeHwLCN7gk5C23igZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CfN+r/yf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83C0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfN+r/yf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11E121F000D9;
	Sat, 19 Dec 2026 17:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699739;
	bh=R0ZMVX+ozTMcBPnHCOn+hoYln+I0mU/T4rDatiut1iU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CfN+r/yf+DVJ/kqX0n0CvJFSOrmNy3wJhP3O3huvrg7wV/raAlSCRJAyxALRIJc5S
	 Dk/tLNBRATaZdSbJkcXk/1CGXGC3Sqd1SVIXdC4jJN0Xb5nqj9haWzygKoepxpiAP2
	 ohSR1I7/h0uSVNfJcqK7pMxg9qQl3PKQA+tGnn13Ub0JO0CB9q/m9LGoTHtGikzM4d
	 omWR7jzjZ/AFgpNiXbnrd7M0PCNM3LkZJoOCVack9kLfHOHoFVECj5C+X9/O5gCnMc
	 b4syojZDeJtXmz1AUwfCMTbZciUgoR/fVFVZiCR+xipyGkavYKYiyPjBdcHLMcr4F7
	 WRVv6mGI+GqeQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jiale Yao <yaojiale02@163.com>,
	Kameron Carr <kameroncarr@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] Drivers: hv: vmbus: copy dynamic IDs before dropping the lock
Date: Sat, 19 Dec 2026 12:02:18 -0500
Message-ID: <20261219170154.4051469-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121902-eldest-product-bbcf@gregkh>
References: <2026121902-eldest-product-bbcf@gregkh>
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
[ sashal: retained non-const driver pointers, eliminating the need for a cast in hv_vmbus_dynid_match() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hv/vmbus_drv.c | 34 ++++++++++++++++++++--------------
 include/linux/hyperv.h |  1 +
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index a09844057f04f..644b372533a12 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -643,21 +643,21 @@ hv_vmbus_dev_match(const struct hv_vmbus_device_id *id, const guid_t *guid)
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
@@ -667,7 +667,8 @@ static const struct hv_vmbus_device_id vmbus_device_null;
  * If there is no match, return NULL.
  */
 static const struct hv_vmbus_device_id *hv_vmbus_get_id(struct hv_driver *drv,
-							struct hv_device *dev)
+							struct hv_device *dev,
+							struct hv_vmbus_device_id *id_copy)
 {
 	const guid_t *guid = &dev->dev_type;
 	const struct hv_vmbus_device_id *id;
@@ -679,7 +680,7 @@ static const struct hv_vmbus_device_id *hv_vmbus_get_id(struct hv_driver *drv,
 		return NULL;
 
 	/* Look at the dynamic ids first, before the static ones */
-	id = hv_vmbus_dynid_match(drv, guid);
+	id = hv_vmbus_dynid_match(drv, guid, id_copy);
 	if (!id)
 		id = hv_vmbus_dev_match(drv->id_table, guid);
 
@@ -802,13 +803,14 @@ ATTRIBUTE_GROUPS(vmbus_drv);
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
@@ -823,9 +825,13 @@ static int vmbus_probe(struct device *child_device)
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
index 20f180a081235..c44cefc9f5a3e 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -1285,6 +1285,7 @@ struct hv_driver {
 		struct list_head list;
 	} dynids;
 
+	/* The device ID pointer is only valid during the probe callback. */
 	int (*probe)(struct hv_device *, const struct hv_vmbus_device_id *);
 	void (*remove)(struct hv_device *dev);
 	void (*shutdown)(struct hv_device *);
-- 
2.53.0

