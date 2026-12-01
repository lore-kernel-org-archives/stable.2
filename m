Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156138;
	b=4z0DmXY0SDDcDaQBNRUWgVs+yR0rnFYKudikI5+FsZneNbJcJsYFpQgdbvdo5Gv3El3V
	 U6BqCs9Kxtd/ZNjlQluIELaKgGBHRsITSCI2T/88tW77eOqZlteBncXcSMV1t4M26KcxP
	 dMSjdApjy/1SIZVoZ1PFqsMqS31paHsuapyrpIBCdpd4Y6b1rNTNLW84kW0A/5IHSsWzd
	 XUzAqAPpsUK2dLv4fjUmy1w31EdyxU07SSjPW2857au+nmBsicAU87+G84W3Xz2HWXoAg
	 kn33ZRVbd7/oAENjHxUW0cw+3EgfGQf1pvl55bHnFbH5rUzZukSTSLTiljOcSIy4C/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156138;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3q/vDV3AEqi8gHqnTt4QUSJEKfxVUEivw81qhtGXkL4=;
	b=07nflOk16wf3T5Cjd/181EAZ1CezHwHjwbp/Kj4jvpONTFt3matOU9hCSOdPymUTRtfr
	 NcjzIHRz1eqES85dF0r68FKHhqn2rauzBtfXyykxt9nJoH0iagyBDb5UWB5qjWx95jdUZ
	 Zat5QrF5komRHAZl1jIeLzpL7cF/H3wg1/3EJEEkfgFVDD4cmxTeP4co5rFXne4l3Kf6O
	 yH0nGGz6Zsddj/vMNEiSMEh81BVuKKPyOOGh4Wc5sfKbFzn0w4UZb4Huz8Go0iZotWAmx
	 DaLCiHO9p//PivbDWk62v2YMCtqq9VQ5mbmAp6KY2hG17EmwzIj12UsuqRjGeME+Sjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QckA0xcv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zp3EDvRV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18EE606A680;
	Tue,  1 Dec 2026 20:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18EE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QckA0xcv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zp3EDvRV
Date: Tue, 01 Dec 2026 20:15:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156136;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3q/vDV3AEqi8gHqnTt4QUSJEKfxVUEivw81qhtGXkL4=;
	b=QckA0xcv0GwNuz95gv25XuRG44Bhq7FaC3zBOARR7uq0jnGB/fYhlwtU2b+iHIPovRqb2R
	+293SxZuzwP++1qLzv7z0tqETOSGuTO5qvR7kmZVsqWuWs6UrIYVSxRy8rKe8A8LMPz5DX
	/jxNWN1fw9n9CUkJMGDL6+JeTuhayV1ZkWNcCMMubpGa6auFYezaaV7sa4m/ia+eHCttwY
	KRN+QEBLGSLUCIpsUmM33EsxhK701IHVb7OhK/dTwhmQUTjuLVapD2jqye3yv+wzMZUiQD
	y/xU6yZk9awoG/ztlADXHRMgM2oppc+I24xSw2F66cJQDTkNTPj//GTjuUq1aQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156136;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3q/vDV3AEqi8gHqnTt4QUSJEKfxVUEivw81qhtGXkL4=;
	b=zp3EDvRVoQV4H3GdS/o+bXxPKHvSrW8Qb1Wqm27NSdBPHwiOH4JnIc7aIdAEH6n1ETeLCC
	q5Zi7rnXY0rWKtAQ==
From: "tip-bot2 for Yoshifumi SHU" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] Revert "irqchip: nvic: Fix offset for Interrupt
 Priority Offsets"
Cc: Yoshifumi SHU <envzhu@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Vladimir Murzin <vladimir.murzin@arm.com>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127122801.4189591-1-envzhu@gmail.com>
References: <20261127122801.4189591-1-envzhu@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615613442.1190409.17246033648874818046.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     75b520e4a276cbd5c1c3ad5764159530de5f4c73
Gitweb:        https://git.kernel.org/tip/75b520e4a276cbd5c1c3ad5764159530de5=
f4c73
Author:        Yoshifumi SHU <envzhu@gmail.com>
AuthorDate:    Fri, 27 Nov 2026 21:28:01 +09:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:22 +01:00

Revert "irqchip: nvic: Fix offset for Interrupt Priority Offsets"

This reverts commit c5e0cbe2858d278a27d5b3fe31890aea5be064c4.

nvic_base is mapped to 0xe000e100 (NVIC_ISER0). Thus, the Interrupt
Priority Registers (NVIC_IPRx, at 0xe000e400) are offset by 0x300 from
nvic_base, not 0x400. The reverted commit overlooked that nvic_base is
already offset by 0x100 from 0xe000e000 and incorrectly changed
NVIC_IPR.

Fixes: c5e0cbe2858d ("irqchip: nvic: Fix offset for Interrupt Priority Offset=
s")
Signed-off-by: Yoshifumi SHU <envzhu@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-arm-kernel/b0be3be5-3a7d-469e-9166-a3414a=
52cbea@arm.com/
Link: https://patch.msgid.link/20261127122801.4189591-1-envzhu@gmail.com
---
 drivers/irqchip/irq-nvic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-nvic.c b/drivers/irqchip/irq-nvic.c
index 2191a2b..9438891 100644
--- a/drivers/irqchip/irq-nvic.c
+++ b/drivers/irqchip/irq-nvic.c
@@ -26,7 +26,7 @@
=20
 #define NVIC_ISER		0x000
 #define NVIC_ICER		0x080
-#define NVIC_IPR		0x400
+#define NVIC_IPR		0x300
=20
 #define NVIC_MAX_BANKS		16
 /*
