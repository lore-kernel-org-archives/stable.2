Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706204;
	b=VOmkU3V3GxRy5kVM4sE7f8inZ8n2KonhsoKpfY63A2yBm5aaMb3wmWJTixIEYwxkzGjE
	 oZ9pUQNHts9rbexkQ2vSv4djjRBAThy7wFbFPvQuvvdaKDErJRaEIrNwuUYpNPS9gKU1j
	 9NVO5pEgRdmUaa5j1mkVhDvlsjZY/nMWidk0xrgm4tueGekCoynuTQTl3APK+OG6Vmako
	 JhrUs1IEtK08QIKnc/Rk4LOP3uwDyW087j+FEWZmK+aPRGHuwpo8jUVxkPP3l8FIj+WG9
	 Xtzu6svtwWyfCq9iQXYpi3MvfUKkZZU3JztaPi71UrwvwsVUckvXdcWYNEbpvE7oIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
	b=gLIzZDrH87mBarRV+NAYsF/Xp5Ms9CzfWFozCBx2bTks/QlpwagDNkMZ3Nw/zjNGVAXj
	 TsvUXIWrK4wjxjg3mo7N4PtLp+zHujkxjdhKwhpY2ld+yBZ1NFaFxogu0I7TF1SJtSKqA
	 1puWJgUT74ade+woH3ck7uc2mHpBP8Vd7dvl388dIjc7+xIY1x1fzseT8+hQigLqjHb2h
	 +UfRo8G+7gZHm8EHSUo2d0no5TD+HYg6e7gdboGIX4+jpa5qy/ZUk3KXr1/owVvdAD4Uk
	 hXub1+qJp+s2DlcLe22Yn4lxxXtbN503MR3egp3zSYVmUr0wDiqhNVNszxs0fvsRUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bh4lDGM/";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE16D606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE16D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh4lDGM/
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1455486a12.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706203; x=1798311003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
        b=bh4lDGM/i/MwIMLC8oyN/rXCcuiRgaL8uKtp9YUZjJ0RXRewfFmFox9GbPSGOErTL9
         O21hWKNLCgSsaI5iXjZYeeEQrR0q5sRgQJTBaGn3e5yIHoYgC+ORIFGChNKLZ0FBsIWu
         /Mwg1OhsMcXjI9x2+Z8esoPpc4HmFkj/8pPuPvKPFfIwWCSSufHuh9Muf9OguHq38EBw
         XdOOHAywfIR8VQAG7nkwxTOfNXdNmqBT44GzBUbWBqrAexYrm889HepK4cu6KTfEV+cr
         wwPAqzvbjjvxlw2pUScrXezCjCOJ+PGvA0323x3gi2MBvqQDjtRsd3UQE7UFZEp/xhgW
         hreA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706203; x=1798311003;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
        b=okALf3bGELY3gJCh0k8VqW0ljJv7yNANSJS1zqdtDxJjBbCMgTp+x3TfzDBrHl5g9H
         kLvUiANgmXFzj9w+anE/Z4DngqyaumIARSc6pTGzgCp5JqTr5DA6b+GrAOtUdE+uXy2l
         womKGqrZ03ouDk8VAR5Bdy9+HyAYu3iHA0OCZkSiBm/M1x5YZ7k79TtuHe52ao8WdQR2
         ys446Z39dghqUqd1j7FH3chWw3iIETZZRlCSryCPMFz9uK8cewNtsnrjXMpN9/DO0zJo
         NSwOulRhbL/BwfQkD/brOB/h8hUaQ+ZKMpi0SE7AzdqhSu26jhRJXIi8vnJ4EWQ4mRxF
         krVA==
X-Forwarded-Encrypted: i=1; AL+hErFLW3+SxIq6r/YNcpFMkzu6nqg9wwiw9EpKQ8cxlZPpJ81sYMlyeHhKY3VFVCkkbEVAOCM83WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFie23lkztO5nR/UBEm8cSIDqohY9jXQ3+RLH5Kl9D6viIHb+Rm
	y4bgTSByfUzkx0n7G0f3M1B+PkgFRGePeboaXk4Tkg7lK5Tk5rZgOegH
X-Gm-Gg: AZFdTZdJbAY4Jot5e8W9K8YporvF4TXHIIy6FcdZsstJRZgPeUBVHu1KuhGpe8VQ1PV
	BWyxEk59DrOzbsmAwo6bi0+h3VbPYjf9PvF6Q/4/USUyOU06c8VUUkipthCh8Br9doFb9R2/Cqx
	WQRT6NkHelK8nrhPDCeg66IZjqjUoKIO3sECZhkNrkUblOOVhI6FTcfoJ3G4hWJW/Fz5dxUj32j
	3PmnyBIp0GabwqqGxTgTd/crudIzGua6IYMLXguG/897iQcboP16IUWrfYmzyiVBwszvL8O0pjt
	ZOeWxdJ+04N6TzJRfhTVsyH9NMkiWTLkqMtyeeaEuWr53x8+EV5MsKOYsvLHYR97emnRGaClvkF
	zq7SBy13lj/aNRRGWl1PI4gp9HOsWijEJoQVTtL/+JmoW3PX1l3PFw9wCW9jqVrJVEHHmsoF20Z
	s+U5ut1YaPYSPlSUwuGz77AhYJ/BVO5SkP3syrZSmaUMYGypXaPvjptt8G3LU8MmriiqPYirfcf
	j+JMzZD6G5pxdoIqZX9Kejxpj+tGfeydIV+igEIxk0RFDazx/1704CrmITx+gdh0BqYkUAfMhtt
	dZoq36eNgClqiTn7Y/EreyQeMta+zUe6LRzSEW0esxuM3AFT5/7XPS9qdCzmUhrqA8PsjtKp46/
	fz7cSR55cnzxX5PRh9TXBuFdH6tju
X-Received: by 2002:a17:90a:d888:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b9b3c28a1fmr1923359a91.46.1797706202968;
        Sat, 19 Dec 2026 10:50:02 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:02 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Sun, 20 Dec 2026 03:49:47 +0900
Message-Id: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/3 fixes the check. Patch 2/3 makes the check in
risp_core_job_prepare() use the same pair size. Patch 3/3 makes buffer
preparation fail when the buffer is full, as the result of the write
callback is not checked by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude). The v2 and v3 changes were also
  prepared with its help.
- I do not have R-Car hardware. Checked only in a userspace model that
  compiles the function bodies of risp_conf_dma_prepare(),
  rppx1_params(), the CCOR block handler and the v4l2-isp validation
  helpers, built with AddressSanitizer. The new check in
  risp_io_params_buffer_prepare() is mirrored by hand in the model.
  Without the series, 171 header-only, disabled CCOR_POST blocks:
  heap-buffer-overflow in risp_conf_dma_prepare().
  With 1/3 only: 2047 pairs stored, rppx1_params() returns 0.
  With the series: 170 blocks (2041 pairs) return 0; 171 blocks (2053
  pairs counted) and 756 blocks (9073 pairs counted) return -ENOMEM,
  no report. Calling the writer directly 2047, 2048 and 100000 times
  stores 2047 pairs each time.
- Compile tested for arm64 with W=1 (rppx1 and rcar-isp).
- Not tested on hardware.

Changes in v3:
- 1/3: Shorten the comment to "Bounds check" (Niklas).
- 2/3: Add Reviewed-by from Niklas.
- 3/3: Increment the count before the bounds check instead of in the
  condition (Niklas). The check becomes "count > max" as the count now
  includes the pair being written. Same behaviour as v2: 2047 pairs are
  stored, -ENOMEM above that. Model and W=1 build rerun.

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/
v2: https://lore.kernel.org/all/20261218004914.72493-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++-----
 .../platform/renesas/rcar-isp/risp-core.h     | 12 +++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 26 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

