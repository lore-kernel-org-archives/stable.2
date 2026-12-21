Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828621;
	b=zExMq1uhdGruEyJLhuxFjxlI8q4nrdAk/uzfFm6DugFbKRVX0m01lN68Xk/e80P/ELM9
	 NMxeWGJjzIY4ZfYPsdPL92PIXlFw4yy9tMfGLt5jj4Z7cgroA3n2PYwhBFUx4t8WRx2uX
	 Dzfhqc3KDgST7VHgJzjO69U30KcIFT15ZHl6XEgOs+QrNwi2kG7Q4qTopN3KdEC1Ncvhy
	 FSJfGU+ZOFAp+eyOdn7SjAghgIxdSRfGHqoW/+Fy41r9iBemyrYc/yMv6sVtvGoSRRGHD
	 Pt6+1+Lz5H26ltsOayUk78NR+wGSCY6tupiSW8TsqZpma9vcy8cl60WqPJRsd9F0hmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
	b=0UPYTTm45q1HZsz+cvs9qV6qiG45CvCoIN9wpWaWqjuqPjk9Z8b5iU+Csn8GfZnTf6EI
	 tRSxMwTzOznQamdJ/+BL6uWJ82g0FBbBTG9TXYK4ilmqG+Qx8NrA4x/7o8dDJGdC4ekdv
	 4CfjsaD7p3pkTZ2SG4cBJqtCggGKM7h3uCk6uEunIISQpz3cwiBxgv3RjC7hmGDwO/APU
	 wJ+TIvXJ2xS0o7LvuqB/bsIPKJL7pJpJNd8+MU9B64px/L6NuJxJRV7Y0YQZaMuIqNyNM
	 K5drwgfvvTzAXEdpKNgtJiIpttkG8u9Yq3NlKWzBBX6byES8SRDxwI2vhovLJvKmcxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C71606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 04:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwKhBvFz
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2779177a12.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828621; x=1798433421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=CwKhBvFz+38xQYqTkeLo/KGSA56xHn025N2h9JSFE1+ss1HZhcVczm3+v849G0oEyy
         TnCAUA+bw2LjExvWwazmD3P67aygfCeWIysLzKNTm6c0adyvW+LnpRik3UWCaf4u/Tso
         qQT5yXHMlkdNHrBmlhP98DZpe0D8FAyIGvKDiprfOsiXw4Ga2Bc+0aXdu82+cWOi2Mbt
         VV51GtIG3VQcJf2MNKTXbDtbNA7BLQv7Y6AIb8q4F6uH4tBFm5YyjJMc0tmBQ6pBwydM
         huLJ/uCVFhDZNytoE0LweLJJNa6lzJdwlDRHqtU7I1hUF+zLan2Bi7XdWi/Gsri7phTE
         mFBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828621; x=1798433421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8OZ8gcj3LhHhl3xe7IADPBFdGbcLNijzIxp3Pyo9GA=;
        b=qVut9JzVoo84bFwyH6TtvvJM4rSd2qNQgtM4JSsDAa703Kk0Yu2rNlRTQsS7Z2T1uz
         U3EuQjvKDcFDfgYwgHraMVge/pIiqYpI0Hsw60q0slXNUvRZIix9BMiaaR39HsqE0dgS
         ALyu86l+XiPRojNMmlC6A2UpFvuyy3z5sER75VwQODYqOOcOJnML7BtO9XrKnodl0QPm
         zoeXNIFk6eW2OEQZC2XVettq2XGIBKgmrE/BVFOOhHFtdwG13/H1zFDkwSoSHDJoeZIl
         uZzIad7F6CJEmFaxChqeGEyq2MJRNr+R8bQUg20ODc0eXs5eSK01Tqus9kZ9Nb4mMwPE
         2q7A==
X-Forwarded-Encrypted: i=1; AL+hErGyaT+UkdzBcJKKzVX5woDriZDQsuKOqosl0Yzhd4ZNL/IG6tvuqnHzoSceJuCYRaERMYafl90=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAa6n1vl7GKiTTHf5XGv8a1DD+Y5TlDn/zhreKS6RWsThyUvyi
	0dGRlFP3N1Ndwxo2vtatZGUke/6ltKxnPRWN6PwAy9YWz5FsJJE9BPta80BKUg==
X-Gm-Gg: AZFdTZeRvFtdfIWaLomIou4MvhWWp7//uONc94+1CA99kARK3SHt6e1i8U5N/n08uws
	zbW08q9cuMiA+072IIIdxuzJ4fhkYQaOmz3IWGdoCac8i5cuh2jxAbsRhELdoyuOzxXiVjBhgE1
	0ri5CjmT15EuaznDIm8M184k7y9/zw0tffSnNOFZcCdmYQoXP7CzWOEUoCkJ57M5ZdoQjeFxbZ+
	+YaZbxv19Utqrhr2u1kfjj6MBs7bclQtA78iVwDsgHNiiDP7OgbQZHzIlfu+nBvmVumyl8Ms063
	FwSicmNJduYizfhSjlfCh9LFQkelpC4ni1BKlLzogeb4anlJuEP9k3bQs8rWwlFKE/Or985oN1X
	NMb6TJbzNQXIeq8jzJggesesEms3XzckNy6gym3llrptPhpAICf0JTeUqGbUTFSXlUuqP2nMXCh
	SJT4PkiTSCrxp5RQcYdcfd8EIwRWEhyRH0fBbUjuu3zCGmHwmRjLsXIggXiboyPV0R6rrWBbjNd
	0CY/31zL3FAHVk14xtZ4q6COC9wbbN7DfE2koYjnvNNZh4tLRSQ/R5STZ7oIGffcaATFWdWDBVz
	olSNcFdLLWXW/MzStRAoZ870aoTA2q6Qhd2GL0J5XE9Nu9ZVDImuW377kQMcDy8IgV3BNDm8jO3
	IKK0NtQRjWnX8VCiOBtOxHJwAn//smKZzfQw=
X-Received: by 2002:a05:6a20:a10a:b0:42f:cdd0:a023 with SMTP id adf61e73a8af0-42fcdd0af1amr232474637.19.1797828620491;
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm4322261a12.14.2026.12.20.20.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:50:20 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: coda: Check the payload size in coda_jpeg_check_buffer()
Date: Mon, 21 Dec 2026 13:50:06 +0900
Message-Id: <20261221045006.47263-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

coda_jpeg_check_buffer() looks for the EOI marker by reading backwards
from the end of the payload, up to 33 bytes from it, without checking
how large the payload is.

The OUTPUT queue sets allow_zero_bytesused and coda_buf_prepare() does
not check the payload, so userspace can queue a buffer with a payload
of 0 to 32 bytes. If the buffer starts with an SOI marker, the search
then reads up to 33 bytes before the start of the buffer. If those bytes
happen to match the EOI marker, the payload is also set to a value
derived from a negative length.

Reject payloads that are too short to hold both markers, and stop the
search before it reaches the SOI marker.

Fixes: edc16cb1159c ("[media] coda: drop JPEG buffers not framed by SOI and EOI markers")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have CODA hardware, so this is not tested on a device. The
function is only reached from the BIT processor JPEG decoder, which as
far as I can see is registered for CODA7541 only.

What I did check:
- A userspace model built from the unchanged function body with ASan
  reports a read before the start of the buffer for payloads of 0, 2, 3
  and 20 bytes, and none with this patch. Buffers that end with an EOI
  marker, with or without trailing bytes, give the same result before
  and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 drivers/media/platform/chips-media/coda/coda-jpeg.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-jpeg.c b/drivers/media/platform/chips-media/coda/coda-jpeg.c
index 835225383aa1..9d97f8bcd43e 100644
--- a/drivers/media/platform/chips-media/coda/coda-jpeg.c
+++ b/drivers/media/platform/chips-media/coda/coda-jpeg.c
@@ -244,13 +244,17 @@ bool coda_jpeg_check_buffer(struct coda_ctx *ctx, struct vb2_buffer *vb)
 	u16 soi, eoi;
 	int len, i;
 
+	len = vb2_get_plane_payload(vb, 0);
+	/* The buffer must at least hold the SOI and EOI markers */
+	if (len < 4)
+		return false;
+
 	soi = be16_to_cpup((__be16 *)vaddr);
 	if (soi != SOI_MARKER)
 		return false;
 
-	len = vb2_get_plane_payload(vb, 0);
 	vaddr += len - 2;
-	for (i = 0; i < 32; i++) {
+	for (i = 0; i < 32 && i <= len - 4; i++) {
 		eoi = be16_to_cpup((__be16 *)(vaddr - i));
 		if (eoi == EOI_MARKER) {
 			if (i > 0)

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

