Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640882;
	b=wtUFEcXP4mxSnJfqJW8WwCJ9LV0EQcAqo5afUK70Aqbas15UC2cAgu4l7YdTWfMiFwbL
	 PI8DuadPm4m+HTMA7Dt3Df46g8R7IUq7XbdpihDBB2xVfjLjJAXo712kERCEeChUXyYkn
	 jhBHabGiNsvJx//QJh3MS50QJ9Jy0AOoE1+NKkmmEp0qzoOOv71FbjLjSKZ9bU6D5l0s6
	 r43UyZWiNx2kRyPIS8I9Y+m4VJdMvKE70r2kbtI9t9J49FgR/uSgS6EowzUyEb/quFNMx
	 yflGHcBEwvKLEWpH6bTE0dkQWrJcTr/Q6CJ0/BPVv5ILs4BKroJP6kGLJSAzdivLQ1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640882;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=696DBPrYd+ocQxJFBJ/aS7QcKkMqZQsUdkYfCukQwGk=;
	b=z+ra1D1GzK7D/j+SURC41FvzmK3+oXZym8niNxv4WX3RBknRWqHIRInL9PUn29zOz0Gx
	 cmHaBb/Shx/00asCSsK/76DLGgxEdZ+slVhdk4e3MzY5KfQF5wrWYwTkBmuyX6bgCSyVE
	 DNN8Hmqeh/t0DQ8UwENl6e3p4aVmeIeGhQuupIFUEzLjsBvvh87dfiZAfVbNvXKZwD+PF
	 4eMaxlrMwGqNsH3dlBiNw1iXChsd+ZOn0ii1/IsnSttsIxQBdhZ+tVVHz6NEOy/sIgu2J
	 66JKr/ipYapBTal5L7VH7X9yHpT4ogsiHsnYC6WrW3reXqLpOaYZO0p4Ro9/gVMpPSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/SppmtR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA12D606A326;
	Mon,  7 Dec 2026 10:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/SppmtR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796640882;
	b=KRR9aRLhZTmvgIJclVrOFDffkJxfy6oJ6OqrKDaCs16R6dE9RvNUV+zDJ8YxKFmTYFNk
	 lxqqyfrlPTbbZOLtl58v+AOM5aSq3SM9YoaNKmn41V21mrN2w4eR9zY75WO05M+fc4PXo
	 uTa+P7QZWlfF/DyJy40Oz4d5S1fIIzG+AOZx6NfRolAPEFTKizp/EUwUpb/Utthhmzp8h
	 /uhZZRQkgZqYa2k2eXZUs0EJsGqn+OeF+n7dGHp4Bpqzq/zkpfUdgguUQcxQsTrWOXmYY
	 r2mynq4PePB5dDb1DvWlBie+l/sjVDXit+FvcVhrTM6geZ/ke/kKs1WFEcQlQseaZyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796640882;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=696DBPrYd+ocQxJFBJ/aS7QcKkMqZQsUdkYfCukQwGk=;
	b=FMIVCfEBQBx6QfRDTs+HgmFRj1wZ30wr6l2XfjJ83HLdqO/YuBzTXzXBTNbq46AqJ21B
	 h5j3oyLmd5EQXHwkGOJ10YDRzJL3z/4VBnbHjuHkMQkxnuZn50+AOUgC6bKAWeDKwMpUp
	 xbeZstKCjxgeYwscH1mfVLEzaL8JlOF5qib6TJIJI1Y3UKpZLfr/idPOb+FdSl7n18frR
	 VfdRceHem7qzarCMmTQOyNViYi8J4Cy0xUON29AblL9sY3tuWsjZZSS6+xa+sCTh6lVZV
	 duwdLJm4yfsJ+Wf2/Us2UEulJajv9bwlgIAWEi34pnvnh38fn5UUfj9qwBcVJo09wPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D72541F00A10;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640882;
	bh=696DBPrYd+ocQxJFBJ/aS7QcKkMqZQsUdkYfCukQwGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=A/SppmtRqFNR1LL4Xmi3v+4vHbv7nmj6D8HI+NMhMbQjkf5dPLxLVYsys59Ql8fHl
	 NnbTBh8TyOq4zOQIdz7BLSKr07a7ZzRmfzYHRG9nb1LLPFr26fF5uH78DjLjN2eBW6
	 P54vHKnjBv0s0lGyftfQh/C4PvNbBBQ7Ts12HI2/U9sqGeLXTIxPYPZMSeyxptWRf9
	 s08p7djIhHLWhRdFDPpf84FXDnmDH0eLvulsOt8ity4p/2Z6kiCE2pgEjPXAF0pJXu
	 NgCA/eEtDAAal291XkvKPD4B7luOS+3miLLAJaO1u9yVbqNQhyNfU98DY+itmsEN/X
	 yAzioUJ8MzjUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6730450C66;
	Mon,  7 Dec 2026 10:54:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org
Cc: jthies@google.com, akuchynski@chromium.org, groeck@chromium.org, 
 chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH 2/3] platform/chrome: cros_typec_altmode: disable work on
 altmode release
Date: Mon, 07 Dec 2026 18:54:41 +0800
Message-ID: <20261207105439.380-3-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-1-luob87709@gmail.com>
References: <20261207105439.380-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796640879; l=4058;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=ksnyFMYIZrRs7h2SUdevt4dgYQUNBqjfjL08IqW7Ttw=;
 b=C1RifRpJARRCylwpA2gAOIKB1AeQwi6YDGX9OsOrNboznkLblk6pAmaOTYn87pnZ5XLEPy8na
 b5UiElmb/yfAW48Ha0wwnvw7juhRciFYPaw95nqq4fEb61oeXOxbU0j
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

cros_typec_register_displayport() and cros_typec_register_thunderbolt()
allocate driver data with devm_kzalloc_obj() on &alt->dev and initialize
adata->work with cros_typec_altmode_work(). That work item is scheduled
from five functions (six schedule_work() call sites):
cros_typec_altmode_enter(), cros_typec_altmode_exit(),
cros_typec_displayport_vdm(), cros_typec_thunderbolt_vdm(), and
cros_typec_displayport_status_update().

However, adata->work is never cancelled or disabled before altmode
teardown. When typec_unregister_altmode() unregisters the device,
devres_release_all() (during device_del()/device_release()) frees the
devm-managed adata and device_release() then frees alt while
cros_typec_altmode_work() may still be queued or running, causing a
use-after-free of both adata and alt.

Reproduced on unpatched v7.4-rc4 in QEMU KVM via a KUnit lifecycle test
that schedules adata->work via VDM/status update and immediately calls
typec_unregister_altmode():

  ODEBUG: free active (active state 0) object: 000000009f944d51
          object type: work_struct hint: cros_typec_altmode_work+0x0/0x270
  Call Trace:
   debug_check_no_obj_freed+0x4b7/0x600
   kfree+0x2e0/0x530
   release_nodes+0xbe/0x120
   devres_release_all+0x105/0x170
   device_del+0x574/0xcf0
   device_unregister+0x12/0x30

And with no_debug_objects:

  BUG: KASAN: slab-use-after-free in dev_vprintk_emit+0x336/0x350
  Read of size 8 at addr ffff888008498008 by task kworker/0:1/12
  Workqueue: events cros_typec_altmode_work
  Call Trace:
   dev_vprintk_emit+0x336/0x350
   _dev_err+0xda/0x110
   cros_typec_altmode_work+0x1b3/0x270
  Allocated by task 62:
   typec_register_altmode+0x124/0xbf0
   cros_typec_register_displayport+0x43/0x360
  Freed by task 62:
   kfree+0x308/0x530
   device_release+0xcd/0x240

Register a devm action right after INIT_WORK() to call
disable_work_sync(&adata->work). Because devres actions execute in LIFO
order during device_del()/device_release() in process context, the work
item is synchronized and permanently disabled while both adata and alt
are still valid. If devm_add_action_or_reset() fails before
mutex_init(), disable_work_sync() is safe because adata->work has not
been scheduled and disable_work_sync() does not touch adata->lock.

Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support")
Fixes: 3b00be26b16a ("platform/chrome: cros_ec_typec: Thunderbolt support")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/platform/chrome/cros_typec_altmode.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platform/chrome/cros_typec_altmode.c
index a93f80f..4cbfc44 100644
--- a/drivers/platform/chrome/cros_typec_altmode.c
+++ b/drivers/platform/chrome/cros_typec_altmode.c
@@ -37,6 +37,13 @@ struct cros_typec_dp_data {
 	bool pending_status_update;
 };
 
+static void cros_typec_altmode_work_disable(void *data)
+{
+	struct cros_typec_altmode_data *adata = data;
+
+	disable_work_sync(&adata->work);
+}
+
 static void cros_typec_altmode_work(struct work_struct *work)
 {
 	struct cros_typec_altmode_data *data =
@@ -336,6 +343,11 @@ cros_typec_register_displayport(struct cros_typec_port *port,
 
 	adata = &dp_data->adata;
 	INIT_WORK(&adata->work, cros_typec_altmode_work);
+	if (devm_add_action_or_reset(&alt->dev, cros_typec_altmode_work_disable,
+				     adata)) {
+		typec_unregister_altmode(alt);
+		return ERR_PTR(-ENOMEM);
+	}
 	mutex_init(&adata->lock);
 	adata->alt = alt;
 	adata->port = port;
@@ -369,6 +381,11 @@ cros_typec_register_thunderbolt(struct cros_typec_port *port,
 	}
 
 	INIT_WORK(&adata->work, cros_typec_altmode_work);
+	if (devm_add_action_or_reset(&alt->dev, cros_typec_altmode_work_disable,
+				     adata)) {
+		typec_unregister_altmode(alt);
+		return ERR_PTR(-ENOMEM);
+	}
 	mutex_init(&adata->lock);
 	adata->alt = alt;
 	adata->port = port;
-- 
2.43.0



