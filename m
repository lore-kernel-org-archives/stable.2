Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215608;
	b=3CQVNd0eVbgLiTqv2Rd1bO6qAhUGKcIZvwzdqrXpKpB2ux8ej9SmeBtyjdmNZjZdkpx3
	 RjMZbRAfxG+CwWyW/A1up939iXFgl3qy3nCWIk63Ru64Jw7SZdZz+gZ+4TlkgBZGlLwZ2
	 LALmDN35rEgGMPS4LDYcdE6jvy2499xj8F/DFVtPZLCWsrY7cIGOFu5e5TNidmnirmeFF
	 4hhTW+L9Vjbe+TR3aZRbzyU2s6eaxKV4fytvrt9XPEXprmGdMNvpJVI+jSvsE7nuk1ODz
	 EmH3H0nmApslaPGYrt04TdJqDsnZr7aKbhhZkLxwKFZrceR2N49KDuz8mnmmR6uP6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215608;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PVCQzVEXraxkaht8PH2+LuRYwCsmFs7xllLDGUL3Y1A=;
	b=yfN2cBzDW3sn4NatWBM/vGuz2qK0zJggA7cSRyVLh0ylxPB01ZHEctopH30UMubYTrDP
	 bGl/A+dIj203ozcDOlSJEcS2tMHIVlCeThGyRP4yLTgHNcEpJe245ESWdZYWvPSv+de7+
	 Y6KX1EwrqLPek8up9wvIGJFe31K375+C5J+WmtuJz9via3TWUl7LL+i2Taw3aMEr8TR83
	 mwiC88xdpgmMueD2S8H3p3Yq6PvFrHjnBc0H6NGRMNACQ6/seLlNM4hUEkU5Kkg5IIhmo
	 Abm6EZjep9eDJdUORDDrOlwuOWI3qjM/Eb8RPkQAEmdgPQJizxw60DLYkPTj6GFSOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iUet7bjt;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8859606A327;
	Mon, 14 Dec 2026 02:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8859606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=iUet7bjt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=iUet7bjttBlIyRpqYP+u3l/EgaLRlBJVrb8OKgddJgw/QNGLVFvjainxp7BFxG4xgwaUDNNd78NTK
	 fr0fzMyawiGDSKzmlULonigjPStvhvaPJMwefBBrHQ1zd4Y42JyV0oD58k/vKARSCQL5xRamHYkp06
	 g6kMulYdasMChW6Q=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1f556d611-96b8b;
	Mon, 14 Dec 2026 10:33:17 +0800 (CST)
X-RM-TRANSID:2ee86b1f556d611-96b8b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b1f556bf81-67650;
	Mon, 14 Dec 2026 10:33:17 +0800 (CST)
X-RM-TRANSID:2ee26b1f556bf81-67650
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: Amit Shah <amit@kernel.org>
Cc: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Arnd Bergmann <arnd@arndb.de>,
	"Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	"Jiaming Fan" <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] virtio_console: treat the ports as unplugged after a failed restore
Date: Mon, 14 Dec 2026 10:33:13 +0800
Message-ID: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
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

virtcons_freeze() frees the virtqueues, but the ports keep their
in_vq/out_vq pointers.  If virtcons_restore() then fails in
init_vqs(), the driver stays bound and those pointers dangle.

Mark the ports unplugged in the restore error path, like unplug_port()
does: the buffer paths already bail out on !port->portdev.  Make
remove_vqs() idempotent and skip the freeze() teardown when it has
already run.  Also guard port_fops_splice_write(), which lacks a
portdev check even on the plain unplug path.

Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
On Wed, Dec 09, 2026 at 04:48:15PM +0200, Michael S. Tsirkin wrote:
> Quite intrusive. A simpler way to handle this?

Reuse the unplug state: the restore error path marks the ports
unplugged, and the existing !port->portdev checks do the rest.
pm_freezing stays set across a failed restore, so TX needs nothing
(Jiaming Fan's pm_freezing idea would work too, but is redundant).

 drivers/char/virtio_console.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..80aee982d371 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	};
 	unsigned int occupancy;
 
+	if (!port->portdev)
+		return -ENODEV;
+
 	/*
 	 * Rproc_serial does not yet support splice. To support splice
 	 * pipe_to_sg() must allocate dma-buffers and copy content from
@@ -1962,6 +1965,9 @@ static void remove_vqs(struct ports_device *portdev)
 	struct virtqueue *vq;
 	bool multiport = use_multiport(portdev);
 
+	if (!portdev->in_vqs)
+		return;
+
 	virtio_device_for_each_vq(portdev->vdev, vq) {
 		struct port_buffer *buf;
 		unsigned int len;
@@ -1987,6 +1993,8 @@ static void remove_vqs(struct ports_device *portdev)
 	portdev->vdev->config->del_vqs(portdev->vdev);
 	kfree(portdev->in_vqs);
 	kfree(portdev->out_vqs);
+	portdev->in_vqs = NULL;
+	portdev->out_vqs = NULL;
 }
 
 static void virtcons_remove(struct virtio_device *vdev)
@@ -2188,6 +2196,9 @@ static int virtcons_freeze(struct virtio_device *vdev)
 
 	portdev = vdev->priv;
 
+	if (!portdev->in_vqs)
+		return 0;
+
 	/*
 	 * Block TX paths (put_chars, __send_to_port) before resetting the
 	 * device and tearing down virtqueues.  This prevents races with
@@ -2245,8 +2256,13 @@ static int virtcons_restore(struct virtio_device *vdev)
 	portdev = vdev->priv;
 
 	ret = init_vqs(portdev);
-	if (ret)
+	if (ret) {
+		list_for_each_entry(port, &portdev->ports, list)
+			port->portdev = NULL;
+		portdev->in_vqs = NULL;
+		portdev->out_vqs = NULL;
 		return ret;
+	}
 
 	virtio_device_ready(portdev->vdev);
 
-- 
2.53.0.windows.1



