Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364421;
	b=TcKCipLovsDxO+JTKNV+KSwlCZjvso+GSD0tFBvglFmayLmPU8dDLqBS0f/rOvbGL7Fk
	 xnFrWQSEjxUOJBIyBCYGPabAWHsxPpQkJChGzZjVrwM+HHwx/qlzdaEJ4V0FOVc01WwT4
	 8monbuwtAUTnNwEkIMhwyjD/yIe9mw9++IMXdk0nNNfhsQCGhwGPqONJumfZMlo+e9W68
	 BhTaebWeNczF4AlgiMD8CRpQbeOFkmRfehNvsrPhuHUU99cSzWsw/cH61I51WGGmXqpXW
	 asYiZRqf17QGhVlS8Cow6uihUHQyZOYE43BERnm6NfHdB7nYhNlh+S+hXpF17W9l6Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364421;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9v/kwFFU+69yfzEBtob9LCDgHyGJMZjOysKt1sEXXN0=;
	b=fY5ElUDE+Pt2frMGJuYWxtgtY7z1dtchBIE4j7v/8nmZCbkWgpcHM7by/xj4n6Pqpl7j
	 AfO1hm/RlKQuEk1iHIAfstEfzZabWDkw2Wl7yeag2tDcK5ZAxrouB6tlGQGFgCgZ+iSn9
	 n5T8AFGpU/4vqVyQjEyWRsiLK7xZTRIGOoIBfPc2TticBznl74sXcfdpSSctBimXi+3Bu
	 NxDwTlRbTvgQbXXnUAaoRcvlIw8AgFPB9jfJE4SqwM52UPW3WfY1fq1lPaPemvlHUuGZR
	 Sdd1NC+bzgzeCPmaTOF6IWtWNsrqRY7J8d4eU1llNdxDClDCwMk2cLw75Ozh0FsaKyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk2uJBh4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451E3606A69B;
	Fri,  4 Dec 2026 06:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk2uJBh4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364420;
	b=JRjir/634cAHEO67ma8dhocC3GdePXzowx3/pGEuZ+F2uZBYKPeYZzbPpPveXbcbVPgj
	 dYKsS2x9RmgQrHciI1rI+nM5AyoswCIGjjL9OLwJPrVV+pzZkJJpv/62MoH64Ca5zDHAf
	 L1D4aMX7MrGQBzr5IoaOVggFLB2A9KYu0xP3x8u4qMG3/x8uuzP+VT+phoGIconj99ZGJ
	 9T1iKlIc9SZjKiONQyhfXDHemnYP/qizstQPiEBU6CV3lSNhw3fvuVB+tsQCXCmvbh9KP
	 QsTRoXzCG8GUXLVbGeFcQVNvVIjH+3BwA/r9nLW0fP5l1IHIItOIxQ3iBYmOswmcdjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364420;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9v/kwFFU+69yfzEBtob9LCDgHyGJMZjOysKt1sEXXN0=;
	b=pvIIKw3BtP+toH4I5KQa00kWKPf+GLFdYrWXYUXL7HNIHI4y3QuehbkPVlTL7JWlDzUP
	 cKbXc4mVhCiggv1oO3GRjslwbkq2cQ/Kia+MAY8EmDvU3TPuLHtyrhlTJRMak8NSj3JZg
	 eMYDIeuj4iQjlIxuP7EVIlxnHlNVaGnW46HRRW573d/unXrAk6xnID6wN+aIWdoEMg19V
	 I98f4wzZKAPHnEr01rs7h2dJvmG3m2GsWPHhn7154ScrdGlg/47eRESjm87rJ8NT2NkP7
	 D+rF3LlYB0Xg86dnmSLmGwA8peEnWU3FeXB+Ij1Ebti0jEwWt6/T3JGT0wt0xF5WhMg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 006571F00A08;
	Fri,  4 Dec 2026 06:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364420;
	bh=9v/kwFFU+69yfzEBtob9LCDgHyGJMZjOysKt1sEXXN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=Yk2uJBh4riWsd1aNXE0ECHSbCFvth/h5UHWhQePQaz+2T5PSu8oC0llu+BTpO79DI
	 JX6EWQ2ujW99y8qJJnCwpmGqF2D1YgptbXTqVbAuqwLQcrwSw4b+lak8avA0Nilh73
	 ugYuIU6XiDKcbKdptGDzf9lCZlyOyB3XpPFbm/i9EJVm/tCz4dsoMG/MbUsg3o/kwv
	 Qj1f7pYOFt6pMXC4+/0y79uFkDLpRWHQEb0ycfkyqvqKTGNqZu6MMJkyD4i+Zll2a6
	 YqtvGVqrBZTU41NyD1Pbj0T15tilTWNoXn1bK1t1dTObUpJjO+uDv1XZH2bWYh2LR2
	 I7LKsbcCMgyRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 833624D94E;
	Fri,  4 Dec 2026 06:06:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v2 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
Date: Fri, 04 Dec 2026 14:06:59 +0800
Message-ID: <20261204060656.503-4-luob87709@gmail.com>
In-Reply-To: <20261204060656.503-1-luob87709@gmail.com>
References: <20261204060656.503-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364416; l=3011;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=v5KfW0UNSQFRZ8yi8UuJ0xJZO/7+hqO1jJC3C4bTMuU=;
 b=b4VUI8BX+BDF4fMai5kYpq44rkZF5jYGxOVS5G6iGpQ14yuDWbOD+Z3ft6j/lEWTV1xW1qaLe
 PtJO+AI0harD6yXl3fZc4uJquZZ8AvEWpzkgvwShm+w3csgO0dQYmt8
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

nfc_digital_unregister_device() currently calls nfc_unregister_device()
before cancelling poll_work, cmd_work, and cmd_complete_work and before
draining ddev->cmd_queue.

nfc_unregister_device() calls nfc_llcp_unregister_device(), which
tears down and releases struct nfc_llcp_local (dropping its reference
and scheduling local_release_work() to kfree(local)).  Afterwards,
still-running cmd_complete_work or the cmd_queue drain loop invokes
cmd->cmd_cb(ddev, cmd->cb_context, ...) -> nfc_llcp_recv(local, ...),
passing a struct nfc_llcp_local pointer that has already been
unregistered and may already be freed.  In addition,
digital_wq_cmd_complete() can re-schedule cmd_work after
cancel_work_sync(&ddev->cmd_work) returns.

Mirror nci_unregister_device(): call nfc_unregister_rfkill() first to
set dev->shutting_down and prevent new core operations, permanently
stop poll_work, cmd_work, and cmd_complete_work with
disable_delayed_work_sync()/disable_work_sync(), drain cmd_queue while
LLCP is still registered, and finally call nfc_remove_device().

Discovered by AI-assisted code review after observing nfc_llcp_recv()
callbacks running after nfc_llcp_unregister_device() during nfcsim
module unload; regression-tested in QEMU KVM (KASAN, LOCKDEP,
DEBUG_OBJECTS) across 200 nfcsim load/unload cycles and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: 4b10884eb428 ("NFC: Digital Protocol stack implementation")
Fixes: 82e57952869f ("NFC: digital: Call pending command callbacks at device unregister")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Resend cleanly via b4 web relay (v1 patch was line-wrapped by Gmail)
  and include all three NFC teardown fixes as a threaded series.

 net/nfc/digital_core.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/net/nfc/digital_core.c b/net/nfc/digital_core.c
index 1823622..7b8d72f 100644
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
@@ -859,6 +859,8 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 		kfree(cmd->mdaa_params);
 		kfree(cmd);
 	}
+
+	nfc_remove_device(ddev->nfc_dev);
 }
 EXPORT_SYMBOL(nfc_digital_unregister_device);
 
-- 
2.43.0



