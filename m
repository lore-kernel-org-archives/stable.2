Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364416;
	b=ObNsYZBiGjWY94NSQOMg+P0a1QnPOrP52oSZgYtVOVA90kN/XpJaUDuIG4QYU5Yq4pAe
	 eFd1fNgg7wOkhdh8KvmGaLBtz/kqoBzpj3BuVYRTFx3j4p+byAEYQmJKp1cBLaRRJwUph
	 4jp5bkXedlN1sPOGQJbEhN6OQxWxrL9rbKXQWBmFBDNShbD+aBms+qRkd3tOYsggJfDEt
	 48u5aKN+Ak6JFYfeSBFqf3RwFjdcK0AQoXND6UJMw5S6tnAH6zOVdY5pkx+S/JEbQW+3t
	 KQzKVUXEp4ZNXMnJv1PEywSVXI6pgjMr/yXC/WlYZaNG3Cy1178o6KDmjdYGy2aUj1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364416;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+4s3pt9ACZoso/hBMsmm6DPLDdIjIf20LQ5jBs2+XlE=;
	b=vn8OzEPq6hJpBCOihzaM+1sANhYuVWx8EA7UcOv6SQ+nN5rrAY5DGcxs5oXul8fCvFN0
	 7lvJAnCqEkpnGZ+xMo6tcnltNztOTgkx0uevGJpeBaBQhPqiOhL3sPWAhlAFN1HcPbgDV
	 MMUARgNJ8jMawFi8GD9YhkSmz6ZLzlVkS7XYpRGFO61LF5q+qlns+wY7/9678oBa7C2CI
	 yb99JgwjuCALfDQu8HgeOAhWcvRXU1VMeuzzLbqlQK9JvXoS+ec+zE7AGP6z3oOJuSxWZ
	 VTfFav9KlmpO4DvLJQ2MZqy87o1kGuLY2BWFF+LF8cQrgzKT5CS/+TFIKZ9AOd4EgSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PslaPU1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2BB60A2628;
	Fri,  4 Dec 2026 06:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PslaPU1i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796364416;
	b=TZS5JlmcGofPvhkW4md5EEjqX/b9XX34B6omt4pY2gRiOjqvxv/AcLhKagyNpW3kRd5p
	 KKeLmg1wnCBd/K2yrEemHp0vs7WaZ7lTBlM7k5yY9o4u2PHOeIqeApu2Wu+Xpq38Pt2qH
	 sFgGJX232rTUkWPdOjzfpNHYmwdMz07PFW2hVJWxeTti5rHJ9IHjXlxz8KuOq7udu5Exx
	 gdMf7qRRrhQfa4eproz9gguaNqt+5XFSj3FOg3SZf6NrHKE3IQeSpi56BJ2H+0t596c6p
	 j2UyB8Sye0g+kwKm503R74H07lFOlbEbOR3o2jDEVlMPSv4u/d2RjLTkMt6ZTOb0SPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796364416;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+4s3pt9ACZoso/hBMsmm6DPLDdIjIf20LQ5jBs2+XlE=;
	b=SV7zj51jtNl5MUzqNIofaJYzdZvob3eQVK1nsqv6+i0qmFHGEmzkpfxSmHjLGRi5685V
	 fyeVzfKFIe+dV6yJYB22id9j9tvl2c3OJe4uip5XRDyiV9BZdDfwMkpNotk6fX7x54ZKa
	 da2ZoJXCbMC3TU8YJKM3SagS8wL5/1kdL8NE7rruQnfmWnAk67nZaJixHgJ11W2WJ5U0o
	 1F+4zWW1ucUXNZZgpG+vukwOd4dbShF1pvpWvW2a6qp0tgcghGwc1xq7GNGW6eVl+rIhE
	 Bij+d1mD3Uh9QLOqNhfzA5Nkc/BRs8Vr6/fPVDPWNjQZBKyFLDG7HVIdi/cgUman32w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F7471F0093B;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364416;
	bh=+4s3pt9ACZoso/hBMsmm6DPLDdIjIf20LQ5jBs2+XlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=PslaPU1i5XRJJz1+pg3ll+NIXuDENBKCEDCuwc/lyH4Snp6KicrfbcrLBaTshiDsV
	 /2Ncpj13jGVJl+/lYd1W7uxUXsGIzYQ2bA0/c3Bu2pL1DR6d6e0iZywUZ/y+z/jwlO
	 tzIrb3tl6tk/3vsFHdeH9HcYl80U/PyBXJSjbofU5r+RlMacxHt69nqdT0SirDzzV7
	 AvPJ2OymugOnzoAYlkq9b61YXfYAyZ1EMj0zRHUmGLYCUIHKNj2RuP5+8k1SXmld9v
	 nbOY8pEYY5ZNBlpQecn/MjAth8Q3oJR88TB8QW1rBsInbFS8dWjRucmmtbL8D2MoRu
	 0r8wHHc55IWJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 131AC4D941;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: rawsock: move nfc_deactivate_target() to
 rawsock_release()
Date: Fri, 04 Dec 2026 14:06:53 +0800
Message-ID: <20261204060651.488-3-luob87709@gmail.com>
In-Reply-To: <20261204060651.488-1-luob87709@gmail.com>
References: <20261204060651.488-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796364411; l=2950;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=3ASlwsbPeLroBZISxLIzkS3jxWc18CA3PAkUgoSTekc=;
 b=GP5VqGDrxKk7+QPebw+OBkJGvFtBShW6dODvHAUMWZUhM+jKtuHzbmh40DfDj5xc7doF1Jz4n
 0EA1E/7YYpGBvxPV6ORkGINCF/9GRC7/R8f2Ltw/YSzCAd6RT3X8SHp
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: "Bin Luo (University of Electronic Science and Technology of China)" <luob87709@gmail.com>

rawsock_destruct() currently calls nfc_deactivate_target(), which
acquires device_lock(&dev->dev) and, for NCI devices, invokes
nci_request(ndev, nci_rf_deactivate_req, ..., NCI_RF_DEACTIVATE_TIMEOUT)
to synchronously wait up to 30 seconds for an RF_DEACTIVATE_RSP/NTF
exchange processed on ndev->rx_wq.

When rawsock_release() drops its reference while an nfc_data_exchange()
is still in flight, rawsock_data_exchange_complete() drops the final
socket reference directly from ndev->rx_wq (inside nci_rx_work()).
That invokes rawsock_destruct() -> nfc_deactivate_target() ->
nci_request() on ndev->rx_wq itself, causing ndev->rx_wq to block for
the full 30-second NCI_RF_DEACTIVATE_TIMEOUT waiting on a response that
only ndev->rx_wq can process:

  nci: __nci_request: wait_for_completion_interruptible_timeout failed 0

Move nfc_deactivate_target() into rawsock_release() (process context,
after cancelling tx_work) so deactivation never runs inside sk_destruct
from an asynchronous completion context.  Keep nfc_put_device() in
rawsock_destruct() so the nfc_dev reference stays valid until any
in-flight completion drops its socket reference.

Discovered by AI-assisted code review and reproduced in QEMU KVM on an
unmodified kernel using /dev/virtual_nci without delay injection (an
AF_NFC SOCK_SEQPACKET socket sends one frame and closes concurrently
with the NCI data response).  Tested against the reproducer across
3 x 200 iterations in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) with zero
timeouts, and against tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: 23b7869c0fd0 ("NFC: add the NFC socket raw protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>
---
Changes in v2:
- Resend cleanly via b4 web relay (v1 patch was line-wrapped by Gmail)
  and include both dependent rawsock patches as a threaded series.

 net/nfc/rawsock.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index 291f509..e2a9a2b 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -78,6 +78,10 @@ static int rawsock_release(struct socket *sock)
 		__rawsock_write_queue_purge(sk);
 		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
+
+		nfc_deactivate_target(nfc_rawsock(sk)->dev,
+				      nfc_rawsock(sk)->target_idx,
+				      NFC_TARGET_MODE_IDLE);
 	}
 
 	sock_orphan(sk);
@@ -332,12 +336,8 @@ static void rawsock_destruct(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);
 
-	if (sk->sk_state == TCP_ESTABLISHED) {
-		nfc_deactivate_target(nfc_rawsock(sk)->dev,
-				      nfc_rawsock(sk)->target_idx,
-				      NFC_TARGET_MODE_IDLE);
+	if (sk->sk_state == TCP_ESTABLISHED)
 		nfc_put_device(nfc_rawsock(sk)->dev);
-	}
 
 	skb_queue_purge(&sk->sk_receive_queue);
 
-- 
2.43.0



