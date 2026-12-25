Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798162570;
	b=fOe3WDi7W7FJLhSvMZSAeV8LaFWiz/P6PX0xv2qxYodTbrVeRrEpulD+thyLDedgJBdV
	 3JGiy3/BpceKP2uA5FopFrrtM8YD61SjusLMMP7kso3oOL+2xDi9nhhVJqUCwfbDi62xs
	 AMU3AEOhtrk671sBmuGzhj3stxyHkRwpB1UQYNVeeNV6XRgXzR8Dx7eipkvSTnLdVK7lC
	 TdZf8SYpW6rW/ueDDClSJxlmlG+41KhOVA8SiEJ9w06FqVUalj1OyZU+63oPrHTVbJnR6
	 jQT9p4m/OG3bokH0Igygx6XrqwNWuvrCPvNIv/57UYruw0DwK5C7FjWurgFV+ZABLRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162570;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1tNw6XmzLina4mkWhlGgtz1bvAmsLTmSH0FcnWqLUmg=;
	b=qbOnjgXdPFxC4qJov4E5YcdzZJCSFMO+iwLIYnv88/PmWQlA/CBFRnty6NXhdJ1W8gWS
	 3w7yWIJ9qQaz7/uKrdo9W5/EoAS+rTwE+uxHpo8ZE6AwfmUypR6FGYWGw87+2Gv16il7q
	 XKbUv5cQLEzvzgw6nUiTUzUYV25a+a/YMrqOL25JjFWi/qhHoL60a457pP+hRdDhVAq4b
	 rwsHBR4qU920Vhy/Wrnj604/zAGodU/SiKqVXLWPsU4VOEbEuodC0EEklTVSTa+Og2NrA
	 hZpj9kpYkEkobgBx4NCnsZSjZPJqWq+zmxJythemTe41RYv6DCMYXSi1+MKdKfHfCmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a509r3CV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC89606A326;
	Fri, 25 Dec 2026 01:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a509r3CV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798162569;
	b=TGFRu5BXl5vEI7IZXno4o/B5y1rKJApxTjEm4Vz/2Z9SdEKzZw7VBngUS6tzEJR0Ai+X
	 MJePiYjf2a6ifTd6rzSEu8tSRGvhe3rxlRb02XYfoJg52cp+eISx88WVWw8HKXVMI1zFH
	 OA3da1ewVhli7qgF9dPR2pwYM4ooaEzESjURklIcJ05+A7Ee5ckGpGZq/S53kmZrKnMKH
	 WLC7iiTXp9JkrioJwHCe4fVizlmuYhgQisOBtN019TvcQ4KQF/uIAGJZ6ErGxSvaUgXxD
	 iFdW79XUchMUoNOYAl/l4suHGl7+Ei/z9bBA9pVyqF+40zq1aky5WupfetPSOWBRrRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798162569;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1tNw6XmzLina4mkWhlGgtz1bvAmsLTmSH0FcnWqLUmg=;
	b=R9sHYdit6RFy555Ft6NcS6GE8aTDEa/BBmPBGtFsqiZn1HqKPapISlf8FOVav/eFs970
	 rJ9JTn8mx8fcUtALk9LE2STohbXD43l9xpTlbqz9YOjPXqdu+TLYiLXH4lMCwjRQLQfy7
	 U5zqZ2Y0MUxU/KKeDLPIBNdufTOJLlnBfWrQukoVIdKfwbmAQawBvCCcN3CPgAxUXxC9/
	 y0UXRh10BQ7FgVfdSixd3P+d4bDAB/I8vzq0lKuh86I7A6FiCfI4IRhJkym/diBnmBFwn
	 QlPO1q5W0XTcr7X3IoQgdzuFNgpPFKk+UuoQVRg8FNyue4ALEmyuLFl5ospeStjMRUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC1761F000DA;
	Fri, 25 Dec 2026 01:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162569;
	bh=1tNw6XmzLina4mkWhlGgtz1bvAmsLTmSH0FcnWqLUmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a509r3CVUploHYuRYaXyM7yaWWpafT553WdSTWdG4qKEtk7lx3fvsD+LnlUZnH1ct
	 /aTpe9qN2ejSwIuOrChMi6WI8Xqwz7mVMPpdbq9B9FW3a4VNKkueSKbQOAnSmpsfKc
	 jSvQJ3/HvEazs+UBSHo0719luFWcqb24yUq2Lw6WVN7yIZoE8R2PyZyCy7phh3ZHVG
	 YCY3xNEiFu0WzqRB8Ey/DxiDJ0JG7TZ0psQZlO1GnAHEEJu2Xr5OLw40J8o0J6p9W7
	 hA8AAZrdzbF+IwLMaKPTwyoKDisvP6GnYk0O2JJX2CihBIg9I4ghMSZV/codnkgEAV
	 auq0j2o6IbHTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CA13577A7;
	Fri, 25 Dec 2026 01:36:08 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 10:35:40 +0900
Subject: [PATCH v12 5/5] usb: gadget: gadgetfs: avoid writing through the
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
Message-Id: <20261225-gadgetfs-ep0-v12-5-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
In-Reply-To: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798162565; l=1664;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=+yC3l2BW2GS4Og75/Qag30fai7TdkDV0nxqNGAP9fxA=;
 b=yI2wDRPEAvbafNbb9hcZnMu/6SGPBlsnDX6z7/gb1kO/xxkGlIt5XxGpkzPngeaKmrMo7KNQ2
 rq2f8DVn0TBAR1jd/hXX3fojaLhzJ+WDTsLJsorgY1khN4Iio8LKHJY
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
index a5178d0f4..7c388b411 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1685,10 +1685,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
 
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
-			/* Cast away the const, we are going to overwrite on purpose. */
-			__le16 *temp = (__le16 *)&ctrl->wLength;
-
-			*temp = cpu_to_le16(RBUF_SIZE);
 			w_length = RBUF_SIZE;
 		} else {
 			return value;
@@ -1848,6 +1844,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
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


