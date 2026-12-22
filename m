Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970796;
	b=NnuJcod6Bq9fV9w4Qgi+8N/+1Tqspfv7+yExIjn7mxsQuxzgMFCJlHYlcS5fBRB6DqWB
	 /lbQj6lBiq0W0Qex+WZNpZhBU7YHMXf6zCFht4yTgHIxn8d69r1bJBK5/ZTZ3arCgAJ3l
	 sM7kalja+YLwD3CtmTAd5lDcSdq9j4Kzi/JExjpOnb5fcT1unmI7RnET2lVo5pgAgEqqz
	 u7PjcuFp8+XbcjmhoySRbF9nkCbtB+khDIRLSZefMAHFvDG5J8aZO10SkUS+GAHWROMWT
	 MYGK+zHvp2CAkEHbG9I5kYycV4JkAT1tVeKRB7iNIsazTvpwSmQt3y0yPG8cdZcnA2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3uIwGJgQ2JP4ASLzDv3LXZMeZsPrEhA2J8ngAOD8x5M=;
	b=He+bdM/CVpf5Fj/g365pB8LRx+B/d1Ys1ym45vDSkKqRpi9vc8E4n240x0FDCjIxhzOq
	 ySJ3xmGe57Bw6quP9I1BO+uUTcgT81ApKapJk+aOHU79yq2FIAiEk1LnM4vQSFBuNxIZ8
	 HOZ4vukqPyp6AiGmSqJAXAv4nJFliHIqmIzGvNKp/s1QZWpiOMe5Y4zfKHfSu3lD7iUIQ
	 rgiWcZ7N5C376KqVmKk04CuRQLkl+uzuhmQ4LWg3Yg908ZGFDfKlv3BsqCM4mOQIggHBI
	 XUtq04ZSvz78u8B4Kd+2G6jyFWrdwHUzSEgtLF5Zvmg/FymnxfUtvbHkS36G4+NNc/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KO/ZFRtN";
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A03E606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A03E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KO/ZFRtN
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7bf894fecso16990047b3.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970795; x=1798575595; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3uIwGJgQ2JP4ASLzDv3LXZMeZsPrEhA2J8ngAOD8x5M=;
        b=KO/ZFRtNIr2FLzgOk8IYzOJqcm68MxCUEttD+k3j8pA5gD7h9+M1IViXGfWDvaxa89
         YNzvqMR6CyyDmx4L/+ltLMMmCStFzIrfqZEZIXgvGdT5+qYCm6tCQzf0XMXAsRW+FIZe
         XpOOvXgLAAEkDYlH6r/vrdv840fbIBpfx7XP3a1WOvJz8h1af/zXYHIu9+msjT210xp2
         LW0FQkFjgH37VLcnpYqyPNGmJlgWMIzmJyGTgCAknK0zpgy+WE31EIN/veGCk2EiSN41
         /y47JUlYFNW37hnbZwMN7TedxVQEm8KPdXTbRPGrWfq9/JLZfEgvc2XeuleMZfk+wADj
         qZPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970795; x=1798575595;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uIwGJgQ2JP4ASLzDv3LXZMeZsPrEhA2J8ngAOD8x5M=;
        b=zoD7iJ5wCStgN355MoywNEgiMH3Zu72Ki3E0uapjINMPMBUp7m28lh+E4gqd2bDH0U
         RNJYYKXpBx+XqamvKqjkVFuTKTrUMmO2YfTMmBup3jyHiuwosS1RQcBmLIh/WTZipwDF
         B2p33p5Wff121mldVB99AlbetuO+0E/PazY002YM/vrgj9R9yiaejBuWPNHqpuiSU4Ru
         SlIlUbGMzwgDfHb87yIvaoZvedhDIG1QvLNm879PICvTEFjP4hqH6LSX76GyxhyRS4Lo
         b1tX9xVoS9AK257TxdMiMaVzTBN1CfUx1UQWCu2tTjMg3MY21rulVyiZMDyzPtCZdgnX
         WXgw==
X-Forwarded-Encrypted: i=1; AL+hErFVIn4/xn1hn03IjDITVeN+KrC6Y/qDUeboYs58oYeI8ZDS7tc/KlKwUIXSmc1eg5/TZ5QH7X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmetq3R5v8Txup2G/4hD2uFJ6dJxI2XH5oycQ+NVuuFjVuMd9s
	D6m6hX2tfFnVqV5j+u4ujIhgGrDxoJnIqTvtqVG0zv4MKpQVDY6fd+M8
X-Gm-Gg: AZFdTZcHaDEKJmkOwyLUJKxpD0ExWtoxON/pSNK5/KwwoCVThR6QGIJTo7ZWxOoCt/q
	Sse/76CLjklRnqopZ+SKro+ituLhmdAsFK8oBJZX6+GSlw/6g9lhOPZOzLTLQUz0opOIa1/cFu+
	Wm9AXqg6Wtck31gb7h1tkF2d2Ws4Es/RcMHoMkkmZXCeeWCUcgVakuVxowi3W3baPHuWQCcoz9+
	vM9IIKttRxdmsxVFRmu+W6MY4+17aGKh7fHq9OvnnGrtiO37nI/rlVQJ0jVZz84pwlKzkhj/PYO
	Hq/jUjYl/fCZ/A9AoNwH6JMSkFy+Jq2NGI1+OZngsu2BKW4dzg223V8vLkebzDXoYtu3r7y+zP5
	s7XJOCRvwh0KCacRxbotPpSzSmFwqKbggu6O3cbh78ojJzd2g42ohOa/j8bhvze5NaQI9/2njDT
	NEL+dWE4OUG8BGIFhUNSfZ23VBuKuUP3CENLWKHbelPG22KQudKEqHJvi5ku7YdiljyImXEdIcp
	xevGeeFrOf6Yu0HPtQE+Zh+QfAEPSdr2U0EiiGSpC3Jn9N1HUac2Vsa0Mt1OP46hjMKzN+TLDbP
	jzh099pjQS5hYP9bl5nTvc+MfaX8RnOPIwQyvI608upH5E/R9s6CoVkI4i559r4/O0IjZ9mpAwk
	bwkPnlQ/qd3gGjIme0tgiJ63Hl2Y0mSJ70/d2osbLECvgwcv+t8QPtTbKpsTUtGw=
X-Received: by 2002:a05:690c:298:b0:8b5:6b8d:140a with SMTP id 00721157ae682-8b9193353c6mr10372867b3.23.1797970795040;
        Tue, 22 Dec 2026 12:19:55 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8ffb5841bsm32968187b3.17.2026.12.22.12.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:19:53 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:52 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/7] parisc: iommu: fixes for large mappings and IOVA
 exhaustion
Date: Tue, 22 Dec 2026 15:19:50 -0500
Message-Id: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgNtsQpeRRzSGjWDPzQogvTuF
 sdveO8F5SSs0FcvJL5F5dgLbF1BXGlfGGUqBmdca50zGBo8KYlG1EAox7ZdaAJHb8l7Ch2U8kw
 8y/NfhzHnD0HUBw9lAAAA
X-Change-ID: 20261220-b4-parisc-sba-iommu-0bec51a55ab7
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2912; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=B0Q3smTm+rje0xJTGgALgvezVvZxTUKYnma797X8Lg4=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqfPexLa9brXPkncPnDxdYa+KTuYTvBIKgtfya+cs
 F657UtHx0QWBjEuBksxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqifIMPwVXJD29UeVDyM/U/PSlE9fhVdZmjSG/1219ta+TIUV2xNvMzIsDYuakFG
 XGd5at3j7xjfVT1s3LFsVdvDPed/kp/q7Q48xAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

A Radeon in an HP C8000 hits two problems in sba_iommu. Mappings of more
than BITS_PER_LONG IOVA pages get overlapped by later ones, which ends
in an HPMC, and the driver panics when it runs out of IOVA space.
ccio-dma panics in the same case.

Helge, you already have patches 1 and 2 in for-next (cef480c3a10a and
b382c5c88c2b). They are here so that the series is complete. The code is
the same, but I corrected the commit message of patch 2. If you would
rather keep what you have, patches 3-7 apply on top of for-next.

With an AGP bridge, half of the SBA's 1 GB of IOVA space is set aside
for agpgart. The RV730's GTT is 1 GB by default, so piglit can use up
what is left. With patches 3-7 the mapping fails and the driver gets an
error.

That does not make the default settings usable on this machine. When
piglit's tex3d-maxsize takes all the IOVA space, mptspi and e1000 can't
map anything either, and I had to reboot. With radeon.gartsize=256 and
lower pages_limit and page_pool_size for TTM, full piglit runs finish.
Those runs also had the changes listed below, my GPU reset series and a
patch that clears new VRAM buffers.

3D acceleration on the C8000 needs these fixes, but they are not enough.
It also needs:

- "parisc, drm/radeon: make GTT buffers coherent on PA-RISC", which I
  will post as an RFC. Without it the GPU does not see what the CPU
  writes to the ring, and the ring test fails.
- "drm/radeon: bug fixes found on an HP C8000", for the VRAM address on
  R100 and R200 and the ring read pointer on r600 and later.
- big-endian fixes for Mesa's r600 driver.

I tested the sba_iommu error paths by making allocations fail. The
mappings were unwound, and data read from disk afterwards was intact.
Patch 7 is only compile-tested. ccio-dma also still BUG()s on mappings
of more than BITS_PER_LONG IOVA pages.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (7):
      parisc: sba_iommu: clear undocumented ROPE_CFG bit 2 on Pluto
      parisc: sba_iommu: fix mappings of more than BITS_PER_LONG IOVA pages
      parisc: iommu-helpers: let iommu_coalesce_chunks() fail
      parisc: sba_iommu: return errors when out of IOVA space
      parisc: sba_iommu: move sba_alloc_range() below sba_free_range()
      parisc: sba_iommu: release delayed frees before failing a mapping
      parisc: ccio-dma: return errors when out of IOVA space

 arch/parisc/include/asm/ropes.h |   1 +
 drivers/parisc/ccio-dma.c       |  51 ++++++++---
 drivers/parisc/iommu-helpers.h  |  29 ++++--
 drivers/parisc/sba_iommu.c      | 193 +++++++++++++++++++++++++++-------------
 4 files changed, 193 insertions(+), 81 deletions(-)
---
base-commit: 1c5b0bce5176c740bba9b2aa189b97acf58faeec
change-id: 20261220-b4-parisc-sba-iommu-0bec51a55ab7

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

