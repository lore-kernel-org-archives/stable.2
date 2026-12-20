Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759334;
	b=x9ZozAlfc/AJdMsRF6o9eOPSG5Z9PzyYo4qvOjNTt4wPCkcB6CJ+/YJVIguzGBL5nkyP
	 XwexF0rzgpNiDP4i0t0FS+SEnvZfMXF30pPU4ooa83UBj7E65jsmIh6oPVN3G8knbSdq9
	 MWWv6smdLCjr6kwkrXPeuzHHoWZeyXJ6FE5d5u9zMLKFP9He4zeY+EHi04DNtadFvBj4n
	 Nw5GPfp03r1Q33cfijTPrS620DM+blUNLpWco7BRGxU+ZSg/eh1OAg9ToNJSrgTGnvcET
	 TBq2FDE9/75jJRd3chNrT0V3vMGQYrHXYCqXhbx/uWeHo6ki+lGWQRZG3ILxnUVzMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759334;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=CM0nb1Zbcx8Q9jCyDevHhqaZ7ZWmcX2sO4vWOyHH0YM=;
	b=m8nYUbnWmmvWP3j1YxuEzNKIPZMbQzO+5pqwDuc5Vy+1QSSkboJPG74MHl/znrVk1VEK
	 XKqAx2nzUJqZ/hQNezFj2XMvt5c/mteJp4x4/X+d9IQuD57WKEsRZT2d1SOmHGa+sFGcl
	 GKJEmY/zrc1oXiuIOSfSMKMK5NyMRktz/05/qLpSXLSdz4ryM4HUkSVSlp1XUDNeFq11+
	 Vgj6OCgE7bc9CDJrPLTkY5Uc+FihnBrKYGxnnB+/8+A35qxkfvN2ABV9gZYOizIq7Obnv
	 o23y/Na0F9nHMU4a/Rf2y2QSripNJBMJ3cw1Lu5xNniU3mXGvS9u2dht+tX5PPpEFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ca2UYV1e;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64444606A325;
	Sun, 20 Dec 2026 09:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64444606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ca2UYV1e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CM
	0nb1Zbcx8Q9jCyDevHhqaZ7ZWmcX2sO4vWOyHH0YM=; b=Ca2UYV1ewGSX/KExnA
	HCyY/+XdNpsbgBfnvadMUgweEZ7NGmi/rLsdJHjrj1YGVk7I5EwtAIu6sIjbmA6Y
	0gkw1kAPZF0eWmkRbWPKBBGwpJL23CpZx65TEpxJZXbsNOxFHzYWnBZUabBsNe8b
	h3bSn+tE+ufQrICfMAhu3olQ4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAHPBs5oSdrsPWSMA--.34537S2;
	Sun, 20 Dec 2026 17:34:50 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] libie: clear FW log state and guard data path on init failure
Date: Sun, 20 Dec 2026 17:34:48 +0800
Message-ID: <20261220093448.183432-1-junlin_0118@163.com>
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
X-CM-TRANSID:PSgvCgAHPBs5oSdrsPWSMA--.34537S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFW8AFykXw1xWF4kGF4fuFg_yoW5trWkpa
	yrKry5Wr98Zr4xCF1DXF4rAF90yas8WrWUKF4fZ3y5Cr1jkayUZw45tFy3GFyDuFs8KFya
	vFyDur1UZrn5AF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jptC7UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BobrmsnoTr25wAA3R

In libie_fwlog_init(), if libie_aq_fwlog_get(), the rings allocation,
or libie_fwlog_alloc_ring_buffs() fails, fwlog->supported remains true.
When buffer allocation fails, the error path also frees
fwlog->ring.rings without clearing the pointer or fwlog->ring.size.

Both ice_init_hw() and ixgbe_probe() continue after a libie_fwlog_init()
failure and later call libie_fwlog_deinit(). On the buffer-allocation
failure path, deinit sees the dangling non-NULL rings pointer and frees
it again; on all three failure paths, leaving fwlog->supported true also
allows deinit to issue FW teardown commands against an uninitialized
instance. In addition, libie_get_fwlog_data() indexes fwlog->ring.rings
and computes (item + 1) & (size - 1) without checking that the ring is
initialized.

Clear fwlog->supported on all three libie_fwlog_init() failure paths,
clear fwlog->ring.rings and fwlog->ring.size after freeing them on the
buffer-allocation failure path, and return early in libie_get_fwlog_data()
when rings is NULL or size is zero.

Fixes: 9d3535e71985 ("ice: add ability to read and configure FW log data")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real Intel hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-module selftest injecting -ENOMEM
in libie_fwlog_alloc_ring_buffs() and calling libie_fwlog_init(),
libie_get_fwlog_data(), and libie_fwlog_deinit(): unpatched triggered
KASAN slab-use-after-free in libie_get_fwlog_data() and a GPF; patched
cleared supported/rings/size and exited cleanly with zero warnings.

 drivers/net/ethernet/intel/libie/fwlog.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
index 96bba57c8..48aaa684e 100644
--- a/drivers/net/ethernet/intel/libie/fwlog.c
+++ b/drivers/net/ethernet/intel/libie/fwlog.c
@@ -1032,13 +1032,16 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 
 		/* read the current config from the FW and store it */
 		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);
-		if (status)
+		if (status) {
+			fwlog->supported = false;
 			return status;
+		}
 
 		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
 						 LIBIE_FWLOG_RING_SIZE_DFLT);
 		if (!fwlog->ring.rings) {
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log rings\n");
+			fwlog->supported = false;
 			return -ENOMEM;
 		}
 
@@ -1050,6 +1053,9 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
 			libie_fwlog_free_ring_buffs(&fwlog->ring);
 			kfree(fwlog->ring.rings);
+			fwlog->ring.rings = NULL;
+			fwlog->ring.size = 0;
+			fwlog->supported = false;
 			return status;
 		}
 
@@ -1111,6 +1117,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
 {
 	struct libie_fwlog_data *log;
 
+	if (!fwlog->ring.rings || !fwlog->ring.size)
+		return;
+
 	log = &fwlog->ring.rings[fwlog->ring.tail];
 
 	memset(log->data, 0, PAGE_SIZE);
-- 
2.54.0 (Apple Git-157)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

