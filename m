Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900219;
	b=3Wza8FU2lxy3tvqOei35IAoaABAbhESQMHRmt/v2hTIi2Jwlew1IguIYG2YjtVR1+tj7
	 6JTXx0iy8KtTWxqioBeAl9/kybRugcrM1JPKocFvP4T50pk/r2XOO3R1kz55lQDzxgxaB
	 j2MqMA+cYkdIWLWFkJnH+JWMe2dZrrbs9bLIhbjKW0KDRvX/C9ThwCNR7myDLHLFsxLnq
	 rCLbCig47cOEfq7T9WUN1oRQo7peikSaGvtMNZs6oMnFweieJ7TiayqLlinh7ZXZJSBSI
	 o1ZFhS8WGaKR1S95uXytA7X/juDOWDp9tBbOUvCg23Ab/0v3Mmz5vCoRZbbmlCcr0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900219;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnJj6A7jzWuoMlNJHr9zxgHn6Lg+DrBX/g+w6cLwZjw=;
	b=txLob0n03o7YfxowWrN16NkBKqJaze4R/34W3WbsEvAbt8vB3uGTG0wjKKX2a/qF+RLy
	 3iJeEFGWVbJhKyOQ1/EGgephhmR0LNJF1A6ri2dxBIRsUKe143HKUj6jPHQX8jIDI4PkJ
	 ONoZ19M4ydlS2SHF/mUL5M1ybwjGEu8tRV0xB0akcjOcC1lEJs3ZpzsSvQT1bRI9rGHRn
	 EioeT+U2f6mrAcxYgh8SNpku9IgG4jQ5eJqJNVxe1utRX0ITz9SwoNo1g+z1zsRGKEvg9
	 zJnXexTcz4rpn8WVC1QApCO4wg7xkxPbNVRbpmoTSSIYDeuhSemXunt5eG01q/JbQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=migiRShA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60994606A68D
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=migiRShA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEB721F000CA;
	Sat,  2 Jan 2027 14:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900219;
	bh=GnJj6A7jzWuoMlNJHr9zxgHn6Lg+DrBX/g+w6cLwZjw=;
	h=Subject:To:Cc:From:Date;
	b=migiRShAVFs1zppbplhGIaqtFgpkdTzBqC3hY3vlx5r5A+pFACSBmmVUrkXISdwlm
	 lYZ9Me6cjiSih8JWquv9DW+OFQBcNmS6Ol0NyxSHAmhvi46OP5/B8RKan/T+zt8KyA
	 1RQfseUjiRPwf4Bj4pdMRznZB/F/eUTssXKuLjgw=
Subject: FAILED: patch "[PATCH] hwrng: virtio - prevent use-after-free after a failed restore" failed to apply to 6.18-stable tree
To: blum@kernel.org,herbert@gondor.apana.org.au,prasannatsmkumar@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:43 +0100
Message-ID: <2027010243-plunging-virus-9b43@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x a3eaee98eecc4d3f97ed347a1ca652f5234ac47c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010243-plunging-virus-9b43@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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
 

