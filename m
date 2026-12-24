Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135453;
	b=WooQ8Xmn4IkACQ60WY6b1MBSGm2Bw2ORMZOJ0gCX/9yegj2jSTYCVqTiC99Lbu0Jx+Yu
	 4VG0OwLHwlLas8/k7A3tmzg8s3WUj20RuC7QkDX+3NGtpISYiNFsfO60Zwu5ndvw+z3/v
	 4HU5rnm+F5tHx/aYTV0KcxE4W3WI/VYjLiljOTN1lxTax3SIJWmnv6N1p3HeG4+cStVAs
	 Zw4VWOgBy8uEee7InDuMbi7YbZHCCPHCfEdiLtXLf4A4ac8HME2YOKUafXuplrQgpZvNf
	 XhkM2UlDhJ2XKERWfYaaw27OMOPbD1MxrbWGTWwkAqVh5iWmlTfv0bGjRfeNdvd2iTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135453;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4NCShBs+R9ajNEtPs+QP5sa3TePHClLtKjHoTG5qE8k=;
	b=ZTUGEtrpXs1iLqGh4NOPCvVn3oT0SB/A7W1SN2Bw3ut615OeneeqBlQEQoXAC5lEA8P7
	 2uEBdnWG2Plt0AL4YfKaJ9MktH2SfosS1y01vj4kGSfn1JmbZXtVNcUx1M1nyz39vvylF
	 H9Dgq/Z2Xbd4QyXokhm12LM+pVAv5PMgVjDTFlBgJQeabc0TtLevIFdRHiWAqvnNbX17O
	 JZew2OIUU+YlXuYshKQTS4Ep594eA5TwhIEiHnFtvePhlXDW53peTa6w/1fmth3KD29HG
	 22+e+7u3K+9ntT7kkwMhy2g2LmRNCG9fhexXqqNR2ufcSM0aLHbt6YLG6UGtviFf0bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Zvwo4i+Q;
	arc=none smtp.remote-ip=79.135.106.24
Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C5D606A324
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C5D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Zvwo4i+Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798135448; x=1798394648;
	bh=4NCShBs+R9ajNEtPs+QP5sa3TePHClLtKjHoTG5qE8k=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Zvwo4i+QRj5q/hRLeSkHtfdz9eOxTJ2OpphaUI7kscyXeEMf3/LGQLSoj0wU2WB9y
	 i+5vG0BL7TDGjZNI6LeWO2LPd7tYrue/koDuWNTQsAgG1lhBAwRGwERWVW8SvXVxQs
	 4QQgLpwYU3PNWRc3NKApbOZLQTQKAt7VWgl57tPVG27T9OeveAvSwWRMtoTYiI9E7M
	 FAv0SlPJMckYM3cQhvO4K2+09Q5umm7ngIMn2VWNUwxnV0QK7xPNnn8tndB2B/ksaT
	 1U5BiEq9ppU+GWNrXPLWdpAXcU7pNjK9YhJgIXcihhFLqSUiM4qsGIu0YB/diLX4iS
	 y4QXK2lVy5/Qg==
Date: Thu, 24 Dec 2026 18:04:02 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: [PATCH 6.6.y 2/2] Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer
Message-ID: <20261224180335.3999269-3-arsenova@a7snv.com>
In-Reply-To: <20261224180335.3999269-1-arsenova@a7snv.com>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org> <20261224180335.3999269-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 9be719135d3fc07c2153abec9c37eda8a973c105
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Michael McAllister <me@michaelmcallister.org>

commit 0b70f26a31f3ffd2e4fa3f29f23a0da86dcb1bf5 upstream.

Unregister frees hu->tx_skb before hci_unregister_dev() waits for an
in-flight HCI close or reset. That path can still flush the same frame,
causing a use-after-free or double free.

Unregister HCI first, before clearing protocol readiness and cancelling
write_work. Skip the HCI flush and close callbacks during unregister;
the transport teardown frees the frame and closes the protocol and port
once setup and HCI close have finished.

Flush controller TX after stopping UART work, before protocol and port
close, so previously accepted bytes are discarded rather than drained.

Fixes: 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in hci_uart=
_unregister_device()")
Cc: stable@vger.kernel.org
Signed-off-by: Michael McAllister <me@michaelmcallister.org>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ ee43bade37c4 and 62fd917f6d2d are not in this tree, they need
  disable_work(). Put the HCI_UNREGISTER check into hci_uart_flush() and
  hci_uart_close() as they are here. ]
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 drivers/bluetooth/hci_serdev.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serdev.=
c
index 33ccf87623ea..2289b56846d0 100644
--- a/drivers/bluetooth/hci_serdev.c
+++ b/drivers/bluetooth/hci_serdev.c
@@ -97,6 +97,9 @@ static int hci_uart_flush(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
 =09}
@@ -142,6 +145,9 @@ static int hci_uart_close(struct hci_dev *hdev)
=20
 =09BT_DBG("hdev %p", hdev);
=20
+=09if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
+=09=09return 0;
+
 =09if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
 =09=09return 0;
=20
@@ -400,6 +406,10 @@ void hci_uart_unregister_device(struct hci_uart *hu)
 =09/* Wait for init_ready to finish to prevent registration races */
 =09cancel_work_sync(&hu->init_ready);
=20
+=09/* Drain HCI setup before clearing protocol readiness. */
+=09if (test_bit(HCI_UART_REGISTERED, &hu->flags))
+=09=09hci_unregister_dev(hdev);
+
 =09proto_ready =3D test_bit(HCI_UART_PROTO_READY, &hu->flags);
 =09if (proto_ready) {
 =09=09/* Clear HCI_UART_PROTO_READY under the write lock so a
@@ -421,16 +431,16 @@ void hci_uart_unregister_device(struct hci_uart *hu)
 =09cancel_work_sync(&hu->write_work);
=20
 =09/* Free any partially transmitted frame left over by write_work now
-=09 * that the transmit path is fully quiesced. hci_uart_close() would
-=09 * skip hci_uart_flush() because HCI_UART_PROTO_READY is cleared.
+=09 * that the transmit path is fully quiesced. The HCI close and flush
+=09 * callbacks leave transport teardown to us during unregister.
 =09 */
 =09if (hu->tx_skb) {
 =09=09kfree_skb(hu->tx_skb);
 =09=09hu->tx_skb =3D NULL;
 =09}
=20
-=09if (test_bit(HCI_UART_REGISTERED, &hu->flags))
-=09=09hci_unregister_dev(hdev);
+=09if (proto_ready)
+=09=09serdev_device_write_flush(hu->serdev);
=20
 =09/* Close the protocol before freeing hdev (intrinsically purges queues)=
.
 =09 * Some protocol close handlers (e.g. qca_close) may still access the
--=20
2.98.0


