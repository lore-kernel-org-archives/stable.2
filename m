Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896462;
	b=zVzhQAKh8B8zYyZaNLS1eC33a8FujH46902ieSj8uwkOA9nUOnIsU3+4IAXfUmg7Ttk2
	 x4UOCG+EpZuLtVjOGJlFVdj17yai8av5hyU3KrQ+1GyXi+MK6N8RTbdwQw33SKfGiKbyj
	 0y/hAzebaH8cuHgld1ZGR4hVG+23NsFeZHKZdkPLyK6oFiWYlq9KaHm/zkQYgooH9jjIY
	 NVBd5Qnb7476y0EU3dKHajxcoiWhix3bu4DMYYhVsBNYFHfI2DxaN8n8Prm5Go09PTzio
	 KTzK1Eq8DTCSsrK433auuSQGoPW9qxtWUXxjxgkk2LgBoWr+gRtwxugP/zaaYqA67CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896462;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3am0YCGeSzzmxDeaZAOZB5njPpRSGQtmrXtQEAGtsYY=;
	b=OCQ8Lc+U5+fBPq+7/XncBCbe2/VhRk6V33mYdGSM6SxshjsxZa5KeekB3e2K4pHQoFzE
	 QWa9qwXG3F0jUUNO5yqh6vc2pOMOYfcf4vIjOWgZ1V+Hg5bQZnNBI3A11F4K/LGNLd5H2
	 /xkt2CTXRyKkfyWNi+b2M0UEvtied/OFQgdmW5Kthx9BRcNkJFjYVCpBSVUrQoekwxqYz
	 hyqCZQAaxXqhB9hyjthh5TIzM0UTkkaPeEAuAdLBCcWOrV5xCR9DFxnKWDUvgbUFYrhke
	 qFzI27llAZAYe0azc+ziPV1Ko5L7mErs1AplwElpyNHbvQWUvmEI1hjgXaKZuJDy21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eUU2mN00;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B41606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eUU2mN00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3a
	m0YCGeSzzmxDeaZAOZB5njPpRSGQtmrXtQEAGtsYY=; b=eUU2mN000ivCf8bD5i
	OAKPQH3QuxlElsv1FLpS/GMyrM+Ae4UtALB/8BMCrOrN5/GapNduYBAmcjvcNnaZ
	TlXW/GFmYf781rmjzefytwPpK0YgSJmx1RJ4h82dHhV8N4oWr9Pkx+1YpAO1s9C/
	vPaALMtMmPkJatJ66BVkCfVFQ=
Received: from SYPC (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXg4vwuClrAITqNA--.40826S2;
	Tue, 22 Dec 2026 07:40:32 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bastian Germann <bage@debian.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 7.3.y v2] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Tue, 22 Dec 2026 07:40:24 +0800
Message-ID: <20261221234024.474320-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:PygvCgBXg4vwuClrAITqNA--.40826S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyfJF1UXFy3Zw4ruw4DArb_yoW8ur1Dpr
	s8Jr4rJF9Ygr48Gr48ZrWIvFyYv3ZIgr47WrW8W348uw45Jry5try5K3Waqr1UCrWkuFWY
	vF4xtFn7ZFyqkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UiTmDUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7RCPw2spuPA99QAA3z

commit 586a87701101ba11477c8b5cdc1528413318ab77 upstream.

__fwnode_reset_control_get() honours RESET_CONTROL_FLAGS_BIT_OPTIONAL by
returning NULL when the requested reset is not described in the device
tree.  The reset-gpio fallback breaks this: when
__reset_add_reset_gpio_device() fails with -ENOENT, the error is returned
even for an optional reset.

This is reachable on Allwinner SoCs, whose pinctrl uses three-cell GPIO
specifiers.  The reset-gpio fallback only supports two cells, so it
returns -ENOENT and a consumer asking for an optional reset fails to
probe instead of falling back to its own GPIO handling.  mmc-pwrseq-simple
on the Anbernic RG35XX family hits this: its wifi_pwrseq node has
reset-gpios but no resets, so the SDIO WiFi adapter never probes.

Return NULL only for -ENOENT when the reset was requested as optional.
A reset that is described but cannot be used is still an error, so
-EPROBE_DEFER and all other failures are propagated.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Philipp Zabel <p.zabel@pengutronix.de>
Reported-by: Bastian Germann <bage@debian.org>
Link: https://lore.kernel.org/all/ayfQKx6m9fnpRYt7@duagon-BXN3S64.localdomain/
---
v2: use the condition from the merged upstream commit (only -ENOENT is
returned as NULL for optional resets).  The previous version carried the
pre-v3 condition ("ret == -EPROBE_DEFER || !optional").

This replaces the version currently in queue-7.3.  Please drop the queued
version and use this one.

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 4a58272..1ae7ca1 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1216,6 +1216,8 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		ret = __reset_add_reset_gpio_device(fwnode, &args);
 		if (ret) {
 			fwnode_handle_put(args.fwnode);
+			if (ret == -ENOENT && optional)
+				return NULL;
 			return ERR_PTR(ret);
 		}
 	}

-- 
2.56.1

