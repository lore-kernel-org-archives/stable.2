Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991339;
	b=BEcPl9LAgR/vzaBKwTlhAUGYitl1x3GNp3zITx/3owE0yDbYcRUg3op6ik6eKLj9TvvM
	 9oc8ysTyp4XyiZYH2F5GGpW7Urw99jgYxe1sCrJNuOXIZdgF3a6HqJpbZho9VTknzME6D
	 DviSNQQF9quyBJH6et4bY3Ovm5yT+z9Wqmq+/Vt16W41zhqTNdpeetP7nUt4aqXzuVi5g
	 yxtDCk/39rc4zSZDl2WcGbTieTZJjKLuY4j0n05/etzGMYnyU4Bq7/OzMEk5MQzxnof2a
	 5trgjgwHOYDWhww/540czYNWlVGX1ZjIQwe02nFMU0wZ2l5Y2ZNkOzvbtH/jpCszjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JZD633cV2fXtdgiV4GYImNk2hGvjW0HjDuNTN5U/wEE=;
	b=GzEHh4/2YaUcZvWWCcVTIyQdmhJlHXXRI9xikGdgkOqUTYGx8+/iJT7jwKHNUFNkxyYQ
	 /VpBWORs8DUiNtbwl2i6MY9LGPR+EGY0mVXY0nLfamT60YuDx4BwWMVmWktisYMM03bJX
	 lkugf9j9dU/zeCh8SuTA5KRyU1FT1Jvg8giABQCG7yJInWjvD0IhYfd3HD4HHbZU98PPu
	 kCRt0rHRS2wJsUNrhl+6QEDH5r0gK0Dcgv9Y97bqjq8irIT5UcQw4Z5BkSHws9byNUU1Z
	 0hP5ZbypfHAmyeCWNMQGRMyEftLHSN7zK6KbMhMxAeOpLrSPQBGuYhsoepIr2PQhm0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grvlchSJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA0B606A31D;
	Fri, 11 Dec 2026 12:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grvlchSJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FCEF1F0092B;
	Fri, 11 Dec 2026 12:15:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991339;
	bh=JZD633cV2fXtdgiV4GYImNk2hGvjW0HjDuNTN5U/wEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=grvlchSJ4kMPjLTSYmDzCmxmcJe9Bc6JlPcKjrM4oDOy2vXYHeq1ZkZyng1++5qP9
	 To+e1l1/p+HkiNky1hWxvRKczKSmF9o+uGFZ9FhS1BVL3vwQFETC3EIxzZwzxboa2J
	 LDr6fMhi7S3q9yZvdPRUzUP040aFwoddgdLscqZxioxqkZzqdIXZI/1rZq6MLgUw2l
	 rc4v3JClmjR7kVe9+xoEXFI1SPrEoAkPndkzcp5Bgb1fIOfvfsm5EU8cROB2vzlwW0
	 rv7czwfaRnIKlxlc+yYzOPsMYNBrcpMoz4VJt5B6djM+7xz0PjHOrbKueykh8hXuTs
	 8jzEI7lVq5IsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Thierry Escande <thierry.escande@linux.intel.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] nfc: port100: Synchronise out_urb before freeing req skb
Date: Fri, 11 Dec 2026 12:13:30 +0000
Message-ID: <20261211121434.3632213-8-lee@kernel.org>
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

If the bulk-in response arrives before dev->out_urb finishes DMA,
port100_send_async_complete() frees req while dev->out_urb still
references req->data as its transfer buffer, causing a DMA
use-after-free.

Acquire out_urb_lock and kill dev->out_urb before freeing req when no
cancel frame is in flight (port100_send_ack() already kills the
previous out_urb before setting cmd_cancel).

Fixes: 0347a6ab300a ("NFC: port100: Commands mechanism implementation")
Closes: https://sashiko.dev/#/bug/linux-9798796f-8f94-4e9f-a954-7c10548bc30e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/port100.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/nfc/port100.c b/drivers/nfc/port100.c
index 93d8e136283e..f21ad11cf49d 100644
--- a/drivers/nfc/port100.c
+++ b/drivers/nfc/port100.c
@@ -823,6 +823,11 @@ static void port100_send_async_complete(struct port100 *dev)
 	struct sk_buff *req = cmd->req;
 	struct sk_buff *resp = cmd->resp;
 
+	mutex_lock(&dev->out_urb_lock);
+	if (!dev->cmd_cancel)
+		usb_kill_urb(dev->out_urb);
+	mutex_unlock(&dev->out_urb_lock);
+
 	dev_kfree_skb(req);
 
 	dev->cmd = NULL;
-- 
2.56.1.987.g2ec0ab4260-goog

