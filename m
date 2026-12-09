Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800094;
	b=2+ZrW/RmjSn/88IVZYrCIZGBz/VRkpH58UL2BOGkXPeUU4ag/1UPBR0LQ++YHqbC5ozj
	 nqLiycnXLYwsJXEZAvNp8zVVq00b90b9HitKuUavYOxEbCeC+4HLsaHhu1WTKzWBfZPi1
	 +OFzLnBN4vjNrMxCmYCXAJ8MDEHHMkJyGn/ZDIj3MwXu74Dfq7yGzwr1ljtg/M8TB49sE
	 Da6UxhhAjy1xZPQf2gqcqlOr+J2q9KmBcUxTYo9NvuiMXQFE4WO2PqRA8FQJjNBeJmtcI
	 Z5DQhAIDCz9w5FlMYCVWCi5o7ooOe5iTvwZkJ+HLVb9j+lDrHWY3oInuj1yHUNJhTfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
	b=pHf+eYhPVsgHH+P4HbeqKXotzp6voTMgtjxvtDuluRrqWbhEs0RaeMCEVxEQOSvnyFpn
	 SVTV3WlT37b6JKKxCgXnprmsNMC/yQ51UJX6HxBgBLWTguiG5G8obqyxrXxUwE5dPSGLn
	 1G6HbRug6CSZ0G9IZNJ/oJX6dNIpGt2xHSgR/hXTheK+0764+kEHAeMhxXjU+Uif02dnm
	 nF3VMX3VFepy+mjsQ1sqvpY1A6FLaK5wx1LfYBDw5H3Lt6ANrFileVHQEys3QNeMXdKFg
	 eBowe35Vu6jBJmgnZkkKDZ0VFCa8xj6iubbNV3ycCiutJEQCNjhUBuExaysrzk/BNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M9z5M1B;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A99606A336
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A99606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M9z5M1B
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b3a39d0dso353555a34.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796800093; x=1797404893; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=0M9z5M1BV43VBwPVUFGtuAj/Bez0007tAQZKtJpR1OJFVIPHvX/55tCw0ZBL5G79mR
         3ijMGSlpgzOhaAGe0MPrhxUkTIdPZig1sB7VA0nNZZd1hyqoLDVwDEPeYl7Trg7Aqugh
         PAb39OE9txf555nLoT6osTmD++r2gNx11AX1pAuRZtphDzFFH4ctW1YP9+JKAnBOvfa9
         VTgGx2Nv0CHHGrr9HKhZVSjAZEDQoTLliBe7z6dqLVxqOMg0jgDGx6XR9ZXeJgJ6wr8n
         Ur6Zo/Ypdup3vuQQFM2ALY10WNO/m99+bOrMufhfNzUgPEA1xxKOSymNVPPZLHfpIrNY
         N2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800093; x=1797404893;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDLZTrbx9guE3KoOGP40kj1AtnwjBZIR3jrW88VyD3k=;
        b=TAyrKXD7SjCUm6mQKtwZQrm5wIdaYzYqn7fVpM9jbG29SCkdGIxGMnZMQjuaWE5Cjk
         /UzsKjnJbeac+Eef6U+b299Ahf1yKsx2/yeL0VQ/5QCQW4pou0V0up0dDSJ5XBf7VZLM
         M85Zi1necxWQ1NrJUbyjylhVwWpAGxJrw+ic57gFOPazHcXMS1vMWARWnkRNaXOAkBR/
         gHvHBhbirL3IVGYX66lDzhK1r0X8XeGziXYY/kIztJtAHWQiGcDacMiZeWowAuG+z8xr
         BJX2jMfAeALGXTgc8Udo0+D0Rvk+PpbRAWliTZ2Q1L+1nCbxC83AESOrqWsThZ7eihHa
         WOJQ==
X-Forwarded-Encrypted: i=1; AL+hErGFbCTs4JDUkOdaXGnuN+TMAmSsXSuH9CU6wZASs8HLWgYJHKOQVgvRprzTi2Ps+mhvLlFLjr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bgY6091bbjRAdIwoKbtxLvtDF+NC+XBnLdCeQRuM8q31GXnRF
	xajZVqjUZaZeI2m1H+lF+2/1yHUqVymCwYsZcX8KgL83EpnFO9LSL6St
X-Gm-Gg: AZFdTZfUo3LSlPLu+toT+db3byUU5ncmGrXCyf0BCQ0IwG/Yui2r0LbCdSWIOUMXCKf
	9aPcKMyczlxi5OqmPNanQkQSvk7JhlISpDWOf8xvTOQlKpT3VaMXHoKwM+NvWfWws9gczPeeTQ4
	HvyKOX4d1wbYn+f7jfc7TV/xLAlao6sQCL+x83M0dAxygH0clswS0R6BF89HGCKoFqxJGLWLGJT
	1Eud/IFyV9HMd7ChDzS+sRyyL0i2jPRa5f3Jpn/TCujgMXZQ8bmegSWVupktlI5NzqCxD/Q4Gqo
	gAwQ593jBX3pLP5hPV7jAFR6w4lTTvdSsfMag/0uYB04IyL05Yzcn/0AkqzhEL+Ro+rqsRsmXNd
	okAc43FoViKk/lEuDcfs7qx//u3IHUYo3dpL991q59L6DOOx3LXJj4IXOllQaZApPv8FrMMfTLL
	ZlEnl2MelbxAHLYulFuCba9s7SBT0/KR7CJES/3go4Y47V+GDHRcdVH5vzXgotpFm0RIB7GfUSm
	az7v+mgojvBkf+WE8jzumplAkXZiMcFPHkh+EHNp7edSP8H4yjpCYJA97XoqsJR8f3WJHvAQ7m2
	fVFbOdMy4HASgf+25AzqwoUF0q9rRzuWNlGWfqmKaX76YtN8VdlsQ5310qD+B1k45ULrdaiQ2lY
	23Gjv/KapMEVqgldl3dZ6i+YYpZFr8k8c3XZR6aP0UDnrLBmWS5VSTL+Sa5YXfe6q1D9zR8o3zO
	uCSUoJC16yNNCEBr7+4ZorjrBASUC3ocx/nZ4JHgj4Ys7f+ARKDfBu792cPWvKxmEl5XhAr22gV
	FnO
X-Received: by 2002:a05:6830:3102:b0:862:c089:d895 with SMTP id 46e09a7af769-8643bf1ce5amr1371145a34.0.1796800092932;
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm1565149a34.25.2026.12.08.23.08.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:08:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 00:08:03 -0700
Subject: [PATCH v5 1/2] mtdchar: bound OOB reads to the data in
 intermediate chunks
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v5-1-bc0f54822071@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on SPI-NAND can return the spare areas of some pages twice and
never return those of later pages, while reporting both lengths in full.

MEMREAD limits the data and the spare bytes of each chunk separately,
each to erasesize bytes. spinand_mtd_regular_page_read() walks the pages
with nanddev_io_for_each_page(), which stops only when both the data and
the spare bytes are done, so a chunk whose spare bytes cover more pages
than its data also reads spare areas past its last data page. The next
chunk starts after the data bytes alone and reads those spare areas
again. mtd_io_emulated_slc() iterates the same way for SLC-mode
partitions of MLC NAND.

For example, on a W25N01GV (2048-byte pages, 64 spare bytes, 64 pages
per block), an 8 MiB MEMREAD in MTD_OPS_PLACE_OOB mode with all 256 KiB
of its spare bytes reads the spare areas of pages 0-2047 in its first
call and those of pages 64-2111 in its second. Userspace gets the spare
areas of pages 64-2047 twice and never gets those of pages 2112-4095.
Other raw NAND reads are not affected, because nand_do_read_ops() stops
at the last data page.

Limit the spare bytes of each intermediate chunk to its data pages, as
adjust_oob_length() already does for MEMWRITE. Leave the final chunk
unchanged so that SPI-NAND still returns spare areas past the data when
no data chunk follows.

Fixes: 095bb6e44eb1 ("mtdchar: add MEMREAD ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index cbc7114686b9..ad8d5cdb79e7 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -770,6 +770,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

