Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900222;
	b=klQsRUho953w3/X2g/DTOg7H5Sh1LdXZRePC5Yo0GcW2gBNjQ73tae7hClMSh+ZaoXEH
	 MvOT6T2SAw/z2a4zn3ln3jExwn8crCHISDNQLSSOveqa0tubjQT3vhELzM0gtYxWmf6WO
	 quotEUvGU9fWszNdVJK0ovqZApk/SX96/4zEXjTsiYDLC1V67I/azJ44okZG2QQNyahbT
	 QernIwPxf2MhX2mEJrO6abd64ldKgYZK24wr3H/cB+uGSUaizjuR4fuIebwpLxcGH4JBG
	 lKlot44R/tRHTdq1atwRBBW2hvcTyXxUvwjXCijhFM2p7DclBbYtKq1UOOjThP3jWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900222;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RAP3nJZzm3rgmcoHucFh3ddddmVsbTU6U1gV4FkcAGQ=;
	b=P2ZdC0B/LcV63uEaawUO6AVCyeU44zS/bjXpVJzIVbfShOjW5yayIdS/6caS+HKQCo5L
	 ncBPPAiXH2l/LkO9WxU3b0uyJpThlzqPuS982gwB4TDXwnqSkRpj8R2lTg2trXmmEe+oH
	 BbclRr4qRd+sDyUoOrn0srHTC9yBMSqiwBhMyF002h8sWALUVAqzKbSqzpTYdzz5gS5aA
	 0po1pow7e0LsQ8UwDSbUtZhfdIhYGiJrwYccGgkiBXgfYA7DEZyqWR0JHe9xvLuUPAKbp
	 ReFotReXFsU4htCmw7SQy4eXKf09JU9p/v9c1aCIjodSOSxIOGhUwAMPitQWBJZiQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mrG5KJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CA1606A689
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0mrG5KJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458001F000C4;
	Sat,  2 Jan 2027 14:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798900221;
	bh=RAP3nJZzm3rgmcoHucFh3ddddmVsbTU6U1gV4FkcAGQ=;
	h=Subject:To:Cc:From:Date;
	b=0mrG5KJmRmaxbNlzyZY/7ZsXFCh0F1V8mn+x9OFI3TezkHFyLrSo4FwjvegDlWAe2
	 hUJHWhhgUyxPPBjJSI/XqD5BqxiYt46ndSq1CsiQShNIBE2dJWhwpyYPOzZxIRQROT
	 DvFiQzhM04PFO1U34QgUKjzuwbGOO4konnVr0AGQ=
Subject: FAILED: patch "[PATCH] hwrng: virtio - prevent use-after-free after a failed restore" failed to apply to 6.12-stable tree
To: blum@kernel.org,herbert@gondor.apana.org.au,prasannatsmkumar@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 02 Jan 2027 15:30:43 +0100
Message-ID: <2027010243-catalyst-stoop-f17f@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x a3eaee98eecc4d3f97ed347a1ca652f5234ac47c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2027010243-catalyst-stoop-f17f@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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
 

