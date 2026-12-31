Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692327;
	b=aN1ME2rXARRo4aDnuPfRiMgMPtN+SuiasAOTSVNs8kM2Qiu2ZqfeL1M9A1fJEOHfQKIb
	 B14zHrhMOay9tvRv6aQxkiUd9jcCbwicQ0ttZl9WHoZVVsqkCUdIPfTt/OUsbX0Rhbcnn
	 X2XONx0mMs/03l+PHwYltTT4hUC63eq71UaPxq0fSFeHouoYUF6xqIzXl+aduGVsb7UPU
	 H2K1YqVn9oth/EIyAhNZly09r+c9JYDM9jTfxoqF/lsVmbfP4RroZEm46Vg5vwAjLycit
	 bQks6R66CysLSg7kybldFCoykdKnWeiiZaOYLNigyUe6KhYiBJoD5wnqNtuGJzp6sRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692327;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=uMGkF5DmVKGG1KM4MU3WH1XE8LdRWI6/KG2YnXjZauk=;
	b=euyR5IJo4on9xFz9WUyPXgI06WRYrtfUFFhHEwAX7CfHNamyVLzrGBJjlSLZhdKIkWjF
	 ie45pvSopuq4cflaBqTKnCzCwsIPJk2Zjd4C23FEUF4gW/yQkQTSePyAA3RKb+217ZvFl
	 xhkUf4gujWHbjHkaPKJJR5qJzW9HnriMUvfHTmnCwNX5hhDT5QJC9k4alMwNoahUdxRyn
	 mF5+iZDqelum3PwWbKAQaci8YlYV9QI4brf3spF+k7V/o5t23hqatnJxt3UkqtUVzGPme
	 MYeHrQkNdug6Fv0r4Y7dLEweaeQDmObg1yIbOcSVDvav2RozHJrQatj2vYuGI8tR8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.18
Received: from out-93wp-a18.jellyfish.systems (out-93wp-a18.jellyfish.systems [104.207.68.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B5C606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B5C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0Drm3H9pz2x9B;
	Thu, 31 Dec 2026 04:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798692317;
	bh=uMGkF5DmVKGG1KM4MU3WH1XE8LdRWI6/KG2YnXjZauk=;
	h=From:To:Cc:Subject:Date:From;
	b=tVLMm6vJMIi9h6pxHzAvxQ33C4kLLuoHAvPlvW3Lg6Dzugu5JDFZ6Nw8mq2Er+BL8
	 tjDCzfUVGOApeZAK/P6sq3F7H7AzRydDdqi08V7jxM9/isrbEC4R/zLQINFvaN/gEt
	 2UENfQlEauUfo8RXITKRxmhr7A27EAW8iUaYL5qQtP44pxSVhiNt1cl+VhHgIWFzJT
	 jklQv5QU4W09wpBPpX6Agt6Z1Cv4o08W1VeGcSLqK4zfc76hVlPISh3EZFnU+/ScZG
	 SgCG/FD8Ys6rPnw9O32SHyItjejgX1A6xDJu4NGYzVvfTeaRA+FQ8e0CJBt35Efp5v
	 dQIAqKMBzEGNQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Thu, 31 Dec 2026 12:45:08 +0800
Message-ID: <20261231044508.58439-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

Destroying a vEVENTQ concurrently with its parent vIOMMU can trigger a
slab-use-after-free on struct iommufd_viommu:

  BUG: KASAN: slab-use-after-free in up_write+0x5a0/0x7b0
  Read of size 8 at addr fff0000003c41cf0 by task kunit_try_catch/51
  Call trace:
   up_write+0x5a0/0x7b0
   iommufd_veventq_destroy+0x60/0x8c
   iommufd_object_remove+0x1b0/0x360
  Freed by task 52:
   kfree+0x2b0/0x480
   iommufd_object_remove+0x1b8/0x360

iommufd_veventq_destroy() acquires viommu->veventqs_rwsem, calls
iommufd_veventq_abort(), and releases viommu->veventqs_rwsem. However,
iommufd_veventq_abort() decrements viommu->obj.users before calling
list_del(&veventq->node) and before iommufd_veventq_destroy() unlocks
viommu->veventqs_rwsem. Once viommu->obj.users drops to 1, a concurrent
IOMMU_DESTROY on the vIOMMU can free viommu while it is still accessed.

Move the locked list cleanup into __iommufd_veventq_abort(). Have
iommufd_veventq_destroy() drop viommu->obj.users only after unlocking
viommu->veventqs_rwsem, and keep iommufd_veventq_abort() dropping
viommu->obj.users after list_del() (where iommufd_veventq_alloc() still
holds a reference on viommu).

Fixes: e36ba5ab808e ("iommufd: Add IOMMUFD_OBJ_VEVENTQ and IOMMUFD_CMD_VEVENTQ_ALLOC")
Cc: stable@vger.kernel.org
Signed-off-by: eltavine <me@eltavine.com>
Reviewed-by: Nicolin Chen <nicolinc@nvidia.com>
---
Changes in v2:
- Drop the unnecessary eventq local variable in
  iommufd_veventq_abort() and iommufd_veventq_destroy(),
  as suggested by Nicolin Chen.
- Collect Nicolin Chen's Reviewed-by tag.

Link to v1:
https://lore.kernel.org/r/20261213150706.13536-1-me@eltavine.com

 drivers/iommu/iommufd/eventq.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/iommufd/eventq.c b/drivers/iommu/iommufd/eventq.c
index 3c3282fd5b..8726274ed8 100644
--- a/drivers/iommu/iommufd/eventq.c
+++ b/drivers/iommu/iommufd/eventq.c
@@ -225,15 +225,12 @@ static ssize_t iommufd_fault_fops_write(struct file *filep, const char __user *b
 
 /* IOMMUFD_OBJ_VEVENTQ Functions */
 
-void iommufd_veventq_abort(struct iommufd_object *obj)
+static void __iommufd_veventq_abort(struct iommufd_veventq *veventq)
 {
-	struct iommufd_eventq *eventq =
-		container_of(obj, struct iommufd_eventq, obj);
-	struct iommufd_veventq *veventq = eventq_to_veventq(eventq);
-	struct iommufd_viommu *viommu = veventq->viommu;
+	struct iommufd_eventq *eventq = &veventq->common;
 	struct iommufd_vevent *cur, *next;
 
-	lockdep_assert_held_write(&viommu->veventqs_rwsem);
+	lockdep_assert_held_write(&veventq->viommu->veventqs_rwsem);
 
 	list_for_each_entry_safe(cur, next, &eventq->deliver, node) {
 		list_del(&cur->node);
@@ -241,18 +238,28 @@ void iommufd_veventq_abort(struct iommufd_object *obj)
 			kfree(cur);
 	}
 
-	refcount_dec(&viommu->obj.users);
 	list_del(&veventq->node);
 }
 
+void iommufd_veventq_abort(struct iommufd_object *obj)
+{
+	struct iommufd_veventq *veventq = eventq_to_veventq(
+		container_of(obj, struct iommufd_eventq, obj));
+
+	__iommufd_veventq_abort(veventq);
+	refcount_dec(&veventq->viommu->obj.users);
+}
+
 void iommufd_veventq_destroy(struct iommufd_object *obj)
 {
 	struct iommufd_veventq *veventq = eventq_to_veventq(
 		container_of(obj, struct iommufd_eventq, obj));
+	struct iommufd_viommu *viommu = veventq->viommu;
 
-	down_write(&veventq->viommu->veventqs_rwsem);
-	iommufd_veventq_abort(obj);
-	up_write(&veventq->viommu->veventqs_rwsem);
+	down_write(&viommu->veventqs_rwsem);
+	__iommufd_veventq_abort(veventq);
+	up_write(&viommu->veventqs_rwsem);
+	refcount_dec(&viommu->obj.users);
 }
 
 static struct iommufd_vevent *

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

