Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348254;
	b=0YKUP8Cy2vA+k07lwte7z0IVy1vWw4/R/x6cGFDBpBj/voujBgpCL2rAQx1CBY4pQHF4
	 2F4kHBdAFIQ2T/2yP+Gep/GsRoPdLebKLGDHH8UZZHnWxMZ4XHHLqLARxwsVxW1BmA2Wj
	 udTxIQdquffGdA/RqMqGk5wJ0lRIwdIE+BmUpG0hZfphTuKZD4B3VzYSQMiEw1N/6RzZF
	 izacITp+qkg+yXrt6aSmxD4px1jIargYjGyRUusG2EB9LQeEVfX5YWo0LWhPtGd7W0K+B
	 +dhr4NKooigX+Jqt5nAVRBKXk71XZZOdyVB75XAH6g/xxQlzrSsFSuYuc8tay770ctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348254;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0HK3f2NQk9u0KIXrTRV47h1M9vL6BeMEA74J+s5hz0E=;
	b=MA/WR0fb5hVGZXuOdXoIhaK11oNp1brPDPhuX/SpxUMgeV0ioZoPtXNHI0fh6mFpi3+N
	 +KFo6QEBfesFBpMEhlpFao4T6UP4IskaaaMKAqk07XNTmUxfGP0HVW+uK44nA0Cl4lRX1
	 1PziOwN58D3CMzdRoWHrvnKyE0XUsoNM5vzLaYYWb7eOQ0ouh4ncukwEGG0NKnxpMTTyu
	 WnmCA73Zu1nkSKkBsvYv9KYLp7soMeBfzpPHLLeoeL8shM5AvVqTsHPQ8VoDa5BBETvuF
	 2/b5/Uk3uhqsTYg2kE0FTLs8SMAxFbawRF4R4NMdjYcr0eTMizjYCYU8/ECd0ZY4RtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gpuYiIj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A0E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gpuYiIj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9893D1F00936;
	Tue, 15 Dec 2026 15:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797348254;
	bh=0HK3f2NQk9u0KIXrTRV47h1M9vL6BeMEA74J+s5hz0E=;
	h=Subject:To:Cc:From:Date;
	b=gpuYiIj3vGsV1h1f4tgF/wM3wrQnzp1j1bQNinrbxaGYZ3xZhcwB1ehdRxezJtv0Y
	 6d6NgA7bP/xyfF03dKkmPRtWL1vGe8NXy6vBRdqgdbO7BbhtCvysXBTXUZ3m5D3XIS
	 KfnzvwEZoHZP2w3ruo5m3YjuEMNTRtFjHC58m/qo=
Subject: FAILED: patch "[PATCH] xhci: fix use-after-free for errors mid TD on empty halted" failed to apply to 6.12-stable tree
To: mathias.nyman@linux.intel.com,gregkh@linuxfoundation.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:19:33 +0100
Message-ID: <2026121533-pleading-covenant-5c35@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x a8e5706313d8bb3bce0aadd7ccf675cf16f8c34d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121533-pleading-covenant-5c35@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a8e5706313d8bb3bce0aadd7ccf675cf16f8c34d Mon Sep 17 00:00:00 2001
From: Mathias Nyman <mathias.nyman@linux.intel.com>
Date: Fri, 27 Nov 2026 14:17:54 +0200
Subject: [PATCH] xhci: fix use-after-free for errors mid TD on empty halted
 rings

If a TD with an error mid TD is followed by an event that doesn't point
to that TD, handle_tx_event() gives back the TD with xhci_dequeue_td().
If this was the last TD of the URB, the URB is given back and the TD,
part of the freed urb_priv, is freed with it.

If the TD list is then empty and the endpoint is halted, handle_tx_event()
jumps to check_endpoint_halted and passes the now dangling td pointer to
xhci_handle_halted_endpoint(), which adds it to the endpoint's cancelled
TD list. This causes a use-after-free and corrupts the cancelled TD list.

Set td to NULL after giving it back. xhci_handle_halted_endpoint()
handles a NULL td, and td is reassigned if there are more TDs on the
ring.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-2b321b4d-f99f-4acd-9590-8dd98a82ebb5
Fixes: f42a36bae064 ("usb: xhci: Fix handling errors mid TD followed by other errors")
Cc: stable@vger.kernel.org # 6.12+
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-10-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index fca23daf6add..7ccd89a4b995 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2891,6 +2891,7 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 	if (td && td->error_mid_td && !trb_in_td(td, ep_trb_dma)) {
 		xhci_dbg(xhci, "Missing TD completion event after mid TD error\n");
 		xhci_dequeue_td(xhci, td, ep_ring, td->status);
+		td = NULL;
 	}
 
 	if (list_empty(&ep_ring->td_list)) {

