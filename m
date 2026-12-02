Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224669;
	b=yOfXtgM8bM9JBwpFJkuyQxvhJFytEkF7eMuyggM49tiTMDmFwu3OZ7YxnvuWNZQjimfx
	 kFImWpZ1dcEt4qVYjvz9aWtv0MHWGAmdYpi9vC8/ODWo1F2GGabuYWGLYCncP1WATq/Ca
	 XtoSEvH8SnZXLVb9CzscFXr31u70hIqxakm3JlKavbzzHaJ+1X2hH3qgNWQc4QBpkwpgQ
	 057+Q0UD3/DD7cDaPtVk+AkYyENbLNXHXrLGu8M9a9fMr54YSFpijqmlOKdPkr7boJEQm
	 +PcUNEepc+1imvfGJXttYIHj3BdU1YZTv/6w/p45Mq2Zp4vBmBV5SneawGd3Tp+g2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
	b=22j2mUdniDcshWVLTKlS7STUZgAGnjp/L3fUFuOFJ2i6dvVwrkvaxpC14NX/ep2Miy7E
	 fR8ZDCKQvzUtT75dliW2n2IA/33LUDeongc4VV4o66xWowxfIdVE3gQ9b1n3YOPjTznPZ
	 +BY5xRlXpOQiDEs4nCm5amAeFZM0LInlOw6FwqNnni/APNJLo8IIXaiWr1eo0ZAoj5AjY
	 Dhz6SsU8RmYuRVoN/AEqDbq0e7E8o0RdjzlSrFN9OxCBhP4fgHpjj42zD7jXun2gOXjF3
	 C9yOMSs6SFlarOp+dDD01jXX3wmoQZkNivNr44VLfpskluJVW8b4MyLdUVbwFcCGRnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iomG58JE;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85CA606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85CA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iomG58JE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso18424869eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224668; x=1796829468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
        b=iomG58JEgoLcht6KMn91/k7FvDJKJc8dL8M/tD+HrSMkFoX/urq/QoH3x46v+zNApa
         7XUWiDqBkuxyOPMHFWtsEJbdJy8aeTDyTZb0ntfaxBIHwi6pfE5IAA+jOHsKPvW1CpYI
         2bXx0qH7SB4YwXGRn9Euc4+RFi4hDYlRZyAn5Zz987H3JqPgER21ElVD+3qLnpphPk88
         poHR0HzRZTq3YuTDwU9oCk56JOt4l18PcRjSEQBXK7unnFk+jltyOpzt9oCQZN18kJiq
         U1ZdX7lGH6SmxhOdMgdHpmFkuqXjL6GuZZuFRjvrknS2V/rqjIDYkdVPv7PGM5Yi8eye
         giQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224668; x=1796829468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J0y+IPajZ34hiyeVK4mleoV1jvPymbuA1+/Llv2zs+M=;
        b=GNfeMy202u8QLLp2bmj3HiLhK2XOuRajOKNMzrakf0GUpuyqAJuplGNo99w0UeKUnk
         uP/xlDmuvUJMMLVok6TPxQEIzs3vPo5ukI8xH7ZBmQt6UsNOQcIH2El41ZefRKrUfL5p
         QcGIRCKgwKlZdZL26dBEko4d6lcOfcBt4CEAKS+VrYzLHbkGxCO7vIDtJF3Cv0CvNX6J
         x7tVuQdXxK4hy96psa2cKICnxm5qWeSXqwZ+yOzwoLOLBMXObfcKdPKY2D7Xhy14Sf8V
         H+hU+nc4Pv5QU1F/LpXw97JO5vFO6MZrXu/z/Q+5WD5lhWMmiobfjBUYrR2gdfEE7HIZ
         oX5w==
X-Forwarded-Encrypted: i=1; AL+hErG+b+Hu3mIuCpNo+da2VBwUTTufs8sEhg2bpr5iImL0ouYI7vlaA9vd/IQDTjpiWyPdjKy+rbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BNJsBM+DP5gAe+9gfVzx/EAyiaqSjAztPXXAo5C5WWnx662qv
	pyZVS6qfEKdOcSGL1qEf/ycUGuyoCQHd7wNfM+uCdmhcazP7blKEpl77
X-Gm-Gg: AZFdTZczNAc7YYKll179tGs+++e+WmaVmGCvBxGOUUOzjS3jmr+u9jlvYOG6B42CsM+
	xtIbRfKOdZlVhZnLh1vYm1Q6c1GOUhQTdrj8RfOZpuVi/yc6Q6BCv9rI4/5NBK4dXm9PgKJb0Qm
	3HuYK2dBc1W7iKsCVk/qJrLvnzYLFOw7gD155is3t5OBA/Xo0rDl2MX1yR5AtyLFOGhv+KJjasd
	BXUjgBlYesw9s3tuBFrixlqBNjSj/MrKpLKpoQt/daUU70k/SMwmkTpOmpl31WvkyOWFFDLcKRL
	1ytgtVAqtomduFGExZmMyKzmY4O58o/Z780hlC8YJ+t3ZEAhK3msPhFuMfcVKNrGuCHWreMdTCE
	XuEvDOMsHHtNHMH+bLccz/ygmgOGPqvQ2eKbxpeJXG85w3Il/+Zsxwc1Ys0y3pLiV0bm837BwH1
	atQ1lrSvmOH5C6WhC0PWTsAb5xZatGNTVy/kZ6kAT+4GDmMCXbJSqhTbQleAOUyamOQPZkRWrRR
	RcXgNQKQS+veZkXLObh/YRaNyRh1UYUGTnQDpaxlQ0LphvuBobzCk+8bWfOn7SblZTzPDhZr6wa
	rYUGGQcz7pxTkNiLpTj/JLAT83PQC3GY43tRwmRsfev1/A3RXYvU2jO3BNzItwIaPBw3z4vt0JY
	Bxc00udgihG66cg==
X-Received: by 2002:a05:7300:da13:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-386d0f061famr22729204eec.6.1796224667442;
        Wed, 02 Dec 2026 07:17:47 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:46 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Thu,  3 Dec 2026 00:17:16 +0900
Message-Id: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/2 fixes the check. Patch 2/2 makes buffer preparation fail when
the buffer is full, as the result of the write callback is not checked
by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude).
- I do not have R-Car hardware. The overflow was reproduced only in a
  userspace model that compiles the unmodified function bodies of
  risp_conf_dma_prepare(), rppx1_params(), the CCOR block handler and
  the v4l2-isp validation helpers, built with AddressSanitizer.
  170 header-only, disabled CCOR_POST blocks: 2041 pairs, no report.
  171 blocks: heap-buffer-overflow, WRITE of size 4, 0 bytes after the
  16384 byte region, in risp_conf_dma_prepare().
  With the series applied: stops at 2047 pairs (16384 bytes used) and
  returns -ENOMEM.
- Compile tested for arm64 with W=1.
- Not tested on hardware.

One thing I could not resolve from the code: risp_core_job_prepare() in
core.c limits the pair count to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16,
i.e. 16 bytes per pair, while core-io.c and vsp1_vspx.c count 8 bytes
per pair. With this series a buffer holding 1024..2047 pairs passes
buf_prepare and is then rejected when the job is prepared. I left that
check alone as I do not know which limit is the intended one.

Hyeonjun Hong (2):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 drivers/media/platform/renesas/rcar-isp/core-io.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

