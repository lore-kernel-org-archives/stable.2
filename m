Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746304;
	b=z0oFqcmcEBxAqXuh7XxmgaJBJGuOVNxmg48entfRhkzzRTwKTnKYmskDW8KCkG/HdWm+
	 B4XG710d6tnZsATbJvdRl325ozlJld+j30nP57RKUOye5IESDm+d8fWFyYZKNO9rdNFKE
	 OJMPHQJzfdMgnjlKKECr06/q+3RKXfVlmTrX8dIdHqqFbz6GkdYhLatsTR7ADNWh6ZDco
	 qbTcmLFvmbbX23yW3aArWWfWS+K1tttWJICIjcF7kkA9HcJGYHtJsHMfbHbBfslyMEUuv
	 fsYUknHdlBMdVRtBio+2uHhsgPjkQjCN0dAH1eFF4LHA8D81xv0vTAEyw0PIGAhj1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ku7fu5/jOO9oNJ649ZNJ+Kl54Tssxee5IVkPWlxwxOw=;
	b=3bjR9zcsxoFctqKD1FxuoWfJuCOj6D2TXH0CH5k4bOIdeefi/QsH2436br4vNo2XDmcb
	 CJ+XXmtlH3aRwtFumdq+WEddI0lzlkcjjULLKeQcfqnRLkWnJInkT+Du0uPLYaXhRHxGA
	 ty8xche4F2B+XqPgy4F40brAMR3Z1E7kGgmOkAmL21eUAJAkSGlXt52e5cagEmMjdl4SN
	 VYypCK9JySikujjxXf8ALUkrJljXNDM9AY/y5uzV8P5Y9vR/4kcbHsbAI4OfdniVRnian
	 xHBoPrKuJwn9QT7+i6KftEYNB5oOERq5UXZO7kk8jnRJ8AIYh4RGI0LDrxyMsqbgtzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aupBM47f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2BE606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aupBM47f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D111F00936;
	Tue,  8 Dec 2026 16:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746303;
	bh=ku7fu5/jOO9oNJ649ZNJ+Kl54Tssxee5IVkPWlxwxOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aupBM47fVCUGS3Tx6rz9o3pRG3RiGve/SqrutOPZiIVFGho64v3Pv4OwnYXfxXnBP
	 U7CNhQFyqyFbfPjS6ifrfwXtt8wD7auOfdIJxt5zXlPCtpQPOabq3MtHGE05bPNVjJ
	 xVEIscVuTRT+uRuFwYtVv2WQV8oGbA6+9LBJm/rHdqB1vmKzHUGmZSROICxTc31mzB
	 8ci89n5tIAPYGq0xfLwDEgeSctOYJ7EBJF2jbG6J3qvUTTrrJ7pRXLuqo8OaKc520x
	 mIGA1ffEgiKOSfYTZUEWSdbiUDlA8qSNTVuUrEUZ5Tv7HCexNsrfpYWg678W2rVMR3
	 bD/tTqHcmMuTw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lin Tzu Yang <rongh7426@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvmet: fix one-byte overflow in configfs string show callbacks
Date: Tue,  8 Dec 2026 11:11:41 -0500
Message-ID: <20261208161134.2786363-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120737-apostle-maternity-4d29@gregkh>
References: <2026120737-apostle-maternity-4d29@gregkh>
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
index 314877fe2f4da..cf7f788f27f46 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -416,7 +416,8 @@ CONFIGFS_ATTR(nvmet_, addr_tsas);
  */
 static ssize_t nvmet_ns_device_path_show(struct config_item *item, char *page)
 {
-	return sprintf(page, "%s\n", to_nvmet_ns(item)->device_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n",
+			 to_nvmet_ns(item)->device_path);
 }
 
 static ssize_t nvmet_ns_device_path_store(struct config_item *item,
@@ -1958,7 +1959,7 @@ static ssize_t nvmet_host_dhchap_key_show(struct config_item *item,
 	if (!dhchap_secret)
 		ret = sprintf(page, "\n");
 	else
-		ret = sprintf(page, "%s\n", dhchap_secret);
+		ret = scnprintf(page, PAGE_SIZE, "%s\n", dhchap_secret);
 	up_read(&nvmet_config_sem);
 	return ret;
 }
@@ -1991,7 +1992,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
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

