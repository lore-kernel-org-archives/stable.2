Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732435;
	b=vQWTpXuGv7TTbA8oFTx26uQO3KihdBhdCkEDX/OaEBri4F13D5sL/3YWD/TVGXI8espU
	 7FKu8GcqmiWrmjRC5r+FF0iw2hYkXj9RysfDA0r56iJWN1Emsc1+Ls8msFIN0PN2Wytmj
	 ryoaBo0bpDJmyfgXvT16Wr8WpX0QUZ336GnEYMV8WEsbkoYMLWzNasUcJwT8NxUkgJtGc
	 JpEd1Gblr0Vc3dHHeeALOWZSMHPi3mpQzomgHrZoNPZiDVp2mnnYqHtiG+unc3cRdGcFH
	 DohFiCz1ibsA1+dLc38ee158jc0r3pywxXjBrNT+QPM6JoKZQXHJIsFsx/WdAIiV9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732435;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=0qI0lg+6yT1InLou+XocS/Cd8WZYqwu0wOWwKkc5CGI=;
	b=O4tZKcfDd3KssXJ4N3J4akC7/PE8Uq6+3YZq+1Zhis/4xOnacJyNIr1EbxRXnk1kKnbL
	 fJlaqCxD2iKe0eYXDRa0G4ay7sKBYnZ32r7xj9rl3nwJtgP2i3rWyMcOxxRoYDjmyxx3y
	 BxDUJn8Uqo4CsYgf7fFvcoAsdIGxeI04i92vSdS1KSxeoPxE0hGg09TqOfAL5KAUgliyI
	 wwGjBb/sJxiNdA+/55l0FrZjfnB5vPrS64r/V1x0LF/LsiZba7hElKfXfo82J0N0vVPxV
	 H37K5Z8VbzTcjoNWJOnHj8sJqssgowEkwrbgzbx1E6qHuT00OkByDpv5nw8wbgIwj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bWLt+gMj;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F93606A31D;
	Tue,  8 Dec 2026 12:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bWLt+gMj
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029da6b4;
	Tue, 8 Dec 2026 20:20:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH net] net: wan: pc300too: request irq after the ports are set
 up
Message-Id: <AF615ABC-67A9-4961-AE7D-53EA4BC02465@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:20:18 +0800
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Krzysztof Halasa <khc@pm.waw.pl>,
 netdev@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25599241203a1kunm30fe77171644f0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEhOVkofGk5KS05CHRgeQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bWLt+gMjsxL7AAW1hQSqeZLf6Df3ASysJ7k0is70UxolwKGXwlscdP3XNJ1P22ql9ZRnFyjPbHQYOrQ+ng8xtcjLHFUxTk9RlnyBUY3vHGJzrcgh9ItLxayiQKG1/AnUYqesrALoiHO+mVtpUeQrPU7YtWExg8ohA1Ehr7IPEGM=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=0qI0lg+6yT1InLou+XocS/Cd8WZYqwu0wOWwKkc5CGI=;
	h=date:mime-version:subject:message-id:from;

pc300_pci_init_one() requests the shared interrupt line before the ports
are initialized: request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pc300",
card) is at drivers/net/wan/pc300too.c:414, while
spin_lock_init(&port->lock) is at :435 and port->card =3D card at :444
inside the port loop that starts at :428 (master 292ac9b693fa).  card
comes from kzalloc (:303), so port->card is still NULL in this window.

request_irq() queues the handler and starts the line before it returns
(request_threaded_irq() at kernel/irq/manage.c:2137 calls __setup_irq()
(:2197), which runs irq_startup() at :1773), so sca_intr()
(drivers/net/wan/hd64572.c:339) can run at any moment.  When ISR0
reports bits for a port (:347), disable_intr() (:69) evaluates
sca_inl(IER0, port->card) (:71): the load of card->scabase, which sits
at offset 0x10 in card_t (drivers/net/wan/pc300too.c:89), dereferences
the NULL port->card.

Trace from a v7.3 KASAN test kernel with an unmodified pc300too module.
The interrupt arrived on CPU 1 while the probe thread was held for 1.5 s
right after request_threaded_irq() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in sca_intr+0x8a/0x120 [pc300too]
 Read of size 8 at addr 0000000000000010 by task init.sh/77
 CPU: 1 UID: 0 PID: 77 Comm: init.sh Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  sca_intr+0x8a/0x120 [pc300too]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100
  handle_irq_desc+0x60/0x80
  irq_work_single+0x94/0x110
  irq_work_run_list+0x46/0x60
  irq_work_run+0x18/0x30
  __sysvec_irq_work+0x51/0x210
  sysvec_irq_work+0x6b/0x80
  </IRQ>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI
 Kernel panic - not syncing: Fatal exception in interrupt

On a kernel without KASAN the same load faults in sca_intr(); the Oops
happens in interrupt context, so the kernel panics.

Request the interrupt after the port loop, so that sca_intr() always
finds initialized ports.  card->irq is stored only once request_irq()
has succeeded, and dev->irq now reads pdev->irq directly.  The failure
paths follow the new order: if request_irq() fails, the card pointers
the loop stored are cleared and pc300_pci_remove_one() releases the
mappings; if register_hdlc_device() fails, the failed port and the ports
after it, which were never registered, are cleared, and
pc300_pci_remove_one() unregisters the ports that were registered and
frees the interrupt.

Found by a static analysis of probe() ordering in network drivers.

Fixes: 7517c1b78759 ("PC300too alternative WAN driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wan/pc300too.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
pc300too module built from an unmodified v7.3 source: a test-only stub
module fakes the PCI device (MMIO on reserved memory, a virtual shared
IRQ) and fires the interrupt while the probe thread is held for 1.5 s
right after request_threaded_irq() by a kretprobe test module; this
produced the report above in 5/5 runs. With this patch applied the same
test gave no report and both hdlc ports registered normally in 2/2 runs;
the negative-control module was built from an earlier copy of this patch
whose only difference is two explanatory comments.  checkpatch --strict
is clean. The probe order is the same on master 292ac9b693fa, where the
patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/wan/pc300too.c b/drivers/net/wan/pc300too.c
index a91564e..131be70 100644
--- a/drivers/net/wan/pc300too.c
+++ b/drivers/net/wan/pc300too.c
@@ -410,14 +410,6 @@ static int pc300_pci_init_one(struct pci_dev *pdev,
 	/* Enable interrupts on the PCI bridge, LINTi1 active low */
 	writew(0x0041, &card->plxbase->intr_ctrl_stat);
=20
-	/* Allocate IRQ */
-	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pc300", =
card)) {
-		pr_warn("could not allocate IRQ%d\n", pdev->irq);
-		pc300_pci_remove_one(pdev);
-		return -EBUSY;
-	}
-	card->irq =3D pdev->irq;
-
 	sca_init(card, 0);
=20
 	// COTE not set - allows better TX DMA settings
@@ -433,7 +425,7 @@ static int pc300_pci_init_one(struct pci_dev *pdev,
 		port->chan =3D i;
=20
 		spin_lock_init(&port->lock);
-		dev->irq =3D card->irq;
+		dev->irq =3D pdev->irq;
 		dev->mem_start =3D ramphys;
 		dev->mem_end =3D ramphys + ramsize - 1;
 		dev->tx_queue_len =3D 50;
@@ -448,9 +440,25 @@ static int pc300_pci_init_one(struct pci_dev *pdev,
 			port->iface =3D IF_IFACE_V35;
=20
 		sca_init_port(port);
+	}
+
+	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pc300", =
card)) {
+		pr_warn("could not allocate IRQ%d\n", pdev->irq);
+		for (i =3D 0; i < card->n_ports; i++)
+			card->ports[i].card =3D NULL;
+		pc300_pci_remove_one(pdev);
+		return -EBUSY;
+	}
+	card->irq =3D pdev->irq;
+
+	for (i =3D 0; i < card->n_ports; i++) {
+		port_t *port =3D &card->ports[i];
+		struct net_device *dev =3D port->netdev;
+
 		if (register_hdlc_device(dev)) {
 			pr_err("unable to register hdlc device\n");
-			port->card =3D NULL;
+			for (int j =3D i; j < card->n_ports; j++)
+				card->ports[j].card =3D NULL;
 			pc300_pci_remove_one(pdev);
 			return -ENOBUFS;
 		}

