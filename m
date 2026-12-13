Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174449;
	b=moOkMzPkhh6qYHJqzTYayPY2E+Xnmy5xE5/Nijv/ywilufa7Gd5FoVeVHZG4cPqw+ill
	 vw09Tv38QqnM4twYDGU8kHmEjG1TCfHJd1U2TO1LlpIZNhIIXAVJ9cJpvtGHZjEIOPT/A
	 HjCWtn5AYblh+ApHklah975WtjuX5w6HqGySK7fJQVDPrOGvnxezJGghWAgMZ8YxMHkEK
	 d37Vy9S+eEHgYVIgVzPo0kZoGeKQi42t6Kxp7kNFLV2Px8ez+JJvT3NWNNCiCgasNucTR
	 +eWz4vjydeHL5RjmOX3D/gxdtTI1zixCPYwQyxD5+YJDUzr4oEArB7uAtsMf2wwShEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174449;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=hNvqsWJasH2z+jWOLv0qprlfD6iKEYWx0cOVip9ohdI=;
	b=HyqSH1bFhesUxKoFW7Ohisymp+p4BdUTm6AJh4A5Z6Op7KWrghrOdSzeikOwnLHH6SyE
	 QbuFmAoqnGRGh1eFwb+TuL9jMVEb7ZrcGDGWdCapK8ZuNNoIWYZCvTaZiuc9DaOZbUV2n
	 +iPUXQcndhF8cuKkXvb4Xf/U9txsnYa6Q0OJqOkMYflaMVdEII+5R5j0/W5Y4pNMaH1DY
	 hsPkAv3f+aTZuisZjOmygWW83SWsVctNWvSrC9uL+vsE4ec5E1ndwyRqHYURw8+cQoANN
	 I0upWU2mOEg1xQPH7Yv3lQqdy4O1tFJD/kqsgIPWdvhqSuz+ABaxSBruRLH20li8yIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.133
Received: from out-2z4y-a133.jellyfish.systems (out-2z4y-a133.jellyfish.systems [198.54.127.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35286606A331
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35286606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnRVj2YMTz8sWS;
	Sun, 13 Dec 2026 15:07:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1797174433;
	bh=hNvqsWJasH2z+jWOLv0qprlfD6iKEYWx0cOVip9ohdI=;
	h=From:To:Cc:Subject:Date:From;
	b=gb6lhcxEIKRQAy6ZlVmg6es0GajkZva/BrEJ3MqFUbF1nFY1ya3j1iPbnRezE8oWB
	 iH+rr1/j3MnmLYqpK1SwzTWsdVD1YZ6BxNsGNhLNdyE3/62dAEx5wNnk3XnxSojJRk
	 NLUK+6iL0AMPJ4fFH8j2/JcqZh/NknG4hS2U1pJfFdGpMzmByC/awU2VeftYuccOMF
	 TCpplipMYBP0X0O5n5wkkIX5UykVb3TafJNe9zeCLnN7XCTCIXR101KUrwzR4/iWTI
	 e3V0wDwOwR9o64hTjehWVOFUhVqEncgX3+yUCP3XBqotUOmBCYl1LdppYFlRTnMhHC
	 wJ35pjADbqHRQ==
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
Subject: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Sun, 13 Dec 2026 23:07:06 +0800
Message-ID: <20261213150706.13536-1-me@eltavine.com>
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
---
 drivers/iommu/iommufd/eventq.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/iommufd/eventq.c b/drivers/iommu/iommufd/eventq.c
index 3c3282fd5b..e966145edc 100644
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
@@ -241,18 +238,30 @@ void iommufd_veventq_abort(struct iommufd_object *obj)
 			kfree(cur);
 	}
 
-	refcount_dec(&viommu->obj.users);
 	list_del(&veventq->node);
 }
 
+void iommufd_veventq_abort(struct iommufd_object *obj)
+{
+	struct iommufd_eventq *eventq =
+		container_of(obj, struct iommufd_eventq, obj);
+	struct iommufd_veventq *veventq = eventq_to_veventq(eventq);
+
+	__iommufd_veventq_abort(veventq);
+	refcount_dec(&veventq->viommu->obj.users);
+}
+
 void iommufd_veventq_destroy(struct iommufd_object *obj)
 {
-	struct iommufd_veventq *veventq = eventq_to_veventq(
-		container_of(obj, struct iommufd_eventq, obj));
+	struct iommufd_eventq *eventq =
+		container_of(obj, struct iommufd_eventq, obj);
+	struct iommufd_veventq *veventq = eventq_to_veventq(eventq);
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
-- 
2.43.0

