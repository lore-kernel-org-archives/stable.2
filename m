Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148684;
	b=NwDA9x9onsknvSLjCPoxpP1QBt/EegJV7bQtwFPgLfUZwGmskKmXmfh0xmUJHRNLpxNu
	 QPEhY48s/BBWXV8FlLj8uSx66C/+KSL1Eh0d7/XTK+7ciSaI31vgv69kDzhu6KriqQ5cU
	 g7hG2kCBUh0tyJ1sHb+7TInDyB4ppmfKq1UzH/Cfm59DXK/4MtWcOEoKRCiarjX2Q8JOj
	 WVxjCNtFhx8e8NF9J3WosQtBbcwJh30dpW2MYs0tX50yHfvwry5C0gfMpHeQn6TOuuALc
	 tU8wNGvgIrTHj43FrVe6z1R8vb6ri9bqTVGweaFuZQRVdDR1i9UpE1F/P6hCqc+i2Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148684;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PuNlLRHSPsWgWqBQOikdztxgZ0Xf66C9h0cfebj3NZs=;
	b=e1GSqN4m/9HFpFJC3ehgToK6IIHu65KzNXOt+bgzXkM5HfHz8jepwgeYaEQiuuH2oRhW
	 URVHJDgcKRq3Ii6ADRh6IJof8PjxT14XDEJT5D9o1ZlT55U96SnHcskkEHf6Q/8MtvURk
	 72xkS3JWfdn/ZkQDhcM53zNm8zJsREUMJ+Yf8Lu6n6eRRTHQHn4XCR9MYZwWbW0ZJDUy2
	 cEjJ9WmKLH2rLWlRncXXa3JgzqR0d6uXB5j75lpWeC9pVJPhbNeEl/5txIqanuSVONQdR
	 zSQVbfT39mvmNVfnYGqsFRrl7rWEfcL4nfD9MkNtzjwuVrwrTPGfLJ3O3VQ8KjcHb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSwBj1m1;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EDC606A31D;
	Sun, 13 Dec 2026 07:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kSwBj1m1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Pu
	NlLRHSPsWgWqBQOikdztxgZ0Xf66C9h0cfebj3NZs=; b=kSwBj1m1nlRfa1pUYT
	PGfL1aHjENb4yfzKf1yv5tA4BT8mAgfwS4dmBlW/2/2TpVhCcP0Z5RFEX82Kp86S
	DJLd0aJ46BQXRCsSWLueVMJlKVcRCXWit0/Coenhh7HJoJ4RBLuqz6m91Lp1CZa9
	Tu0zzbRgtO6sU8jzh7kCJdyHc=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3v0bcTx5rpqpLPQ--.11928S2;
	Sun, 13 Dec 2026 15:57:18 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: taprio: drain RCU callbacks before unload
Date: Sun, 13 Dec 2026 15:57:16 +0800
Message-ID: <20261213075716.3033587-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3v0bcTx5rpqpLPQ--.11928S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF4UAr4fZr15tF1DJFW3trb_yoW5GF1Dpr
	WkW3y5Jr4kAr97Aw40vw18ur1Fkw45J3yUWF95G3yfZr1vkFyFkr97t3y5ZF15Cws5J3yS
	vr9Yq3srX3yUtaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07juT5dUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzx5tdGseT94J+AAA3d

net/sched: taprio: drain RCU callbacks before unload

taprio_free_sched_cb() runs from module text and is queued with
call_rcu() when schedules are replaced and when the qdisc is destroyed.
The qdisc core drops the module reference immediately after
taprio_destroy(), before those callbacks execute.

taprio_module_exit() unregisters the qdisc and notifier but does not
wait for callbacks already queued.  synchronize_rcu() during module
freeing does not drain callbacks, so lazy RCU can call
taprio_free_sched_cb() after the module text has been freed.  The
resulting int3 fault in an rcuop kthread panics the kernel.

Unregistering the qdisc and notifier prevents new callbacks.  Call
rcu_barrier() after both operations to drain callbacks that were already
queued before the module text can be freed.

Fixes: a3d43c0d56f1 ("taprio: Add support adding an admin schedule")
Signed-off-by: Forest Huang <foresthhys@163.com>

---

The patch was prepared with assistance from DeepSeek.

Environment:
- Base commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
- Kernel: 7.4.0-rc5, x86_64, QEMU KVM
- Compiler: GCC 14.2.0
- Config: CONFIG_NET_SCH_TAPRIO=m, CONFIG_NETDEVSIM=m,
  CONFIG_RCU_LAZY=y, CONFIG_RCU_NOCB_CPU=y, CONFIG_MODULE_UNLOAD=y

Testing:
- Unpatched: four fresh QEMU boots queued the callbacks and unloaded
  sch_taprio.  Each boot faulted at int3 in rcuop and panicked with
  "Fatal exception in interrupt".
- Controls: retaining the module, or failing the unload because the
  qdisc still referenced it, produced no crash.
- Patched: with a rebuilt sch_taprio.ko, the same delete-and-unload
  sequence completed without an oops or panic and shut down cleanly.
- checkpatch.pl --strict: 0 errors, 0 warnings, 0 checks.

Original producer report, reproducer and logs:
https://gist.github.com/ForestHYS/36c2b626f7ab3bcb9114d3dcf120fba3

Without CONFIG_RCU_LAZY and rcu_nocbs, the missing drain is still
required, but the race window is smaller.

 net/sched/sch_taprio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 4f69ef3..3f40c9a 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -2602,6 +2602,11 @@ static void __exit taprio_module_exit(void)
 {
 	unregister_qdisc(&taprio_qdisc_ops);
 	unregister_netdevice_notifier(&taprio_device_notifier);
+
+	/* Wait for outstanding taprio call_rcu() callbacks before the module
+	 * text can be freed.
+	 */
+	rcu_barrier();
 }
 
 module_init(taprio_module_init);

