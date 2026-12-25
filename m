Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798162569;
	b=p2ei9h4PzjzNnky1wQbgMF+KqYSEFMgSAVguScZAxMNRpETu25UD+DHqup4rfrEv81pv
	 sGztCljDsEjAZTQsUbHFKT3BFLCGRkm8goUBlxhMK3phPUAY9B9LLmfHrUTekciw/aWZa
	 ayyw7tR55xtWVACnmaMxTq1/jYGM6iP7c4LkIr8vi7mxfjMdz5TfDt6OFMLIz2OzZsuWD
	 7qvjdLzTRXWbCkU2esm3NnyQkKODztQRBuRWgKx8ketXHH1Dez7lZhiT+H8JpDXzFnWwl
	 kRpSFmbnrzub1qbh6BJtYhdKC/uoTrQ7Z2vtjA1qilxxTph0alR6EnNhkcSC4VC6NpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162569;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=soEqzLU964u6HN7DAlQYHE/ELOalKaL2IGtcnmPXvjE=;
	b=DgWuFFPRsFh4JNC39sGWVny7NDlh+gSceePM5jbg46DJolzJLKUC/PCp8GrohkFRtIEh
	 PFRNfyM/wA2Jp553xVpOMjydgntKQI4Umoj7LQjab/bkvj28phYquEdW6bHfBauUoPvw3
	 DE9+nT1j0mdxfA29n/5wYNJYlIs3q0/e7pRctw47+ZwzGXKa0xBf/HeRT06EhwbCHf0j4
	 EBPR3lljrnJSIXyaq8Azn80bmgYb0dLktwGzBXLTrvoX1oIv9Pe/4we5YvRiOD8bla6xK
	 r+vvX5Q6Hz+T1iBo5Jqb88KykcEWD/hI5jSB2mzhsg+QoDWnFH4/4WDdlqxi9FaI2ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr3+Choj;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C24606A33A;
	Fri, 25 Dec 2026 01:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tr3+Choj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798162569;
	b=qXMSuFzefk7R3zG6YBezLVKAcqTMk4nEddHIt0U2s8FjzqFrd/W2KUWvLVOs6Vyk3WHO
	 q0IZXE97NO9G45hb29w909C9lZnbnAt0PmF/07tqc/gG4la45zxL81cabilSakrbaEkPm
	 fN/FmqmqHDP2X7WLXQuTwR9yDl8lxTz1MoJ2RuC7OLUI0PuFbjJIJ8av2iFh0GwWB5Efl
	 hd4UL20LPT6OOUiCrQBa/kLwlIxgUo9lGT0dzp3N9+6mMMXrvML/j4CnYfaQUFS8kGUrW
	 Gb/Nlqv30mf54UiHzUPEja50XfBfcVuPjrQkSBEO1NLgoep0JxuGQA9dS0IjAnath8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798162569;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=soEqzLU964u6HN7DAlQYHE/ELOalKaL2IGtcnmPXvjE=;
	b=OLvAGxFpyhm1MCHVzDKfAGvePx6025lnD/EAIhzP87UB/xAeiD2AzzA6tmRtcJMFbLA6
	 e/bGqN3XUJM05JGJoPBIWIw/j15vqdaXEUiWiPlGNrF4sON9e9cEdbvTQ0Z0myazd9B9u
	 I9pr10Fa0ijWgVUv1xlIwISWluKAzSnaZvB7tENYvdkMYqCLnsoB9lmBM2PzcuJDa1rfW
	 zfM5TMUZkY3k8SnQcuNS7fyYRZYWZGmJR+U9CDH9B6H3VSTVAe+P66n+qZkYq/EXcTE45
	 vMjHiQP0wXuR82kRjXn8/5l8JIloBc7Og19S1LRdw9vrWtPJnCiArmdzz8x7SACUpYA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FB031F000DD;
	Fri, 25 Dec 2026 01:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162569;
	bh=soEqzLU964u6HN7DAlQYHE/ELOalKaL2IGtcnmPXvjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Tr3+ChojHkvfUPohYcDrUhnUMKydNzalju7Zq3b3Zr8VG/bjMiOMnRYGB9PqYEHwH
	 bF/6OD97UsWrZduTfUyngjmNTo5SvR0D7xELcaBJJp43hvwP6sw3qIRqvQRsd9lzAm
	 a0FAn5zz+uwrd7cip/yjVplnEXmi12vd76mClz922gmiGj+8/77lKglDPKVBl9tf1Y
	 z/I3Thmfb1KtsFrg0juphajY/IJ/25U51yzZw86Avm63NHEVkA6J22snriidZi016X
	 VUl1LzeLxQkrGlNiQOAJofjkhPAgDl8QogowFg6r2hX3LLb360DowfAxH5HmP8jVKO
	 U21SG8+lpIBMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C3022577A3;
	Fri, 25 Dec 2026 01:36:07 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 10:35:39 +0900
Subject: [PATCH v12 4/5] usb: gadget: gadgetfs: prevent ep0 event counter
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
Message-Id: <20261225-gadgetfs-ep0-v12-4-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
In-Reply-To: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798162565; l=2328;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=AS/DpMys2q9BY5MRAbrcd2zes2bH5PfqQLowazmSOWI=;
 b=e8oezzmmYtXz8LQ6mlbxBSbgv6VzJXUMyiIa9FDtNqhGhHCdI1LDajrMIDBJrpQ6uzLhoFgki
 +6Lm4gTdcJFB+vgSai0+a3wD+TYnyUVH2mi8Qqz0QPU0YRAP7LKZ3NZ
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
index 15e27bf45..a5178d0f4 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1283,6 +1283,7 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 scan:
 	/* return queued events right away */
 	if (dev->ev_next != 0) {
+		struct usb_gadgetfs_event	events[N_EVENT];
 		unsigned		i, n;
 
 		n = len / sizeof (struct usb_gadgetfs_event);
@@ -1297,25 +1298,19 @@ ep0_read (struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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


