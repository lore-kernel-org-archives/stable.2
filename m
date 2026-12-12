Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067994;
	b=qoG7sqEx9po9rst7eiJAnCoDE2Oj8aPswIKtNXV8rfbwAn5srFVMPdxHP9q+pA/N21fN
	 060/QBZYiwyQezmFw7jLh0C50bFH55yMekZmTiWhVs+re23uJoEfWjArKUkUUMO5r7s1v
	 g7Tv2jagaa3pp0C0riBfIpbcl7HphsRY8M47gMbMevjqZ7YSb+AXVlzrrgtu6GwyfarNk
	 cerCioynrHqS6I0dz/mJQSqInTGMXVMdeUTs89gTF4eSG+UYKl3x61prd4hetmPurcOmB
	 sdPrdh+Pv4xQ+xpZ0MJdWaG+gAi7ZA/u6mupnAdPGIRlBJd/VPi/u08PxxnqABb77jQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067994;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4QCNjpHrBV4h+EWtli5GP4tT0JxPhoV3tSJJ5v88qSU=;
	b=0HAx+3qnjlHCgqNfjxZxzGoYdD9OzajZiPOY5BLNO2ugFdTlhBI2QpA8qr2mwruuFIXr
	 bPh6fTzHj6gYUt7c1l33qbuDFb1sl95byyz3hNFm8rDqROi/43b1qjMzD068sFjMs2rE2
	 vluWDKD6dfAQ81KKhBG3GCAzKD3lzH42yCO5Qhw+czs6Ek0X4VYjAoZsyI/SYgi/tPuIy
	 gVmEBV1NqrpEJa1t/wq3fCCbcebFmdmlHIBg4d5Khk6xZQ5Xpf/8+ypr77m/1QeVyZvMX
	 s2JswqLRc5eRXLQAi7qI1FuJtKwbIFa31cjznez3Urgk0sfP0SyeSdt5atB7SY0Kqmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcRzQOEr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA10606A33F;
	Sat, 12 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcRzQOEr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067994;
	b=f1bc3jIg9OzD33AuBmd5+hLsQ+GSLgi0OS5Tpk5Rz9UyRVZh0poVWehevej1eHyD6qug
	 lzTOZ/8xhs9dRY87LyXzaErhYNMHrJ2J+8vsiiRRFesqaIUMyCVOx/2x4X8q9ANx3HOw/
	 arO03/kbftfzcelnNZ+4A0EEJwmTQTJa2yGzpiyjVjiZsBryeuWM4JMHd0OCD1HtbPx/D
	 yUEh33VhmZZjI8qWFSst9QokZ+nzVq9AtIAN8fduG668RuYcyhHnwiZQ/cxLUb/duCPxq
	 nxFcuBmehhk0aHsAfjz5kJBrwNwBnUESsImQqrBT3HRFP4vI1Qs9ZcwTEw5njMOOhvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067994;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4QCNjpHrBV4h+EWtli5GP4tT0JxPhoV3tSJJ5v88qSU=;
	b=U1Y/5j9lTDw0Zi5y0RaJtjt3g5Vp6A6hxfP+Ur1E87FEdy7LUZO0EqM8/AtUGFqJeR1d
	 mEz7mce5WWOlXwaqd0pz9x2Rw9XsNsMz9vyBHihjUXQtFc2Gwxu3aEpgrW49ho4bK/SzG
	 VbuLcVCkrAsSzb8XI4Z4tOEKViPFJfghLjHEx8of8aUXyVMWCv4DQ2E+JtwEDrALWhgmO
	 Rk2J2ClrE+KPNQqMGI82hahEoF3ZkDoQmvn/OeLE00k8PLZNEECjCbUWCrHn9HAU17Ud9
	 PlLp6ap3eTrOWNwe38iX9uJrfZV6Vjll7Aa4DLJ7DJcJBLCMAgQC4k1Zcuj2Ad4lkjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2CBB1F01565;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067994;
	bh=4QCNjpHrBV4h+EWtli5GP4tT0JxPhoV3tSJJ5v88qSU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FcRzQOEre4xZi/H6vrmTCetg67JzhuW5thairOhQqxs1Rerb0qPjgkRTCxNxfCsDQ
	 hRgHBpxgMO8nP7ywlTNHTi93BVOS0d/LC81hLgOD/nQTFCkIH/MDlvtmhuk01JS67q
	 tUMB5t3YxbUq7QE8fSxtPCTJBUxwCmxMy99ZXxjxf21TMwsKBpP6t3V/Eb8lidJVZD
	 +khmWGSNTBq0M2FKcP1Y6h2w0zxrZ9Mi0oItYi3T6hWDd7goq9lwVSWb6K5IpstdMw
	 NroiuevdPkUKMH3iP+TbRamQQKRHn3JzUyCRy+8HZnIatpQ6xBEAVquj6KBcPVIaAP
	 VKEt6n3ZaVN1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F0FC52DAE;
	Sat, 12 Dec 2026 09:33:13 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:33:12 +0100
Subject: [PATCH net 3/3] net: mctp: i2c: make mctp_i2c_midev_free()
 idempotent on register error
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
Message-Id: <20261212-net-mctp-i2c-v1-3-2519d7c1b93d@microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067992; l=3106;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=u50RXP9BWcj+8PFZa46GXg4Atezgby6NVzQFEkYTYLk=;
 b=qYCdsUrHBoCfa5lBcM6OprIKquVafp/OPVlosjrZRWTI9bhraPToUpiwlP0QN7xYjvtV3pel4
 gwOr1Xj4fjbCvmp9Gr7Dc9Ndl+i5az8HKjbqdb4mCu3J9y6q2Oe/Ba9
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

In mctp_i2c_add_netdev(), if mctp_register_netdev() fails after
register_netdevice() has reached rollback ndo_uninit,
mctp_i2c_ndo_uninit() calls mctp_i2c_midev_free(midev) once and the
error path in mctp_i2c_add_netdev() then calls
mctp_i2c_midev_free(midev) a second time, corrupting
list_del(&midev->list) and double-putting midev->adapter and
mcli->client.

Use list_del_init(&midev->list) and clear midev->adapter and
midev->client after dropping their device references so
mctp_i2c_midev_free() is safe whether ndo_uninit has already run or
registration failed earlier.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5); the post-ndo_init register_netdevice()
failure path was not triggered directly, and the patch was
compile-tested (W=1) and tested against net/mctp KUnit tests
(CONFIG_MCTP_TEST=y) on net/main and regression-tested on an integration
kernel across mctp-i2c register/unregister cycles under 2-SMP
qemu-system-arm (-M ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical
MCTP-over-I2C endpoint hardware attached).

Fixes: f5b8abf9fc3d ("mctp i2c: MCTP I2C binding driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 drivers/net/mctp/mctp-i2c.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
index cb92562ff673..54952eeb2fc2 100644
--- a/drivers/net/mctp/mctp-i2c.c
+++ b/drivers/net/mctp/mctp-i2c.c
@@ -812,16 +812,20 @@ static void mctp_i2c_midev_free(struct mctp_i2c_dev *midev)
 	WARN_ON_ONCE(midev->i2c_lock_count);
 	spin_unlock_irqrestore(&midev->lock, flags);
 
-	/* Remove the netdev from the parent i2c client. */
-	spin_lock_irqsave(&mcli->sel_lock, flags);
-	list_del(&midev->list);
-	if (mcli->sel == midev) {
-		struct mctp_i2c_dev *first;
-
-		first = list_first_entry_or_null(&mcli->devs, struct mctp_i2c_dev, list);
-		__mctp_i2c_device_select(mcli, first);
+	if (mcli) {
+		/* Remove the netdev from the parent i2c client. */
+		spin_lock_irqsave(&mcli->sel_lock, flags);
+		list_del_init(&midev->list);
+		if (mcli->sel == midev) {
+			struct mctp_i2c_dev *first;
+
+			first = list_first_entry_or_null(&mcli->devs,
+							 struct mctp_i2c_dev,
+							 list);
+			__mctp_i2c_device_select(mcli, first);
+		}
+		spin_unlock_irqrestore(&mcli->sel_lock, flags);
 	}
-	spin_unlock_irqrestore(&mcli->sel_lock, flags);
 
 	__skb_queue_head_init(&purge_q);
 	spin_lock_irqsave(&midev->tx_queue.lock, flags);
@@ -832,8 +836,14 @@ static void mctp_i2c_midev_free(struct mctp_i2c_dev *midev)
 	spin_unlock_irqrestore(&midev->tx_queue.lock, flags);
 
 	__skb_queue_purge(&purge_q);
-	put_device(&midev->adapter->dev);
-	put_device(&mcli->client->dev);
+	if (midev->adapter) {
+		put_device(&midev->adapter->dev);
+		midev->adapter = NULL;
+	}
+	if (mcli) {
+		put_device(&mcli->client->dev);
+		midev->client = NULL;
+	}
 }
 
 /* Stops, unregisters, and frees midev */

-- 
Git-157)


