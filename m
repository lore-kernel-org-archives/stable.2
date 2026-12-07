Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611097;
	b=F3TCjHuPMrITrK1pJpS6Z8H7mOjQz/SYBDsDMFkg9u/COZl0yHR3kb/MHllXpV3EtVUa
	 P+ZTsyMyXfY/59yBqzhxS+eDA+EHh2/LnSMaFRg+/j0p4KZw8U2z+KrLzM1E+leCepX0g
	 V/qWURf20fkWuLdT9LGNuR8ZtmB10j83dQNFjogXBTOfCDpAypsNQOaPfeiFO/zEjnUHh
	 8mgIRx+UCPIH23zJ2q89md2GVPCRzyKZ1x4MeWxHgghD6P/IApcnJq+oSZHfGjdqu6+mu
	 HZfC6a+MF/LBUB3Df2gx05DamgqsmxW56/LVrY3L0Ub6vZ2zo0L/R39n4t6DNUiRAPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
	b=qYChsqdiQ+Q2Zn/7TG1BtHsfk08fd0dss7FNvc93NNFTOg3qRAf2Sv7mMnPSBB9Wf2Bu
	 gw5+Pa2lMskirXReltdBC/WDLEFIcKPPKVOC9BVvZuUsaQouuyagwza9juNplUfrNmvIj
	 CB4Ke/s0ffI+6B4/vWDUqKjjAIPAx/k6RwmilvVhu46yqFqxquQTwYvZ2Tez50RR/NUmh
	 I3TmGaAaBjyIcOzVMrVgGKHNJDlEHeeGwK+o9NiPRkp4AHctG+r9+Amn0Hs5mN6gpED5N
	 NNVk/VNbu1pQ0EiaOhRqO1+STYrcMgU6d7zU2uQ2LIF8TxQPo+AA4N5FI4N4umHin7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgh7czjJ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480E7606A332
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480E7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dgh7czjJ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1821656a91.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611096; x=1797215896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=Dgh7czjJZCQ7/oYG4JRTAOpR0izvA8Hk5/+AhGVGAb3kpQ1zYxDg9y1B6c78JukXOL
         D0YXHlluVltcRhJO5zGfnsFxIGve7OTb+rJAtuxBmQh3tAwo2JxG5RqfuJ8jACyngj6S
         2J1zToRuTxAhLrc1clETefEMUfgHQbriOJpf6+jK2enmVw89v0BH0YivNVbCZaJ2bYN9
         G6SdL3pUcDj/I5AHwKrRqso/+U91u+z76IsHYZt28sKSUvBNZ2BB5MNSZboPWxhWprDd
         p6781DimYNbsqtDe5NZh5kOl7wcWlg8ZXAOvZvlEyFgCAathCqXsJJnrknJhDty3+vc3
         S2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611096; x=1797215896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5e3kNDR9UbObQE4ufQRimg+KzdPbz2wJvyUbw+ku6s=;
        b=TtwUT8PsOFQZip6eG2RRp6h7bx++ZfH+PmdcyNBAUTOKK8UjlCnumC4zv8hooz/r2T
         lEbrnTYiLz9jUAHOk0ZM29+EqKVM7aDbqs0IHLCjZ1W5E3EgN7JkaERTr5825jyjuDvu
         xNDROgVKVcjBOYf2VTCfYproeQAEtWhPzpuhA9GDP8pHZd0ZlZUNsPJlR368WAzTAqvg
         BMWGwndDfvCFMyG+RyJ/DsJ6jPGV0RfAM/L59lEq2kdCm+AYcExF4KKX9Rf7aH6BcrvX
         mrBjlPaVsCVGBv13mVTS4WnSdzPaKwDYDm4w6Ci05bebKkgVuVoE2V5hGLlnLqfFCywn
         pR1A==
X-Forwarded-Encrypted: i=1; AL+hErFFMoc4PhhEz2uhmpP88PJLjLyUOt+fjh9uij4FyUaldGM1BCrf3oDajkaGRr33gaJgzEXBTt0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpd3eT84AQaGolRaUzF8Ve0Slg4plll2/LSVkd4L6A7MkmARwd
	kySb4aucgE5a9jMsaaDwbczR1V5gjxYBBYHWCkfEwZ8t4NGjildnGatw
X-Gm-Gg: AZFdTZewVv4r5atZGvANMSqyTdu54r+tJ+IiG7ooDG37YNDRmxwDnIPkGH6BNISPWKV
	xf6xSz2Zy65y5QS/qpeJzt8n5tbi7RqNjCyTk8dIKhN+hhDzi9E1k12q05+z9pjYQoENx+Aknk6
	FZn4qaEVwPUq2h3hx2nZ8CmlG21g/bu7/F0MT9WWqDZx7JxK4HUoZdkPYJjMOhyLb5Scj3+9OPk
	DiQSKBPnbMB9CD3A37hBN0p3jujhUi0yQUP6IpTJyiRlQbjZcbQOEnwr5mdG+sSujqrAyHwaCFu
	A+BDbeJZhnbLG0OhxpUMPbk3zZF+WeXyqD8GbD5gA0Nj0bPGAqtgkCLKQTLKfKWNoTg0c/Ssbot
	MhwYNYENbT2VNM3392VXOf/+WM8knrEjrZiWgDYO+zHbp8UDGjcqEA8VEzEsqOOwEPrlPcL8K0n
	LvzxGc8XSyBbHe6VwpGZzqNXb5kP7AakIp6r5AyACadOHnjjYHeRwfQ4hoA5J+3BBy19d2NUynP
	aVTsDxWxWaBqSY9csOWOGk09pF65uQij4xKgur0kCI1kzBIT9R75NbC4TjLf//M+aomNMKRjdub
	grJYvRa+i0A0yrYzf7thhbBoqnTqKVwiDg==
X-Received: by 2002:a17:90b:2d4e:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b5e0622a67mr7235625a91.32.1796611096539;
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5019935a91.0.2026.12.06.18.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:38:16 -0800 (PST)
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
Subject: [PATCH v5 2/4] mtd: mtdchar: clamp bounce buffer size to the remaining transfer
Date: Mon,  7 Dec 2026 10:37:59 +0800
Message-Id: <20261207023801.1784434-3-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
References: <20261207023801.1784434-1-leeonion.muyu@gmail.com>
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
carry only a few KiB, which wastes memory and may even fail with
-ENOMEM for a trivially small transfer.

Set the bounce buffer size after count has been clamped.

Fixes: 3e45cf5e85a4 ("mtd: mtdchar: retry large buffer allocations")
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

