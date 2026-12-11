Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991333;
	b=HBmdvZPaPqN7tEFJ00RLqeSyleLjWrcgSMeCZYLAy3nWhPqJ2WqYU9Ag3uCTxdn6RZHt
	 JVrJ7ES2lZU7YpUJHBt//MX22GU85mrruuUwpISkagge0+bNlCWsQdWH3AR2dO7I3vKqJ
	 f1QcnXOJyrVvPY5F2Hs9OW8uaVn+n3WTrBhSHlsOucN5Uz/CVvj5HEiZiwaGU0F11U2NT
	 TDuSGDoB9r1j11p+2/S1XTeBk9QlQrlTdnC/oE927tRAPpoSYobmkOb1RMNQxvwjBptOD
	 aG1FlYYRy6Kz4z+UL2WPNBpsJiNsxZserq0f+hwLsFuhh4AXDGYQfj07DmchbD6u3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HnjlMEAMxlzQPx6fenvi3voX7unrVLNJ6/SCJocC4Rk=;
	b=gku6h2IQj61TtIDTiAc3RzdsI2ke5C9POGjBZqltg1aS0a+2MyvWKMcVS/l+vCqBoong
	 h/XCLqfIBVrY2ZDVu2+aGkbDqdIIraOA+ZIovg5HrL+RX52pTzk0U6WJ5BtgN8peTW/6v
	 9YOyw5NicHFSgs4ORikbi5TYFIkf15QZibCcZOq+TJUp75mgj/LJQvwMYRMnuKJxo7Abn
	 rSJ5/xvKrsIieFL4F91JR+quH2bC7Sk2+RFLj0AKSvBeJrSdO1N7jzV/r/DjH4YRFuXVa
	 KWrmFy5VyuWsjO33Tq5wJIqKApRy1fh3KXTtGEcUfbdS9tkIMPZ6n97Me08JbLfIsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQCZN+qZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FBA606A31D;
	Fri, 11 Dec 2026 12:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQCZN+qZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBF71F0092B;
	Fri, 11 Dec 2026 12:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991332;
	bh=HnjlMEAMxlzQPx6fenvi3voX7unrVLNJ6/SCJocC4Rk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MQCZN+qZb0JoLu5AU2LnmnURPG2NJ9yBxGFnO9Wu7PDUuyr0EhGQoYiA0HJzo4913
	 M4V3Ri6fbVdfC3lGA6bds9telfVwppYKQjn6c5GobB8K2G/nhcVGzQ5aliCTMRbU6x
	 5ckyaRogvxeAyCirzNpfoZtCdfGvlFjyoixVt/aPWnsVcFW1bH+zlkljrNqKEGW5+l
	 1cqLVtcuEC1mavp6Xu/RZM/NrEJLjsbRKI+qLOe7A1xRuIoLXdE/jDPzz7EAobKRIs
	 3Lmi9K+96ijr5PheUNXli4OrpFyGWD7aFhBHjk0dYO/n9EpxAqeFOkgKvY8Yve8Khq
	 Gi/j40mXrcq0w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Thierry Escande <thierry.escande@linux.intel.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 06/10] nfc: port100: Poison URBs and flush cmd_complete_work before unregistering
Date: Fri, 11 Dec 2026 12:13:29 +0000
Message-ID: <20261211121434.3632213-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211121434.3632213-1-lee@kernel.org>
References: <20261211121434.3632213-1-lee@kernel.org>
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

port100_disconnect() unregisters and frees the digital NFC device before
stopping the USB URBs and never waits for dev->cmd_complete_work to
finish.  An already-queued or newly-scheduled port100_wq_cmd_complete()
can therefore invoke digital_send_cmd_complete() on freed digital_cmd
and nfc_digital_dev structures, or access dev after devm teardown frees
it.

Poison out_urb and in_urb and flush cmd_complete_work before calling
nfc_digital_unregister_device() so no further URB callbacks can
resubmit URBs or queue completions once the digital device is torn down.

Fixes: 0347a6ab300a ("NFC: port100: Commands mechanism implementation")
Closes: https://sashiko.dev/#/bug/linux-a9d5f13f-55c8-4ce6-8725-7935c97db758
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/port100.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index d1873d7af3a8..93d8e136283e 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -1619,15 +1619,15 @@ static void port100_disconnect(struct usb_interface *interface)
 	dev = usb_get_intfdata(interface);
 	usb_set_intfdata(interface, NULL);
 
+	usb_poison_urb(dev->out_urb);
+	usb_poison_urb(dev->in_urb);
+	flush_work(&dev->cmd_complete_work);
+
 	nfc_digital_unregister_device(dev->nfc_digital_dev);
 	nfc_digital_free_device(dev->nfc_digital_dev);
 
-	usb_kill_urb(dev->in_urb);
-	usb_kill_urb(dev->out_urb);
-
 	usb_free_urb(dev->in_urb);
 	usb_free_urb(dev->out_urb);
-
 	kfree(dev->cmd);
 
 	nfc_info(&interface->dev, "Sony Port-100 NFC device disconnected\n");
-- 
2.56.1.987.g2ec0ab4260-goog

