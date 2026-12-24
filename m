Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103191;
	b=HFj7qqyXgZq5HEBxBlKNpzYrliUlH89+0Z3+AvFKDudmdZko/RDbqvbu+31xOdXc2Esl
	 wOsj8rUFQWN2iCy7J7w3ScyFF2cN/92IDst6FFqKBH88I88pRhU4vu6lWOu1y1JNw3nQO
	 GuqwqnrOi0e0NJmY2GTnscK2hZGyLDBOp0hfs3p62FQPD6+2mduKq4xdKMbowBm1Y5DMI
	 gbTwEEXVxHEA1aw6dQqpxSuG1h/Yd1fo2uRxuZ3CSCoaXU8aSXA7HNHM7uzF87REycj47
	 qjwEVjHYtLXFMDyHlaxWyv2RtYV0l60CzCLi7hDTfh+1p6yMtELwJgaTgOmV79fZ0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103191;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HQHJxECXAL4TBvF04QhtUbj6AIGRoJbiz/zScu9Pxsg=;
	b=l/73wBjJ5fMZJdwodXZgLcbEvUEWWrQ6t3qOU9x5CclXSspUjCEoKwoTRjSwaCmeBaCB
	 r4Nr91VIuh3NLS8v3fTS/jhoOntQ3Pxc5rG+nzmdBAIvVXUHtpbYVOEGX8ko6WyexmBMb
	 Y/Ajfpl3lCIqD/MPl90BHEcGfMQ21GYiIzoU7NdnKENjgMynq8P+d2rQNr6jnqRHK6B1J
	 6m32PKC2pgzQhpq2STP2X64wIHaiWE0nDHtFKP8Z12Z048hR2g6fX7SnkRLi0cksY8Fw7
	 kGzUgAa6+iE+zm02yeKHCzo3WsIrfY6BGqP0YkZLyDoBmwg/a6s/czElbFpEwRyFAhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mEv2uf/z";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24DA606A31A;
	Thu, 24 Dec 2026 09:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mEv2uf/z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HQ
	HJxECXAL4TBvF04QhtUbj6AIGRoJbiz/zScu9Pxsg=; b=mEv2uf/zT61vpb/032
	xgqxlxU1iDioZHBizvqzEgMHvX4vlgY5/AOSqBWzQVkCBvuAI0wcnDMhzHcmPc9D
	Gm6FfAj5AE1ctVy+UQAX9I9rotKX+j4kMobdowTdcZDdbunp24zPEbybro3YIs3y
	xg8CSPjNkkLWl6MnqNq9t5TfQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD338Np4CxrE8FBQA--.2511S2;
	Thu, 24 Dec 2026 17:05:46 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Aleksander Lobakin <aleksander.lobakin@intel.com>,
	"Anthony L. Nguyen" <anthony.l.nguyen@intel.com>,
	Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] libie: clear FW log state on init failure and deinit
Date: Thu, 24 Dec 2026 17:05:43 +0800
Message-ID: <20261224090543.230473-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD338Np4CxrE8FBQA--.2511S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4kXw13GFyftw4UKF18AFb_yoW7Cr45pa
	yrKrWUGr98Zr4xKF1DJF45AFyYyas8Wr4jgF4fA3y5Cr12kayUZa15t3W3CFykZFsxKFya
	vF1kuryUurn5Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jX9N3UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9ws4y2ss4GvhTgAA3s

In libie_fwlog_init(), if libie_aq_fwlog_get() fails, fwlog->supported
remains true while fwlog->cfg has been zeroed. If
libie_fwlog_alloc_ring_buffs() fails, the error path frees
fwlog->ring.rings without clearing the pointer or fwlog->ring.size.

Both ice_init_hw() and ixgbe_probe() continue after a
libie_fwlog_init() failure and later call libie_fwlog_deinit(). On a
buffer-allocation failure, deinit sees the dangling rings pointer and
frees it again; on a libie_aq_fwlog_get() failure, leaving
fwlog->supported true allows deinit to send FW teardown commands for
an uninitialized cfg. In addition, libie_fwlog_deinit() frees
fwlog->ring.rings without clearing rings, size, head, tail, or
supported, so a deinit -> failed re-init -> deinit sequence (via
ice_cfg_tx_topo() or devlink reload) can still double-free rings and
issue FW commands on destroyed control queues. libie_get_fwlog_data()
also indexes fwlog->ring.rings and computes (item + 1) & (size - 1)
without checking that the ring is initialized.

Clear fwlog->supported when libie_aq_fwlog_get() fails, leaving it set
when ring allocation fails after libie_aq_fwlog_get() succeeded so
deinit still disables ARQ_ENA and unregisters FW logging. Clear
fwlog->ring.rings and fwlog->ring.size on the buffer-allocation
failure path. In libie_fwlog_deinit(), clear rings, size, head, and
tail after freeing the rings and clear fwlog->supported unconditionally
at the end. Finally, return early in libie_get_fwlog_data() when rings
is NULL or size is zero.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (x86_64, KASAN + lockdep) with a mock send_cmd()
selftest; not tested on real Intel hardware.

Fixes: 96a9a9341cda ("ice: configure FW logging")
Fixes: 9d3535e71985 ("ice: add ability to read and configure FW log data")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
Changes in v2:
- Clear fwlog->ring.rings, size, head, tail, and fwlog->supported in
  libie_fwlog_deinit() so deinit -> failed re-init -> deinit sequences
  cannot double-free rings or send FW commands to destroyed queues
  (reported by netdev-bot+sashiko [High]).
- Keep fwlog->supported true on the two post-libie_aq_fwlog_get()
  allocation-failure paths in libie_fwlog_init() so deinit still
  disables ARQ_ENA and unregisters FW logging, and tighten the commit
  message accordingly (reported by netdev-bot+sashiko [Low]).
- Drop Reviewed-by: Sergey Temerkhanov from v1 because
  libie_fwlog_deinit() changed substantially.
- Add Fixes: 96a9a9341cda ("ice: configure FW logging") alongside
  9d3535e71985 to cover the second libie_aq_fwlog_get() failure path.
- v1: https://lore.kernel.org/r/20261220093448.183432-1-junlin_0118@163.com

QEMU (x86_64, KASAN + lockdep) runtime selftest details (temporary
in-module selftest calling libie_fwlog_init(), libie_get_fwlog_data(),
and libie_fwlog_deinit() against a mock send_cmd()). All 5 cases
passed with zero KASAN or lockdep reports:
- libie_aq_fwlog_get() failure (ret=-5, sup=0, rings_null=1,
  deinit_cmds=0)
- libie_fwlog_alloc_ring_buffs() -ENOMEM (ret=-12, sup=1,
  rings_null=1, size=0; deinit disabled ARQ_ENA, unregistered, sup=0,
  cmds=2)
- Normal init -> 2 events -> deinit (ret=0, sup=0, rings_null=1,
  size=0, head=0, tail=0)
- Second deinit + event after deinit (sup=0, cmds=0, no double-free)
- Non-zero head/tail -> deinit -> re-init (ret=0, head=0, tail=0,
  size=256)

 drivers/net/ethernet/intel/libie/fwlog.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
index 96bba57c8a5b..66c3a74a1ea2 100644
--- a/drivers/net/ethernet/intel/libie/fwlog.c
+++ b/drivers/net/ethernet/intel/libie/fwlog.c
@@ -1032,8 +1032,10 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 
 		/* read the current config from the FW and store it */
 		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);
-		if (status)
+		if (status) {
+			fwlog->supported = false;
 			return status;
+		}
 
 		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
 						 LIBIE_FWLOG_RING_SIZE_DFLT);
@@ -1050,6 +1052,8 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
 			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
 			libie_fwlog_free_ring_buffs(&fwlog->ring);
 			kfree(fwlog->ring.rings);
+			fwlog->ring.rings = NULL;
+			fwlog->ring.size = 0;
 			return status;
 		}
 
@@ -1097,7 +1101,13 @@ void libie_fwlog_deinit(struct libie_fwlog *fwlog)
 	if (fwlog->ring.rings) {
 		libie_fwlog_free_ring_buffs(&fwlog->ring);
 		kfree(fwlog->ring.rings);
+		fwlog->ring.rings = NULL;
+		fwlog->ring.size = 0;
+		fwlog->ring.head = 0;
+		fwlog->ring.tail = 0;
 	}
+
+	fwlog->supported = false;
 }
 EXPORT_SYMBOL_GPL(libie_fwlog_deinit);
 
@@ -1111,6 +1121,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
 {
 	struct libie_fwlog_data *log;
 
+	if (!fwlog->ring.rings || !fwlog->ring.size)
+		return;
+
 	log = &fwlog->ring.rings[fwlog->ring.tail];
 
 	memset(log->data, 0, PAGE_SIZE);
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

