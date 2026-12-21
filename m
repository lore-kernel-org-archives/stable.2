Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896469;
	b=zwDSdwTI/L8UtcU7i2CW/XgQcLlpc1VAorhkitxbjJxWjD4lbZXUP3c27eZdBaF60JAw
	 /bDJLInkdIMI57p991gCNxojpMnFhPvyF9RPVvFxalDcx4my5eZ09HYeFBff+4dzZSGoB
	 esYugqFmfmoeAMR74TP0YV7U01kDWtc3fSh1c3rKVpqC79ObP2ob4m/NjEv8TImDNJH/G
	 x+ogZNQwiB02X+AMEyFss86/8WAZPS4k4n1lVPTYmvW5lC/nd5GqBxjdw8apddtT0vppa
	 XYFxXUXtZ+n6z/N3jrKL34JppwrUFiVwgpVP8TmbeKA5AUqcTZuSsBnG+m/iIxqEd/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=6T/e9dEiuYvO8en8VL58uPFxL5o8aIscHlhP6tJvPHY=;
	b=wVOcWznF+9Kz1eZ9sHxyLk6u2Kx+eMDEKXYI/uXXsAuGltWwhYle3J3jjZmsp3LItYXj
	 7vpfGagIO7Rb33BBRAxpe7zxhDSxW1claUIZnJ1CgnAfzo96l4PSGI1hUdy0zGIwx28Yb
	 69hXOx1SlvHsB/BEDVXG4E6j7qB5YbPielvORQkbKVtqFx/2QfhVUliOf4t0HY0Gm9zxF
	 7JjMIkWgdztKFLF/upfYApkSfFMWZxlgNgpzAizcz13zkwwQiVWK4af5zG6QdLtFG8ctA
	 lTI0x9Q545lc/PzUDTw7SPk+pUVNV0aQqH+8AN3vpEfX7Br9XSkUZzAlazdz7/ui2Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WXb6dhv5;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451FC606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WXb6dhv5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6T
	/e9dEiuYvO8en8VL58uPFxL5o8aIscHlhP6tJvPHY=; b=WXb6dhv5xf2RhKmF4Q
	6T6VXPat0qp9glS+YmFm1f82JsC1A0HGB8RjAjsFQkjs+HQePP4bIaUX0+zDDkwy
	R1UoO7u5Tkm5S+WfB9iQQHALXqsD0wYsgWAfOR1fQFck+BD81Jf3iPAyvtmtVYfW
	00+uoeUrcasjNZKyCijScdoKY=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3X+n4uClrsShTPw--.8820S2;
	Tue, 22 Dec 2026 07:40:41 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bastian Germann <bage@debian.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [PATCH 6.18.y v2] reset: core: honour optional resets when the GPIO fallback returns -ENOENT
Date: Tue, 22 Dec 2026 07:40:32 +0800
Message-ID: <20261221234032.474386-1-hsyysy@163.com>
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
X-CM-TRANSID:_____wD3X+n4uClrsShTPw--.8820S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyfJF1UXFy3Zw4ruw4DArb_yoW8uFyfpF
	s8Jr45JFZ5Wr48Jr4xXrWxZFyYv3ZIgr4UWrW8Gaykuw13Jry5try3K3WYqr1DCrWkuFWY
	vF47JF1xZFyqkw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UE2NNUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hmRxWspuPlIQwAA3r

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
pre-v3 condition ("ret == -EPROBE_DEFER || !optional").  The hunk is adapted
to __of_reset_control_get() and keeps the out_put path.

This replaces the version currently in queue-6.18.  Please drop the queued
version and use this one.

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 22f67fc..44048b7 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1044,7 +1044,10 @@ __of_reset_control_get(struct device_node *node, const char *id, int index,
 
 		ret = __reset_add_reset_gpio_device(&args);
 		if (ret) {
-			rstc = ERR_PTR(ret);
+			if (ret == -ENOENT && optional)
+				rstc = NULL;
+			else
+				rstc = ERR_PTR(ret);
 			goto out_put;
 		}
 	}

-- 
2.56.1

