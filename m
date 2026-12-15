Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340904;
	b=oLEdtJOXyVECMwLeHkuw1okje5rCGyA1L2R+MXHU81bz4ead3K1YhGXT+Sz3kJu7gSa/
	 /oE+WBOmgYVpVVqizIClII/cF7ZIaIkCIuxIAT/0advFV6QKUSYgDEzTil8l4m6y4+E4O
	 r0X6F3Jirq3jaWVdNvWI2CcY+TacpJVadG3oDElO9WaRchqu3rNIBdHwLNTXBcBkgQ9sI
	 YCOZzpARHaBWZQEds4f/lrCHZVRO3geYbmnveLqqGQc6/WOdq+9I9MqvVZxh1e+4zEhGa
	 BD5p6AsPMlZK9VkR0IbHDum9y6BoqFCp2pIzjwi1JusIwpnlYI35UXWM47vvRC1E5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340904;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ofJSfJou4cVCBk1QSEWOTfnPcU5TBvxfrzJQ7frJlOg=;
	b=XcWx8cScKj7M9P1oGsL5eeUgAJUM2PU8dkVAh4I0sJqg+Tp6hnrjoUERNgJz0ex+iqZ0
	 GbvvfbC0Ud2ZzqHumUV9Lu+PBAWz6BMrtFhvfyCOdROD+uh5lvpuHEW1es8ZHGZeq6dKZ
	 Cr76ZiXK8e/W40XE97PqNDlaKiSxBitBVlHn9n1qJz9mcBbpiLGrK1pFrnP01laVltmj7
	 SSJ/CoNk7LQTTwQMCAKCgXRnjDMup366VnH2To89xqCuNzZ16CXoxAMXAJ+VlJVbmQYc0
	 pKUp5D7x7gMmHgJYuo9+1peFN3LbzXxn3ghgIR/hwAw8+pZMBQWKmZjxPpSlq0FOd5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wckISele;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E01E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wckISele
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001241F00936;
	Tue, 15 Dec 2026 13:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340904;
	bh=ofJSfJou4cVCBk1QSEWOTfnPcU5TBvxfrzJQ7frJlOg=;
	h=Subject:To:Cc:From:Date;
	b=wckISeletRAuXeyn3iXGK6fXuNtxveLhcgJbmmAXfNqOwuLtWMLmB90uoriGTmkpx
	 JCXXpdR96qUIe2yN+5nv25c7iLxQ+phHq4pXx0t3Hph+YirWRXkGrYD0QdxFJhEq27
	 q96MKLJ+AydLa7RHVLEiBAg0UX7g0aKP5jaN7tWc=
Subject: FAILED: patch "[PATCH] can: gs_usb: gs_can_start_xmit(): don't leak uninitialized" failed to apply to 6.1-stable tree
To: mkl@pengutronix.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:14:10 +0100
Message-ID: <2026121510-wound-bauble-bf85@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 4dfaa1160683505334c7c1ea5959099679d7dc42
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-wound-bauble-bf85@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4dfaa1160683505334c7c1ea5959099679d7dc42 Mon Sep 17 00:00:00 2001
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Sun, 25 Oct 2026 14:20:22 +0100
Subject: [PATCH] can: gs_usb: gs_can_start_xmit(): don't leak uninitialized
 memory over USB

The driver allocates the transmission buffer using kmalloc(), which means
the memory remains uninitialized. Then various headers are filled and, but
only the actual CAN frame data payload (of length cfd->len or cf->len) is
copied into the buffer, leaving the remaining buffer uninitialized.

Fix this information leak, allocate the buffer with kzalloc().

Closes: https://sashiko.dev/#/bug/linux-0a8c0e8a-c623-426a-8db3-f55111f6cd84
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 3b9b2f104d86..15f28833f2de 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -861,7 +861,7 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 	if (!urb)
 		goto nomem_urb;
 
-	hf = kmalloc(dev->hf_size_tx, GFP_ATOMIC);
+	hf = kzalloc(dev->hf_size_tx, GFP_ATOMIC);
 	if (!hf)
 		goto nomem_hf;
 

