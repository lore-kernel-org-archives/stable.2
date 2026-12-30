Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798619359;
	b=y3HRSgblW3/N8pbpsuvvqeFx/v6SNz8QymUnSCr+qkMtT3IazfzMxfjasx1Z0x/kexb5
	 0g9xk7XqPnqhLQgSE/kiutSOQCsgS6zNtlR454Q+3UeN6ozzwEsZ5kQnFoAhmZxch+cpe
	 FD8UEFIo/AS1PTEuyLQgV1DhQBNAcN6vyTzfo6TfTY3uRMJVmmfzg6ov0Wz0UqAhnJlBq
	 2vs/6knBlZPIp59+jVLDrChIS33EW0sqvRDKAW0dAK76tf9zQCjMjsSQfuXzzs4mOTjqq
	 MIRxVcWd/FYATXUdYqo0QBWj+5vg8LpTgpnGTHQlJ/xbbjkbEcimlGsCK4a7GsKobEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619359;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ysyJIA0ruMsIMVmaE9ssraq/t25JWm8JhgrSWHnEiAM=;
	b=WYGWePAbJpRx3viDv8cgiTZPLxM4omMI5D6oyb4PB6PRbkcMuJbQYUfValL8ftZmbXI9
	 C0ejT11C1ei8HNDyDtXXqOK7OPKhbXDykmbibbRl8euN7cJJ4sciDc5kRy3HkloxXWqIq
	 1x//ZD0TASrszc9AHeZ8tyuKijwdGmhoxuQsQWfpSSk6THj6CN0qaGW2mpOtLrvxmDCTI
	 bcMagbSFHqOADCJIdWi4BC0DcU9TDvwTeT0xjUZPHUUvYj2gimg8n7PUxFmclBL1s0UqL
	 mTLbo/t7sZgM7RHSk89mmqPub0Y1yM8Jq9xXvg0LZf/HSEw7GgiS0UwJCSww0T8Pq0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0oiK2In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B069D606A31F;
	Wed, 30 Dec 2026 08:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0oiK2In
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798619359;
	b=laqHRtEB+Za1NTzBUO2fJkgVnqlVePAr3ou8QoG2AejfaLq0X0U+m+ksMXmyOTzgW4dm
	 KuEiuya5Ew+3eQNA3VhZGjzwDGgikrl89EWng2LAM+0j2B+X4cSELI08RJylStBiNdE/Y
	 ol2qs/TPtUZa+zVS3uJrsM9rtxzc5pVXkqJpksuYI2+A8TN5NHtnEd5WKXya6+feY69sd
	 WjJHthTEgWmd6XgcuugoCySzPRpHm3gS9bqbROolryOborAtNkg8rpheZg3fjfMb1U8SZ
	 +66VrivUyWdDElRp8FS5jOzK6JHF5mgggE6edjJ6jWAnsG6kXozrmVlaDE/JMNNpeVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798619359;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ysyJIA0ruMsIMVmaE9ssraq/t25JWm8JhgrSWHnEiAM=;
	b=gbQYmklB0fhrBCRQsfhgYZWqbsRdhGYpZsr3K3HmbYSzeYwbFJ75d+ddTBEAImJTeBSx
	 l5QevYOy/oUdEmWUXEvsZet4WwOXrZiZf2xg524rV0WhkHa1haQMvZxiQPhzBCXxEgoie
	 /DXbrEZC6zncrWzhvoo47cymLAUD7C0H5zfMwCFiZf9evcdSV99svFI/C9fQk0n9YNEP6
	 Q5NjMR07ohV0HODTfZQRW8hcxSDP7u/NerAB6QbSDcOdJ4x3v4wmeZavxewYdcsx77Six
	 mCB1ltGQulTk2BRSAToQluBi2xECCyFvjSG4d+tttHqJKnMHvp1PNtD6veO8debiX9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B48511F000D9;
	Wed, 30 Dec 2026 08:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619359;
	bh=ysyJIA0ruMsIMVmaE9ssraq/t25JWm8JhgrSWHnEiAM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=J0oiK2InIE3N21sDvX5Mf6U13kWrawWiUFgAl8txp2Hxgq6+1j4I1VBid+gihqifc
	 y43IuPIsRqsDXsP1XW0SN0SvE5wpw9B07cF16nJXcLutX4TSCdlIl+NghbYY3C2r9t
	 ySatCNVyjXKRIz6LiUTzeCNFFHtcsrGMmZtJ8fOXPPZEIGguhA6c9lWZyRC6DlvMkg
	 6OMFbgVRtS/GH70IcqO2MDIwoTS3/e7gz2AtyATCnzop1XELznwBY4ZFWuvbYmjYnQ
	 P0kO8Z8f4rPrwATQOjGYZ04sI3YaMJyMJzGR4weSoIlEWh+8XjvIkflVjjZYb6iPUp
	 MhtCumi7fDw+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1577858A57;
	Wed, 30 Dec 2026 08:29:18 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 02:29:18 -0600
Subject: [PATCH] usb-storage: sddr55: drop the card geometry together with
 the map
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
Message-Id: <20261230-kbug-v019-v1-1-c701a80b45e7@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAN3ANGsC/yXMTQqAIBBA4avErBNU+rOrRAvNqaagQjOC6O5ZL
 T94vAs8OkIPdXKBw4M8rUuESBPoRr0MyMhGg+SyEFIqNpswsIMLxWyltOaVzcvMQOw3hz2d36t
 pf/tgJuz2dwD3/QAxvJkTbQAAAA==
X-Change-ID: 20261229-kbug-v019-d89aa08d574b
To: Alan Stern <stern@rowland.harvard.edu>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net, 
 stable@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798619357; l=3360;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=7vI+xP8++zmqfynUZTztBAT4zAjGXtyZbFZpV02PbBY=;
 b=pLtzEHIfe/bTC62Zb0zU8B9NmBtSE5HgV+8slIx+FVkumaxSmUN2bTEyDCfnmvkrJfNBNXViZ
 mmP+J1QHAPkCiInUJp9obDi8LGqhLSpfLzGW3F9RoZ1O4+zSSeBc87e
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

READ_CAPACITY ignores a failure of sddr55_read_map(), and
sddr55_status() frees the map on card removal but keeps max_log_blks.
READ_10 and WRITE_10 then index a NULL map, or one sized for a smaller
card, up to max_log_blks.

Free the map together with the geometry, and fail READ_CAPACITY when
the map cannot be read.

Found by a formal verification tool (CN) and AI-assisted code review.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Drafted with AI assistance (Claude Code), reviewed by the submitter.

Alan pointed out the unchecked sddr55_read_map() in 2019:
https://lore.kernel.org/all/Pine.LNX.4.44L0.1907290939250.22244-100000@netrider.rowland.org/

Tested under KASAN in QEMU with an emulated SDDR-55. When the map read
fails after a card change, READ_10 and WRITE_10 cause a slab-out-of-bounds
access or a NULL dereference without the patch, and are rejected with it.
---
 drivers/usb/storage/sddr55.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/storage/sddr55.c b/drivers/usb/storage/sddr55.c
index e05e824cd4d1..47c9dc98419e 100644
--- a/drivers/usb/storage/sddr55.c
+++ b/drivers/usb/storage/sddr55.c
@@ -119,6 +119,17 @@ sddr55_bulk_transport(struct us_data *us, int direction,
 	return usb_stor_bulk_transfer_buf(us, pipe, data, len, NULL);
 }
 
+static void sddr55_free_map(struct sddr55_card_info *info)
+{
+	kfree(info->lba_to_pba);
+	kfree(info->pba_to_lba);
+	info->lba_to_pba = NULL;
+	info->pba_to_lba = NULL;
+	info->capacity = 0;
+	info->max_log_blks = 0;
+	info->force_read_only = 0;
+}
+
 /*
  * check if card inserted, if there is, update read_only status
  * return non zero if no card
@@ -151,13 +162,9 @@ static int sddr55_status(struct us_data *us)
 	/* expect to get short transfer if no card fitted */
 	if (result == USB_STOR_XFER_SHORT || result == USB_STOR_XFER_STALLED) {
 		/* had a short transfer, no card inserted, free map memory */
-		kfree(info->lba_to_pba);
-		kfree(info->pba_to_lba);
-		info->lba_to_pba = NULL;
-		info->pba_to_lba = NULL;
+		sddr55_free_map(info);
 
 		info->fatal_error = 0;
-		info->force_read_only = 0;
 
 		set_sense_info (2, 0x3a, 0);	/* not ready, medium not present */
 		return USB_STOR_TRANSPORT_FAILED;
@@ -637,6 +644,7 @@ static unsigned long sddr55_get_capacity(struct us_data *us) {
 		return 0x08000000;
 
 	default: // unknown
+		sddr55_free_map(info);
 		return 0;
 
 	}
@@ -871,6 +879,7 @@ static int sddr55_transport(struct scsi_cmnd *srb, struct us_data *us)
 			return USB_STOR_TRANSPORT_FAILED;
 		}
 
+		sddr55_free_map(info);
 		info->capacity = capacity;
 
 		/*
@@ -892,7 +901,11 @@ static int sddr55_transport(struct scsi_cmnd *srb, struct us_data *us)
 		((__be32 *) ptr)[1] = cpu_to_be32(PAGESIZE);
 		usb_stor_set_xfer_buf(ptr, 8, srb);
 
-		sddr55_read_map(us);
+		if (sddr55_read_map(us)) {
+			sddr55_free_map(info);
+			set_sense_info(3, 0x11, 0);	/* unrecovered read error */
+			return USB_STOR_TRANSPORT_FAILED;
+		}
 
 		return USB_STOR_TRANSPORT_GOOD;
 	}

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261229-kbug-v019-d89aa08d574b

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


