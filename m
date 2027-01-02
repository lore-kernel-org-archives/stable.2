Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900224;
	b=aJP6hwhNRvvVZnYp3GoEcrW9DQydc50NmjxnVTwMOea6m9DtCXLFMfxSHKNtFCYzKfZb
	 kepSglD0FENFQV91qUV0uf47ThD41UV+50foSj7AGySuiI8rh5Hs54z9zslf01W6V8j8q
	 bfqX9fS9Ef5qWo9P5noyaeOTMqU+CATUpW+Ms9Tj9eWgZ0r1srlKKZr91OpBZ7fNJr8Sx
	 ZXgYhJYRX9xb3YjBWyQbGCKNmJ4uvnFnQndTsz3uBjMOIglvSMOGXZaL1t5zDLliP0j3a
	 ua6ifEtt+qdj9Fo+ZhpQy7XxpX89DOh3dDvg8S02/6aav/7yjE2Tn5+0NzBcCImJfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900224;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5wk6YHFJTusXIIj1d3rF+60wBCng/pTI1X/yb+Kegag=;
	b=wn/35DDiCSVINo1r4C6CTwVRt5dFZDmNa8Ovx43M76SK+NNAMyW74QVI5duqn7NcFpsV
	 tXym7G/1t+sELUmVA0XXT8JQwkpvi4WJZUQxtCwxrteUZ1SJ8AqWGqVMrmsGcrjeet94f
	 UxzA2tJi5RWe8imGEcvikHJLGnrS5oCItMwL9E+UfFEQKZtt+vrQ8vsZ+DgS2IbL4Fy+L
	 ni2GaLHTO7zpJjVmw6YXRlmiOKx4JCOVidL7Lsq72rwGmRxBDOrr9SCoHu3S8fAgx7ER9
	 yGESzeH6htR32YWbjC6PG9dMs5bErPl+vuqIcg27bvGwKZJX++EtVMqfzhQucZFjYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j29CTGGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53438606A68B
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j29CTGGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D941F000C4;
	Sat,  2 Jan 2027 14:30:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900224;
	bh=5wk6YHFJTusXIIj1d3rF+60wBCng/pTI1X/yb+Kegag=;
	h=Subject:To:Cc:From:Date;
	b=j29CTGGPQ6R/vbcyY4bAJ6iqJUARP/Y4TQ94muB/IIERBxXMhPXutaaKW96z8DBOd
	 7DfC8GiMKWJuPJ5YRTDMIlcZ1w8y07J7CDrxhJiyoCKLcsQODl3QQyjVLhq4PQZEgs
	 k5fViL6gLBUfFm6pY9RGjyqrhfxfnInLKvfWhrrc=
Subject: FAILED: patch "[PATCH] hwrng: virtio - prevent use-after-free after a failed restore" failed to apply to 6.6-stable tree
To: blum@kernel.org,herbert@gondor.apana.org.au,prasannatsmkumar@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:43 +0100
Message-ID: <2027010243-tidal-scrooge-224c@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x a3eaee98eecc4d3f97ed347a1ca652f5234ac47c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010243-tidal-scrooge-224c@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

