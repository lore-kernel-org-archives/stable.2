Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366775;
	b=oU7gfRHLPUVrl3+VzEmUsvrwMGOAodn23owteTISUSd7eaEWHx8aY6HuSpCG7t6eMbFw
	 22EeRN+XL72PxNLPWIA0MLuV0GihIST0x8uljBYYDCTKYpWvFrN/TIRWsEC0zZ9vlvaH8
	 vn8dOqaJFNh7wPocC7b7OhPkQhDq6UrWIceYOJsLx/axcNYspRfTs9yVo7NptLQRYQoKr
	 FZxEiQn0eay0Jgp9UC7qgASIi+SSsFNsVY49sfB9SBO+2r9aBtUcrVCYXQ03fQQzLWvy9
	 x+Bt3Ufq7EUumUIDbxh3UHyyelm6uWCTMfPN8FyWqFlMjgqMJEJ8rN9XuT422hCv7sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TAVchXNqESi4MaUOVh9+wMp4wvdpqG509mukDQebOQQ=;
	b=o4o3e+4vO/3FtGWHfmv/Y+5OhZmfU+BTnW9D6uevQpG1tmRJ/XGfYynxaPvgk7EZH16Q
	 GozQPiCg8kLScZKgjPqEDiLvybT07qhZl3X4VEuXm+sYwFXlJ/EFJul+BeF4S2C237cec
	 eg0g9ZCH/uSG5ApXEHWQelhgXNYsRzyDpYA4NrzWwgsRj7vWhlpIl931t/VHcoUZ3R9wQ
	 Riduuv3/0UuAzf1nOKDTJ/endAXEyW54CjSHztKQc+XOpExMgNWgwgGu7hSCrN+QNvt7k
	 K9X0uNzft9kiT8doaRKXvb592OlMtV8VerjdSZnwG+bgyPHW8KNKAwjecYFcPm5OtQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAeiLiLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B8B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAeiLiLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EC8B1F00936;
	Tue, 15 Dec 2026 20:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366774;
	bh=TAVchXNqESi4MaUOVh9+wMp4wvdpqG509mukDQebOQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EAeiLiLxFmZJFq5fb3HymZN+tRNtuQtR8NIoxdwmV2copbqva69jlyxdJuvUFIkKz
	 OIxX5cRuTRpBRal+FZg5AQenpdmYzwSMoaNZ2lWL5WwaANLI/vyOmBZzRs4fqqdkuT
	 VoFBMwO8Ty0KFKpcpbveEJiF7aWH3GhNv86/HfPjV3eMf1xhLP/jFivqp18BBX1kxf
	 8Si7ZKWyFi+PRrowJvMc4AlrLX4cIQRbkan+PP+mPYKEy7QH3yz8jNulzMFV07Lkct
	 CKTREVGp39aG7OaSIBTvCYRxIXCILmZFomqGxZK87GJT0i9T5lC1qV1yNvBE+JyFaq
	 JBDMmsHWvMl4g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stanley Jhu <stanleyjhu@google.com>,
	Alexey Charkov <alchark@flipper.net>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/3] scsi: rpmb: core: Guard frame requests and teardown with mutex
Date: Tue, 15 Dec 2026 15:32:51 -0500
Message-ID: <20261215203221.2078394-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215203221.2078394-1-sashal@kernel.org>
References: <2026121512-earflap-presume-6bd7@gregkh>
 <20261215203221.2078394-1-sashal@kernel.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit e0696bf65006d888c713ff54269c7fd32bbe62a7 ]

rpmb_route_frames() invokes the provider callback without serialization,
which causes two races:

 1. Concurrent callers on the same rpmb_dev interleave multi-frame
    authenticated sequences on the region's single result register and
    receive each other's responses without error.

 2. rpmb_dev_unregister() calls device_del() and allows the parent provider
    device to be freed while an in-flight rpmb_route_frames() call still
    dereferences rdev->dev.parent, causing a use-after-free.

Serialize rpmb_route_frames() and rpmb_dev_unregister() with a mutex in
struct rpmb_dev and clear descr.route_frames on unregistration so new
requests fail with -ENODEV. Also update the stale kerneldoc note advising
providers to unregister from their parent release callback, which cannot
run while the child rpmb_dev still holds a parent reference.

Fixes: 1e9046e3a154 ("rpmb: add Replay Protected Memory Block (RPMB) subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-2-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/rpmb-core.c | 20 ++++++++++++++++++--
 include/linux/rpmb.h     |  3 +++
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/rpmb-core.c b/drivers/misc/rpmb-core.c
index 2d653926cdbbb..65c751dae0e04 100644
--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -45,6 +45,8 @@ EXPORT_SYMBOL_GPL(rpmb_dev_put);
  * @rsp:	rpmb response frames
  * @rsp_len:	length of rpmb response frames in bytes
  *
+ * Context: Might sleep.
+ *
  * Returns: < 0 on failure
  */
 int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
@@ -53,6 +55,10 @@ int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
 	if (!req || !req_len || !rsp || !rsp_len)
 		return -EINVAL;
 
+	guard(mutex)(&rdev->lock);
+	if (!rdev->descr.route_frames)
+		return -ENODEV;
+
 	return rdev->descr.route_frames(rdev->dev.parent, req, req_len,
 					rsp, rsp_len);
 }
@@ -62,6 +68,7 @@ static void rpmb_dev_release(struct device *dev)
 {
 	struct rpmb_dev *rdev = to_rpmb_dev(dev);
 
+	mutex_destroy(&rdev->lock);
 	ida_free(&rpmb_ida, rdev->id);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
@@ -123,8 +130,9 @@ EXPORT_SYMBOL_GPL(rpmb_interface_unregister);
  * rpmb_dev_unregister() - unregister RPMB partition from the RPMB subsystem
  * @rdev: the rpmb device to unregister
  *
- * This function should be called from the release function of the
- * underlying device used when the RPMB device was registered.
+ * This function should be called from the remove or unbind callback of the
+ * underlying device used when the RPMB device was registered, never from
+ * a device release callback.
  *
  * Returns: < 0 on failure
  */
@@ -133,6 +141,12 @@ int rpmb_dev_unregister(struct rpmb_dev *rdev)
 	if (!rdev)
 		return -EINVAL;
 
+	scoped_guard(mutex, &rdev->lock) {
+		if (!rdev->descr.route_frames)
+			return 0;
+		rdev->descr.route_frames = NULL;
+	}
+
 	device_del(&rdev->dev);
 
 	rpmb_dev_put(rdev);
@@ -164,6 +178,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 	rdev = kzalloc(sizeof(*rdev), GFP_KERNEL);
 	if (!rdev)
 		return ERR_PTR(-ENOMEM);
+	mutex_init(&rdev->lock);
 	rdev->descr = *descr;
 	rdev->descr.dev_id = kmemdup(descr->dev_id, descr->dev_id_len,
 				     GFP_KERNEL);
@@ -194,6 +209,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 err_free_dev_id:
 	kfree(rdev->descr.dev_id);
 err_free_rdev:
+	mutex_destroy(&rdev->lock);
 	kfree(rdev);
 	return ERR_PTR(ret);
 }
diff --git a/include/linux/rpmb.h b/include/linux/rpmb.h
index cccda73eea4df..0310c949a4646 100644
--- a/include/linux/rpmb.h
+++ b/include/linux/rpmb.h
@@ -7,6 +7,7 @@
 #define __RPMB_H__
 
 #include <linux/device.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 
 /**
@@ -48,12 +49,14 @@ struct rpmb_descr {
  * struct rpmb_dev - device which can support RPMB partition
  *
  * @dev              : device
+ * @lock             : serialises requests and protects them against teardown
  * @id               : device_id
  * @list_node        : linked list node
  * @descr            : RPMB description
  */
 struct rpmb_dev {
 	struct device dev;
+	struct mutex lock;
 	int id;
 	struct list_head list_node;
 	struct rpmb_descr descr;
-- 
2.53.0

