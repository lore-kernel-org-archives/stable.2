Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375813;
	b=NogZlNxRhsWDQnTWHfwD7OHBlkmVYfQFFtNVyNrUDc8ujrzAJj1fPOx0cawSkuHe/NO8
	 sHxFMwsGkVrEA4xiqCMPZS/dmaUqj5z5ROfty0TNf2HcG3JTk1ZFqrsJeEm7m0JgLcjJg
	 CQu6NZKF3he7g5MlO5OToWzvbwJpiM/7CQvYBA8noiZ4iYZIwgMIlHw8HUmFsgoyColD/
	 OwKu7rG2+25+myXi3Gykj2yeRDGDRgvCm5sTt6c+TePKtDBqfc3ZW8qElPUNuBWOmR2kX
	 ENsTw1CUfRn7ThE9YgyTlzMOdqxhcuUxCofhO7ntPVYlg30z8e1Rgqtfh8aOYKn7v8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
	b=5TpORzPz7wqq1Pu52aJpLJlyJmlrUnNEGeYth0brG21oHIPpR23mKYcMSL3JBdxtnIQv
	 7ULyLwNDzYNsAJX0eBm9+m5vJ7qg7EmkvMkzR7o//czV3ofX+Q6ghRb3tuhyBGUekwEp7
	 LONePHqnn05CkbpMcTVn+3t9VjlCGgo1KdC8tpVE9OPi8el2xuW+x5BY/1W5dITqeUZNU
	 vBiGW1CFbUchnBBdYlmy6AiGGLRyRKKwghJH9BejhXgy+1GeLteXvw2tY0kFk81AHioEQ
	 9tQ2+wUATbTz/NRrA8MEqN4au9Ju/38L60187aBRnA2x+ve7WnIjIFT/KqGKLp6HaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8yuknG0;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E8A606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 09:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E8A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8yuknG0
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so427041b3a.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 01:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375812; x=1796980612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=p8yuknG0RF3YsM5roZbowuxX8gozoexnovBqhUmmhwqjdi+FYIPIrM1j9clqN128sr
         KAk+ctqDKCtF+DZqhAYGvy4pgw1Pb8EgcPQxUWp7l2uJH276U5r/gPW9R9ToVVL6lu5G
         Ph2Algnp/I0K1VnA3om0wemlTvj0abmupZy1yenixqtVTXZrZc99dWZAT0MaAr98uKA+
         0acXnpd07qa2zkA8XO0wPgcn9g+hIEz+BbzY96W7UwPb+Aa/egPW48UP+V4U1L8hblv9
         n6oEA/In2HqiIqv5N1dyz8/r8OKEYegLiHwHnVSiJSDKcHGeThYSB1tAbpeYAYjWHYsn
         QKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375812; x=1796980612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXqB+piwjkEJ19ntlj5UslOO4MopgECCkMO54YeMotQ=;
        b=xUG6UhkbssHUSvBTm7VusFXa6Wot6EXAV7vcZzTF6sPZ4WjwdxpXa3X7rowN6G4aeQ
         99FjEuecjF5eUekopgY2gbqXmG2brCPwWI7K3uAnQoS6y4e+0jA2ubrKzl2n/fPVmaMR
         J+inhuFd08/TEiikRZK7lxDThsW4vI2o9S7AbYwoIrWxo/b27lYa4hNJudBRHVRcydfq
         INo1Whj9P4JMuoooreOmmzbZsBbKy+pljFRYfqVKQJBobmbYvZGrEAsyI8W3z2SBdFNq
         8CK8aJwAVMf6vneaFzN1DFW0TDf8TdCfXJxIrYZYl1rhfPRXtKKkhyUFkkfztc1ke/Ha
         geIg==
X-Forwarded-Encrypted: i=1; AL+hErHv5E90PHyWzwKKE0UIIrwx1YK7tUl8HuuUDzIJyis/kQmCmVtnHJ+dBV3WE3715xIsoV47lnA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1gFxdPiP4aIfrcS6a1O+a8hO6sn6o+XsL7WBAVseGuvu53gHj
	tpsusdx+AF7gS0T0EKUFAqp3noGShbueuhrDWd3OZkJsnVaa53x+d0ts
X-Gm-Gg: AZFdTZeG7ZM/YjL0kvwFSdOXcrX24Lm33bdZVXGZare0kX79XWqHRfo5eGFfELhqY8B
	tNfCy4WC266z/D2H8JvUjlZwrdFzTGP2se5SCgl7aiIIxO3XsaJE0ypgcNGGRVGJ+t7+L9TT4q0
	dV+7hiS7JUV+dlIBS0LW5dApaNFMxY5oipLLQboCLwWbvPmAy9lOsf/g4TzzAiE6xLS2Kt0ChTP
	Bqyp2pyvYNHkD1fuZ4nGk2jmhSyY/Wc9WRU91/M1DGw5vDsdHwIoNXIfTBoCa8J1WCO7RkPlYuq
	wvf5RNYiUf+9JQJlt2Yde47/+9YhjjPeqoR4WdxvqOkPxJBxkk8BJJcjktcgD2wNeG39jnDmg+Z
	kEKVukPRUy1ygFNdXYiv1C5ctg/7ke1L2iidF7xkbdU5HsGuyh0jbyHssG0sfSK4jjgI6A/1JbH
	lTZf8E1WPCtLrg09EGu8+6FFo/AQNuXrHrMsF6FvnGP1z6StwqI1DH0D0RCpy0fZU6rjXa6hWQi
	3GhxV+CHI5dtHNPlGch1KDLNZM3uIqhKIu9/kbbXK4wxTGtqTa7vXQdNNWv79x3joyduwRB0P5c
	hnDvx3Ci1AUp8kxMJMJ0yFao0uMGHRcFbg==
X-Received: by 2002:a17:90b:37d0:b0:3ac:80dc:f419 with SMTP id 98e67ed59e1d1-3b5e06a234cmr1178475a91.25.1796375812069;
        Fri, 04 Dec 2026 01:16:52 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:51 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Fri,  4 Dec 2026 17:16:38 +0800
Message-Id: <20261204091640.444442-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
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

mtdchar_read() and mtdchar_write() initialize the bounce buffer
size with the raw count from userspace, then clamp count to what
actually remains in the device.  The bounce buffer therefore gets
allocated with the unclamped size: a read() of a few MiB near the
end of a small device allocates a few MiB of bounce buffer to
carry only a few KiB, which wastes memory and vmalloc space and
may even fail with -ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/mtdchar.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac72931..2b6e70864bfbb 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -133,7 +133,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	size_t total_retlen=0;
 	int ret=0;
 	int len;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 
 	pr_debug("MTD_read\n");
@@ -148,6 +148,7 @@ static ssize_t mtdchar_read(struct file *file, char __user *buf, size_t count,
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
@@ -219,7 +220,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 {
 	struct mtd_file_info *mfi = file->private_data;
 	struct mtd_info *mtd = mfi->mtd;
-	size_t size = count;
+	size_t size;
 	char *kbuf;
 	size_t retlen;
 	size_t total_retlen=0;
@@ -237,6 +238,7 @@ static ssize_t mtdchar_write(struct file *file, const char __user *buf, size_t c
 	if (!count)
 		return 0;
 
+	size = count;
 	kbuf = mtd_kmalloc_up_to(mtd, &size);
 	if (!kbuf)
 		return -ENOMEM;
-- 
2.34.1

