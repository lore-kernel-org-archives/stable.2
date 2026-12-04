Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364420;
	b=TY2UW3gWrBjC0XOgjVsWyKw1wqFboc9lP08KNLivHmFZATrc9vhz5cpZMQuqYNcatfYV
	 3IUNQ4p4FSrNbtBfFg+J/51AnttFC0zJT1H7p58rUctBeys9qkhS5yIXLDM+hrWYKXXgj
	 CCzY1TJwBZCV8P6/4XJOwgSmekpmgPQ4fBjS8lChFnSkDN5ZwddaPXS61PtIO5NlyzAg1
	 XoCThFmIvFe+8Qk04lVzwmK5VmHvPAlSJoT+b+GUEahqXSrdW2RgU+6mnJvdVfIfXuRuT
	 jdYk1VIlIvt9152Vs3ZAiBV6kRdlMtSC5EQqHZzhBgxoo8cbTx6t54rMfRrZ044ZSkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364420;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=peZPgFClekv0hStyFFOKQXstNw64/ZdHvw4jNHdo+KY=;
	b=NGGsYqS1ckQoVjxdOruk3o2i73F9aNGq/mddEShNOcQNLg6je8VxCokGRJTK42fUUYKE
	 hvyPHraWYH9Gv/TmFmxLa1cUgBZaWmdWeRHnPqk3nTysPvLykJrFquM3IbyC7tTASz/rL
	 dP6gAqy5ERg3KKd4YhsZZpCnGF+GRx1ZKyr1xQaSOKYkHHOkFvWyL4OYenMowuuVuULat
	 tx+FvbbeEKuVrMX8RVlorkrs6BNmzQRABg2OYT/wA3vkSuePHAb0+X4mPGSfn6N1dUpNu
	 fO/kojl31Uslbysz/Zq5XFUasvDNlRyAUo4gwWyRjsEMEoQEG9wooX4jSta0HBUFbjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcvwAwUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBF860A3838;
	Fri,  4 Dec 2026 06:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcvwAwUN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364420;
	b=ABIpdfyITRjjLzXuEwWkFbaEXE3M7WJVZXTENxgxSl6yf8t5j+wGJ0wvdQShYhJfsKdu
	 /7EhIKNyMfkkHXrxuLtrmQlnPT3MNvbCv15tzMsqzV9Oulnl8wY+6+28MjWCuyqBBDkpS
	 P/vqIxzcrkmargiUrBN7MPz1lvxy+m5o91QmR188tANM/l2eMG9XpwzP6lKTMCtt+5Zxd
	 H63UElXHsC88R3E6rB0eg8tx0Y8tGuP+MjIrODZgdIIdVYkTgHwLAYf1HGQBxn8mliHAQ
	 lMJ0OIaVk5nCNvgOlGicvXUcwIRtlpltNTy0RUBIcImEdMgTlTDKxyo5292uVThE8FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364420;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=peZPgFClekv0hStyFFOKQXstNw64/ZdHvw4jNHdo+KY=;
	b=ttvdXClG9QWvcuXl3ze8cTzBkNm65i1ZVFuWdFfu81RFEY6mBlkoyahwLQ8nRonYnTuI
	 52I2XgAUIFNDK6125vPLyAMMzwXVTtvIDMHT8D4tJSpeJLeK0wGehDCi5fF+ZtJFcjsIf
	 WnpS9Oj8TyJP859pScVCdjD7kFsEGWDX/B5itHBZnQtZjEv3clOfQt9Kn1LTPePtD9b8x
	 v618KiHr8Zrkfb7E4MzaVKIbEmxi2LVXqanGQwLfWNs69RuIKdNYhUuJpDwZN7cc/ZDcu
	 Sks8MFuLg6RkWCGcN8zqw3KpOq6MGV5+t3W7LDFZwSUY4n4jLY3kgqjx/2blZYblnGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C15971F000CE;
	Fri,  4 Dec 2026 06:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364420;
	bh=peZPgFClekv0hStyFFOKQXstNw64/ZdHvw4jNHdo+KY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=HcvwAwUNCZH9evVAbWBfYqKznUIMqJe/8xe8SMMSgvg7WxdMjZyDmqpcnDBJvEplJ
	 XLj6yK+f50FNMVO6VLml6XwV+qp8iflxUGD4jRyt5gl+hp+gK8/gYIiSiPmdfBRwVr
	 MmUwCSkUG3nP9BsU6p0m2/qFVaLjRdkKwD0owKZDySzwe0b1davhH2361S3h1RK3cV
	 +jDkNNrwVMdZd8x6sbbX/T4xynZcWc5ifHhrEjflsWKnQxV13ESn1BEAI5crQoA91E
	 R2gBX3hCwUrSryA2ZBhyLGPqsj3TkXvKeA0Qw0jKWihrvxz1BqBgGoLe8yENSelzQB
	 cSW9x2bwpIscA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55DD64D94A;
	Fri,  4 Dec 2026 06:06:59 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v2 2/3] nfc: nfcsim: stop link and works before
 unregistering digital device
Date: Fri, 04 Dec 2026 14:06:58 +0800
Message-ID: <20261204060656.503-3-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364416; l=2790;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Nvh095yTS5jtH39nCutKNVXPtpUvKE5zwSj5pGTE3dA=;
 b=z1C6DBUxsKVqyFtBRKE/x6iei3OBLZ7/KS35sh7Q0zPovwlP9EZ1kCuLSM45Pil/Gint1OmZD
 oNhxtFldaeWARSVaPGwI/bnBY0CVKmSKMSarwYD4XtPAdGAHpVOw0W3
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

Commit 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module
unload") partially addressed a use-after-free in
digital_send_cmd_complete() by returning early in nfcsim_recv_wq() when
!dev->up, but it did not close the race completely: nfcsim_device_free()
still calls nfc_digital_unregister_device() before setting
dev->up = false, shutting down link_in, and stopping recv_work.

While nfc_digital_unregister_device() drains and frees every pending
struct digital_cmd from ddev->cmd_queue, dev->up is still true and
nfcsim_recv_wq() can wake up on an incoming frame from the peer device
(or timeout) and invoke dev->cb() -> digital_send_cmd_complete() on the
freed struct digital_cmd:

  BUG: KASAN: slab-use-after-free in digital_send_cmd_complete+0x76/0xa0
  Write of size 8 at addr ffff888007d9bb20 by task kworker/3:4/66
  Workqueue: events nfcsim_recv_wq [nfcsim]
  Call Trace:
   digital_send_cmd_complete+0x76/0xa0
   nfcsim_recv_wq+0x30a/0x6c0 [nfcsim]
  Freed by task 64:
   kfree+0x308/0x530
   nfc_digital_unregister_device+0x1e9/0x2e0
   nfcsim_device_free+0x2d/0x1c0 [nfcsim]

Mark dev->up = false, shut down dev->link_in, and permanently stop
send_work and recv_work with disable_delayed_work_sync() and
disable_work_sync() before calling nfc_digital_unregister_device().

Triggered in QEMU KVM testing without kernel delay injection while
unloading nfcsim during active LLCP traffic, and verified fixed across
200 nfcsim load/unload cycles with KASAN, LOCKDEP, and DEBUG_OBJECTS
enabled.

Fixes: 5e7b30d24a5b ("nfc: nfcsim: fix use after free during module unload")
Fixes: 204bddcb508f ("NFC: nfcsim: Make use of the Digital layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Resend cleanly via b4 web relay (v1 patch was line-wrapped by Gmail)
  and include all three NFC teardown fixes as a threaded series.

 drivers/nfc/nfcsim.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/nfcsim.c b/drivers/nfc/nfcsim.c
index f8e5c4d..f3ddae6 100644
--- a/drivers/nfc/nfcsim.c
+++ b/drivers/nfc/nfcsim.c
@@ -411,14 +411,14 @@ static struct nfcsim *nfcsim_device_new(struct nfcsim_link *link_in,
 
 static void nfcsim_device_free(struct nfcsim *dev)
 {
-	nfc_digital_unregister_device(dev->nfc_digital_dev);
-
 	dev->up = false;
 
 	nfcsim_link_shutdown(dev->link_in);
 
-	cancel_delayed_work_sync(&dev->send_work);
-	cancel_work_sync(&dev->recv_work);
+	disable_delayed_work_sync(&dev->send_work);
+	disable_work_sync(&dev->recv_work);
+
+	nfc_digital_unregister_device(dev->nfc_digital_dev);
 
 	nfc_digital_free_device(dev->nfc_digital_dev);
 
-- 
2.43.0



