Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431483;
	b=iBPg1eqpZdGfRklEarWCS90JKfLxoOoiZoPMMXxWJ6v5EJ0qvSUoU6Q88AXvI8ldH9+b
	 8mxJC7b944P+36+U1qm2x/RMZ9teVeqOQbknJkZ7Yy8ffjlddskbeTpWM3xqID5CyW+EA
	 i98l8H/c4MnPEYmilgpm+3n4E9zL/8A0GyZgz1xCHmnJgodXdYR9fAs5E8ZYP87Kg8PdH
	 Qc2Wais4cNIck1rb6wSXgzUHap+eGQS0KZpF+6joO6dzfjdj8prX9oa0yG1VNQZDahyZ3
	 HIbgCAAy5E8QGK2IW+OrxTQFCsXeztsO0rI0T5mF8A2GnfjyboyrLodhP+N4eHKLA6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SaKZK3vruQATcNmVQT6meWi22qnUi6QPDnTIjc6Y2k=;
	b=lccAqTeZCHwsTOAX6aqpF3GQD1C4RcZ0Zg7H65WNGH71FD1hfcFlg0lL+SfOBUGs6vSg
	 mkf0LAZ79bS+lgIasyghyKFvWPo9HZztKCu8tKoDdZ2EXQfLOdkmOOV9uK6VSLtx0sMd6
	 6uznZFwKLsdI2UAUasGEh9DorzdZoW0yNZaoqbPtR501QG1PO0q5R5ALncrE002N8AKW7
	 k9jSIoKTDENSI9djTL5KEP7vZcQtiReRbjUghJij3KBx2mxXLNrWSqH8JeDVo47c53t34
	 9CncjbxFJxBtewl8Ww/14E8jbruaTL/+Fi4Az5zkm8olqiWZdVijUiQE4n3aVe7pJDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpWuUYds;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD9A606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD9A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CpWuUYds
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1128281b3a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431483; x=1798036283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SaKZK3vruQATcNmVQT6meWi22qnUi6QPDnTIjc6Y2k=;
        b=CpWuUYdsI7H0tB3Hjxp5OYrhrP2BlUz5d/18q1zsKU0toj0CRVvOcxjzWirLkDp+JZ
         ceDUnHoOKbRwCBLFWd90Z3KS5It1JsCH5cwDg9Lp/eFldPv+dLMifH7gcS043d6nsWjn
         usiwdNf10opQU9vmpQikRyvY1DmkPGgz22v96yN9QSJMxnaZtix7jOGVQqCfpOz6H6ML
         6rVTjOMatnycTXKyLs9bJxdJSdBFhTu2E84wLY7CTPdMFVzKjyEsq5CwnSWx3kzBVVPg
         yOXDKcuE4LpoxTIfWPSfkeVdvmnluwi/++WJu72lYsmpJQvnGDRxeFW75h2MToQFmNyV
         Yjlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431483; x=1798036283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SaKZK3vruQATcNmVQT6meWi22qnUi6QPDnTIjc6Y2k=;
        b=A8PxzOSJ+l6/4ePtvfT0FeZnuAi6XBi2hoOTdCfC1mZWO/wg0a6ESffCsUCUHA91h1
         LyW7mzOJvOV7BqXa5UgmsqaGH73etDqIbX2MHBbtlLXLYA1s5SPcOnz5BmK0hs44+VKb
         kRXb1CVTK0I36YSojS2nknqOMCRDvx7EB4oxvD5ztIPKs4xR3y6YwDQS1D5H1kPzFKBJ
         4IO9Yllx4Pgd4JnAt5SJ/AspLoWxPEoKJTI+k1CbP3DNrTHoocXT8eLAwEk14n810YEN
         em6d3Xr6/+M03GDWQ8bLQXhGXu0BaUq6etuLTNTg1fPTsIQlGPeRqj2qhpW/PMNTkyQZ
         ivvA==
X-Gm-Message-State: AB4q+uFuxC0TNKZ29bqUfdjeuJ5l5HOq/iP7waHyUQsjF9u1XReorasH
	vcsq50EdpaEAgfIJvlCRISZyE/pt8kEGFVVnyIGX9pPDHnZGDuDOgJrlC60EKQ==
X-Gm-Gg: AZFdTZfQof68UkShdM482iXrAcaM4N21yiBgfAkdbN0AvEaLGvcfC+VVaD8cSL6elue
	upUzhFV1Kb1OvhPCPBnUpwmZ7HR/c+2dDIxE2AF3qQvq7RMfEsuW9qZHZkeCmOdb4upi1hEFcGA
	ukTDubZLLcssolcn6AjX6l8D9HQxqxaz+0Esc5CBpYwY9A2K6Esi7MNGmrsU9BGJjFqBgmLgOVC
	It+PCGwFAIHB4EE3I8kcSFV36WcEhWymAh7NtvZE4ZzohHSXUzScHuQ3Cw73jG0KOJ3HQkWQgrB
	/Tbvixf9PPYZUE4D4m7rEZWYndrGawGIY1NmCtAgvuZHnqjmijZL7/sNTFPGQSvskhT4Cj1ohwN
	fgqCId2EI5uoaduKzIbC97Il9dj/OpLelJrcWTXeHkScwWCA01eVQ3lXQAIBiyjgalxjbrAjnGB
	SpXtSfX4WlTKnvnyG8fk2NjMLVJlO41ruxeqbORIPpxgGt5hEyaqBNiRVFd8MONlLLluLTb2RC0
	5LUKvWzru+IEZ/jzMDExZocDM01Jj/8kz5R5zXF08pHZZGcz8z1YT6RBOEC5DC9TGSrQ6+Hi+VB
	KessxIHyuwMneDT/vYj97/gfr/u4hig4h8LvVRaxo4eFAXVvNr0E/+UQ/TjvJHy57g==
X-Received: by 2002:a05:6a00:8d4:b0:8e2:a046:66d5 with SMTP id d2e1a72fcca58-8f08cc151e3mr2132012b3a.28.1797431482610;
        Wed, 16 Dec 2026 06:31:22 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:6782:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5633738b3a.19.2026.12.16.06.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:31:21 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12.y] gve: do not verify the XDP configuration on program or pool removal
Date: Wed, 16 Dec 2026 20:01:05 +0530
Message-ID: <20261216143105.3618921-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <2026121538-fantastic-secluding-0082@gregkh>
References: <2026121538-fantastic-secluding-0082@gregkh>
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

commit e6df06398b2c6f5ceff6c825bcf3b79794575af7 upstream.

gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
command, so the check also applies when a program is removed or an
AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
MTU can be raised past the XDP limit while a program is attached. From
then on every removal fails with -EOPNOTSUPP.

The core does not expect a removal to fail. With a netlink attach the
program cannot be removed until the MTU is lowered again:

  # ethtool -L eth0 rx 1 tx 1
  # ip link set dev eth0 mtu 1460
  # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
  # ip link set dev eth0 mtu 4000
  # ip link set dev eth0 xdp off
  Error: gve: XDP is not supported for mtu 4000.

With a bpf_link the release path ignores the error. The core warns and
drops its reference while the driver keeps running the program:

  WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#0: xdp-hold/1293

After that no program is listed on the device, but the driver still
runs it on received packets and it stays loaded.

Only run the check when a program is installed or a pool is enabled.
Installing at an unsupported MTU is still refused.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners") with reproduce.sh at the Link below, on an
unmodified kernel and without error injection; the output above is from
that kernel. The script runs the equivalent of the commands above with
its own XDP program, and the bpf_link case with a small loader. On the
patched kernel both removals succeed, there is no warning, the program
stops processing packets, and a new attach at MTU 4000 is still refused.
gve_xdp() and the check are shared by the two queue formats that support
XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
unmodified kernel fails in the same way and the patched kernel does not.
Unloading gve there with the program attached at MTU 4000 hits the
WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
warning on the patched kernel.

drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
was not run, it needs a second host.

The AF_XDP pool disable path was tested on a second n2-standard-4 VM
(GQI-QPL, network MTU 3000), because gve only enables a zero-copy
pool when one UMEM frame holds the device's maximum MTU. A zero-copy
socket was bound at MTU 1460 with no program attached, the MTU raised
to 3000 and the socket closed. The unmodified kernel logs:

  Failed to disable zero-copy!
  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CPU#3: kworker/3:1/64

After the warning the core frees the pool anyway, while gve still has
it DMA-mapped and, if a program is attached, its queues still point at
it. That last case was found by reading the code and not reproduced.

On the patched kernel the pool is disabled and there is no warning.
The same warning appears at an unchanged MTU when the queue counts are
raised while the pool is bound, which gve allows when no program is
attached; on the patched kernel it does not.

This bug was found and fixed with the help of an AI coding assistant
over an interactive session; it read the driver and the XDP core, and
ran the tests above.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format")
Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL format")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Link: https://patch.msgid.link/20261204062857.730993-2-amaan.cheval@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Amaan: Backport to 6.12.y: this tree does not have
  commit 091a3b6ff2b9 ("gve: Use extack to log xdp config verification
  errors"), so the check is still verify_xdp_configuration(dev) and takes
  no extack. The two added calls use that. ]
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 892bed5000a29..defa5942200f0 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1833,17 +1833,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = verify_xdp_configuration(dev);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = verify_xdp_configuration(dev);
+			if (err)
+				return err;
+		}
 		return gve_set_xdp(priv, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
-		if (xdp->xsk.pool)
-			return gve_xsk_pool_enable(dev, xdp->xsk.pool, xdp->xsk.queue_id);
-		else
+		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
+
+		err = verify_xdp_configuration(dev);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

