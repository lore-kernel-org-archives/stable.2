Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900226;
	b=Eye6k2xnMgDLbDpy4dd/CErB3cn9l39cNY6CHfI9G0sEWe0BX4S8yMvED1yObQ9C+3IU
	 He/deng9gtd8UcYZQtTXeJIkDR55c9uBYmSTuVWVw5UI9IIs0fLlGn3jcux/LjG8KLahu
	 ukmfU94TqnLwW04OClh8hrWVzB8Gqnf78oQ4W3pwDkKnA4Vvo3230Pv4q1Up5pzOuhBMa
	 UDT0kkApDUvF5LkDpULTgfBTKhsyE7NpqmvGNtUjRgUDz5QZ8v8yGCLO6fWGv97uHsdsk
	 obXc1lTuxg1QCkRQYQZS6MI2S+NiHklCSi1MSzYR1Dwk92AHMJpkLPnsAo8mW78kJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900226;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KAXu34K4QYizpe6k1oLzH+l/EbjLoW28Gt8Cugg1MHE=;
	b=P32auFiK2wu5GpXAMlWASumQDl2WRDTJ0Wxd38BO+CIggBQxipmkNqE7Novufb1K/UYa
	 9yOeIPMbP4lnExGb4yMWqt9Yp2EIXTsXaQqPDilD0qNs2DBzcg4iLY2dK+BTYBs7qj/uA
	 XPnxImHgNwV6DFOahzxL6Vmy1INLPPpkR7kFfaYM0rVGMWTa79c9JLdyTdLJqPD+b1zc8
	 nYH4xF8enaw4Mqol5NM9X7UcJpmUi+97w0dOyqebdWy0Ri0c0h5MmYQrLNfu8pF/DM8Dm
	 XPsCWFrDdWajo6IZ6IH8LvVZyRrdjfGJHLvj2oQqo+bhoGOABCFrSxLEmRHkEyUwOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SdvwTrxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7AE606A68D
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SdvwTrxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385171F000C4;
	Sat,  2 Jan 2027 14:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900226;
	bh=KAXu34K4QYizpe6k1oLzH+l/EbjLoW28Gt8Cugg1MHE=;
	h=Subject:To:Cc:From:Date;
	b=SdvwTrxW936yhCtlRc8ZZRXnt7RoDdKRWEijTlfXCHEKdzLTnWyKJXpAbzCPxo1t1
	 gWs+XAE1JSMsfuH3nB3Kgz0/WUV5qaIpLXaeG49ZDVI2E8TeKKyQBIZpV6xHZ1bh8U
	 CGKbXzn/tXtldpBZsjrJ+IRzgftfaE+94giVrZJQ=
Subject: FAILED: patch "[PATCH] hwrng: virtio - prevent use-after-free after a failed restore" failed to apply to 7.3-stable tree
To: blum@kernel.org,herbert@gondor.apana.org.au,prasannatsmkumar@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:43 +0100
Message-ID: <2027010242-underfed-quickstep-22ba@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x a3eaee98eecc4d3f97ed347a1ca652f5234ac47c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010242-underfed-quickstep-22ba@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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
 

