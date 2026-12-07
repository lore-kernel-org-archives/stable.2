Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649226;
	b=ORNzWeA4dwwTODYrt+s3ksHcZV2/e7T6cHypN33oJf/0e6A0tyjzlp1TxpaM3sU9l3XV
	 kvFnaq0zxNabiEFWuWIaV+e9ua+V/7fhf0eRNl5ocRuNN/VvAFa/+ySJYsaToK2LF/yDk
	 YGcHH+aRVet1vaP7Jqit/YmlNoMNfzNsZ/i+EL6SPJyqwSBH3ZPz6ew4yypKDfPYeuWGu
	 skN2RbOcchFbT3bK9Z814TtHUe1pGlAy6GQA74aiXDMR0s44wRymzFtm4jkuSbvmE4Ump
	 3j8Ih2auditIhIhSgWPsE9cHv8HH2EjVYQXe6oBJP4wVIWrja4P3KZNPLW7RbGSGUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649226;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RIDl1jURG695Y0PBamYzsXv8J67ezvYgYoSHSMaRrLo=;
	b=Mnn+hWiJ+5xJ4Px8KcaO/jOySxtdT00tWfPxt/C0XW/fdDXdW3hkUu8fnMUPBrYDWYMq
	 fDhEBCxXjN8AaU+l67BaGjxOjLnAfuP3X9CTDw0XSO9s2jZqbuaXihF8G3utz4JZgRYpK
	 FNzASmwsi1Lb4nRRQMOwPg8RPpvsXM2JXs2ETrN9tBDVxMV9a39NkhiKWDEMfPA0XsF+L
	 z7QDHOUHGuVMQ9MzP110EEfWciSqPZhC/KKMIuyjStJIylsMGVkAtXbxu1tgPQaMFOjxa
	 PDmtnYvoER/zoGAxFO9yYivIkQNgTZVstdcmYgRKy1TpY22HdYPuD7GVNl6i2/Lqeww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GJ6MjKiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E015606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GJ6MjKiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649801F0093B;
	Mon,  7 Dec 2026 13:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649225;
	bh=RIDl1jURG695Y0PBamYzsXv8J67ezvYgYoSHSMaRrLo=;
	h=Subject:To:Cc:From:Date;
	b=GJ6MjKiSm/ybgto1TLRk4e9FB8VqorWOTFOfkgyhxgDJAw8nbNLI8V5XRzIrlKz9N
	 8xHlsvvuWVcxC5e5YpYjB4SXbAZ8jk0vjGpYsSNTeSOq1RdA3RcIXqT5m2MIwJCevB
	 rsHwr2WNV5HHe9d5aWyDNgN3xiTr1W6ntk0iCSYg=
Subject: FAILED: patch "[PATCH] nvmet: fix one-byte overflow in configfs string show" failed to apply to 6.1-stable tree
To: rongh7426@gmail.com,kbusch@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:13:38 +0900
Message-ID: <2026120738-luckily-coauthor-84a3@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x da4d3b7a809a62d230d05aea80272f7682e890e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120738-luckily-coauthor-84a3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

