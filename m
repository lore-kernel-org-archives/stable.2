Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514842;
	b=G3ntGzY3++0z5ndlW1gmGxnmrNgJdbP+uq4kk7yULuSi+M/biKR/vve+tpXPTdipXiHP
	 DhrzxX4GGNDP74kxyGsi8bXkA7F14FsI1S/TkOzXtcAw5cK9FYc9i5uDwV8vIxnuprG9b
	 myCAMwt/MZKDBWAEshARN+ZgoebFuTpTgqGQTbRfCQFpQFyLSYEZ9NLgR7pcqK5m5Lmdr
	 B3UjuiKQeeVbJJQYDlvhL438p5DFODqNKAZ7rqIFVHfQZwy4tRTfOJfd7Y8mbaurc+ds0
	 Bkd/ClarY992iilTj8I5kQQDfPRdf5mf8Ui2rpXNAo1Wlob3BED3HOXGitFt/qQHZzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m5zEZVS02hv9PebJpetUU+N0sx9rqFCfm9CmcUIjJw0=;
	b=r31f1cT5MfZeGNAoyGqibDntbaGY+hBSq3+q//h5ML5sWvYrUHwato+1bqR1lFYg5kyR
	 Au94LZPMvzE6yyCY/w0fVSPtIj6qcAAm5Cgg3De0OYtJLF8j/2lZ/Zzgmsv4TpTe/LXS4
	 g2F6SHcN1CnrTF7h0smaHCoQs9A1iS4EmTItX3dbvSO3mXzbNH5oeoO2xfETjw/WcEJiL
	 iK5zfq/RiEGX0TSNci3J+xLapIaVtC9TVLZyasK+ldKDVlB+SJuAqueQn2HxwS2iL1nfI
	 WVN/+2bXqx/8S6wKQ8Jyqf0bwwTJwbK+4fD4Zi5Jiomz84pGv/y+LOvzJzxnSWAeRQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcGk88Q8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4100606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gcGk88Q8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2221F01565;
	Thu, 17 Dec 2026 13:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514841;
	bh=m5zEZVS02hv9PebJpetUU+N0sx9rqFCfm9CmcUIjJw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcGk88Q8JhO4sdiSjpZzPtmAbHxCcOoIdL6Fk80QSFNTTtWZFUYG64FYeG9RU0rmB
	 rhazKY49ydZvhXUFW0oBdQbmLEACm1U9f44gBBNA2whku57Ai4nUMZcAnKzrQjCwm0
	 O5UnSd9YH5tQX45V2IfHosYR5CfNx+2a79dIpIUQU/U1qx5a24EzuzHtJodxeT3Xfk
	 qBZuiMiqStS6MQ26/Oa1Dlmef7RdZXTl01k1DXnC4MIfvpCGQq2QinbaNrHCP884AC
	 LaVhIeWWR1t71dWPF3X8DHJuUetYHIwWjXJvxAhtrjS1NJvEgsGyeB1YOI+jcym+4J
	 sQV1g6Re8wKFA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/6] linux/interrupt.h: allow "guard" notation to disable and reenable IRQ
Date: Thu, 17 Dec 2026 08:40:35 -0500
Message-ID: <20261217133856.2802590-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133856.2802590-1-sashal@kernel.org>
References: <2026121625-compactor-unusual-9cc5@gregkh>
 <20261217133856.2802590-1-sashal@kernel.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit c76494768761aef7630e7e0db820ba7b375964da ]

Drivers often need to first disable an interrupt, carry out some
action, and then reenable the interrupt. Introduce support for the
"guard" notation for this so that the following is possible:

	...

	scoped_cond_guard(mutex_intr, return -EINTR, &data->sysfs_mutex) {
		guard(disable_irq)(&client->irq);

		error = elan_acquire_baseline(data);
		if (error)
			return error;
	}

	...

Reviewed-by: Thomas Gleixner <tglx@linutronix.de>
Link: https://lore.kernel.org/r/ZljAV6HjkPSEhWSw@google.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 08de403f0d57 ("Input: ili210x - widen the firmware address types")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/interrupt.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
index 2d1dd4a86e49c..384f72a065af7 100644
--- a/include/linux/interrupt.h
+++ b/include/linux/interrupt.h
@@ -5,6 +5,7 @@
 
 #include <linux/kernel.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/cpumask.h>
 #include <linux/irqreturn.h>
 #include <linux/irqnr.h>
@@ -234,6 +235,9 @@ extern void enable_percpu_irq(unsigned int irq, unsigned int type);
 extern bool irq_percpu_is_enabled(unsigned int irq);
 extern void irq_wake_thread(unsigned int irq, void *dev_id);
 
+DEFINE_LOCK_GUARD_1(disable_irq, int,
+		    disable_irq(*_T->lock), enable_irq(*_T->lock))
+
 extern void disable_nmi_nosync(unsigned int irq);
 extern void disable_percpu_nmi(unsigned int irq);
 extern void enable_nmi(unsigned int irq);
-- 
2.53.0

