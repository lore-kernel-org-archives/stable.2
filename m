Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796554339;
	b=bIsqpPdi2HudKybOcFBLuQ4dv+ii68xPL5ayj10QFJaG+7Io3xWOHwxW5Zy+itS2MY+K
	 MSf2//23Jk3EDCaNBHt/A7AYNY0xPoTcyb42qzaG+5QrYi5gKj2ItXBUJNc6vfLKmCbx0
	 S8GSwgA6Qbo2MPU4HASdxvkBtYd4YD3EaflWf5Tp6MtgQ+nuh5CByBK5Nf48yRLVj9gwS
	 Idz5X3k6P7L6HBXidUmrR/DRhNvBVNdN0kAM6YasTjiLZa8ZPZrA8isUOJQfNxFJSX1X4
	 K6hGsDvcTMCOKmiOI0ADJukxdgxNj8BbH/MZg5nNTfzzvQXysX9kuM35bdfQsjS5Pdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554339;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hk/x7jBb71HQPrJ/Kuh9L7VPK4i5fu3H29cPgJVhjrE=;
	b=aDtGeVwhkJN/6R5QfMe2QLfdeGy6QqAlpyWr3c6CaJmaQsVTw3Fs8bgO54pigyk0y/e4
	 IiD1eq1r/Ik30emLMxn7609d5yRDoZBtQGzv8SmdsHB3j71c4kH7HpAMgHFfqdw5fz27K
	 SwB9i78Gx1gFuyljaURIsGMV4Pv9vNzUaWNSPkaZISNjgKKvlkS/XkFkgEdmFEoUul1Eu
	 b9VAOS2D+hgAuF7PE+GXPtZLvE5RgBeDU4bPYnonfY12uaJ/kWl5gEhP/XIyTeEeKCfyi
	 Y4bk5/bc2d13pIU3+3t2OLsDND2m34WXsIEMTuSt+QHgP09/dTRCzJ/VCeWkx79MLNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEx5IY2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6AC606A68D;
	Sun,  6 Dec 2026 10:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LEx5IY2U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796554338;
	b=ZQxdIOFyR7aqTCyR7PhC8royIJfXfC6AHXu9A+6K+1IGucxwrfLlXlZLuBphvdx+SQnp
	 r5H0HOFH90FHYmwMjQeP7qOflboHJ5beDE+J4o98fdz+fGtcMvL583bkeEW5GNu8wXcnz
	 dO3H1FBZIkPkIbNnzfOdEbPQp2zN6jcX1A9+UxTkzgiVsKxJNN16fb1DWfidjKjt+BvsI
	 jdo1hw6+Wyw1HXD4ZWnGTLIB5NO8o3mUeNoxCU/OLfhPh2HIoULlYMQgupDVYiuFwbEsu
	 9PgntMwz1ZcmNsrn3rk83ZMaXGwT3Bl2VCf8nswBJdw/yvhyGJQXE4hnRuWQDUF7ceA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796554338;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hk/x7jBb71HQPrJ/Kuh9L7VPK4i5fu3H29cPgJVhjrE=;
	b=1Ev1qAmWvj4DJxQWkaODf6BHOgJ9TNHRo6MORTwZnGbLJnDngAGwmfbRW9eJ010og1Sa
	 kjV48dtGtEvA8uOOy/ezJAUL2mb03CeStXz7ssq2h0V+Mk3e/pZ0ZWJ+CNHfujTEa+bgj
	 0jn3CkiRn9tGVbCj5q9tVehIJZdbmGT4IWhqNlQU1XEZQtNvw4LnOXH5iJ3TiU4zawuPL
	 xLgw07w4tzYVSNiA7jG/VxRvyr1i9WPjz+W0IBj3tu8nSSqgqsvaUC+/XARY9Hy00hYcY
	 CAj/I1Ho4+fRLGYzRc4Et9w05VYGSVzRD2ALHsC0QlCeSffD5VkPqwnBXODHQAW5DCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ADE721F00A13;
	Sun,  6 Dec 2026 10:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554338;
	bh=hk/x7jBb71HQPrJ/Kuh9L7VPK4i5fu3H29cPgJVhjrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=LEx5IY2UfCrxbkj/z8jp0kmpeARHP3uE9y+wZ0UUk+VnuO4XKVc6Pk86x4lOZ9nmL
	 mWRqmTGwwmFK6EmRDXs4zDZvPxWm4OMRo+NGtFgPJm/rAGXDzVf048ZDNPwgxGFSWU
	 jB1dmrbfKuf42n/6xSjslSefjr6+PtK2PZLHD/27AImU7hepEx7pWPCVGSlItBYYWJ
	 /kI34Z7V4s1Z4XjiSHaAvp4y7Ps3b8G+DNeHQConfexk2CSXXn5zElJdbKfa0F9Q5s
	 An6sBn6I2zzbiERyZZbiuS0CwlOJ1NW5DhHwz+yMW9XOfigV7DJJR+w+nRslTOztKp
	 jt0G7MiHeYhig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A7AF50724;
	Sun,  6 Dec 2026 10:52:17 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v3 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
Date: Sun, 06 Dec 2026 10:52:15 -0000
Message-ID: <20261206105215.479-4-luob87709@gmail.com>
In-Reply-To: <20261206105215.479-1-luob87709@gmail.com>
References: <20261206105215.479-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796554335; l=3833;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=PcSlztWI+vXhgX6qgwqf4NO1OichIhBMZWvH7E51f5o=;
 b=wO9ZRKZ8R4m2aUwdnvC+UfvMzyQ9YA0Hni3cFJNafla6ZO5TZe1R78Mo1Fu6z/CnWaUbWLd2L
 sbtzKFCvf5iAES4k9l1AsaeqGjsZYUvu8iSos3/DPTEjQAjPityNJ60
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

nfc_digital_unregister_device() currently calls nfc_unregister_device()
before cancelling poll_work, cmd_work, and cmd_complete_work and before
draining ddev->cmd_queue.

nfc_unregister_device() calls nfc_llcp_unregister_device(), which
tears down and releases struct nfc_llcp_local (dropping its reference
and scheduling local_release_work() to kfree(local)).  Afterwards, a
still-running cmd_complete_work delivering a valid response invokes
cmd->cmd_cb(ddev, cmd->cb_context, cmd->resp) -> nfc_llcp_recv(local,
skb, 0) -> __nfc_llcp_recv(local, skb), dereferencing a struct
nfc_llcp_local pointer that has already been unregistered and may
already be freed.  In addition, digital_wq_cmd_complete() can
re-schedule cmd_work after cancel_work_sync(&ddev->cmd_work) returns.

Mirror nci_unregister_device(): call nfc_unregister_rfkill() first to
set dev->shutting_down and prevent new core operations, permanently
stop poll_work, cmd_work, and cmd_complete_work with
disable_delayed_work_sync()/disable_work_sync(), defensively drain
cmd_queue while LLCP is still registered, and finally call
nfc_remove_device().

While draining cmd_queue, also free cmd->req when !cmd->pending (the
command was never handed to the driver, e.g. chained from a final
cmd_complete_work after cmd_work was disabled) and free cmd->resp when
!IS_ERR_OR_NULL(cmd->resp) (a valid response was queued but
cmd_complete_work was cancelled and replaced with ERR_PTR(-ENODEV)),
avoiding sk_buff leaks on teardown.

Regression-tested in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
200 nfcsim load/unload cycles and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: 59ee2361c924 ("NFC Digital: Implement driver commands mechanism")
Fixes: 82e57952869f ("NFC: digital: Call pending command callbacks at device unregister")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v3:
- In the cmd_queue drain loop, free cmd->req when !cmd->pending and
  free cmd->resp when !IS_ERR_OR_NULL(cmd->resp) to avoid skb leaks.
- Clarify the commit message to distinguish the live cmd_complete_work
  UAF path from defensive drain reordering.
- Fix first Fixes tag to 59ee2361c924 ("NFC Digital: Implement driver
  commands mechanism").
- Normalize From:/Signed-off-by: author metadata.

Changes in v2:
- Resend cleanly via b4 web relay and include all three NFC teardown
  fixes as a threaded series.

 net/nfc/digital_core.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/nfc/digital_core.c b/net/nfc/digital_core.c
index 1823622..77e2fec 100644
--- a/net/nfc/digital_core.c
+++ b/net/nfc/digital_core.c
@@ -836,15 +836,15 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 {
 	struct digital_cmd *cmd, *n;
 
-	nfc_unregister_device(ddev->nfc_dev);
+	nfc_unregister_rfkill(ddev->nfc_dev);
 
 	mutex_lock(&ddev->poll_lock);
 	ddev->poll_tech_count = 0;
 	mutex_unlock(&ddev->poll_lock);
 
-	cancel_delayed_work_sync(&ddev->poll_work);
-	cancel_work_sync(&ddev->cmd_work);
-	cancel_work_sync(&ddev->cmd_complete_work);
+	disable_delayed_work_sync(&ddev->poll_work);
+	disable_work_sync(&ddev->cmd_work);
+	disable_work_sync(&ddev->cmd_complete_work);
 
 	list_for_each_entry_safe(cmd, n, &ddev->cmd_queue, queue) {
 		list_del(&cmd->queue);
@@ -856,9 +856,16 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 		if (cmd->cmd_cb)
 			cmd->cmd_cb(ddev, cmd->cb_context, ERR_PTR(-ENODEV));
 
+		if (!cmd->pending)
+			kfree_skb(cmd->req);
+		if (!IS_ERR_OR_NULL(cmd->resp))
+			kfree_skb(cmd->resp);
+
 		kfree(cmd->mdaa_params);
 		kfree(cmd);
 	}
+
+	nfc_remove_device(ddev->nfc_dev);
 }
 EXPORT_SYMBOL(nfc_digital_unregister_device);
 
-- 
2.43.0



