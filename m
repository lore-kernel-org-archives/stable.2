Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983022;
	b=SuJN6HhxhOS3kRGcs+7WlTsCJOvGg8h1XDmcYV1UtzRKPtY4or/6aIGIeNyQ/J5WAlbY
	 YyQ3ad58TPFAFM/wxRGBQR1udzpxgzGVQXtUUupdTWtwe4oc9HimL1gDGkJVdAdFsF6vr
	 CP1oRBAb9V2eFuyoWqIB2hAk4GE6IEPIc6VdlIRMA76Sp+zWGLYEECm8T90y9u/33oJU4
	 mcYLPry7eVdNVs5qIDC4xYfHf//24ITmPolC4UoGMRZe24OT7ATE7kYE5zjLpSduYVkjp
	 x1KWDxV+KqFOFBbXcejSET2SofhQSPNBZrB9cJ7JNI04oTwJmueA+Rv/WH1yavxlAMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ibetwljkOGS9ZzqNAjnvOVwY1Jy7cUKB7gZHOyNgido=;
	b=JthsfjugsFvQMa413lDNNS9BqrAEOYJySXu03q4r+A4nH5RrTsVZY4cfh1nwAu7PUqpX
	 R14AA7ibAzUvYLIP2Pkqx/1he9jnvIyopKDRUyvjoEde9X511TKFI4YrDz2bezPftDwHg
	 M4y8CDc7T8i2mljOhOl1blFYBDEK01Z3/kbb3OEic2gfitnYQ+SM9MfTIR9ysXe0XdabC
	 c5RZavVAKzKpusNB49eW3gT+64yWuDFktzq8Rq6I+p3dznprzUBROz/OesaOxxp48SMLH
	 UJSvzeO6q/EeAPmR+xA52f2ztV96Avl6beamzXZAP3brV3A8zkNCTIJKrBMSveBaKvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KS+5tjiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FC7606A33F;
	Fri, 11 Dec 2026 09:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KS+5tjiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4A61F0093B;
	Fri, 11 Dec 2026 09:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983022;
	bh=ibetwljkOGS9ZzqNAjnvOVwY1Jy7cUKB7gZHOyNgido=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KS+5tjiyspmNIsK9t4SUyzP4+hqGOJxLCM/8vDgSgNG3179+nhE5TKZ/fOUmbslsU
	 j6riYxmhBTH/wPIHaikd6yKdgbdmgSyUGgwhC/V8gaAzeJtO31yVlBw5eX8xOjyPVy
	 NeUTf7v319wH+qH9oCEe7Lvnn83EIF9xFcy0JoBAVt1SSom3J6jB18jNm6G79Hobpb
	 FcZzPytuXPe1AaeHDqs+N1Mi95R8ZSeX6omoAOQ4o7ymCaLJBlN1zv1GoLmpLHoMqD
	 mkkzCmkf7LqJ0LqqwjrKBLvJ/Ltd96/hHk+ZyWpSG7igYe/Hr9GVIUiWiuYNRbePO2
	 qxTOtgUWi2Ong==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	=?UTF-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] firewire: core-cdev: Capture resource handle before dropping client->mutex
Date: Fri, 11 Dec 2026 09:55:34 +0000
Message-ID: <20261211095650.3293141-2-lee@kernel.org>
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

add_client_resource() inserts a resource into client->resource_xa and
releases client->mutex before callers read r->resource.handle.  A
concurrent removal or deallocation ioctl guessing the handle can erase
and free the resource in the meantime, causing a use-after-free read in
ioctl_add_descriptor(), ioctl_allocate(), and handle_request().

Return the assigned handle via an optional output parameter while
client->mutex is still held, and factor out an internal
add_client_resource_locked() helper.

Fixes: 66dea3e5f69a ("firewire: Add ioctls to add and remove config rom descriptors.")
Closes: https://sashiko.dev/#/bug/linux-545345fd-ab6d-4bc9-b83f-7ceacc7757c7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c | 80 ++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 27 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index 03598f7e5547..0ca174428961 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -550,24 +550,45 @@ static int ioctl_get_info(struct client *client, union ioctl_arg *arg)
 	return 0;
 }
 
-static int add_client_resource(struct client *client, struct client_resource *resource,
-			       client_resource_release_fn_t release)
+static int add_client_resource_locked(struct client *client,
+				      struct client_resource *resource,
+				      client_resource_release_fn_t release)
 {
-	scoped_guard(mutex, &client->mutex) {
-		u32 index;
-		int ret;
+	u32 index;
+	int ret;
 
-		if (client->in_shutdown)
-			return  -ECANCELED;
+	lockdep_assert_held(&client->mutex);
 
-		ret = xa_alloc(&client->resource_xa, &index, resource, xa_limit_32b, GFP_KERNEL);
-		if (ret < 0)
-			return ret;
+	if (client->in_shutdown)
+		return -ECANCELED;
 
-		resource->handle = index;
-		resource->release = release;
-		client_get(client);
-	}
+	ret = xa_alloc(&client->resource_xa, &index, resource, xa_limit_32b,
+		       GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	resource->handle = index;
+	resource->release = release;
+	client_get(client);
+
+	return 0;
+}
+
+static int add_client_resource(struct client *client,
+			       struct client_resource *resource,
+			       client_resource_release_fn_t release,
+			       u32 *handle)
+{
+	int ret;
+
+	guard(mutex)(&client->mutex);
+
+	ret = add_client_resource_locked(client, resource, release);
+	if (ret)
+		return ret;
+
+	if (handle)
+		*handle = resource->handle;
 
 	return 0;
 }
@@ -707,7 +728,7 @@ static int init_request(struct client *client,
 	if (request->data && copy_from_user(payload, u64_to_uptr(request->data), request->length))
 		return -EFAULT;
 
-	int ret = add_client_resource(client, &e->r.resource, release_transaction);
+	int ret = add_client_resource(client, &e->r.resource, release_transaction, NULL);
 	if (ret < 0)
 		return ret;
 
@@ -787,8 +808,12 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 	r->data    = payload;
 	r->length  = length;
 
-	ret = add_client_resource(handler->client, &r->resource, release_request);
-	if (ret < 0)
+	u32 tstamp = fw_request_get_timestamp(request);
+	u32 handle;
+
+	ret = add_client_resource(handler->client, &r->resource, release_request,
+				  &handle);
+	if (ret)
 		goto failed;
 
 	if (handler->client->version < FW_CDEV_VERSION_EVENT_REQUEST2) {
@@ -801,7 +826,7 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 		req->tcode	= tcode;
 		req->offset	= offset;
 		req->length	= length;
-		req->handle	= r->resource.handle;
+		req->handle	= handle;
 		req->closure	= handler->closure;
 		event_size0	= sizeof(*req);
 	} else if (handler->client->version < FW_CDEV_VERSION_EVENT_ASYNC_TSTAMP) {
@@ -815,7 +840,7 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 		req->card	= card->index;
 		req->generation	= generation;
 		req->length	= length;
-		req->handle	= r->resource.handle;
+		req->handle	= handle;
 		req->closure	= handler->closure;
 		event_size0	= sizeof(*req);
 	} else {
@@ -829,14 +854,14 @@ static void handle_request(struct fw_card *card, struct fw_request *request,
 		req->card	= card->index;
 		req->generation	= generation;
 		req->length	= length;
-		req->handle	= r->resource.handle;
+		req->handle	= handle;
 		req->closure	= handler->closure;
-		req->tstamp	= fw_request_get_timestamp(request);
+		req->tstamp	= tstamp;
 		event_size0	= sizeof(*req);
 	}
 
 	queue_event(handler->client, &e->event,
-		    &e->req, event_size0, r->data, length);
+		    &e->req, event_size0, payload, length);
 	return;
 
  failed:
@@ -890,12 +915,12 @@ static int ioctl_allocate(struct client *client, union ioctl_arg *arg)
 	}
 	a->offset = r->handler.offset;
 
-	ret = add_client_resource(client, &r->resource, release_address_handler);
+	ret = add_client_resource(client, &r->resource, release_address_handler,
+				  &a->handle);
 	if (ret < 0) {
 		release_address_handler(client, &r->resource);
 		return ret;
 	}
-	a->handle = r->resource.handle;
 
 	return 0;
 }
@@ -986,12 +1011,13 @@ static int ioctl_add_descriptor(struct client *client, union ioctl_arg *arg)
 	if (ret < 0)
 		return ret;
 
-	ret = add_client_resource(client, &r->resource, release_descriptor);
+	ret = add_client_resource(client, &r->resource, release_descriptor,
+				  &a->handle);
 	if (ret < 0) {
 		fw_core_remove_descriptor(&r->descriptor);
 		return ret;
 	}
-	a->handle = no_free_ptr(r)->resource.handle;
+	retain_and_null_ptr(r);
 
 	return 0;
 }
@@ -1464,7 +1490,7 @@ static int ioctl_allocate_iso_resource(struct client *client, union ioctl_arg *a
 	e2->iso_resource.closure = request->closure;
 	e2->iso_resource.type = FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED;
 
-	err = add_client_resource(client, &r->resource, release_iso_resource_auto);
+	err = add_client_resource(client, &r->resource, release_iso_resource_auto, NULL);
 	if (err < 0)
 		return err;
 	request->handle = r->resource.handle;
-- 
2.56.1.987.g2ec0ab4260-goog

