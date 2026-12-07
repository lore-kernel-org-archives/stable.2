Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649215;
	b=UOwf3HfRbaYkIZlcdg7Y1D4GW2QDjOpc+zekxoXyfKVG1VxjFU2Yi520Z8jaOisJMR3s
	 eGaJnTq3NMEDWRmIfhKFi55TLlqoH1mFYEF3Uq0MomrLFaj8CRoEaP6Sz8+IyBKTjq4xs
	 bY9tI5g4H0KQIjdPYDMdommhKsrIg46xGLpSu3go82ix/MDGWIlUZS8aDlDC7qzDgHIBb
	 45nF9Hv0WgCdpJA0dZLwoOQa4qgt06SmPc+TxuXJE1a4LIGDS5cwmW23sAB5dfklkBmZ1
	 ulFyNAUgAO4rXsK7FH7Mhld+JsY1UEkvC87ZqGXnN1SBZMq0xaFnEYFn0a92WNEYCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649215;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xhwUYj19oHFQaCa0e/rmZFC395gYU8WfwUzwlwVlaDY=;
	b=Q3NMnk5Snll2QluGPxqjwV2omnJIFGwdmExG+d7+NYIppTD7DeQUlY8MN/aEMgD3/vjM
	 /hK6lCDGzy7Llnwp6TdQZlQFY1Y8hXjMm2G9RUMfb8j9cBsLUjv40zOB19mJfLl75VvRE
	 aaYvYzZmbnBWW8JKbF5zleji6ApvBkSraCuS/5rxbMxUSy6YOR/b9JJZTflg4SVodt/u/
	 /4EyqetZM3y2J4Q3B6lY/FNV0YrExtctmv3Ptg+YsCtiu1mX0Ns4xrmKjggbz+yR9Vs5U
	 kpzhhwPgLgSZpQVrfhimFXYHgMyEqvUCA889kddD+CsCwot31q6wAKx2dtJ412iV43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxST8LOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DB7606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bxST8LOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B891F00A07;
	Mon,  7 Dec 2026 13:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649214;
	bh=xhwUYj19oHFQaCa0e/rmZFC395gYU8WfwUzwlwVlaDY=;
	h=Subject:To:Cc:From:Date;
	b=bxST8LOctjV/78HbCLaQx/u0kqICjqhMdImvOunODrCyuonJgAbOYzjvQsPyzLadH
	 0kOEKYbU2RbqkHanqW47+JLruf+edIbIA/615lUnxZtrUbcW4nuFM/JJQUzQ6c6YfC
	 Qr36NBWbgvZ1nEcbXi7zAWO8C3vTyb57qNAuDnhA=
Subject: FAILED: patch "[PATCH] nvmet: fix one-byte overflow in configfs string show" failed to apply to 7.3-stable tree
To: rongh7426@gmail.com,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:13:32 +0900
Message-ID: <2026120732-consult-saddling-68c9@gregkh>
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
git cherry-pick -x da4d3b7a809a62d230d05aea80272f7682e890e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120732-consult-saddling-68c9@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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

