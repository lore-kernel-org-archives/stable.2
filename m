Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983042;
	b=qun8HoIcQtNVWp75XwbDbWvSZuEAIeXS9TVwLMzXQE68qNmohPQ1dHbgri4xcz3WFeoa
	 KpfxpBtjX5emS5jMf4ZcNV7tUO0speXINzHwGFgA0+gokSJblkAyobJ/NrNT8XXd9CJL7
	 8/Ayj113pdKFAjQyGg+eskUNaBQ9YbVX+8WTrE49VJUwNI5yX0nl1mUuOsqWc/TV68pya
	 nxuAqScKqMGNX8GdgdtjKWClVuaOOXx3qQbjg5NomqkgZoKBvEwYK4a9TlZfT7iFcRRfj
	 6x19t7liDIClm4Xno42yGrhcmVe5d3V0Y79OBNpQO16Kk6oBx282kpkxro/f2Ukvhlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MUNIzaP3NIxrIyuGcF6QfPTBUtcjcH0NIEuTElsu6+0=;
	b=vayYkzzofM6sGJtizKR4MPDbmgOgB5mwir9QrQIeub6FFwIHFCX0X2isETLStA+zqewI
	 eZOwm+c3r0vyD6n8r5VVhsdr8uRbYz9o/8Er1ntMIMQqz3c5tyydElIWUQ3DC/ttPIEye
	 xotvEJ8N0qmiTpsgWVNZ96jBwmzVf9S8V9RpciTVEAtgYCxAT49YQh8IlyJQBAbA5ZCL6
	 0qZCkUTLCWlTJcMBUxFCqLGJJDDPxDxO2Cci8jNnDzRX8hEZFRfQQYMLzXxDJzCdO+XdQ
	 +TYU0GIa7qpvoJYOWnAOGMdVrBzGpG58VPTaagiodNd3hTju8DLj2XZPZIa5rgTgktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OL40A4PV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC643606A680;
	Fri, 11 Dec 2026 09:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OL40A4PV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1641F0093B;
	Fri, 11 Dec 2026 09:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983042;
	bh=MUNIzaP3NIxrIyuGcF6QfPTBUtcjcH0NIEuTElsu6+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OL40A4PVC2zwvLxqSeltBlIQmWbDdUgMeJWLe3ZJ3dJoADLuJKiekWDaaZzx/QXpL
	 L0/U95pBmJAkfS6l7TSVvPZU/pnjOLRMEMabF96rlYcpeGFyJtMcmzEdUbqTFxRexy
	 Z/69elSngbKd0M4e+nJ0Ooh7gQd/RI0ZkmrWjEmKuVuLFz6m7vtiiZLzO/rt6p+eH5
	 +vwtwo01/F4OCoGgVywhDpRdpyVCanRRBsIAXtjbmx7znRyj8CR6iyq02ItmLo/SmY
	 1uqHO64gURsIi3qGqB7lE2WWT+qG+cUMU3Jn+0Updg5PyqwmXJ2zXAWWD6po+R8ZHY
	 nXQrOGJKiUKAg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kristian Hoegsberg <krh@bitplanet.net>,
	=?UTF-8?q?Kristian=20H=C3=B8gsberg?= <krh@redhat.com>,
	Stefan Richter <stefanr@s5r6.in-berlin.de>,
	linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] firewire: core-cdev: Publish iso buffer atomically under iso_context_mutex
Date: Fri, 11 Dec 2026 09:55:37 +0000
Message-ID: <20261211095650.3293141-5-lee@kernel.org>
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

fw_device_op_mmap() populates client->buffer.pages before DMA mapping
and vm_map_pages_zero() complete, and destroys client->buffer on error
without holding client->iso_context_mutex.  A concurrent
ioctl_queue_iso() can observe a half-initialised or being-destroyed
buffer and dereference NULL dma_addrs or freed pages.

Build the isochronous buffer in a local struct fw_iso_buffer while
holding client->iso_context_mutex, publishing client->buffer and
client->vm_start only once allocation, DMA mapping, and
vm_map_pages_zero() all succeed.  In ioctl_queue_iso(), snapshot ctx,
vm_start, and buffer_end under client->iso_context_mutex before
reading from user space.

Fixes: 9aad8125389a ("firewire: Split the iso buffer out from fw_iso_context and avoid vmalloc.")
Closes: https://sashiko.dev/#/bug/linux-4a353c06-3c0c-488c-9351-d58b4cf2fc9e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/firewire/core-cdev.c | 61 ++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 27 deletions(-)

diff --git a/drivers/firewire/core-cdev.c b/drivers/firewire/core-cdev.c
index bbcadc31b395..07584a880cb8 100644
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1166,14 +1166,21 @@ static int ioctl_queue_iso(struct client *client, union ioctl_arg *arg)
 {
 	struct fw_cdev_queue_iso *a = &arg->queue_iso;
 	struct fw_cdev_iso_packet __user *p, *end, *next;
-	struct fw_iso_context *ctx = client->iso_context;
-	unsigned long payload, buffer_end, transmit_header_bytes = 0;
+	struct fw_iso_context *ctx;
+	unsigned long vm_start, payload, buffer_end, transmit_header_bytes = 0;
 	u32 control;
 	int count;
 	DEFINE_RAW_FLEX(struct fw_iso_packet, u, header, 64);
 
-	if (ctx == NULL || a->handle != 0)
-		return -EINVAL;
+	scoped_guard(mutex, &client->iso_context_mutex) {
+		ctx = client->iso_context;
+		if (!ctx || a->handle != 0)
+			return -EINVAL;
+
+		vm_start = client->vm_start;
+		buffer_end = client->buffer.pages ?
+			client->buffer.page_count << PAGE_SHIFT : 0;
+	}
 
 	/*
 	 * If the user passes a non-NULL data pointer, has mmap()'ed
@@ -1184,10 +1191,8 @@ static int ioctl_queue_iso(struct client *client, union ioctl_arg *arg)
 	 * use the indirect payload, the iso buffer need not be mapped
 	 * and the a->data pointer is ignored.
 	 */
-	payload = (unsigned long)a->data - client->vm_start;
-	buffer_end = client->buffer.page_count << PAGE_SHIFT;
-	if (a->data == 0 || client->buffer.pages == NULL ||
-	    payload >= buffer_end) {
+	payload = (unsigned long)a->data - vm_start;
+	if (a->data == 0 || !buffer_end || payload >= buffer_end) {
 		payload = 0;
 		buffer_end = 0;
 	}
@@ -1253,7 +1258,7 @@ static int ioctl_queue_iso(struct client *client, union ioctl_arg *arg)
 
 	a->size    -= uptr_to_u64(p) - a->packets;
 	a->packets  = uptr_to_u64(p);
-	a->data     = client->vm_start + payload;
+	a->data     = vm_start + payload;
 
 	return count;
 }
@@ -1885,51 +1890,53 @@ static long fw_device_op_ioctl(struct file *file,
 static int fw_device_op_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct client *client = file->private_data;
+	struct fw_iso_buffer buffer = {};
 	unsigned long size;
 	int page_count, ret;
 
 	if (fw_device_is_shutdown(client->device))
 		return -ENODEV;
 
-	/* FIXME: We could support multiple buffers, but we don't. */
-	if (client->buffer.pages != NULL)
-		return -EBUSY;
-
 	if (!(vma->vm_flags & VM_SHARED))
 		return -EINVAL;
 
 	if (vma->vm_start & ~PAGE_MASK)
 		return -EINVAL;
 
-	client->vm_start = vma->vm_start;
 	size = vma->vm_end - vma->vm_start;
 	page_count = size >> PAGE_SHIFT;
 	if (size & ~PAGE_MASK)
 		return -EINVAL;
 
-	ret = fw_iso_buffer_alloc(&client->buffer, page_count);
+	guard(mutex)(&client->iso_context_mutex);
+
+	/* FIXME: We could support multiple buffers, but we don't. */
+	if (client->buffer.pages)
+		return -EBUSY;
+
+	ret = fw_iso_buffer_alloc(&buffer, page_count);
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(mutex, &client->iso_context_mutex) {
-		// The direction of DMA can be determined if the isochronous context is already
-		// allocated. If not, the DMA mapping operation is postponed after the allocation.
-		if (client->iso_context) {
-			ret = fw_iso_buffer_map_dma(&client->buffer, client->device->card,
-						    iso_dma_direction(client->iso_context));
-			if (ret < 0)
-				goto fail;
-		}
+	// The direction of DMA can be determined if the isochronous context is already
+	// allocated. If not, the DMA mapping operation is postponed after the allocation.
+	if (client->iso_context) {
+		ret = fw_iso_buffer_map_dma(&buffer, client->device->card,
+					    iso_dma_direction(client->iso_context));
+		if (ret < 0)
+			goto fail;
 	}
 
-	ret = vm_map_pages_zero(vma, client->buffer.pages,
-				client->buffer.page_count);
+	ret = vm_map_pages_zero(vma, buffer.pages, buffer.page_count);
 	if (ret < 0)
 		goto fail;
 
+	client->vm_start = vma->vm_start;
+	client->buffer = buffer;
+
 	return 0;
  fail:
-	fw_iso_buffer_destroy(&client->buffer, client->device->card);
+	fw_iso_buffer_destroy(&buffer, client->device->card);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

