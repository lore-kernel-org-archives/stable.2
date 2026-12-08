Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745821;
	b=44vBSykYb4/BEV87Y6qVmll+ucczQJEE8ZRqwbEh9XV7N/vPpekDosJAunt0kwHTMUnm
	 E9LapGY35kutMlPuBzFe8mL4CkpWguTQ5FnSMX2K0mHIfcurqH1k9GdeNEMhpDJi5vltw
	 z/H53IATqBK8UbR0pCYRKk4fR87JxxU/tuKshLxoDIDxcnL0idCPS4cLZZU3IFTmXPsCw
	 kLj1Fig0K+YmihvuvgAYl7eKlrlTfx3Xaw+PjEXzJ2qnCOzxb5YzW4YdLYOi5j3jh7Rrw
	 xI5CxHToDyHpAbXdSM3Sl0faSelfsjCMSnmAX1nZydhXdGrhK7WpCyfPcJ/aHs6RRpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i6qRzUlrTj/cHkjm9McYzNPRpNZulh7e3z4ljDjGR5o=;
	b=Emck8EnRdZVaOCa36LZdtolb/0uvKR/osX1aziLMWeeYA3T6wRlqOUWMMZJmMokq0fmu
	 tAlW4BeQjRaKMxx++IsrfD1yLElB/y6BSgqVIe+Yj/CE4VNSF+Lze/gieZUJJ/vi3cXYH
	 /7AimxJxlWLHcnUXoagK987wtp+LTH/H85YIz4sdT1QMR+ZKrnsfqVpRt1ikoEF1R26hU
	 NKhrwNsHbDNG1vhPwmna2a9kKfGxv8H5wX9Mhvs+vdvGYtvxvUqwqlpMEkCGTAA/b3EJn
	 vRxw3JEW8yfoWHBmI9NvDYhOG8bSqbwZ79z5F82f55/yjsaRXMwQKcVgtVEuqsPxw7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx8r0Gp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75EA606B434
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nx8r0Gp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3AE1F00A06;
	Tue,  8 Dec 2026 16:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745821;
	bh=i6qRzUlrTj/cHkjm9McYzNPRpNZulh7e3z4ljDjGR5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nx8r0Gp3ViGsiZz95yVs9EeGahRo7z+KqvQvooySDOwPvflIaF/OSVcZlAsNwajN/
	 xe7IzGuyF5S0yKia8RgqhlOSNt6yPXOJKMGtfD1FYUdGGoLJfH/R1H++nKRW1npJTH
	 z5wAM0AIExcME/NVgIt43EkE+zAeLYp6KEnEgI1tVOWGe97oq5Ch8zIDXk+JrspQAR
	 C0lO2+OqbLDwWtLMj5ZyO5RwnyW80FlZD4SlEK2CdZDvo1hd6VmHUp0TCbHsJQnb0b
	 viasfNPioQ8amQ7i9g6dbBkpgSQdrKKwaWC5h7iqeBBSabvJiw8gDJZ0VFt0cd+rBM
	 gdXA7hS7tvYug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Tue,  8 Dec 2026 11:03:39 -0500
Message-ID: <20261208160332.2745485-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120733-marry-utopia-b024@gregkh>
References: <2026120733-marry-utopia-b024@gregkh>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit da4d3b7a809a62d230d05aea80272f7682e890e2 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 238ed3be69e9e..266444452a904 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -505,7 +505,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -2191,7 +2192,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -2224,7 +2225,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
-- 
2.53.0

