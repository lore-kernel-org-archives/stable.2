Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067959;
	b=YIoaJPGXIqzizIFzUzglEB2AL37OvXWqunOawKcgQEpkKMFu4kR5sUbr31QRiYDeXaob
	 MNU4LEKOZ3gH+9csQIO3FO4OXmWzyzzCwijbvRGCM31Nm8LPWuReYB1ajgGjdy8ikElKC
	 MUtWISlzo0/JQ5pfl7b/0Q/FTf0jnv+p++8GCSTMu7jXTc+30Jt31yquMZgjSDhfBITJI
	 WZkUddb82Kkot0AUzmqw4hLJuQkpv8BcWmM9XH6ebGvMjZYSlsG6EZnOD3fd6yK259aZ0
	 cA+l7QOVLX1OetIyQeZlzHXkIz4dwAfRmUmS2HjrUCwJNol5MoWU5RYx58VLeLFIJZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067959;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5XF3ptuG6XKuKV/wyM6cQ+hwtfeScp1ee8+vRx+Wobc=;
	b=IDX4afKuUg2k8DrjrX3omDjt84YdSo4ZG1ahBIWVaOGSscC5JFX/KMPqOI60VEk3NtdV
	 iO8ivxLOLKEihUTKVUd79lXfWR3sJcxANgypgjFKPbCy3buF5HoAVCReoJmksjkh+CtQK
	 dmBk1a1YSrBtXKTpNQvqIMvsb+VPq+Wvl+1+Il795EWkt3jX8LIvB55o9HGtT2AbRSeuR
	 EOQLkl5hk+UAPfJvuMe2KTRqJYU5AQzGYVN5jx5ZdwJC3n1edb3IqalLFox0NrXmj9txc
	 D5Uszv95AK7pGeVoJ9HlevemczrLNYTfT3K3K3ZwGFmbz1e75jfZSVF5tjbM7H255CQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9hy8z79;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF31606A6AD;
	Sat, 12 Dec 2026 09:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9hy8z79
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067959;
	b=DED7MZoZ6f453JLW4Lm2R94SQDKSTkotYCOvr0T9b/ovwz7xOu3XCf2Wvax9uKxXH2za
	 uRhknYv06LF1o6/sf4zSx4s1+reF9tQ2nYrP/xuSd+OyJZUlkxRoJ4bsyDUsKY6r7h10Z
	 0N0RPbCtH5uyeDhXX+ocd5r1amAqiefGFbnarTiC66vihC9KmsfFtFv1WZKR4diOa8Cog
	 53bHZDfIGP+vuFsJN/hhDZUF+2h+XqFs7yoMjOYH/1HWLkuJudeLMcTCJxKN0KPgWCdN5
	 SHSuxJXQjLwoRIX2TqIvB9Qfz1uvz/UEoJrpJVC5UI9OWyS7gRteDRMR2bs7yc2zrNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5XF3ptuG6XKuKV/wyM6cQ+hwtfeScp1ee8+vRx+Wobc=;
	b=OC2fvwl22Vi5Lca8mCJuhxxi+/lcSvcyPvNJKlqjKhXrlKB20YEvJiQ5PRqENy1gV2Mn
	 2EVotqF7xZHN12d8kH3y6hDT+TYjZaihjWkqs04ftHwQuGtTaRNcQZSPP35GAQvVP8KL4
	 Ogt718EQBVUsH5JegcybyLdcJwOx/4B4DmK1oPDsh2/V0QN/oAmwJy71ZGpCBLwQ+9gay
	 xQNqHDtDEIHWta6jEFEqVwyEdKID+JZZ/Shm0+5P/nz30Y36bl9lopXWh1r4rs9J/MjTV
	 LUyaz48b2zJydtCcpaVaMy/S0P74fpayRTdt88Ce+IBa029vNX6+BEWdCoFFzW09LBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 585411F0156B;
	Sat, 12 Dec 2026 09:32:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067959;
	bh=5XF3ptuG6XKuKV/wyM6cQ+hwtfeScp1ee8+vRx+Wobc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N9hy8z79qvPmpqyR0G+9BAJvLXkHjGZyVtxLp611yQfcqO4Ar8y18CEWm1NbjX05c
	 dzSC+pEHsrNLVwFFBKFHky+op+WNJDsmF2Vo6a3UQcQG1fHCqQjcqO1QhRJn/VfHkd
	 d8JVNOd2+b5D7gMmsWc2AteyIFAqgBtGAUmC+er3JgwFbx2vuilMhc3Byh9JWvLuH9
	 x9IzG4uNwHNXbzQ2225Qzv9tmdFoxLDlxjkNMMTaYY5A5Fjn5h7+ufIeqwD9jhrenE
	 5mrpfs4TZ0G2Fo2mbVb8/3q1rePLoL29TWA+yf4L2qORTQZAIBJNdQFOE4fvqx+MD2
	 IhAcq1r7cicSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7FFC52D97;
	Sat, 12 Dec 2026 09:32:37 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:35 +0100
Subject: [PATCH net 1/4] net: mctp: i3c: protect per-bus device list with
 dedicated mutex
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
Message-Id: <20261212-net-mctp-i3c-v1-1-f91e4d7962de@microsoft.com>
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
In-Reply-To: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
 linux-i3c@lists.infradead.org, Felix Marti <felixmarti@microsoft.com>, 
 Simon Horman <horms@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067956; l=5603;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=Yap81T6gPCyM/iH+nGqDVSSSSwK7MG1bH6PNGD2bpUY=;
 b=CBXjImjgBmFuOcamTI/4WkYTtfSBX7qFzN8o+RW07EKuZOID2xDukEQ3U1c4mXWzFw+amvlxq
 4/WSPDkjbPQCo6zqE4yYLz7++ZSl+HUCKw+Hqn9ga22ALVGs8+RqGr+
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_i3c_bus_remove_all() and mctp_i3c_notifier_call() hold the global
busdevs_lock across unregister_netdev(), which invokes
mctp_i3c_bus_free() and kthread_stop(mbus->tx_thread). Meanwhile,
mctp_i3c_tx_thread() acquires busdevs_lock in mctp_i3c_lookup() before
checking kthread_should_stop() on its next iteration. If a transmit is
queued on the next iteration when a bus is removed, kthread_stop() and
mctp_i3c_lookup() can deadlock on busdevs_lock, and any bus removal
stalls transmits on all other mctp-i3c buses while busdevs_lock is held.

Protect mbus->devs with a per-bus devs_lock mutex (nested inside
busdevs_lock during probe/remove) so mctp_i3c_lookup() never acquires
busdevs_lock, and link mi onto mbus->devs only after mctp_i3c_setup()
succeeds so mctp_i3c_lookup() under devs_lock never observes a partially
initialized device during probe.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 MCTP-over-I3C
teardown debugging. Compile-tested (W=1) and tested against net/mctp
KUnit tests (CONFIG_MCTP_TEST=y) on net/main; cross-bus transmit
stalling during concurrent bus removal was reproduced on an unpatched
baseline and verified resolved on an integration kernel under 2-SMP
qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical I3C
hardware attached) using a loadable mock i3c_master_controller module
that blocks ->i3c_xfers on bus A during i3c_master_unregister(&bus_a)
while transmitting on bus B (the single-bus kthread_stop() vs
mctp_i3c_lookup() window was confirmed by lock-hierarchy inspection).

Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i3c.c | 39 +++++++++++++++++++++++++--------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5f225999d715..a82baa4315b6 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -41,9 +41,9 @@ static const int MCTP_I3C_IBI_SLOTS = 8;
 
 static const char *MCTP_I3C_OF_PROP = "mctp-controller";
 
-/* List of mctp_i3c_busdev */
+/* List of mctp_i3c_bus */
 static LIST_HEAD(busdevs);
-/* Protects busdevs, as well as mctp_i3c_bus.devs lists */
+/* Protects busdevs list and serializes bus add/remove against probe/remove */
 static DEFINE_MUTEX(busdevs_lock);
 
 struct mctp_i3c_bus {
@@ -51,7 +51,7 @@ struct mctp_i3c_bus {
 
 	struct task_struct *tx_thread;
 	wait_queue_head_t tx_wq;
-	/* tx_lock protects tx_skb and devs */
+	/* tx_lock protects tx_skb */
 	spinlock_t tx_lock;
 	/* Next skb to transmit */
 	struct sk_buff *tx_skb;
@@ -65,7 +65,9 @@ struct mctp_i3c_bus {
 	u64 pid;
 
 	struct i3c_bus *bus;
-	/* Head of mctp_i3c_device.list. Protected by busdevs_lock */
+	/* Protects devs list */
+	struct mutex devs_lock;
+	/* Head of mctp_i3c_device.list. Protected by devs_lock */
 	struct list_head devs;
 };
 
@@ -266,17 +268,19 @@ __must_hold(&busdevs_lock)
 	mi->mbus = mbus;
 	mi->i3c = i3c;
 	mutex_init(&mi->lock);
-	list_add(&mi->list, &mbus->devs);
 
 	i3cdev_set_drvdata(i3c, mi);
 	rc = mctp_i3c_setup(mi);
 	if (rc < 0)
 		goto err_free;
 
+	mutex_lock(&mbus->devs_lock);
+	list_add(&mi->list, &mbus->devs);
+	mutex_unlock(&mbus->devs_lock);
+
 	return 0;
 
 err_free:
-	list_del(&mi->list);
 	kfree(mi);
 
 err:
@@ -308,8 +312,9 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 	return rc;
 }
 
-static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
-__must_hold(&busdevs_lock)
+static void mctp_i3c_remove_device(struct mctp_i3c_bus *mbus,
+				   struct mctp_i3c_device *mi)
+__must_hold(&mbus->devs_lock)
 {
 	/* Ensure the tx thread isn't using the device */
 	mutex_lock(&mi->lock);
@@ -330,6 +335,7 @@ __must_hold(&busdevs_lock)
 static void mctp_i3c_remove(struct i3c_device *i3c)
 {
 	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
+	struct mctp_i3c_bus *mbus;
 
 	/* We my have received a Bus Remove notify prior to device remove,
 	 * so mi will already be removed.
@@ -337,8 +343,11 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
 	if (!mi)
 		return;
 
+	mbus = mi->mbus;
 	mutex_lock(&busdevs_lock);
-	mctp_i3c_remove_device(mi);
+	mutex_lock(&mbus->devs_lock);
+	mctp_i3c_remove_device(mbus, mi);
+	mutex_unlock(&mbus->devs_lock);
 	mutex_unlock(&busdevs_lock);
 }
 
@@ -348,14 +357,14 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
 {
 	struct mctp_i3c_device *mi = NULL, *ret = NULL;
 
-	mutex_lock(&busdevs_lock);
+	mutex_lock(&mbus->devs_lock);
 	list_for_each_entry(mi, &mbus->devs, list)
 		if (mi->pid == pid) {
 			ret = mi;
 			mutex_lock(&mi->lock);
 			break;
 		}
-	mutex_unlock(&busdevs_lock);
+	mutex_unlock(&mbus->devs_lock);
 	return ret;
 }
 
@@ -487,9 +496,10 @@ __must_hold(&busdevs_lock)
 	}
 
 	/* Remove any child devices */
-	list_for_each_entry_safe(mi, tmp, &mbus->devs, list) {
-		mctp_i3c_remove_device(mi);
-	}
+	mutex_lock(&mbus->devs_lock);
+	list_for_each_entry_safe(mi, tmp, &mbus->devs, list)
+		mctp_i3c_remove_device(mbus, mi);
+	mutex_unlock(&mbus->devs_lock);
 
 	kfree_skb(mbus->tx_skb);
 	list_del(&mbus->list);
@@ -598,6 +608,7 @@ __must_hold(&busdevs_lock)
 	mbus = netdev_priv(ndev);
 	mbus->ndev = ndev;
 	mbus->bus = bus;
+	mutex_init(&mbus->devs_lock);
 	INIT_LIST_HEAD(&mbus->devs);
 	list_add(&mbus->list, &busdevs);
 

-- 
Git-157)


