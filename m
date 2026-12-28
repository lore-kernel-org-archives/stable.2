Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798457609;
	b=GCCNlU0uZN9Uj8VMtlS6wbqLY4fCdqGNfmqI0dDU5M9JAPCVrYc7MDiyUHsWCQJ7fy99
	 4rNEcSaZaigllCvi8heNK1KEwTP+c0j6WUyrQTBvx9NHSPVugjg7kVo8AMnpiSWDvESJu
	 czovWi8EvUP0Y0EWB1eor1ocUIM5KjAqbI+jXFJ0/C61jTzPqJJyNaXS866aefh65rKsl
	 7nU8hSISdd8wRw61oeiKV8yRO07BEyxtL86ZF5xxPaDGjA7IG897en9eI36pifz+mZAJh
	 NkIcs3IGhX1kClz5S/4ujNaBGlrPFdChc3BIdAaTH1niVegoj+s6FwkI3ekg2I3YZsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457609;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2AkVyhtv9tKT/ZaDKqciBIxc1VmYNkp7VktoPctGwVc=;
	b=GHEEYlIDCUFLPw1N06cAXqRw1p3aUCZep8XA386kqfaM6cY7czZUd8/wlty5kpfO9UCe
	 2SRdNylYb72GgUIwbY+w0eWTSFwS4g9g0HqaBm/XC7x0OHzpk2RdDyswrYZsdLOrR+DG3
	 HyxKpybo4xdi3T3RpyjEw6d/iLVOkwIpOVZMIZRGPzLPD6tJJjtcTMJSl9xs5qS3/3CRR
	 hfjRLNhUUFDIh6Ti3sIGMpHWglMjpFlY/eIHo1xdDimnaIUpl74IRG9ysBp3fwa3wr4yz
	 bk8flRu3FOQ3C3Z2nVfOZ9B3ppY3X/sAxF1eBLQQWwj2bTUruTCikDPYYgIreNax8jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpwrMoMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6B7606A69D;
	Mon, 28 Dec 2026 11:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpwrMoMq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798457608;
	b=2U3KA/MZWq1cLDSFlUzRppi3yqIf8ntqkhLbpmU2B0I4JGyZZvmgBTPTMsXRppCcI81X
	 6ci2AXX6zy+fsIPvZsoWC2cllHqQgQTv5rdzqwvdzWOsyrHP4AJwtAqflt7InxhB9HN37
	 erLO0npBOCJ4ipSJevzfxbaDgR4pP/Av9iwg4bYKsnNNYTke43H3ZEvR3zUNur3LaSkLu
	 VmkBby5qtvvs338Rc4dT44sBgUTDc8N6iMZNidTjI1stQqWwp3NdMD8ZugUTmNOvThWEG
	 LeUUXyhILI31Yl1bSvRtEYjv43++42j6MEtO2+ZlZgppB3BmeLMvzKVjbtXYK0xoWhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457608;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2AkVyhtv9tKT/ZaDKqciBIxc1VmYNkp7VktoPctGwVc=;
	b=wF1Auwaf11dEAJzqoPzi/YDlyZupByMO7VEq3hjB5F/VUZQ3ZPjFNAy+5yBV7Cva8MOc
	 ZBv8mtA2MzAZxDzx1HxHjqcEuv4MxY5j/IoPkubgfv1hJ/iaD9YFi2Z5M9e9R7S1MkZyU
	 6gzI68fGaZThqXhPpe18uq3zwkqlA9a17M14IJMR7yu+0LeEQ0Cg2knVVUf2/WS/cLtf+
	 TX8dJMRDtl1foZTBV1q7GUBWFFyqcuw15FdWtnoUi5bhnmz4PKNOlZPaS7YkHkrk6+lc7
	 eYfN/4Vy+TRML5/lhOBXos9Gk2DSEMF1eUF4F48yJM2NPw9C2o3fH3YORpoSu1p0LVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 414C71F000DB;
	Mon, 28 Dec 2026 11:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457608;
	bh=2AkVyhtv9tKT/ZaDKqciBIxc1VmYNkp7VktoPctGwVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpwrMoMqW7X9czq/Q/7MjUARaDDUoaLdYw3K5cdHQQZRYVIMQuYRfcWs1Bg2EY6xp
	 hRhtgwQ1i7+HERGLwNDUiTxVDLUpLTzL67k1bRXOraX0u6wdKsfum8JZvBrKyGUrOB
	 4MGNQpOPPqP6cOi0TgLRscz76XG4d29fbm+1hmyroU1d2MCI0VBZeUD5a1PEYhgVqx
	 Sntr0ZbvkPtZRxALWeVMNvLV35UprZdVuztn3uFCCQeW9LBukpl7WQ2BURxdx1XYC5
	 rY9AIHykXnSN6xUDBg02mtJ3ZEZfVpXyVcCT1Luww3m9t8ogfvBZr5wEe7pHVZ37DE
	 bsZs3EQplQ1OA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B6FE458335;
	Mon, 28 Dec 2026 11:33:27 +0000 (UTC)
From: Jing Lin via B4 Relay <devnull+kayano050408.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:32:58 +0900
Subject: [PATCH v13 5/5] usb: gadget: gadgetfs: avoid writing through the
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
Message-Id: <20261228-gadgetfs-ep0-v13-5-f8b718b57bc1@gmail.com>
References: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
In-Reply-To: <20261228-gadgetfs-ep0-v13-0-f8b718b57bc1@gmail.com>
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Jing Lin <kayano050408@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798457604; l=1664;
 i=kayano050408@gmail.com; s=20261106-gadgetfs-gmail;
 h=from:subject:message-id;
 bh=/xHVp0yriiUpwwQn6w8WEDVMG796+O65xKpMMd1eefA=;
 b=7AJqXHed/ENv3s/59B5nW+WgOABuzDNE20DVRUomKiRwQuLNXJeKXX8NJz77nfvdGvNfSM9Ce
 cEK9mwi6rK4Bk6SWLOGIrh6BcjhxhZocZkaESFRNWNk9HxutfDv/gJv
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
index ca0cc045e..90057dcc9 100644
--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -1758,10 +1758,6 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
 
 	if (w_length > RBUF_SIZE) {
 		if (ctrl->bRequestType & USB_DIR_IN) {
-			/* Cast away the const, we are going to overwrite on purpose. */
-			__le16 *temp = (__le16 *)&ctrl->wLength;
-
-			*temp = cpu_to_le16(RBUF_SIZE);
 			w_length = RBUF_SIZE;
 		} else {
 			return value;
@@ -1921,6 +1917,8 @@ gadgetfs_do_setup(struct dev_data *dev, const struct usb_ctrlrequest *ctrl,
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


