Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457609;
	b=pRp9aeWnxkf2FoQL4QqfB09RP5i+x2awn+EuMb+DPNbcPYoFn0ECm699pcA45ibSKvSe
	 KTdLpCun505LMOxQRa5Fpns82Ompw+2mpUWhbhYmK6Ertj/3tRjtVm0i+IoJBwrWpBitp
	 GA7uBtQ+zPSH3xD5BAkW8bYeQMtfGNaIjfO1/YjIY/kMEqitH2qpJUqvjzQZlhYgD3nhX
	 Dlp6Lec65CC207zMZXiaJ9bGQF5BhLq4IKnTLL99iQzHJw/Zi6anmvoTo0goiDg2BaBNh
	 7a3PyJKYZBp+hqSZBlsffDOSzp/TzoKhHSoyFEWhN3B7p+pxUx4ypxJ+1sgOWaksmsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457609;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dDM4Ca5ZEkckacw6liXChkHRRr54A/sf7qUxzeOTLOk=;
	b=vLmBNQa0krFvMPjlZ2ktckboTfvEwveyS2alhHE0gyKfTXIQ+8SXAtE/KX0SzOS4JZhi
	 Fjtm5DcUpq4EL6rD+z7HkAHa9LrC4juZZwRRm3kr47L68pGOGLDf2Zd3vqnMCkIvX887Z
	 /Lsox60WHIAViuZO4LD3D9Ii5StzH3yAyqxgrqMH//yacFjkZfp1Zt/bPfGVVIH/JJjkQ
	 ohdpGIoS3lmCo62qNPia/gGfDVZ9y2MJ1Uq2f/S7/tyiwN532lpTRF5cnaalu9C2zvTok
	 InaL4WA7ABnil5tpz82rmigpLnHhOkR+ALpTm4w6D4VduOM1ZY3fn+mRK29t96RX5yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwkXa2PB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD50606A6A0;
	Mon, 28 Dec 2026 11:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwkXa2PB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798457609;
	b=pz0pq1Vp39oaZVb3owiNszejWWKxsd7ZcPg0c27/jFpvLfBNhsHdfPu2hza7lw96gOtf
	 qXYUzaJE5zHfZAbduTruCWNdBxH/iDE7VIAaESTDYenpFx/Vl5XxEqjFarMKBuSrdUUUg
	 7GvIHx41SsJODkJJw8P6pWzpQEsGZZ+KbNjyl/9jgs3M+5+qsNuqFwNbf9Uv0gqRHHsl1
	 34bWMizNF7lBvX9wsw8b0Kbmrt205y5+3oIQye/tPJm6XmuLYeaYn4gWVCUj01iEXceCU
	 055vcbwPXqZi0B+Vjjh4WZAz8phhWcuB1Iq0Fp5GMUJfQLY77+keNVLXyuUc8GSUgIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457609;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dDM4Ca5ZEkckacw6liXChkHRRr54A/sf7qUxzeOTLOk=;
	b=YNE8Zkwm0pInrhjDZ2K0H8Q5hzWfsa3B03Z4U3+PpTiWJkRGRBnDRWZvGno3MhBTBeaK
	 lz0o+JW8FkI08RA9RTq9vYIlPxn1Ye6PzKCZzDz1c6W1dh/E04PGrELsp2hUOtgDd6jn9
	 0IVmJr2CWXrqkAiFgYQszPpTiEYJiENzQkDAYwzEr4mconsQl/adpGQJ4FgFR06BG/ffT
	 hy0sudCU6El4LbuDfLoKJ51xZ2eJ4eW1UYKI6u+UWH/ffEcCPtSigwAKuYkkHCiBoqnU7
	 vybihL+jS7LdJYiBDF/0cb1j4dUoJZLZ3tb3iBce7TIICByUrUV0bMCMFPgkgEi/hFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DAE401F000DE;
	Mon, 28 Dec 2026 11:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457609;
	bh=dDM4Ca5ZEkckacw6liXChkHRRr54A/sf7qUxzeOTLOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mwkXa2PB1ppUfOGIJH37IWso7eRHrGjIYXk43Mn0UPVTehrP6XLv7QDlpbjBj9JhJ
	 pXuPNd/23t3xZEPXt0dSdx83j4Y6a/ONCX3zZgaQz92WkuYkbSlCtZJFWwIqSOKl63
	 G9GpQAt0x1yOJk2HFWX0Dvxp9Wb90O3g/g92MMB5izkVBWiFP4v4NdyOofiFuu/cNm
	 03+OivZuxMx7aTnTUjmwXXZnON2CL0bV+0kvvKvHLql/rQqUBqqED7a0DYtbdHdJJK
	 yzwFOl4nOAWc5M+u5Nskh3zDxvZVvnSESzO+Ssi4a2jSmfKEz1ewIWc+GyUXHAu/8b
	 Xbe9OldPBU9BQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 661EB58332;
	Mon, 28 Dec 2026 11:33:27 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:32:57 +0900
Subject: [PATCH v13 4/5] usb: gadget: gadgetfs: prevent ep0 event counter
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
Message-Id: <20261228-gadgetfs-ep0-v13-4-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798457604; l=2328;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=s/+fI39KGZRuLcfhr747X1oju7gAIPa3YQ9+yNgev5A=;
 b=kSLPoFiqwRoyr9txp+Qsp9BtGjnaaHQkHJNd/0L2chsm7+/cYxwozMDleO4+6Aka0R0jYbEOu
 nH7E3mZ+zG/Degxt7C+aDgWE4HOGvFB5GCVlfgEH3/AnQ+zTEWYWVZM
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
 drivers/usb/gadget/legacy/inode.c | 25 ++++++++++---------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/drivers/usb/gadget/legacy/inode.c b/drivers/usb/gadget/legacy/inode.c
index 34c653bd3..ca0cc045e 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1355,6 +1355,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 scan:
 	/* return queued events right away */
 	if (dev->ev_next != 0) {
+		struct usb_gadgetfs_event	events[N_EVENT];
 		unsigned		i, n;
 
 		n = len / sizeof (struct usb_gadgetfs_event);
@@ -1369,25 +1370,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				break;
 			}
 		}
+		len = n * sizeof(struct usb_gadgetfs_event);
+		memcpy(events, &dev->event, len);
+		if (dev->ev_next > n) {
+			memmove(&dev->event[0], &dev->event[n],
+				sizeof(struct usb_gadgetfs_event)
+					* (dev->ev_next - n));
+		}
+		dev->ev_next -= n;
 		spin_unlock_irqrestore(&dev->lock, flags);
-		len = n * sizeof (struct usb_gadgetfs_event);
-		if (copy_to_user (buf, &dev->event, len))
+		if (copy_to_user(buf, events, len))
 			retval = -EFAULT;
 		else
 			retval = len;
-		if (len > 0) {
-			/* NOTE this doesn't guard against broken drivers;
-			 * concurrent ep0 readers may lose events.
-			 */
-			spin_lock_irqsave(&dev->lock, flags);
-			if (dev->ev_next > n) {
-				memmove(&dev->event[0], &dev->event[n],
-					sizeof (struct usb_gadgetfs_event)
-						* (dev->ev_next - n));
-			}
-			dev->ev_next -= n;
-			spin_unlock_irqrestore(&dev->lock, flags);
-		}
 		return retval;
 	}
 

-- 
Git-155)


