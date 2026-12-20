Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759223;
	b=Fz1wB+akZUET55Z+cZwsPWBdFwM6P6Z8sv7bQCZKdAc/kOp/ODRI23yi4LHJqh2csX6H
	 wUZI8QnmnuC+v+6QXMPCmS4zlOcsiuTWW5Egz3Pt5WSqijVDXEA0DD0FgUt/84C3lNGoE
	 YfOJaX1xmXwCEKEvsTUPh9Oy6VBexB25R/XdC+WFqFwN6dPiToFxi6puvhsgpHkXMPdOq
	 kHzAuGAIrUyhAZFIYi75JxtBhfAogz+ZWOb6trnBoBYMuvsj0sfrhRXhKoBcNxVHITc0E
	 OY9vVIoREw18QION5Du/iC0UBURD+QGcZOdQ3rp8vZVEupb9bAUxCGsZ8QfTHExjqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759223;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ePAsj/cH7l6QLgK+d9X8aG1NjvS9fgQ9/TBjHD9nH1I=;
	b=U1CH5s7JiisRe7eT4sWMRL2Zfem3cnVPRGRsxbUYXqwKFQ5dbdZ7SGhiJEWhbvL4WuOD
	 XMrBpsIRftFzeHQL6107oda0Ej2U2Jv7224y6AyltBqqHJJjBg9CeuC//28HZL0M5mjG2
	 6W6urFVtlr++008js8JJ/zW1YqJBi7I3JOOgfIG2mCorTiyJprT9feWWUx+xrRxcxOh/z
	 tH13Kt2CPWCsdqLHflKhm97q/79atAklxeOT8W/YTElFfbgoeT9YuTIdauXoDqFrX5jx/
	 FeSX//I6wTTUa6B3uUkECwPxFeJax4IpIaisqkNGvfCd+nU8C+GAoJpDjeRoGWRNp7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DFzV5BmM;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325C3606A31A;
	Sun, 20 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DFzV5BmM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=eP
	Asj/cH7l6QLgK+d9X8aG1NjvS9fgQ9/TBjHD9nH1I=; b=DFzV5BmMMHGqPcL/qR
	yA7a91HCM50QUuDnG2pF5ZD6vbl9gholDsTIuuHxHeZpOIp9WaZB5E93yXJNtRVV
	5RBzR9y2HTiSDEHNths/sj7NX1QgUuHNgRFRl0MNNKHIZHdO5UTbgnXK7d0ye1aE
	1lL32EoX7BKaFd+v7dKX9H4js=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3v4zPoCdrKRPlPQ--.31614S2;
	Sun, 20 Dec 2026 17:33:04 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: atomisp: fix GPIO mapping error cleanup
Date: Sun, 20 Dec 2026 17:33:01 +0800
Message-ID: <20261220093301.183165-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3v4zPoCdrKRPlPQ--.31614S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4kur1kCry8JryDtrWxtFb_yoW8Kr4kpr
	WYgwnxCrW8Xr1fGw4DAwnrXayY9a9Yg3srGF95Jw1Sv3W0van7JF1aka4Ygrn0kr97Zw4Y
	vF4UtFWxWw4DAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uqg4DUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hABUWsnoNB85wAA3J

atomisp_csi2_add_gpio_mappings() allocates a faux int3472 object and
sensor_name, then calls int3472_discrete_parse_crs(). On failure it
runs int3472_discrete_cleanup() and frees int3472, but never frees
sensor_name.

The object is zero-allocated, so gpios.list is not a valid empty list.
parse_crs() registers the lookup table only on success, therefore the
error path always reaches cleanup with an unregistered table.
int3472_discrete_cleanup() then calls gpiod_remove_lookup_table(),
which list_del()s that zeroed list head.

Initialise gpios.list before parse_crs(), matching the int3472 probe
path, and free sensor_name after cleanup.

Fixes: cf101966f4e2 ("media: atomisp: Switch to int3472 driver sensor GPIO mapping code")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real atomisp hardware; the INIT_LIST_HEAD() +
gpiod_remove_lookup_table() + kfree(sensor_name) sequence was verified
in QEMU (x86_64, KASAN + lockdep) via a temporary standalone test
module calling the real gpiod_remove_lookup_table(): unpatched triggered
a lib/list_debug.c WARNING in __list_del_entry_valid_or_report();
patched passed cleanly with zero warnings.

 drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c b/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
index cca91c6d71a5..8f900580651e 100644
--- a/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
+++ b/drivers/staging/media/atomisp/pci/atomisp_csi2_bridge.c
@@ -324,9 +324,16 @@ static int atomisp_csi2_add_gpio_mappings(struct acpi_device *adev)
 		return -ENOMEM;
 	}
 
+	/*
+	 * Initialise the lookup list so cleanup can run after a parse_crs()
+	 * failure. The table is registered only on success.
+	 */
+	INIT_LIST_HEAD(&int3472->gpios.list);
+
 	ret = int3472_discrete_parse_crs(int3472);
 	if (ret) {
 		int3472_discrete_cleanup(int3472);
+		kfree(int3472->sensor_name);
 		kfree(int3472);
 	}
 
-- 
2.54.0 (Apple Git-157)

base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea

