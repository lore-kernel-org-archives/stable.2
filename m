Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554973;
	b=xKBKb+3mJOXTsPPRdZ8xv3kxHu0g1BchuL5m/4xMgWUJvIZB13ytJpdWpJRss2+8xL7+
	 vm5P5xOodPK3LGMfF40O75wZJbMco5CLAF6wfqyOrEBTJ4XTd+YCBV3AmJ6zUUINBGRUe
	 a4BrI4u/VFdmmxNekNelP0a/cINPdqM6kIsTYxzFBJrytYLi3VARI6pWDaGvWu4h3WfUo
	 YWIUR0YJDZLt6LEdminRfDuN1ErBBh6O6QVU+/fpXmb6zICTcW30i7vcI6d0N5lqw7qWV
	 0tKtkkM2ze6hCzp9o/6k0NfT4tvfS6lsOXANNhQC7C0RDwOe7PlfEyB/V9j+S7CIQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
	b=r+QVEkYaiSg+tnCYnUZbirH/hIXFof5NIKO+HqCe6TIAzggKcibz2WfWuzujhbCbBHd0
	 dIYkjYSpwTc7nbA4symDBjJS5K3VaQuusdtjuv+mxTvStIQaMoE+plrzspPOFrF3pYIET
	 K0J4qtmk9X9Z9MASa+9Vh3SANMcpIZBqeJ4SQAy0KeNG9BT4X+zCN4UyUZYJpnCxyXw3j
	 keOxW1rS+zACF2zlBMaWtJTqeUuxy3vkLBkvtvBx+ozEBVcY4BOarK1Yk4OjfCbapQaYe
	 /wn8SkVOa+WvD6W0oMCEurA5JgOtK15p6amuh0lBRe2OtJ1/RFV2A87DQ7CZmlS7KcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iwRck/Xg";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B688606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B688606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwRck/Xg
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1908228eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554972; x=1798159772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=iwRck/Xg/zurox+uzhOyY5T5U+Ecvo56WjAxntmJYg+lSTcaqLFgn8H0Yp1hZxsCMT
         FNCeOd9761oIMK+9Hk4DYtx0YYg6ugEBmwNvxIK7zHxCUaJcB1RnELFiIWNMqi7FPQMM
         dfx7z0vgWz0WZuGr8UZuJtmX6+TVKO2qsZJdv11TIz9NFk7h/IwHjbGVY+BMPXA4sgaL
         kIQDLD6KHGEHjOqS6bjhxk/ju3anFdLyDf/bt3DdFCGg2OV+GGVKsA5xSC4bgAeI30cd
         H28sBwzVr1zG3ZiMGjsPZG+PtbRpAClLo7bcmLLZHs0BWPJomab/tKA0UyjBftAvzT1o
         clGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554972; x=1798159772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=AFFu8sYARQSijNp58bPkMJrGo3EyJgLPcf92SpHd5rhK33WdJ4vtw+IDaNx5hnD4zK
         4fgkGBR0lnw5gZ1GeepX1ftffSaP4rBZS4KhEFgLhpnorFtUX6/pYgKitHWZXIYexq3P
         s/PTULkiIzpVRsSSNf1FwcmvQ3ASTYtrbmqB0K143oIJWDppNJABACX6hU1G3EIhflYi
         uDNaBgH+Lei+tuGi7uYPtXrKhimhG2VhzK55NiwJcjOJI/4GtPxNzy/t3L6ZxSZBQ4Fm
         vmvodvRU1Ife96U2zg7oXFCx0eJ6BHXqKAkq/2Ly+Gfadryy/Kw7se9jD8vi8C4InnHf
         zjfg==
X-Forwarded-Encrypted: i=1; AL+hErFQRt8gyKTAuk2T730vp7bcB/995I/85UmObiMunjUHyHE+9+5JjYctjLtB76h2rM/9ASt7nlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/X73OXbBCnmYshIHP4ffADHtyq5+H2TvChSJNG4T6knwS5Fpe
	cLURxqFQescUCIk6CP90ydVKWRlEfEve8UnQaCOy1mctCWWd6JoLV46rRF6n4g==
X-Gm-Gg: AZFdTZeP6fkBMQA1lptFfKdEA5lHAqkOt/3/8pciBOZ52CjXrdzeWIP7HJn38Z8UOd8
	smeDVKLSMf9frWvl8c0KPyKvIaC+7+SgC7WTzTKEE1Hj/WliV7VjORrLrJu+OnkFdkEkpBJlQLM
	1jJXslrZrzwtadkKVV52708EV1I1WzEPQKpVTbijvO392fUiKEQPpAD6ONxtp22VbaQOjNWPIZb
	aRGw49zcUayhDh5kYmyFO+ZuEXK9iT7nussv527w691l6DYGgK9rZTkkKLfg9ML5xQV9zKSoOvk
	0Xgz4SsExl/4EI2EvwOXmOEEDxfJA1ZmrceUHaf6WZ+ZjgsjgjvN0QnD4S8FgiULp+aDjzX13z6
	uMzJS5ejOvOvOLYlGhipDV9O38N8TjZCKQjfqV4HgzJGkY3fJ7sBXrZnVVKm8eVs3LGb4v0DP6M
	TZAw4XS8nCaDAehvzsg6dZRLA08ou83I6DH3Pv8Ij6/XTsklgrslmvaOckvZiV+gRyTl4zSHEDQ
	S5YfLUnuTyENRCoPhF2VLq0kgO8YnD4F4Ywo9SuvWdvZaZzSCVDqZ6tD7K3omAtJk9Uk6bIWfKr
	9BpHw3SNPe26xrJ7D/uYHBbD/E89x8eP77+QR3EQm9OMF0wyzCE/mrcqEOb7yR+Rht/fK4V3lTF
	m1KmDVXLuffVmMo8TWWq05Fu/TNLLwoLPXLxw
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr4085572eec.30.1797554972376;
        Thu, 17 Dec 2026 16:49:32 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:49:31 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Fri, 18 Dec 2026 09:49:11 +0900
Message-Id: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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
  with the help of an LLM (Claude). The v2 changes were also prepared
  with its help.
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

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++------
 .../platform/renesas/rcar-isp/risp-core.h     | 12 ++++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 24 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

