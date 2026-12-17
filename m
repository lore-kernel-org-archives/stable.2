Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515514;
	b=Vjx5whU3AbuKD9fPB6ie9eNgi54diaZpUQREMk9kfUNqMF05crtGv/hMDfyFAT0DpZzT
	 lMBGN+FGOSDlnTanYH/V/2knWGHbH+WUi1WJePELTwLq+PaRjqeN8S4slz2UWHxMJq91u
	 H0Odo2KPiiy9mnFnUM4ZYAnPdzbhl7efidmY3zPvx+tp53o+YDrWoReatPMYyNHm1rgDC
	 TuWUSKfYbNFRTx7dPmIP5eYwtYmZVq/Qlc0fY1dk2i4ESDgKD+EotbLAFc6axdTCJju2f
	 VRbq2D7Y/IMflOBb+A5r6c4SVK0Wb3g1TBrUjdSkKaXASuUZYWZzj6D2KlVUc64tW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515514;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m5zEZVS02hv9PebJpetUU+N0sx9rqFCfm9CmcUIjJw0=;
	b=43DVLoGYa5cdGwOrF7KK04n0zk7tjPKOALS/sskTiiqxh6S8eV76I99O9SVWAqQ2miE3
	 syiZFEn8M+vNdTgEB0gWZtgew9A8/xjhyIzqsiPk0ATwJZPpSHLH90gWKxa56UnBSQ3cD
	 WEGKIR9pBYeVG310d/QS6FuMvPDks8typoB1GCrtkM+m2G4tN4Sv8+AqO7Hw9VGnRFocq
	 Rq6Jq2Eu3aJkINiQ4hD47x1NwqGCqwv2jYnF6U0SUDn+UA0J6Xo3CMaTz+ok9I7BkGtJU
	 4KP98R/3oBA+vWVO3WEJlil38A9N/ElrAyr/6H8aj9a8zULMK97LZaidnn4dE8JAj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyro1oza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25049606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oyro1oza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D421F01565;
	Thu, 17 Dec 2026 13:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515513;
	bh=m5zEZVS02hv9PebJpetUU+N0sx9rqFCfm9CmcUIjJw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oyro1ozaqZyf/AcGE1EcmKIk7XPgAOD9ZeAk44X5+K8t7CoA5/RxnL/n1qVvrGUEm
	 MtYwFItZAg5qFP9rp67asdgFCUSMfH1XJ7TACGWPi66XMHlaiWYnqha4uuS/RX/sAL
	 y4HpHNVG62tYx76fiXIXWjb4X8i/S4NKxxdw0itHNYb57O1D+A1iHttYgezfsT07Ad
	 k4mXsp2NvJpTDtv/ztFgeY2MxfK2EuoBMdW6XOxG3rrtiGvrHOzXqvTIurgTKM/0u9
	 px9CfMG7N8bUbMDcy25Y8g40oOipvmYUaq25BFnnJLqoWEtSYUX4tfW0dow8sPWtpD
	 oidOxkTsKPLBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/6] linux/interrupt.h: allow "guard" notation to disable and reenable IRQ
Date: Thu, 17 Dec 2026 08:51:47 -0500
Message-ID: <20261217135004.2826208-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217135004.2826208-1-sashal@kernel.org>
References: <2026121626-fester-plenty-318c@gregkh>
 <20261217135004.2826208-1-sashal@kernel.org>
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

