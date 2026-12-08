Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773187;
	b=pP5y2kOfqAHvt7ce6qNCulTldMS6F2uzaiwlJhVTqMJs0hykKpXa1XHE1GmaHXhPNnHm
	 jSisILKKSkU5D2ofeyQduCpiYCw5ylRINaUGIbJhOBZEqA7D8a8qlv95bGgOuRBeDbwRf
	 shSW/OUK8P/Fj2Ld1kxTAxg8HrhUy+TrJeITf4SsVOr4juAVOEIi0gjuzHiCx+zb8j6Iv
	 7TwcsgGTOdejhqwF2PUFgRaYxrZnyVostEpa8psopIt8Nzt8ee7kUcaEvcke4qRjUk7/L
	 3nD5xnZiSyW1LgjhF1zGs4ASyrAEYJx2BL5fHBPv0QjuE4lkUSXy/JznzZlzqosUuDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
	b=YTS6k8dZGtPQW8fJZDsejSx+aHdhvNzSxzzjanzuTiTcygGln0GaxBmZXpDKfQX/1cTU
	 ILyC+lzAqzG0hU6jCMCINDtEMLh+zu2axs5whI7ubw563zbtTswBBlHw9Rx3SmNiJrfTE
	 AcLXJh+ULdIEkaluAdQz2TW7lpvPyoynhLBIFXT+oMyQDdf+XFrrC7hs60lFkQ/uVB48p
	 NdUZCzmvhywLXck9b4mtuXn3Y15Ezz8huBVJ48CEE+OBPqGCdcN1Hf+6YxkvmW6LQo4lr
	 43r8sixdqI/myqV1vWdPXfIJ06fzPZHXfFGraHW404WHLwrkfA9QSUn8BWaVLWWlJRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMTOfSI9;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F46606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMTOfSI9
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so3845505ad.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773186; x=1797377986; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
        b=kMTOfSI9jlT/TuWxbuJUBWYNMYL2FndpS58LjoqsZDanj6bKVpUO32QxsryG8e+GeJ
         C5cmV8Ic8xnRShxF4y6Sruq960hYxeOzkwkfRY+NZn/TeyJNDOy7nf2E9+U8/dqHyyGH
         /O+m1szZe/45POJuFMruPUHvzlZ3ZZBS+3m3H1AzJoIH1zb9tsjFE2H9z7nr3hzpcEOd
         bxazuXPpGSyrLA9pcoAwUusK2SL81krXUVulpfqWlNt2uRV7xC/vfRZXR+vUod5ul0mE
         q6EltaTsOC6bVTqL8RS5FLTfQqO6dfr43qLCFu3PkRUoiBIi1C/H32+HczcVlHNuiNH5
         rmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773186; x=1797377986;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
        b=lh817HYyefb+ZMF1RdSgoFJBv6ptmlg6eZlwFztWuQo/emRdUVFMZok6ipThxZkAEp
         eSXV6WTEFK/1bephnFoWxGgw5z1mVUkP1ZC/YJhL+98mJdCN5jxjWJKqxBesFzy5Bpd9
         16V1AsYUM+vF7fp3tOBxz8IN5Mwp9eorBWP58hpra4usrCvvm/VHKkhwDeuy2AW7A6uO
         FBqNINq6dYtGi5mdwcQL3S53NEVQVv9bqCzbJxFZ4Q8+8y4O1RK/7q+NkNTai/F5xDPJ
         5yVqD9tZglqs4WNqpi/KHFzmuCt1rBQvIygH5RjNp1tYk9G6FiHn7uVckXVGxPCpI9j1
         HsaA==
X-Forwarded-Encrypted: i=1; AL+hErHUAr1YT6j+oP8eUp0GG8xnOyOGHyHbHQOCL5tJ+xfNA4f3dnvi2+QhrUuIpfCai4rEQEdnP5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDYTEAFljSbD/0JZsgmro4QBVgxpK6H1t1zjCTxJI0BiuDPxjX
	ExFmnmrfwRWU2+gFfXjgaUqrkWshUV1WMYZYoe9JXpB3k7q2LOjvZOHEYKH833I+bpbDptmqyaH
	6Ag==
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4e86:b0:3a8:7096:9b48
 with SMTP id 98e67ed59e1d1-3b86f0ef687mr1336251a91.1.1796773185993; Tue, 08
 Dec 2026 15:39:45 -0800 (PST)
Date: Tue,  8 Dec 2026 23:39:35 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233935.1901668-1-elkin@google.com>
Subject: [PATCH] PM: hibernate: invalidate handle->buffer on snapshot write error
From: Elkin Cruz <elkin@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, linux-pm@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

snapshot_write_next() and snapshot_write_finalize() have handle state
hazards because /dev/snapshot (kernel/power/user.c) persists
snapshot_data.handle across write() and ioctl() calls:

1. Both get_buffer() call sites store its return value directly into
   handle->buffer before checking IS_ERR(), leaving an ERR_PTR() value
   in handle->buffer if get_buffer() fails. A subsequent unaligned
   write() or SNAPSHOT_ATOMIC_RESTORE then bypasses the NULL check in
   snapshot_write() or passes the ERR_PTR() to
   hibernate_restore_protect_page().
2. Error returns once handle->cur >= 1 (during header loading, bitmap
   creation, metadata PFN unpacking, prepare_image(), page protection,
   or get_buffer()) leave handle->buffer pointing at the previous
   metadata or read-only protected page, allowing subsequent write() or
   SNAPSHOT_ATOMIC_RESTORE calls to re-enter on partial state or fault
   writing to a protected page.
3. snapshot_write_finalize() neither rejects handles that have not
   entered the data-page phase (handle->cur <= nr_meta_pages + 1) or
   have a NULL handle->buffer, nor invalidates handle->buffer when
   invoked prematurely while copy pages remain or after protecting the
   final page.

Route all handle->cur >= 1 error paths in snapshot_write_next() through
an out_err label that clears handle->buffer, reject subsequent
snapshot_write_next() calls on an invalidated handle
(handle->cur && !handle->buffer) with -EINVAL, require a live data-phase
handle in snapshot_write_finalize(), and clear handle->buffer on
premature finalization or completion. Image page reclamation remains
the callers' responsibility (load_image_and_restore(), hibernate(),
SNAPSHOT_FREE, and snapshot_release()) so in-flight restore I/O bios
are drained before swsusp_free() runs, consistent with
commit cd9d27923e16 ("PM: hibernate: do not free the image in place
while restore I/O is in flight").

Also move the O_WRONLY and frozen permission check in
SNAPSHOT_ATOMIC_RESTORE ahead of snapshot_write_finalize() so calling
the ioctl on an O_RDONLY or unfrozen descriptor continues returning
-EPERM without attempting to finalize the handle.

Fixes: f577eb30afdc ("[PATCH] swsusp: low level interface")
Fixes: 69643279a88d ("Hibernate: Do not oops on resume if image data are incorrect")
Fixes: 734eba62cd32 ("PM: hibernate: Drain trailing zero pages on userspace restore")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 kernel/power/snapshot.c | 70 ++++++++++++++++++++++++++++-------------
 kernel/power/user.c     |  6 ++--
 2 files changed, 52 insertions(+), 24 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index fcacc0131599..a6b36377c7cd 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -2792,14 +2792,17 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
  * location computed by the data_of() macro.
  *
  * The function returns 0 to indicate the "end of file" condition.  Negative
- * numbers are returned on errors, in which cases the structure pointed to by
- * @handle is not updated and should not be used any more.
+ * numbers are returned on errors, after which the structure pointed to by
+ * @handle is invalidated and should not be used any more.
  */
 int snapshot_write_next(struct snapshot_handle *handle)
 {
 	static struct chain_allocator ca;
 	int error;
 
+	if (handle->cur && !handle->buffer)
+		return -EINVAL;
+
 next:
 	/* Check if we have already loaded the entire image */
 	if (handle->cur > 1 && handle->cur > nr_meta_pages + nr_copy_pages + nr_zero_pages)
@@ -2817,18 +2820,18 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	} else if (handle->cur == 1) {
 		error = load_header(buffer);
 		if (error)
-			return error;
+			goto out_err;
 
 		safe_pages_list = NULL;
 
 		error = memory_bm_create(&copy_bm, GFP_ATOMIC, PG_ANY);
 		if (error)
-			return error;
+			goto out_err;
 
 		error = memory_bm_create(&zero_bm, GFP_ATOMIC, PG_ANY);
 		if (error) {
 			memory_bm_free(&copy_bm, PG_UNSAFE_CLEAR);
-			return error;
+			goto out_err;
 		}
 		nr_zero_pages = 0;
 
@@ -2836,29 +2839,40 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	} else if (handle->cur <= nr_meta_pages + 1) {
 		error = unpack_orig_pfns(buffer, &copy_bm, &zero_bm);
 		if (error)
-			return error;
+			goto out_err;
 
 		if (handle->cur == nr_meta_pages + 1) {
+			void *buf;
+
 			error = prepare_image(&orig_bm, &copy_bm, &zero_bm);
 			if (error)
-				return error;
+				goto out_err;
 
 			chain_init(&ca, GFP_ATOMIC, PG_SAFE);
 			memory_bm_position_reset(&orig_bm);
 			memory_bm_position_reset(&zero_bm);
 			restore_pblist = NULL;
-			handle->buffer = get_buffer(&orig_bm, &ca);
-			if (IS_ERR(handle->buffer))
-				return PTR_ERR(handle->buffer);
+			buf = get_buffer(&orig_bm, &ca);
+			if (IS_ERR(buf)) {
+				error = PTR_ERR(buf);
+				goto out_err;
+			}
+			handle->buffer = buf;
 		}
 	} else {
+		void *buf;
+
 		copy_last_highmem_page();
 		error = hibernate_restore_protect_page(handle->buffer);
 		if (error)
-			return error;
-		handle->buffer = get_buffer(&orig_bm, &ca);
-		if (IS_ERR(handle->buffer))
-			return PTR_ERR(handle->buffer);
+			goto out_err;
+
+		buf = get_buffer(&orig_bm, &ca);
+		if (IS_ERR(buf)) {
+			error = PTR_ERR(buf);
+			goto out_err;
+		}
+		handle->buffer = buf;
 	}
 	handle->sync_read = (handle->buffer == buffer);
 	handle->cur++;
@@ -2871,6 +2885,10 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	}
 
 	return PAGE_SIZE;
+
+out_err:
+	handle->buffer = NULL;
+	return error;
 }
 
 /*
@@ -2885,25 +2903,35 @@ int snapshot_write_finalize(struct snapshot_handle *handle)
 {
 	int error;
 
+	if (!handle->buffer || handle->cur <= nr_meta_pages + 1)
+		return -ENODATA;
+
 	/*
-	 * Call snapshot_write_next() to drain any trailing zero pages,
-	 * but make sure we're in the data page region first.
+	 * Call snapshot_write_next() to drain any trailing zero pages.
 	 * This function can return PAGE_SIZE if the kernel was expecting
 	 * another copy page. Return -ENODATA in that situation.
 	 */
-	if (handle->cur > nr_meta_pages + 1) {
-		error = snapshot_write_next(handle);
-		if (error)
-			return error > 0 ? -ENODATA : error;
+	error = snapshot_write_next(handle);
+	if (error) {
+		if (error > 0) {
+			handle->buffer = NULL;
+			return -ENODATA;
+		}
+		return error;
 	}
+
 	copy_last_highmem_page();
 	error = hibernate_restore_protect_page(handle->buffer);
+	handle->buffer = NULL;
+	if (error)
+		return error;
+
 	/* Do that only if we have loaded the image entirely */
 	if (handle->cur > 1 && handle->cur > nr_meta_pages + nr_copy_pages + nr_zero_pages) {
 		memory_bm_recycle(&orig_bm);
 		free_highmem_data();
 	}
-	return error;
+	return 0;
 }
 
 int snapshot_image_loaded(struct snapshot_handle *handle)
diff --git a/kernel/power/user.c b/kernel/power/user.c
index 264c04846374..43d30bab6c87 100644
--- a/kernel/power/user.c
+++ b/kernel/power/user.c
@@ -324,13 +324,13 @@ static long snapshot_ioctl(struct file *filp, unsigned int cmd,
 		break;
 
 	case SNAPSHOT_ATOMIC_RESTORE:
-		error = snapshot_write_finalize(&data->handle);
-		if (error)
-			break;
 		if (data->mode != O_WRONLY || !data->frozen) {
 			error = -EPERM;
 			break;
 		}
+		error = snapshot_write_finalize(&data->handle);
+		if (error)
+			break;
 		if (!snapshot_image_loaded(&data->handle)) {
 			error = -ENODATA;
 			break;
-- 
2.56.1.987.g2ec0ab4260-goog

