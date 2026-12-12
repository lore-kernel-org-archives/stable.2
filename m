Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067994;
	b=qkkBjgvJfGOl2J8ghfrnAvwmIzzKUwKqKgiSA3wIWd2oJyMTLd3pfOCNy4PFrauQ/27H
	 LlsfHsnk1U2KpZwMQMI/63DR+AfyYr5VC1fuanUjShLAyaHudVuMyxRExDAIcdb0CN8zS
	 Y93GY/acIW6mM33fYzWjIkFvPr+S3aefxsVHV2zdAMYMoSRZKS1U3P+9MOzLXdH/esB+S
	 bMTs4puK3fMrNmAvK6IrFn4SdXI2FcfjvWi+JTtQkA+Q7f1FfySdfaGhGTxTaSx0Bq82/
	 jOW4Sv1gqVq8oVZwR+EBwDJTyK8OXaD4ReTdcQLILhFbaqF9YatyN/CI3lUAqbi6ygQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=80whWA/c5dp4sr+FuSAyz1ElPDfy+nCnOmL2wHWV56E=;
	b=ElE/giIZhhqptOae6U0QjHCRMP0d0tKwwdIt7MaTZ1M0ns84bENiVckIFYQtERhhBjDp
	 jkmBo4IsiEXYO3BzXdEF5UUaSizyD5kiR+4EHhUjSWonPRtTQi0fT2RrtI0ErcjMK9jNM
	 8eyjSa+zD7g4euz1VuT+7j2eglYz5Xt/7BGAhqBSgBacbvz8z4irYezjWIdUSIbo/U83I
	 EvPRGqRxZt97S8UVRIUnlYpidE0BOO07lT5kKGvuODZFW7/HUsCw957TK1HaLC5gBVdBY
	 EQ9Vqrjug0bxZzQ0FN9kMQ861sMxQuAiizJE3KD37B5eRyn5WifdF/3V+EsHhgKnFlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be+VmPyM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A32E606A325;
	Sat, 12 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Be+VmPyM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067994;
	b=aALdWoilJLRgj+QxHHPfmnpacb0Esxdfc6SjujsP81kfEAdsDw2wX2JtuWAmc3V4pXje
	 bcVi5OKjIq8efMGuPNt9Nao14mxQ9l9stOgy+sL01EkDo3fjb/cO40T4VQ/AQONwiFYrs
	 v8ms2CkY2X6A73OzXj7GfKZee/dhoQ0muAh5xHvvgLGlKN0mxY5PNIfahikWjZq65PkOk
	 eOvaIMkhRlL2YEY0OgNDWuaGwbWQlz2x2pm1PJMlTeJN/QKyuDL3B8X6/1iOEfbnc6ZOi
	 UVq84sxpcmn1vt+xYokzzPjrFj9uqfntNK1sTP2ZlzujPUsmWJsOL86e1MMDLKafx3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=80whWA/c5dp4sr+FuSAyz1ElPDfy+nCnOmL2wHWV56E=;
	b=nvClfHtal+8V53EC83It8Oc3BFn7uxw+hs3f+CJFZ9vAHOSOjcw2FhhehQIlOTdVlobP
	 0io3EUP+zSYjSiVtcmV6OwNZQjCWq62WsGVb75BVO5JZhMhOrUsKV3/1G/Wj0/5I0tBTt
	 J1iJ1sH4PI8J0+B1dRSkGLVuHSM+pGayvBVlWCZriNPajBjpH20XrurjkTv0Njisd0LP8
	 EjmEXAiUrBNUSBteUmIu+BoJU1nTzgYN6hOA5V3io8OeiUyplCz6CsQUpe6adBSM7LFTF
	 IM+5J04y3iXxm8/1R8D8DoXgVYfUvKc81ms97JTb9zmgz8rq1O8sX7P6AYv5KmrTr1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 812681F01562;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067994;
	bh=80whWA/c5dp4sr+FuSAyz1ElPDfy+nCnOmL2wHWV56E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Be+VmPyMsYHoKWeJS8JqRNYb1esmsjADLzQa4pmn0nVaxXTJgHoeDZqBo7htkRtIl
	 wAT3t2yJPvFA0t0u0hBlRHDjqwWS3IXGWVCaEceIgBECOiktegiqewE9HUOccCaYXq
	 1a16XJR/YFexxTF3kbV8CYLetbP3xZLiwkJbXcn89hb8S8h9JVOJvgovXUpzx6WBQN
	 H004EpNXMYgurKJfW0at4TG/Xf5+IiAVnc5eln3gcgan2m5RBHgqUjoOysQhOpjViZ
	 4BIgcoyUVJ//qewC7f0v2pCcdS+0jiWjea2tqU3rE5cItjpcd+y/UNQSGM51BjRbqx
	 hFSoh1DREe2Fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D93752DAA;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:33:10 +0100
Subject: [PATCH net 1/3] net: mctp: i2c: release held bus lock from
 tx_thread on teardown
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
Message-Id: <20261212-net-mctp-i2c-v1-1-2519d7c1b93d@microsoft.com>
References: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
In-Reply-To: <20261212-net-mctp-i2c-v1-0-2519d7c1b93d@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, Simon Horman <horms@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067992; l=2642;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=LQSSIIMUIxofeGAIWN+dDhc83VgxrL/ny3Z3BuGnS2g=;
 b=QyvzuMfgqIfUsOZUgQG5PwrTqbZwCzPRlpEraiPKogZeV85iVizwbFmkhMbuGlCkH0wKbLLDr
 ch72ylO9VQxCA2ueNox60sUbtE8b7sSHFFytxtFQeaPtHWKtGofBGRx
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_i2c_xmit() acquires the adapter/mux lock via i2c_lock_bus() from
mctp_i2c_tx_thread(), which is backed by an rt_mutex in i2c_adapter and
i2c_mux_lock_bus(). When an interface is unregistered while a
multi-packet MCTP flow is still active, mctp_i2c_unregister() stops
tx_thread and mctp_i2c_midev_free() calls mctp_i2c_unlock_reset() ->
i2c_unlock_bus() from the unregistering task rather than tx_thread,
leaving tx_thread exiting with a held lock and unlocking an rt_mutex
from a non-owner task.

Invoke mctp_i2c_unlock_reset(midev) at the end of mctp_i2c_tx_thread()
before the kthread exits so the owning task releases any held I2C bus
lock, and assert WARN_ON_ONCE(midev->i2c_lock_count) under midev->lock
after stopping tx_thread in mctp_i2c_midev_free().

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing MCTP I2C flow locking.
Compile-tested (W=1) and tested against net/mctp KUnit tests
(CONFIG_MCTP_TEST=y) on net/main, and reproduced on an unpatched
baseline and verified on an integration kernel under 2-SMP
qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical
MCTP-over-I2C endpoint hardware attached) using a loadable test module
queuing a SOM-only SKB with an active SKB_EXT_MCTP flow key onto mctpi2c
before calling i2c_unregister_device() (emitting lockdep "WARNING:
mctpi2c16/tx/86 still has locks held!" on the unpatched baseline).

Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i2c.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index b02476d338bb..023e2f103b8e 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -651,6 +651,12 @@ static int mctp_i2c_tx_thread(void *data)
 		}
 	}
 
+	/* Release any flow-held I2C bus/mux rt_mutex from tx_thread itself
+	 * before exiting so mctp_i2c_midev_free() does not unlock from a
+	 * non-owner task.
+	 */
+	mctp_i2c_unlock_reset(midev);
+
 	return 0;
 }
 
@@ -793,8 +799,9 @@ static void mctp_i2c_midev_free(struct mctp_i2c_dev *midev)
 		midev->tx_thread = NULL;
 	}
 
-	/* Unconditionally unlock on close */
-	mctp_i2c_unlock_reset(midev);
+	spin_lock_irqsave(&midev->lock, flags);
+	WARN_ON_ONCE(midev->i2c_lock_count);
+	spin_unlock_irqrestore(&midev->lock, flags);
 
 	/* Remove the netdev from the parent i2c client. */
 	spin_lock_irqsave(&mcli->sel_lock, flags);

-- 
Git-157)


