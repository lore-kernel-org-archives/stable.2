Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756412;
	b=jUc8EIee4oErTllKWzRCa+qTqMYycJFTQkARWtHgs7LUWFVPABzYrFW0+az5yOxPwZjg
	 bXF9gvAAv8M7lcPY5JrskDNbZTBJ2v3m/BhSOF8NyyExQTWwGeNYzdgp8yRcb2xGuuqma
	 eWntq21d/la/2XDVzk6R1BZ/+RJ6IpzujgKXfFfMmu1ItaFp232oGf5Vlt2oZqY7tib+6
	 /9NWC2Xy5O7Q3dFnTGZsYgPsj10zsjQ3+pAtwWKmiFbsXU+HJx5ZbPIBPjKRmm7KJWWoH
	 Hk5Pm3GsIvnDneBNSEMX0flm44ZTqVA7TL2RtM504rS0bhTkys9NVvfxuqvrV4E1I6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756412;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=faYkeS5zel7i0WGAYA8FCtaC9SmKgrKP3+JnKQumez4=;
	b=RQw4DPmOPCYZpeq7EyExUV3BHmTKsNDzQgv48xLZDWY8IWKLenA9xVHmM5eX/IYsmhXG
	 hEFkY8/EVr2ssPoA2Rm7vI3W/6inge8LdOtqEiWeVWioMVNHbmSQR+y/VDniJW3+Vb2zn
	 /n3j+lO5Kgr5Gr376a2qDkYe3C4y0H8rxHvqXjFjn/0SeVLaQqVuAASyzxSW/xHs5wLbJ
	 EnN1mwCiUPeCPZbVQW9TVOekQA6olrtytAHWP0uxsdqEbt8PvsaxTX+vo/cw/3j5egirh
	 mFCG9WejFXwHMzSwDMsqT1j2OGHd1e4ui0geecxInz+ADjinuxCHNw9yToLWXomBIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hPuDH9uQ;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ED1606A31A;
	Sun, 20 Dec 2026 08:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ED1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hPuDH9uQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fa
	YkeS5zel7i0WGAYA8FCtaC9SmKgrKP3+JnKQumez4=; b=hPuDH9uQlcYB5JBun2
	kqxQVHGjp3cfSQ3F2hCE9BOOrzrLyCfRdXAEjXy7P5YW3nN4nQevkV4Z0lf5qrUv
	j6khzLkgekiSBk5xYMg3NjBoaEpQOVJaPYwkxDdZLy6Nt2pQpLf6eKG6ldfuG9mi
	W3ju5i7z/mj96vu/lvUC2H3Ds=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3N6bPlSdrjcFzPA--.7358S2;
	Sun, 20 Dec 2026 16:46:07 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: PrashanthKumar.K.R@amd.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: amd-xgbe: drain context descriptor and clear skb on RX errors
Date: Sun, 20 Dec 2026 16:46:06 +0800
Message-ID: <20261220084606.83135-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3N6bPlSdrjcFzPA--.7358S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF15WFWkWrWDtF13XFWkZwb_yoWrJrykpr
	WUA39Ik3y8JF18AFs7uay0va4Fya1kX3yYgFy0934a93W5GFn09rySgr4YgFyj9rWkX3W3
	tr4DZa4DWw1DZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjKZXUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hA+jmsnldBNbQAA3n

In xgbe_rx_poll(), when a received packet's last descriptor reports a
frame error (packet->errors != 0 while local error == 0) and also has
CONTEXT_NEXT set (CDA=1, when RX hardware timestamping is enabled), the
error-drain check "if ((!last || context_next) && error)" does not
trigger.

As a result, xgbe_rx_poll() frees skb without clearing it and jumps
directly to next_packet without consuming the trailing timestamp context
descriptor:

- If NAPI budget remains, the next iteration zeroes packet and parses
  the orphan context descriptor as the start of the next valid frame,
  attaching the dropped frame's hardware timestamp to it.
- If NAPI budget is exhausted on that iteration, the post-loop check
  "if (received && (!last || context_next))" saves the freed skb pointer
  into rdata->state.skb with state.error = 0, causing a double free of
  skb and double budget accounting on the next poll.

Unify error draining and skb cleanup so that whenever error or
packet->errors is set, skb is freed and cleared to NULL, error is set
to 1, and execution continues draining at read_again while !last or
context_next is set.  On the last-descriptor packet->errors path, any
trailing timestamp context descriptor is consumed in the same poll or
parked safely with state.skb = NULL and state.error = 1 across poll
boundaries; earlier local-error paths likewise preserve state.error = 1
and free skb at most once as draining continues.

Fixes: 23e4eef7cf56 ("amd-xgbe: Add hardware timestamp support")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real AMD XGBE hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-kernel RX-poll selftest driving
xgbe_rx_poll() and xgbe_dev_read() with synthetic descriptors:
unpatched reproduced both orphan timestamp bleed onto the next valid
frame and a KASAN slab-use-after-free in consume_skb() across a
budget=1 poll boundary; v3 passed all error/drain/timestamp cases with
zero KASAN or lockdep reports.

v2 -> v3:
- Unify error and packet->errors handling in xgbe_rx_poll() so skb is
  cleared to NULL, error is set to 1, and trailing timestamp context
  descriptors (CDA=1, enabled with RX hardware timestamping) are always
  drained instead of leaking into the next frame or double-freeing skb
  across poll boundaries (reported by Sashiko AI review).
- Move discovery/testing status and changelog notes below the --- line,
  and replace v1's inaccurate QEMU KASAN note with the actual synthetic
  RX-poll selftest details above.

v1: https://lore.kernel.org/r/20261212040149.44311-1-zihengw03@163.com
v2: https://lore.kernel.org/r/20261214132926.228160-1-zihengw03@163.com
 drivers/net/ethernet/amd/xgbe/xgbe-drv.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
index 2d6d00e36..482dd51c7 100644
--- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
+++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
@@ -2327,12 +2327,12 @@ static int xgbe_rx_poll(struct xgbe_channel *channel, int budget)
 					 RX_PACKET_ATTRIBUTES,
 					 CONTEXT);
 
-		/* Earlier error, just drain the remaining data */
-		if ((!last || context_next) && error)
-			goto read_again;
-
 		if (error || packet->errors) {
 			dev_kfree_skb(skb);
+			skb = NULL;
+			error = 1;
+			if (!last || context_next)
+				goto read_again;
 			goto next_packet;
 		}
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

