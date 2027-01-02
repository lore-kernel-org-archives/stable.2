Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900211;
	b=d2TN+JnptgNdnxkaLqkrIib06dvmJbaKQSrSqsT44Qod6awe4dHXoscd0jIs1ovTGqkK
	 1W9bWO9oQqJUhXvqXtwexSy4eLu4xGBj+j3tPqZBViPZYS2a3k/NtPwNP1IiUWUJZLAV9
	 B2XlNEBRKkptBVXjtFUdaIHwiT4/ByR9I0ZPmS40EgsxmhwzPVTmqsd6aoosS7UlEQWZr
	 zPFW3SbKVt4XuBA0rKR43TN8bAlW9H/+5a/P0rHZ5ywrzCffza5YFGHpBGdmxANboj7We
	 8cbxcf6PSKfPZJEkplCllKGLjlljkXC3YTIFK+yhcsPDDwoC/MZeI73r/Uy79af3f5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900211;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DQhMVwnz0KaWeP3WeY/HOD5OoVLLCSq52UYnPsGmoO0=;
	b=EJ3IkSZl3t6QuFYBlqQlYNXykqnmoWgxJx/9IS+hFUsGjjt+Mtabma8/7cXggMqS9dD8
	 knW2uQ0e5WzRe39J/SCJBoxZb8MJ52cISBAW+VF8FyVeO7mmJnMW3/Z9aXNz02P4cYesx
	 36Jib0fmQu050e39ZHj4tGb2OJS8icxW1F1KojAeCv/wHiQi5zmz0IBIRcvsP9kFfk9Nf
	 qxCyaCsf84eFTUcoPa7cfA6psn97Pezoyv8N7Xpzh9Lytf2KQr3yVqO+5LRbdglQIf8sW
	 B395TTda7uMvn7rmLlj6X9M47kskxwsjp3THUNYiwORa6O2u2qqVwzU41pkoh6axYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G50CjznQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D10606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G50CjznQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C871F000C4;
	Sat,  2 Jan 2027 14:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900210;
	bh=DQhMVwnz0KaWeP3WeY/HOD5OoVLLCSq52UYnPsGmoO0=;
	h=Subject:To:Cc:From:Date;
	b=G50CjznQRkSVTVvR5RqkpR+tMlxgBZOhNzf+7QjMfz2I1Q24KPMVX04LtRYXHumm/
	 5K52+n/4MjCmp+vEGtIAmP/dFNVR30H7SNIWVh805QSyrzJGhVXsEKgJFHV0Fr56lk
	 Ef3gG9b2wArVXcQaqu3QhDrpBowgcJnonU0wtRVc=
Subject: FAILED: patch "[PATCH] hwrng: virtio - prevent use-after-free after a failed restore" failed to apply to 7.4-stable tree
To: blum@kernel.org,herbert@gondor.apana.org.au,prasannatsmkumar@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:42 +0100
Message-ID: <2027010242-waving-brush-30a0@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.4-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.4.y
git checkout FETCH_HEAD
git cherry-pick -x a3eaee98eecc4d3f97ed347a1ca652f5234ac47c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010242-waving-brush-30a0@gregkh' --subject-prefix 'PATCH 7.4.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a3eaee98eecc4d3f97ed347a1ca652f5234ac47c Mon Sep 17 00:00:00 2001
From: Thorsten Blum <blum@kernel.org>
Date: Fri, 16 Oct 2026 12:36:40 +0200
Subject: [PATCH] hwrng: virtio - prevent use-after-free after a failed restore

remove_common() frees the driver data during freeze, but does not clear
vdev->priv, which points to freed memory. If probe_common() then fails
during restore, a later remove or freeze can dereference the dangling
pointer.

Clear vdev->priv on the probe_common() error cleanup path and before
freeing the driver data in remove_common(). Also reset the device and
return early from remove_common() if vdev->priv is already NULL for a
safe teardown after a failed restore.

Fixes: 08e53fbdb85c ("virtio-rng: support multiple virtio-rng devices")
Cc: stable@vger.kernel.org
Signed-off-by: Thorsten Blum <blum@kernel.org>
Reviewed-by: PrasannaKumar Muralidharan <prasannatsmkumar@gmail.com>.
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

diff --git a/drivers/char/hw_random/virtio-rng.c b/drivers/char/hw_random/virtio-rng.c
index f9982217247d..45d87c0614a5 100644
--- a/drivers/char/hw_random/virtio-rng.c
+++ b/drivers/char/hw_random/virtio-rng.c
@@ -190,6 +190,7 @@ static int probe_common(struct virtio_device *vdev)
 err_find:
 	ida_free(&rng_index_ida, index);
 err_ida:
+	vdev->priv = NULL;
 	kfree(vi);
 	return err;
 }
@@ -198,6 +199,11 @@ static void remove_common(struct virtio_device *vdev)
 {
 	struct virtrng_info *vi = vdev->priv;
 
+	if (!vi) {
+		virtio_reset_device(vdev);
+		return;
+	}
+
 	vi->hwrng_removed = true;
 	vi->data_avail = 0;
 	vi->data_idx = 0;
@@ -207,6 +213,7 @@ static void remove_common(struct virtio_device *vdev)
 	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
 	ida_free(&rng_index_ida, vi->index);
+	vdev->priv = NULL;
 	kfree(vi);
 }
 

