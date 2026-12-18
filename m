Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797561710;
	b=QI7t5sqqqXJ3bil/QH6HUdiEoWM1hmK9skm6yEvKl+NfOS6PBnT0zTypOD5rfkb/+FhB
	 yrCcvt/k2luzMjaFIruSSr8uSxh3QYvDBCMj/LJ7zxhF3Xh20xA0redmlkuFWx6gO0bGT
	 nSfdL0DCjRRJh6CFuInRoe54zW1QJPfNQtcwxZrss37XCVxJD7S8gyfGSRxParoNICbQm
	 22dHp8La1dgUAVJRj45GkhiZnx5MQPfgrqAYiYJ75nbZjARAIPTf/GrUsZnogSygmezbM
	 emGhiCy7VuDDSEhtQQdsKx7MH5iI1QuLK4FWLAfrQA2WCbN7zAKSL6wIGI32MBirt/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=3P4tUrDKwYIhKmJlafoWZlLzipYgPqcqI5eMPEdYV5Y=;
	b=Jzbzz/Gb1KiNeHeXpuIeO10WKv5v2FqJ4Ye6EhR/o1p0fRqUQUlFiZRraEKZMun7In3T
	 460mzUXJvmQxScA2iCjZIgIi6l9I1GDzDlinHYoYAO7Uf54e1L468ZNOL+7HTmprSjyWF
	 ktICbGQlIx9Jtgie+B8ZlsI7+ktunPqkkOk9tZXdZHBoczzmx0M+FbR5NrN7gW4MLZSod
	 ph5yDTWL8AaIItE8Qk+j0uO0hnvlnSw1Er6oxOonFMHGd4j/glnGjorUNTB+d+aNtBU86
	 RwMvb0biJFpvLUtzyg9hemPZVuaEhXOvnqpy/MuyEvTPi7pba4B6AP0MdnlapdLByCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGEoS2zV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983F6606A31D;
	Fri, 18 Dec 2026 02:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGEoS2zV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797561710;
	b=sXBSEon5XuWT0alVEz7Pvx7CqmfAxLMEszhST8Ax8/pO7C6a5SAt+ojOwoWWG9vKDqnB
	 023A7WmzOsMZhVmkRB5dRbLr4WWEVh/izAm7ZsfrUINvTKm2gqH4DxoFhMcpxFFXMHcE6
	 5r1QpjuuyQDPQgO/xlhjkzsV4OBP0AvfWBKDYl80Wf01ajkNmCaPheZY1H/YXr8/PS3x8
	 iJSyzlD2sCJKdoT8kpI3y/tDyzEYf7GQnbjQ5PSsGS5udW35zCjX0uf44M0OyY3NbgKvh
	 ajdLH/SsDouIHhSpkZt3U2hjrde/CHtox29J94NC8J3GocsiOFCt/bQ1c7GDk+oNeiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797561710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=3P4tUrDKwYIhKmJlafoWZlLzipYgPqcqI5eMPEdYV5Y=;
	b=JaWRUOjbXsdhmmx7/z4S2apJU+aLF8FrYD1yGa3HVbiuCL33SF1mmI556H0W03WRqtek
	 1ei5XYT3kUJLpIAdePIP4iNkSdIAHADKmYL1hN25kFqJkbRkP8aGaqGeP2tbIFHUN05do
	 eUPbsFQm3VYDRdthhLTETtZoCIX5bIqyc83/bAFz4n175Wd3sAr6ia2zA1RUWEuFBjt/k
	 lJNhw9TGTu70bqwQ2snNu/e9BaM18WbS/ST2Lo8vur0D4avNrAP2eUtQeVV5ps94837we
	 VkgEgLzrUYxh8aNjhQGuSFObWgbOqAKmYU3WPG4w7vEGYBKQBH+UplIxF9k1TY0jMRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 297601F000DA;
	Fri, 18 Dec 2026 02:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561710;
	bh=3P4tUrDKwYIhKmJlafoWZlLzipYgPqcqI5eMPEdYV5Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bGEoS2zVeoYk6YCabxnX1xkQDAKFvAByjp8db5X3WJB0I39IYazCuV/Y0nkC9ElnR
	 qEVhWGSy3HQtnBkUlNNk1H8tCWnuwJ+kPzm2Pvza9Aa9S+pOpOTCc3eNx24CDvLe1X
	 8Y3vFiLzZgYiaAZL726ChJ7XpsHG8k/0fcP9GGDy5KXZVMq/pxoL0zgB/N1Qc3NYnC
	 JbMpc3Gw0EiF7BCPTvosLz0h/j9mej4H06txlF0dMxmqNmGFw7Qu1TrQzEz6bXP5uF
	 v23YMjr8SJXYPjc8SJkkd5PYto74e1wVmepqmDQw5RHJ8ViWUzLuXZJ/GWkXszEtCG
	 YQZ/WYEd/KOPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BC414229E;
	Fri, 18 Dec 2026 02:41:48 +0000 (UTC)
From: Jeff Chang via B4 Relay <devnull+jeff_chang.compal.com@kernel.org>
Date: Fri, 18 Dec 2026 10:41:48 +0800
Subject: [PATCH net] net: wwan: t7xx: fix FSM command leak in
 t7xx_fsm_append_cmd()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-t7xx-fsm-cmd-leak-v1-1-5e95454fe62b@compal.com>
X-B4-Tracking: v=1; b=H4sIAGudJGsC/yWMwQrCMBAFf6Xs2QU3YCv+inhI01ddtVGyUQKl/
 25qjzMwM5MhKYxOzUwJXzV9xQqyayjcfLyCdahMbu9acdJx7krh0SYO08BP+AdLkNb5XuSAI9X
 unTBq+T/PFJHpskn79HeEvN5oWX6083JyegAAAA==
X-Change-ID: 20261217-t7xx-fsm-cmd-leak-1c162ab115e8
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Jinjian Song <jinjian.song@fibocom.com>, netdev@vger.kernel.org, 
 YJ Lee <yj_lee@compal.com>, Robert Yu <robert_yu@compal.com>, 
 Jack Wu <JackBB_Wu@compal.com>, stable@vger.kernel.org, 
 Jeff Chang <jeff_chang@compal.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797561707; l=3559;
 i=jeff_chang@compal.com; s=20260722; h=from:subject:message-id;
 bh=O0XUYVUA8hy1n21mH8fVZRedi3pUmrhOFcmXe5zu5qo=;
 b=elxoqrx0Ta2gDNNcAPvbiZstv9wjfypB0FoTM9e5BXZZPDE0jfWKgVd4AvbPNDr0IvFW5gfgZ
 rKaxYESXXb4CB9UfRuRRmzCQvpZrFuQ3rR0YRKTV9CC7kgSQyPwXS7d
X-Developer-Key: i=jeff_chang@compal.com; a=ed25519;
 pk=KJqCINNgf3lbF415rhmyR89p2pRX5Br8eM+cM60pjWY=
X-Endpoint-Received: by B4 Relay for jeff_chang@compal.com/20260722 with
 auth_id=890
X-Original-From: Jeff Chang <jeff_chang@compal.com>
Reply-To: jeff_chang@compal.com

From: YJ Lee <yj_lee@compal.com>

Commit 4f619d518db9 ("net: wwan: t7xx: Fix FSM command timeout issue")
added a kref to struct t7xx_fsm_command, but t7xx_fsm_append_cmd() takes
one reference too many:

	kref_init(&cmd->refcnt);		/* 1 */
	if (flag & FSM_CMD_FLAG_WAIT_FOR_COMPLETION) {
		init_completion(&cmd->done);
		kref_get(&cmd->refcnt);		/* waiter's reference */
	}
	kref_get(&cmd->refcnt);			/* FSM thread's reference */

Only two references are ever dropped: the FSM thread drops one in
fsm_finish_command(), and a waiting caller drops its own after
wait_for_completion_timeout(). The initial reference from kref_init()
has no owner, so every command ends with a refcount of 1 and is never
freed. Each probe, remove, modem interrupt and PM resume leaks one or
more 128-byte objects.

kmemleak reports, for example:

  unreferenced object 0xffff88810b2c7100 (size 128):
    comm "insmod", pid 803, jiffies 4294698509
    backtrace (crc 2974a5ea):
      __kmalloc_cache_noprof+0x534/0x630
      t7xx_fsm_append_cmd+0x60/0x4f0 [mtk_t7xx]
      t7xx_md_init+0x4cb/0x7b0 [mtk_t7xx]
      t7xx_pci_probe+0x48b/0xb50 [mtk_t7xx]
      local_pci_probe+0xce/0x180
      ...
  unreferenced object 0xffff88810e5c1d00 (size 128):
    comm "irq/45-mtk_t7xx", pid 847, jiffies 4294698529
    backtrace (crc 86bdab88):
      __kmalloc_cache_noprof+0x534/0x630
      t7xx_fsm_append_cmd+0x60/0x4f0 [mtk_t7xx]
      t7xx_pci_mhccif_isr+0x168/0x320 [mtk_t7xx]
      t7xx_mhccif_isr_thread+0x190/0x2b0 [mtk_t7xx]
      ...

The leaked objects have poisoned list pointers, so they were dequeued
and completed by the FSM thread but never freed.

Let the initial reference belong to the FSM thread and take an extra
one only for a waiting caller. This keeps the use-after-free protection
from the timeout fix: if the caller times out and drops its reference
first, the object stays alive until fsm_finish_command() drops the last
one.

Reproduced with kmemleak by unbinding and rebinding the driver 20 times
(ModemManager stopped) on an emulated T700 device (QEMU), v7.1-rc6:
35 objects leaked from t7xx_fsm_append_cmd() (12 from t7xx_md_init,
12 from t7xx_pci_mhccif_isr, 11 from t7xx_md_exit) without this patch,
none with it, and no new KASAN or lockdep reports.

Also tested on a Dell laptop with a T7xx modem (14c0:4d75), with the
driver from Ubuntu 6.8.0-147: 6 of 6 commands leaked without this
patch, none with it.

Fixes: 4f619d518db9 ("net: wwan: t7xx: Fix FSM command timeout issue")
Cc: stable@vger.kernel.org
Signed-off-by: YJ Lee <yj_lee@compal.com>
Signed-off-by: Jeff Chang <jeff_chang@compal.com>
---
The kmemleak rebind loop and the bpftrace script used for the laptop
test are available on request.
---
 drivers/net/wwan/t7xx/t7xx_state_monitor.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_state_monitor.c b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
index 52c8f337aa8a..4043d0ff8ef6 100644
--- a/drivers/net/wwan/t7xx/t7xx_state_monitor.c
+++ b/drivers/net/wwan/t7xx/t7xx_state_monitor.c
@@ -500,7 +500,6 @@ int t7xx_fsm_append_cmd(struct t7xx_fsm_ctl *ctl, enum t7xx_fsm_cmd_state cmd_id
 		kref_get(&cmd->refcnt);
 	}
 
-	kref_get(&cmd->refcnt);
 	spin_lock_irqsave(&ctl->command_lock, flags);
 	list_add_tail(&cmd->entry, &ctl->command_queue);
 	spin_unlock_irqrestore(&ctl->command_lock, flags);

---
base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
change-id: 20261217-t7xx-fsm-cmd-leak-1c162ab115e8

Best regards,
--  
Jeff Chang <jeff_chang@compal.com>


