Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797086480;
	b=SY8fYL6TlcVQ+DghundaDLX5P3uESGxiypHSKHNPeU6CEbRNu3AIZFnEg/Q9zCYFi22X
	 E+B4TKeTseAd4WRPnfd03zvKvUIgKkXtcx4wzBEGeS/ULbds7ysb7r1sJ0aO72sdeszEF
	 LbnMWvjcAYZinNqzlJg4795wbjZ3uMfB0uK85rzVivnYkxx7o12ee9K5ysbAJ0Fi7DdrG
	 +teuLmqNm0CO7B9O2Vej0FWZTy3o493ewj4wVlu6cjPLbf9ecLgXsZogY7SGI7XwXJpqM
	 sT8oziOZ2MwB84oeX3hmOkBSP2iSYeWc36qoKFmLgHyoJ+2cpkAIOb3DI0srFAoFxXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YP1uA3NZBS7SyTaiMgm2z7SRq37HhPUF7TJxkJyIyfQ=;
	b=xj3DPKH2whjQbtSQUo6WzyE+vOE8jv4GH3iRRXgGdX5rgMASZP9bRoYei9lL5mys6790
	 6Mza/YZ5V7cqx25bGn1tcUhKdhieUJ4DwECICpx4dEHmNnAndbdQBQYrQqfc8e6E73LbU
	 4tMkLex0jcJX7fCWUN1HrywTAeBNoyakm8HF2ZkHvvXLkIR1a/vTgF15rdyb3As1OCOi2
	 h62jLN/mA1UVqKXl/C4yKTNPFKxDnL2s2btzwJCTHFt2NpyiGOtnRF+DPEEI41sQiQjVF
	 30qMxZ8rln6NYnaqFjJqCuVpxiHyWBQY7kT70vD8Qxqgvbxz1V+3ACdpD3wUHBWknmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtH9VdeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BEA606A699;
	Sat, 12 Dec 2026 14:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtH9VdeY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086480;
	b=u5LDDwBRj4FZILFraesy8SljKphlPdInEi3vZGple9PXmXTXsSr6UJ4wRHTXfoGr1sF6
	 2b+MpKVvFmrTZtJZePdFp1OvuDhguFI9UTL4UNq4TXNmiOX+nLKuu829eAEvhin8HOGc3
	 YsVd7WLrZEneCqpoKP6GXikbx8/woRQZCFPRz149E1/5Ol3MAvhB9QLzYTYwasv7eyj68
	 DBQhkPKZlxVyFwq7LvKkRgETR3Sh7zNIzoaYXpK5eg8jDz/k5Qwqynbz9emnXxBQpQ4VT
	 wrKme98jTFuiztAPvoohOTiHBcl8IHiXUMjX63zXF0WD9cugGIk7+VAVgkyYC/CbcDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YP1uA3NZBS7SyTaiMgm2z7SRq37HhPUF7TJxkJyIyfQ=;
	b=sF9us9aHF7TJWToa/aua5PzZKwTHEBPYAa/omZk2uQKm0TN7VG8vNQaCyigxnk1ASLjU
	 2U3VhZxB0SaFa7jROxEpLll9QD43WRejVR69TliFuFd1Mcq+ggbL6ZlvT8H2XHkSYhmlx
	 2DPEBuhd9eT1kjAJNX07IWwblW7ZlPsG6zYqM9gUfhGiVyjr3AZ3vDeFmd/ss+9rA82Hl
	 zBGFqrOF92YqmQPMcgn1XoEsbrWrjD0CaGicA6o2s2Um4pmvToc8KfWyJS2MYAlTFnNLu
	 hWxxLpqQn0aq05BhqGvqY20zA7qSWs43qgYUw6rO+qlkldxXI7mOkvHJUrrRjkkikIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1981F01567;
	Sat, 12 Dec 2026 14:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086480;
	bh=YP1uA3NZBS7SyTaiMgm2z7SRq37HhPUF7TJxkJyIyfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CtH9VdeYWpLF3cbrx6c3MtgCXmzYbnYHCtL0C5TLmzlgT1IXou0KwkvhnHOz5jlDU
	 vL8tc/kXJoqrCQAQNw+9bNOfBKzDXhzidxR9IKWzxEcSBoQzv2LmMP9u0zxjtLNxk3
	 lEo9gBRpaT1tC7p0AS0GFPy+suii3VxH9UXSkPJage3m0fTZ4aPaQviUOELbHjLus+
	 hkMWTzoCPf2bWfCAOwOqc6cfuULlY4Xvrfq5blFxAEMWypm/sXn1TuAJqwN6178jAR
	 n8jUn0gTtYF09F6azJFzjJPb1je5cTrnXfH7Y6xTSWp+lYI/pcrXAr4gnCpsCUwYFG
	 31+RbayB6sXKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A933652F29;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 23:41:20 +0900
Subject: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
In-Reply-To: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797086475; l=1664;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=mkBNBHMwG9WR9oPjOOxY8ztbSJ7e6aHYHyW1bESJsEA=;
 b=tw1m0Yo29RtAts2+l4eedykKib2ODiIGL44LrLWp/2+K6NaD5eo8I+RgdCEmLT3FOekbRnEkw
 W3H24Z5x+BRDgF/82WDSiraf3k5UUrPi4Rl7FKUapm7QR3Q08fIYRq8
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com
Content-Transfer-Encoding: 7bit

From: Jing Lin <kayano050408@gmail.com>

gadgetfs_setup() receives the setup packet as const, but clamps an
oversized control-IN request by casting away the constness and writing
the truncated length back into the caller's wLength field.

The setup() callback has no business modifying the setup packet, and
ctrl->wLength is only used afterwards when initializing event->u.setup.
Store the clamped w_length into event->u.setup.wLength directly instead.

Suggested-by: Alan Stern <stern@rowland.harvard.edu>
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index e0657b395..54de44388 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1664,10 +1664,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
 
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
-			/* Cast away the const, we are going to overwrite on purpose. */
-			__le16 *temp = (__le16 *)&ctrl->wLength;
-
-			*temp = cpu_to_le16(RBUF_SIZE);
 			w_length = RBUF_SIZE;
 		} else {
 			return value;
@@ -1823,6 +1819,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
 			/* state changes when reader collects event */
 			event = next_event (dev, GADGETFS_SETUP);
 			event->u.setup = *ctrl;
+			/* Report the length we can actually handle */
+			event->u.setup.wLength = cpu_to_le16(w_length);
 			ep0_readable (dev);
 			/*
 			 * Return USB_GADGET_DELAYED_STATUS as a workaround to

-- 
Git-155)


