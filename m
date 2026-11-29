Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930721;
	b=FdIPROLyPOxscFYAD5TmpxGK4lycAuFsllG9Rn47IoDgGEw7wMvfkhC5nHo/a0PWSIrk
	 gCkkqJe+ldqNhB9m1Ueo1/GJUTpNLwEvw3PM9l5C0cvToA1Py8y+hdhy7ckHhJ4ZL2NTm
	 D22x9GUnBUrqlfnQQXKg96HE4AX2AOBZMgM1L+frUtOBxcEekna9J3Q31TchYOY2ud5+W
	 KwlwtzvrvoPWsGfsmPeikIfkLSK4ZSqjScBwD4elkXPjaNoy+AvvCBykfDESsjQ0p2jNX
	 N/qFAysItbyTWQ/X+HzIYfuGj8IKOsPy+kIlgDZE8UpZoBew3bxJTxibzOeobbQKh/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=htJ7aXiw43XBrTx0jhZXFrc0xsGolYhqCfMPpp+VnKQ=;
	b=1KAAvXrjI0gWawaPTbUoXk13fHfRJSl2fh/6N+w4b330U9hRradoVp2EKKcVn2Dze606
	 3csZUifpQJFu43xNJtg/ifp70ttJZoUlf0gS8fP38SHzv2kuNZYW5GwVT2K9qnpVIiEgy
	 gXtwvN5lfahQHDqgLO3DZaepb62tAK30d4GNZTIC1t6311LYj+mdMNCvdmyfgG+DfCEXe
	 N0JHcvfxPft8Z/OVbXIIf9TvMG5RNXVv2tl4tTFx5wOFKbZwR5liPWXZMZWAjbKKa9gTE
	 ExQ4D/CgVvSgW3/R4LL/25dIAnFYuX5WKi6FLBWL0ZNWQJ1ASXGy134QxrHZ/Ny6Q7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZY6PUIi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398F6606A327;
	Sun, 29 Nov 2026 05:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZY6PUIi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795930720;
	b=eQYSWoqvblun7cikfTsVzUPJAizjR/xXYiFliCmzTH5ymOAvKxxK2iUyIOmMqI7YKNzp
	 jpIy23dRq9PmyMB4dY4Ynx7R1LZV1ZCnseXF15LtCvPOmucjuwAGyv3T4nFU7PYe4HyCm
	 9ukP2LaSaUdWvpvAjDAbMxmfuxlFaAV0CmltABkxneWhqILwd/TLq3cMeK69N9+X1FKte
	 OiqUoKVSRxOHv8+cwBbugsVm9sq7PC47C9d6qDjc+foyTZNKaWDPzYhinYSF0P/Vr8hmC
	 owzLwfPJ+Df+U1mEPUt2pwMqeQc4BJ2wGoQQk10AnbmHQoOnrW+X6JA8xl0BEY+KyCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795930720;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=htJ7aXiw43XBrTx0jhZXFrc0xsGolYhqCfMPpp+VnKQ=;
	b=cbsLmmPattzgLTbNGxVrXqQIdL7yXrIBkVfTygh8zo9n1Cr91TTxtQLGlQUf55ZB2yF6
	 +ufzIz7rFfp2nh0ACtp0kRhCzj4W/B3eIhxENfLXBgebJzaOW0w06jfJcioOJT0eILxdW
	 6/kvpG0hITSl3upUYa7S8lvF0iZYbDaljyesZKV6XZ/4Fexuodd5UJ2E7PkTlB1qss+CO
	 gZNhgaBeWTLduq+p8dT1CKq5+y4B71QrBuQz3YZFKGOwiQvmWhror1bmGtUrbUNgMfrtX
	 jY9+M297Jd3LovpIUh7sLDlOGGliChKt+h/5FDKmru4qY5Dfq0iU7lm9qJOKcpYA12w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E51A1F00927;
	Sun, 29 Nov 2026 05:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795930720;
	bh=htJ7aXiw43XBrTx0jhZXFrc0xsGolYhqCfMPpp+VnKQ=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=aZY6PUIiwON1Ul7UQfQVd5FzpbtXzIGBP2ll5/i0QNcB6u0M+Ioesr6iTtb6+u1oz
	 nk3WmMZZC/qQacBPjnqDnAsEHN8aiSS70sF2ehf/Zi62h+OJHbN6H7t3SL/yT3ojgu
	 m5RJiz42smXpoTO7WgF0vPjOm3IpkK58NFsBMobZtigg0k1NdJ/jC4MdYMDLHAfCuh
	 ZN9S7Bt+3Pd41qGYKhe5qoxCgCL0LAXwZ7umQ7vwEMmcE9w8PjSnKslo7fIyxlScIL
	 SXiTOxkuOJwd3fIrYfevCcjSTrEWzFKpaR9uExh+6pHXP0HsrQCZ94GrD+uolCe3yG
	 6WWhnWGRpMw0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A21654E350;
	Sun, 29 Nov 2026 05:38:25 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 05:24:43 +0000
Subject: [PATCH 6.6.y] netpoll: fix a use-after-free on shutdown path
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
Message-Id: <20261129-netpoll-66-v1-1-453b55c91c75@certik.com>
X-B4-Tracking: v=1; b=H4sIABq3C2sC/0WNwQ7CIBBEf6XZs1sLGmL9lcYD0NViCDQsGpum/
 17Qg8d5mXmzAlNyxHBtVkj0duxiKEEcGrCTDg9CN5YMspNKCNljoDxH71EplEJQJ6nX59MFymB
 OdHefr2wA1ap2gdsP88s8yeYqqkWjmdAkHexUEVMYc4weKz/+D2DbdmAM6OCgAAAA
X-Change-ID: 20261129-netpoll-66-211e02e9a438
In-Reply-To: <2026071349-stiffly-worried-8d88@gregkh>
References: <2026071349-stiffly-worried-8d88@gregkh>
To: stable@vger.kernel.org
Cc: Breno Leitao <leitao@debian.org>, Jakub Kicinski <kuba@kernel.org>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795929882; l=4149;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=bikRPWTQlZ0aURz1LQRo4uAVLcgCz7Y/LBdF6jYEmn4=;
 b=whTMFac3QlgL2eBaeWb1W1hirFNvGS3u9PcqWfyCIEk5DzaO8JdaKrNb1Focd0mQ+61AlhtXR
 eJShMMZVLC2AbanOVl1mxrleh/tLGsgoP1NP20z3p/u9pNxaZED9v10
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Breno Leitao <leitao@debian.org>

commit 45f1458a85017a023f138b22ac5c76abd477db42 upstream.

There is a use-after-free error on netpoll, which is clearly detected by
KASAN.

      BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x80
      Read of size 1 at addr ... by task kworker/9:1
      Workqueue: events queue_process
      Call Trace:
       skb_dequeue+0x1e/0xb0
       queue_process+0x2c/0x600
       process_scheduled_works+0x4b6/0x850
       worker_thread+0x414/0x5a0
      Allocated by task 242:
       __netpoll_setup+0x201/0x4a0
       netpoll_setup+0x249/0x550
       enabled_store+0x32f/0x380
      Freed by task 0:
       kfree+0x1b7/0x540
       rcu_core+0x3f8/0x7a0

The problem happens when there is a pending TX worker running in
parallel with the cleanup path.

This is what happens on netpoll shutdown path:

1) __netpoll_cleanup() is called
2) set dev->npinfo to NULL
3) call_rcu() with rcu_cleanup_netpoll_info()
  3.1) rcu_cleanup_netpoll_info() tries to cancel all workers with
       cancel_delayed_work(), but doesn't wait for the worker to finish
4) and kfree(npinfo);

Because 3.1) doesn't really cancel the work, as the comment says "we
can't call cancel_delayed_work_sync here, as we are in softirq", the TX
worker can run after 4).

Tl;DR: queue_process() is not an RCU reader, it reaches npinfo through
the work item via container_of().

Use disable_delayed_work_sync() to ensure the worker is completely
stopped and prevent any future re-arming attempts. Once npinfo is set
to NULL, senders will bail out and not queue new work. The disable flag
ensures any in-flight re-arming attempts also fail silently.

In the future, we can do the cleanup inline here without needing the
npinfo->rcu rcu_head, but that is net-next material.

Cc: stable@vger.kernel.org
Fixes: 38e6bc185d95 ("netpoll: make __netpoll_cleanup non-block")
Reviewed-by: Pavan Chebbi <pavan.chebbi@broadcom.com>
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20260625-netpoll_rcu_fix-v2-1-0748ffac1e98@debian.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: drain RCU senders before cancelling TX work ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.6 has no disable_delayed_work_sync(), so this does what the 6.1.y
backport b67625b85c4b does: wait for RCU senders with synchronize_rcu()
after clearing dev->npinfo, then cancel_delayed_work_sync() on the TX
work before call_rcu().

Tested on v6.6.163: allmodconfig W=1 build of net/core/netpoll.o, base
vs patched, no new warnings. In a KVM guest, two dynamic netconsole
targets were enabled and disabled through the shared and final
references, then one was re-enabled and logged a message, on both
kernels. I didn't reproduce the use-after-free itself.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/core/netpoll.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/net/core/netpoll.c b/net/core/netpoll.c
index a78340bb25ba..0ac37b93e2b7 100644
--- a/net/core/netpoll.c
+++ b/net/core/netpoll.c
@@ -824,14 +824,6 @@ static void rcu_cleanup_netpoll_info(struct rcu_head *rcu_head)
 			container_of(rcu_head, struct netpoll_info, rcu);
 
 	skb_queue_purge(&npinfo->txq);
-
-	/* we can't call cancel_delayed_work_sync here, as we are in softirq */
-	cancel_delayed_work(&npinfo->tx_work);
-
-	/* clean after last, unfinished work */
-	__skb_queue_purge(&npinfo->txq);
-	/* now cancel it again */
-	cancel_delayed_work(&npinfo->tx_work);
 	kfree(npinfo);
 }
 
@@ -855,6 +847,8 @@ void __netpoll_cleanup(struct netpoll *np)
 			ops->ndo_netpoll_cleanup(np->dev);
 
 		RCU_INIT_POINTER(np->dev->npinfo, NULL);
+		synchronize_rcu();
+		cancel_delayed_work_sync(&npinfo->tx_work);
 		call_rcu(&npinfo->rcu, rcu_cleanup_netpoll_info);
 	}
 

---
base-commit: e2bb30811e063ce0db964484357973b855b06572
change-id: 20261129-netpoll-66-211e02e9a438

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


