Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797086480;
	b=JTozsjEAAL5vscNPdsFMYusogHitNKPnjoLyuDuAO8f/sK5KW9pZs6NYJhsaYBbdKPkz
	 w5WFkNPcFp53zFcMbtN6zbw3eG+9wpBJ49PEn0uKvxTUaSh4z3+dsZObvt1okFxgt2X12
	 nzBPoatBryMbH4nGm0EW42MBN6qRG7uGzoe8MXEc5Z3DAR+NgB70tAtA+lxCujJP4uEgh
	 ZPnV2BAIPPoUn9N13dwuIAjOzbCPVV/Y1jevKbGw2+Y4tBPuYobcc5jIkjiky16R3SKcB
	 Uh52H2DlI91RUheg2AdNUxMBpPPIaK2QMm3ujtJgXO4Hat7Bx3q3odZu5ef6Hbx07sQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jQlAQJUpkLnL3FMUA9qEGnaXZj7oOaCiYNMHbosxHP0=;
	b=pdQ/Y2WeZybRfiTRyp7e0Rp8lZfTUjl5MkNj3XDa0p2sS2isfXeamOmMd8oWQLKdWWtg
	 u1Ucl2yQ3l9Nf+PHxLo+LXoxoIyfKaXz2dy6JWUY2vwNM3n2a608U+YLgXdqEWSaEIsU0
	 Ow6u6Y+TPFIIPTEqlDOLZRtyITTuIvxCrLDSj721lDa3WGvN03Y5Lw/kvUSSLzBz8dUsI
	 tmSVcibxe9AQQL1r4s0bd9zbIUL1Uk/BPyAydJtgateKm8p7zWpc1C0vnE6GwGNgcc4Co
	 k6IQP8tcjoA4oRpPYFV0Xne9LyUy79L60VEEv4v+nbjLx/UMaTWHkXsa9e9eV5VCITw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDoRieA9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93903606A68C;
	Sat, 12 Dec 2026 14:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDoRieA9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797086480;
	b=CGMRKhSLYNU7ChmdzWV/ylV+XxctBobZKsw2Eys12OL7iKl2Lw0bjWqnNdEor2GKMJi4
	 oCm9545L/szKMwCq3lqBvJuOSAK4trw7Yd41xblOpknss+qkftsidFZcN7t6BhhzFJtNB
	 U4ySlXGuvrAgr8tfjEOBvNhG0bDvJO/pAkxUXU+N1zhUee/zpHbxXKwv3HLUCFX5SOGim
	 aUUlGTBy2+dctRT7jiQ0TVvlG4j2N4B5KxSPLuwG/hL5G8Wsih5sWNmEZPKBlYDP14kE5
	 BbKxTCpsUdPhtTz8lqhCwL8v6F03FS+ERH0fjLwDJuPlMxlhFuVBSKYf5Udg4Z/ZCEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797086480;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jQlAQJUpkLnL3FMUA9qEGnaXZj7oOaCiYNMHbosxHP0=;
	b=IjfjVPRQd1oX/Zsi/NUuD0k55dlol8ejwUI0GT+UUjFbuxCuelPe01MScbcmnQEhRh0V
	 Xs2kJISCpWDaePI9eeA6/Tin9AK6T74ByKpaB72TQ8NzETd/iF/xmGXdmfTm1d9i92dfq
	 uC1se6wzEWWLXP1WBAOYwBVy9NoIBKU0RGoEcpBkPcxJo45n+WzgRTV3wi+BBqjAdHNlI
	 hix6Srzm8rh+gPpnZd/RS1qAsnEJlybWmKPruYhUG9D1T2ovhR0bqX3jQCiRCaN36GpFz
	 +PFayOthAR1u5Yc55/UmLkRzrqqXBQutonynCnF5D4CmcNmr3DIf1FJlP9nz48x4dRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1665B1F00936;
	Sat, 12 Dec 2026 14:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086480;
	bh=jQlAQJUpkLnL3FMUA9qEGnaXZj7oOaCiYNMHbosxHP0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aDoRieA9V0FJFIpQA9X57Xdk1lVeXAE/eVOxuUsrOZm8ap5sDXp/qsqyxkE8YxmDB
	 JXrP8mYQhKEEJ6kVdFo3VTQbB2lc4T3f1cIh2TiFWYWR0FO0fi3V7rPZYXssTDRNvU
	 JMLqU//KzLkFaAxkZcxGwSw8WyLp1D3dkzN7RHEMFICVzpQ5cI0ignfKKRrkvxOok2
	 wb8Up3k4/BZaS+ZWzTxJJOt+aT/slV7WlClIp3iVervBj65St1ixTd2Yg3v9gPbY1n
	 3/ISxTDiIt5YBs9uiII/7IVHH7NK0n0xoYFv2ggeV0Yw7fd0mCrwVx6V+dsGmb2xvT
	 c3smORjEKbP8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A13952F25;
	Sat, 12 Dec 2026 14:41:18 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 23:41:19 +0900
Subject: [PATCH v11 5/6] usb: gadget: gadgetfs: prevent ep0 event counter
 underflow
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
Message-Id: <20261212-gadgetfs-ep0-v11-5-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
In-Reply-To: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797086475; l=2359;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=LqV6ji0fRhUOZMmjpQo23t9HxGWWtcD0vqATmR3jZGg=;
 b=OGrJaGxRKBV/3JmKLBFGBz7ukdAR5IniMS82PMKcFX9XYk2UG076+8HncWSReiPpXz/G0I7aw
 QuG9FS8ci/CDFNnhB7SgE5Bh1d7Rg2/WyGm61r4bQtx8PB0vbm4VJqk
X-Developer-Key: i=kayano050408@gmail.com; a=ed25519;
 pk=DtAI52kU3F0sVbAiS4n+5b4UKMnVF398eKHlj3H9KBY=
X-Endpoint-Received: by B4 Relay for
 kayano050408@gmail.com/20261106-gadgetfs-gmail with auth_id=1433
X-Original-From: Jing Lin <kayano050408@gmail.com>
Reply-To: kayano050408@gmail.com
Content-Transfer-Encoding: 7bit

From: Jing Lin <kayano050408@gmail.com>

ep0_read() snapshots dev->ev_next, drops dev->lock while copy_to_user()
runs directly from dev->event[], and subtracts the snapshot afterwards.
A concurrent disconnect, connect, setup, or another reader can reset,
deduplicate, or consume the queue in that window.  This races on
dev->event[], can drop newly arrived GADGETFS_SETUP events, and wraps
dev->ev_next if the queue shrinks below the snapshot.

Dequeue the events into a local buffer and update dev->ev_next before
dropping dev->lock for copy_to_user().

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Jing Lin <kayano050408@gmail.com>
---
 drivers/usb/gadget/legacy/inode.c | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index 11a15040e..e0657b395 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1278,6 +1278,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 scan:
 	/* return queued events right away */
 	if (dev->ev_next != 0) {
+		struct usb_gadgetfs_event	events[N_EVENT];
 		unsigned		i, n;
 
 		n = len / sizeof (struct usb_gadgetfs_event);
@@ -1292,25 +1293,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				break;
 			}
 		}
-		spin_unlock_irq (&dev->lock);
-		len = n * sizeof (struct usb_gadgetfs_event);
-		if (copy_to_user (buf, &dev->event, len))
+		len = n * sizeof(struct usb_gadgetfs_event);
+		memcpy(events, &dev->event, len);
+		if (dev->ev_next > n) {
+			memmove(&dev->event[0], &dev->event[n],
+				sizeof(struct usb_gadgetfs_event)
+					* (dev->ev_next - n));
+		}
+		dev->ev_next -= n;
+		spin_unlock_irq(&dev->lock);
+		if (copy_to_user(buf, events, len))
 			retval = -EFAULT;
 		else
 			retval = len;
-		if (len > 0) {
-			/* NOTE this doesn't guard against broken drivers;
-			 * concurrent ep0 readers may lose events.
-			 */
-			spin_lock_irq (&dev->lock);
-			if (dev->ev_next > n) {
-				memmove(&dev->event[0], &dev->event[n],
-					sizeof (struct usb_gadgetfs_event)
-						* (dev->ev_next - n));
-			}
-			dev->ev_next -= n;
-			spin_unlock_irq (&dev->lock);
-		}
 		return retval;
 	}
 	if (fd->f_flags & O_NONBLOCK) {

-- 
Git-155)


