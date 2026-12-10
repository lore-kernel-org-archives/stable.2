Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862557;
	b=VIjP7Hz9KGJvxhnrkLLDocTRCp8ofb9gFG/h9lsiq4b3gqqGeQQ6l+tFuHMbEiYk6e0q
	 jOR5m6GcuSoE2+B0xyM8CrrpDpfi6hcVALdx+rGWj1Ukf/2qUfV6a8tO/dRCjvy7a9/k/
	 qZOGQwexXko+dVLEosxt5V73/TsoVV0c4om6EWhr0Y5aMWxg2QMJugAah6tr0zxSKB4um
	 LnIAfJiAG6B2AHzzkwPfRyeN0bz/j0GAcBZPe7S8PlA2qIQfLaK6YjUEMcklMk75fBv2v
	 0fhCENFRiLwFflhNAY48O5h36vPBKcEHrPQEKHyro+AoP7E8jnocuCgIQnqrAJWQwdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
	b=x1/CeTWZtZys7BJjJ3nKFRBrjEqX4772JbSzbz57DQp4OsnGqpSRvfPSZqAnOe46Yoqb
	 0o1S0bkCvzSldVsJYM+XpwG32qt6J2dcOAVPS3Ds9vLXSg7twdIFaw0WB34YaG1lwktMU
	 bOHu5JftPFU673HRLfrx6Rsnmp3PgrEJq1IilMnBuwhYEvdEeyUIGK4gWOq+Vs0E+dgTg
	 05hcrmF5JlK0iVjN2QnvauBkG4hlHacrwkbPtYXCOP5K9UygEVsbSbpQVzAyXJg/1EgLN
	 oTRvLeZr+EiYpoT3TZW3O9F0ysOnxk8xFyMw1fUSzd1YIr+T9GRmE1vnNdOIr9eq6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6GeNyV5;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD209606A69B
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD209606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I6GeNyV5
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4f5baa543baso764523fac.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862556; x=1797467356; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=I6GeNyV5605yCLGbZfQik7j/zrClR8x0uBGV8cCLI+KrvahHpfoIzet4SW7a22E4Yw
         IlRWtOSJYVHOxH0VPgjt4XK0SCYlCQuMMZbMzMXXnp2cyoXytrLV9Nv6Z2kCLc2POZQk
         F6ieWHf2wxg9iYD9BVwkR+WaEmT4NYw0v7R6huzpiKq6owrt37FKWnUg+mcKnpYAZzPZ
         fHZkb+C9t5Rzxl9oYCiEnIgvmwp3tlEw1azbNsDdct/ty2LjzZidqWW3SG6FKAurts8x
         fn+WesAd96AHTA+NfYYMjDAdG3DbcXCmgWFylh2nidiMm1lf3inZWUADElyN+km7HjpP
         7qHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862556; x=1797467356;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJqJvCnV75qjCDqEHFfGQoyIgjTb/qOHmUyefsDGpck=;
        b=yC50U4M7Dvw3aBtK3/3K+uv//P6wMcbcj24GYVP3Pc3whLXzl55GjnmCy+vKeiElby
         N87+21sbU6be78AJCXxvpqB1j85RIbSF3jaPXPe+Pw8s70N9LJoGbWLX4btmFIYGwwkY
         0zNE97Zowmt05/Sp9KhT52IkHZ8ETi0kyNpm8SJWvTRe82PF1lxNEAAldoihBnqOZSO1
         2HVqrmsAIbZoFiDxYhQ/SMghR77NVmrl+esgW6P22WrxxhVIhlBUDhtT9jYSD8nDR2HM
         hGPqAVPqL2cIx0NoOAQHrTxT/J8NvxV/nQvLrHhLvrXECpxCwT+pdJUMiVPf2+9VfoWr
         CBZQ==
X-Forwarded-Encrypted: i=1; AL+hErFlXLKLOQyzwHIOZHt6bkQz8KPo8WXQWavSM+3YgJIlxIUQ4bwTF7zd1Z5WsrIFKiBGlMktHME=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iqR4a8pjflPcMXAIR1gK3zMVCFoCJJfPRlVGPDMseV6GSrGk4
	FJ/it8kmtdqlsZ5YRe/ykM7yPOc7RcH8e0oo/oEhP3aOSLMKMYoK7hVC
X-Gm-Gg: AZFdTZcRS4EKdN92qvjZwcv1fgMcS//HcZ00FwoXE8FT2CvWYAaPLnyC5C5mBFdQxdO
	zkUQTAOJJrviKCoGFcvuYQkqMh/v9XPiCtxKWz6UjtfBoCRv1zzFUot1IM2fRNGvEb875TZfAp/
	+iNwOK7jkymDnmde/xWFlGceignieqWjFmF/WuPpdO09MyMLs+IzyLgX3qlMauET9eVsblAVHzx
	hVm2rJ9pNR/2mRfz09y66R30U0oynt8QnzKlDdGtWEAVmj+CQKSWw/1pbg04uENjkG4E5KsEwwj
	u8Cq9NlGYVkPpvZ2ve5Y16nGk2oin3gmkr4h3HlFs4LBXrNuUjpQrleT9iMcqHL6Sbjv46FV402
	RCEs8Xl5tF8ToYBg9W6HpxonOulsCftjOdw9AK5yDfPx5nZBr109+h1yb8nWBYZ4avnX850GlCH
	pv6pWbnOuC0/oLi9Yg05tTJKcPoUUfklRPiNPZVckk82GbUOd3oGHpe/3ZV5l1wIaUPJ+Ex9BLr
	fIGs8VBHGb2nWSjjnLQgxF/SSx1L8XrsjKnPrqkShVrWexjag8Gg4n7oTjIalkXilUunmD2OXGs
	a5mpfpcYzVjn/7gjwU4oNrUlfBw5eQ46tj2M7wpY7iJTnGG7fe8tNR3wl6VspSINeMD09d7om/N
	J1s91S7UywLSrS6wUaFohsLLj5S+u23C/Wx6yaP8J+B90bX5snVjb6+UnlUcnDsjvfeH6muCOj5
	yPM6wpwnImc+1x4F/o8IsV1lMNP0WaVJt70cUA6XKXO56Bq58S0d0n95k=
X-Received: by 2002:a05:6870:2110:b0:494:b8f4:9a22 with SMTP id 586e51a60fabf-4f5118408b3mr3392436fac.28.1796862555697;
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:07 -0700
Subject: [PATCH v7 4/5] mtdchar: bound OOB reads to the data in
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-4-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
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
index 7e1ea2f7584e..c4d4d19adaac 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -790,6 +790,9 @@ mtdchar_read_ioctl(struct mtd_info *mtd, struct mtd_read_req __user *argp)
 		if (ops.len == mtd->erasesize)
 			ops.len -= mtd_mod_by_ws(req.start + ops.len, mtd);
 
+		if (ops.len < req.len)
+			adjust_oob_length(mtd, req.start, &ops);
+
 		ret = mtd_read_oob(mtd, (loff_t)req.start, &ops);
 
 		req.ecc_stats.uncorrectable_errors +=

-- 
2.53.0

