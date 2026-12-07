Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649221;
	b=jrs1WdlAv4IJUQRPjzubIkjsaQ+GmgmENFiWJb5sxRll5gwCEv64r3ufHS5vesmW1EuJ
	 +94SGuJNkXcFGlzhFrNFgWtg+MCUksGesOiuQqdnEX8P5iHkZFjg2+b/6SRzQt6ChHeNL
	 G8dQHnD52VnZDmSzdpcvgoakwAeyeF2h/aCUbxLkti+6OElEDRc2YH/4eoVgiP4TDHXeS
	 easHSfN8dzMtJza62XRQk8armhKkLq9eysLGeOVg0mTC6oUM5T4KpOFoF/E1PP00W9dPd
	 0H26TGQ+PWZ/h7p0dWqo+J0FK8/SINQ1V2Zt+clN0JpvpQbrNEp89cgld5QeKktslBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649221;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j+d1zfjF3YlInV7dqB9oakYzvydyr+JttgJjx2eJcnU=;
	b=Ea99YRQRwWf/GDuTFJ4JgJwOZYzC2XhYrSzia2IfH4yGtjQZ/BkLBCuX5xTYMjPeL5XG
	 gLr2HaWcyusBVSbUgbDrXfP4ps8Ole5AHVlB2sg1MgrUIemZNorO65vagUAOwNy/JJ9UJ
	 NJ0MCquAwVAIsGgsGtMWyymV1aKDwRWNYPs4Cd4F7GRWbeGVmmJcXQCNl+sec69TGYXLy
	 /6zvsupgcYBF9mlBqpSBih1lwVTh5zcotGahS+J0d+lSeZaH8EgzRcQb631B6U38b2ZXr
	 2Kx1qDBCmtQAjS/QloiZVbCU37iPHyNvKU/EaSJjhl3NOkQTCkNOYpwqcw9T+TmkFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FB+dnEKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1600D606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FB+dnEKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F32C1F00A07;
	Mon,  7 Dec 2026 13:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649220;
	bh=j+d1zfjF3YlInV7dqB9oakYzvydyr+JttgJjx2eJcnU=;
	h=Subject:To:Cc:From:Date;
	b=FB+dnEKZJbnTTy8XHfiuWYkifZ2jLNE3CZ3qgCcRkvblmhR/oDt+cAt0S2ZstSGxc
	 bWiGZvtDXvg3w+rRnk1h3078kn+C85qA98giC0aymdI3yOVHyGFadDII2qyjQMj9hJ
	 +Bs0N8BwnM2aI+GIw27tKiXPL6W42O6e4pB0Zk3U=
Subject: FAILED: patch "[PATCH] nvmet: fix one-byte overflow in configfs string show" failed to apply to 6.12-stable tree
To: rongh7426@gmail.com,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:13:34 +0900
Message-ID: <2026120734-copious-clover-73c6@gregkh>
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
git cherry-pick -x da4d3b7a809a62d230d05aea80272f7682e890e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120734-copious-clover-73c6@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From da4d3b7a809a62d230d05aea80272f7682e890e2 Mon Sep 17 00:00:00 2001
From: Lin Tzu Yang <rongh7426@gmail.com>
Date: Mon, 30 Nov 2026 19:47:11 +0800
Subject: [PATCH] nvmet: fix one-byte overflow in configfs string show
 callbacks

The show callbacks for the namespace attribute device_path and the
host attributes dhchap_key and dhchap_ctrl_key print the stored string
with sprintf(page, "%s\n", ...). configfs accepts up to 4095 bytes in a
store, and the store side keeps them all, so with a 4095-byte value the
show writes the string, the newline and the terminating NUL, one byte
past the PAGE_SIZE buffer.

KASAN in a QEMU arm64 guest, after writing 4095 bytes to
namespaces/1/device_path and reading it back:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff0000127cf000 by task cat/4329
   vsnprintf+0xdd8/0xdfc
   sprintf+0xb0/0xec
   nvmet_ns_device_path_show+0x44/0x68
   configfs_read_iter+0x284/0x46c
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region

dhchap_key and dhchap_ctrl_key with "DHHC-1:00:" followed by 4085
bytes give the same report.

Use scnprintf() with PAGE_SIZE, as the passthru device_path show
already does. A value that does not fit loses its trailing newline
instead of overflowing the buffer.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 27c50fa533e7..f88a295bc1b0 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -531,7 +531,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2242,7 +2243,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2275,7 +2276,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }

