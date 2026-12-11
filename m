Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983036;
	b=mKvUyDuh8+km79UWa0EVQ+ZneRd+u07QM8Twx8bk3pV4xBlz1AsuxLARe5sspw3qgasy
	 Y2+4e43lvwiSiMormSXLUmKqWcrdVvfNr6nAyYjJN7jt1QerzlCE4fsAusutWdwq1eHbU
	 P1/s39Yn2IX2MDulAjAnnpNMJkloV3zFDP5SlrV17MxKbUO4gztclUzOYa7UqONqEhY2C
	 xX4Mc6RZ0V15EEVGUP/40YUqTkGLroqME9JMKKc/5hp2m7tD3Iva2FVtkVUx4D3/GbwQl
	 R54+1Rsm32PhZqtSklBGAyk+foVjz1nu4sffgU4poCRoFDU2jOC2K9IrvSZvkhSWaYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983036;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SlSe62Rf47RewxycvsNBmQ4OBe/OERgqBJLWa1tgCZw=;
	b=D/gawGWbqCL+32qVs24T5QgD2TddFX1iW+74/aIgOM7g9BZxfAM3VEbDltNj5ieSO9Ce
	 dkKiZ14psYHvSX9ArmNFdHHe6l5u6W6JJBGnMOVimxo3IbTxUmAil4vU7kV1fT5Ni6mSp
	 fqvYr8EdW5JNWDmY8jWfFJvFj584KkZTmU6V7qh/HXqw3T06ngIlBTokYerMZZCg7+DAx
	 CQcro7sLM+70hsqPdQZo1T12Xu6oikVPTf6L5j0zTrTz3wgQlpS27pPqouvAxK8YvfpgT
	 4Qt/HrOCb4hWXBtE6uJlXJVOG/3p9095rtoGhsUDUuXqNnOd6yqHoLTjoLSThYxJEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb49q0Ib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF80606A680;
	Fri, 11 Dec 2026 09:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb49q0Ib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429471F0092B;
	Fri, 11 Dec 2026 09:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983035;
	bh=SlSe62Rf47RewxycvsNBmQ4OBe/OERgqBJLWa1tgCZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jb49q0IbCHMRc1iYlbJKqyxUaWT+rfcgnHoQm0VCOC+GfxpqUJUaCAP3UeGY42/SD
	 GWEM/78TwWQWg8HoXAgAMfUoUxbeOZdIrtjFwzm7NCaiZUs/WMnKkMPkU+wqDnQu4h
	 N6lehO0l8cRnKdHE9NT6upQlQoDGmqRPKEKeb822KqZvFnPLtxgPJbW75KqFDN0Lsi
	 Qw2j9UUmFNXyFLYcIK9xsaYo9cMmsZ6K5LDy6AhjZG/V9dgREqG9kFPXEkN4CoLy9d
	 Tdobn+QnvGcqZciWCT1+Tdzzr5/lvh3eFMvE+jT4pwdPMhcBhsC7V1l8KquQI/Ut7e
	 Dk7V8oqWOvW3A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	=?UTF-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] firewire: core-cdev: Copy inbound request payload into event structure
Date: Fri, 11 Dec 2026 09:55:36 +0000
Message-ID: <20261211095650.3293141-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211095650.3293141-1-lee@kernel.org>
References: <20261211095650.3293141-1-lee@kernel.org>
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

handle_request() passes payload (which points into struct fw_request)
as v1 to queue_event().  If userspace submits FW_CDEV_IOC_SEND_RESPONSE
for the request before reading the queued event, ioctl_send_response()
overwrites and frees the request, causing dequeue_event() to read freed
memory when copying v1 to userspace.

Allocate trailing space for the payload in struct
inbound_transaction_event using req.with_tstamp.data, copy the
payload before publishing the request resource, and pass the copied
buffer to queue_event().

Fixes: 19a15b937b26 ("firewire: Add device probing and sysfs integration.")
Closes: https://sashiko.dev/#/bug/linux-c373f662-c01d-49d5-9ce1-5dd7a2c9c735
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 4dfa6a1863db..bbcadc31b395 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -798,7 +798,8 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 		fw_request_get(request);
 
 	r = kmalloc_obj(*r);
-	e = kmalloc_obj(*e);
+	e = kzalloc_flex(*e, req.with_tstamp.data,
+			 DIV_ROUND_UP(length, sizeof(u32)));
 	if (r == NULL || e == NULL)
 		goto failed;
 
@@ -811,6 +812,8 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 	u32 tstamp = fw_request_get_timestamp(request);
 	u32 handle;
 
+	memcpy(e->req.with_tstamp.data, payload, length);
+
 	ret = add_client_resource(handler->client, &r->resource, release_request,
 				  &handle);
 	if (ret)
@@ -861,7 +864,7 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 	}
 
 	queue_event(handler->client, &e->event,
-		    &e->req, event_size0, payload, length);
+		    &e->req, event_size0, e->req.with_tstamp.data, length);
 	return;
 
  failed:
-- 
2.56.1.987.g2ec0ab4260-goog

