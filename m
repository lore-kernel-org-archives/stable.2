Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382201;
	b=4SQv6W5AISbTUYz0ZZPKhPxF0GHrucj0KoL+cOhKreER2lHAReOhct22Pwg4Nv4g6CFT
	 IVbJq7lKKUargqTFb/VTpf5uLv5c8jyrc23HxiN9s7WUfH366Qtds0SmoEs1wcKmIj93P
	 1p+KS3wSzRe69yN1m2xKnhDvqcCk8WSUzDbi78NUz88gitp5cruD5tJZP5q5oNQfENtaW
	 h4pW/O61UNh9KToBMKnfCiCd6g5CRDfpuvOWs9RkL2QmAivWKLyzln5Mj2EGpL0w7dMzk
	 HIQSRqGNrx0KnRXiZL724M5P/E3QQ/7XNi6GxVf3yRc+ZD+I/Z6x56Q9xkVoek9Q02w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r+sAuGhtr+YDSRsp5l2sZABJpojEXXNlp9vva2sNvyE=;
	b=emNFyAwjmiwNYYdryDeNNAPmXTgalZz5RDEOkXFjH/BUOeD3tFbOFll8eQEiSO221l0U
	 Wn9XrTvG5706CjueSw6GYYZuOkjOg4BbCsbl0cRW2gsVCVyUU13imPFjX8ADFZNOUfIl4
	 a8y24ZjXdAZXm57IZF++w9D5Rqh5GnDD8ymZam/N+X1UmmGx4Xer4hjdGX59a3anYJiPo
	 HM0bKX7ArmLXwBS3Ft+ADqpEhe8FuK7Fe+5VQagVl5eV5USSj9hk9NxFbG0SJn9gsH2zE
	 FY5nDuN/xOxFFlS0bQi2J8pOakaHryXhf/H6620z0DiOJ+u2X0+JwtqRJXNS0inUIQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS6xmofS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B40606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS6xmofS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E581F01562;
	Wed, 16 Dec 2026 00:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382201;
	bh=r+sAuGhtr+YDSRsp5l2sZABJpojEXXNlp9vva2sNvyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PS6xmofSsNwHKc3M/c8l0NUTf1IXzwkx4Q9BtZUGH/rKi7r3U/rwyMKIEJPZ4f8K+
	 36Lx2X0LZM9utgb0eIejMiAnlpwLWXLFCt1qw66Hn9Df0Zp6j+ohzShxG7hRImsJsn
	 0aOh+8y95PZVkq1Ynutce1nP3N/PeiFLT6XwVRtFhrBeOncUTo6LpmhYlmZZbV1sfQ
	 PzCE7ssDmWXmEH0pkedglBiW3xLYCSZ4YZdLWI95iBz+CIPHiL+bnSWft/YAgc/M1i
	 z6G3RoEDXgWR2p1jDTDAeAXgkxcEtTgdtgXf69avi5EXR02ThWbNU11MaUoTBQLSZi
	 VzqKNGvBe53kA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] xhci: fix use-after-free for errors mid TD on empty halted rings
Date: Tue, 15 Dec 2026 19:49:59 -0500
Message-ID: <20261216004940.1188817-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121533-pleading-covenant-5c35@gregkh>
References: <2026121533-pleading-covenant-5c35@gregkh>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

[ Upstream commit a8e5706313d8bb3bce0aadd7ccf675cf16f8c34d ]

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
[ sashal: Applied the change after the existing inline dequeue sequence instead of after xhci_dequeue_td(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci-ring.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 732d77f4c633f..1f437f0eac5d2 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2888,6 +2888,7 @@ static int handle_tx_event(struct xhci_hcd *xhci,
 		ep_ring->deq_seg = td->last_trb_seg;
 		inc_deq(xhci, ep_ring);
 		xhci_td_cleanup(xhci, td, ep_ring, td->status);
+		td = NULL;
 	}
 
 	/* Missed TDs will be skipped on the next event */
-- 
2.53.0

