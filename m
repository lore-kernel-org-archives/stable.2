Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366263;
	b=KuAmIzd2SqZlYLDCUal0Oy8y0eSN8KrG+9IhUv932tGXA/EFT+Gn4RYoGF+VBkv64MB3
	 N1ww/y8yehU27Tfb+Toe27OmvrWzcedOenIDnIZYLIgd0b5cIhV07/pMB8pVxZl0FA2RG
	 drYM6Nn7x3MjDQNNRcH6Gi6xWnn6CK9YMr6iOOOiX7tWuDmsVAr788n5tNgefn1EhtDhG
	 kXvYnTCCjRlXbePCH4zLHCGKp4MxvfKHuSg+5ETYXx89TE2pG+ZBGcJFFPHpWVXMZkZcN
	 7EGwMQX9ren7C2DWHw0Ozqfls+DAQq5korWuqfus3lfY5gfWd1gLxTk69X7iKu4tNWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366263;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OF8tarLwCrWnjLMXiXvCGlpm8o2DjKari7QE+4iMswc=;
	b=GsQY1Y4wkX1+8Z3rh7ZtFRlNpN+LNedUs3mqBqknOcYZWHuDFSqUhWF4Kfw2qO46re5U
	 w9nPeR+w3Cp9u6p1z6V/WWsE2hhkuiPuVn0Cp3/t7FFf2NfWAS4ba5r5PKE5UADMhm5dQ
	 39QDpdUQuB0b5/ph/gU6eUiVv1B9kWC2rHpREepbh9JehYGHGmthcADc5vFTKZwHxptYj
	 5l3SrMQ+SOQDRMN2RF2Q6LijLyAt95L0+TDK4DKqpFzgNxlNeOO2wtMk4F0q2hw+YVclw
	 Gp64q6folT+ZZDQDjySrWpHJk5sObawtQ/IulBUJlhRnNKbd7TWfrQuphotWnQKF6xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TReA7dtm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DA2606A322;
	Fri,  4 Dec 2026 06:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TReA7dtm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366262;
	b=IDeqLVDR0kHf3TwbmSrleRBbwzccZI4PCHCm2jcLBlhd0iwW8FFp9dDw4IpP25WVpmhU
	 zv7oDf25u9R1Jsl5fRVFb7k9JK6/geFOoeN93vl3ODZNLFRrwRiWhBmILS8AHslHzJ6tO
	 8tU0ywBmVXUs+cdFm0tUFXDwUrc6YK+jEQCXnqZWjb+p5Wi/HwoZFIq0JEmZOBGkyPI1s
	 x7RHfnVuE62RHOFCl3ne+dqy79KoGtWx5MIjcB4+UmC8F6YZF7GfBmRVjw08j18vwT4yw
	 oZbO64DM6FTX87Ux/U+1gyutXy2cMnwlMJetIPralKKO3kgmiBNET+uMObiI76EEbSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366262;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OF8tarLwCrWnjLMXiXvCGlpm8o2DjKari7QE+4iMswc=;
	b=hyvbY89RBPlJ/2cT9P3mwk1JnJKMUetvOelurJ43ZH/YaQYKUyHPTV5jK0eVeTyNr2kH
	 M6w1sKiIToqRzxT5biBzlYGUoxWxlmnSx/sSmHAE92DBQ4Vs5dIKUn8AWnZrhKTYpeLZs
	 o2Ft8OrFnCvehq+PsBPefQNH4eUyG8wA6CQI4C6AatRlLmQIhN0JFzXQRqpSSmteZqod0
	 GX7SJkxDX/v8xtcRWOvBvBv2vuSLV+uFkI+qHn9/uIeWyDySbSAzcLDY0+eiaoJgN0PXG
	 JJXtKnnEkWY+mUI5pKGVtSQqKZrLjy5ZJ5lM3lHmlCWxEFojYMECm4aG6W3T2fzFtrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 34D101F000C2;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366262;
	bh=OF8tarLwCrWnjLMXiXvCGlpm8o2DjKari7QE+4iMswc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=TReA7dtmShJFbO8ex4vaaNPlwhWfLb+YzJFA6zwWtjuai9EqfGx6qTYbaDKEN/225
	 RLItDJCoBvU6SH+1m41BzlysOmozviOR6d+VA1vIzg+yptQ231Z/nraaMYeHOv69CJ
	 tLlP3cVLdEYaAW73sj41UFStpG3/tfDoh4su5RTau4NX70d8XfHzXVV+dY9FUq3dIB
	 82+xZMjT7c1s42xQzu92j6mawiTcg+J0XqvuYsKXyTLBW9CAVTd4p7zn8mTBPSbRMW
	 tvsIeQyOeWfG3SCi25+a8u0Uxd7WjEpeEsRup8oYZ75+G6hzJTZzOGSCSxOBRe7rDm
	 DbB3geQWEtBSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1CF24D96B;
	Fri,  4 Dec 2026 06:37:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] media: verisilicon: Check the CAPTURE buffer size
 when a decode job starts
Date: Fri, 04 Dec 2026 06:37:40 +0000
Message-Id: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WQwQ6CMBBEf4X07Bp2gYqe/A/jAcoCVQFtgaiEf
 7eAiV6Mx9nMvpnMICwbzVbsvEEY7rXVTe1EsPKEKpO6YNCZ04J8kohI4I6taSBjBVY/GVTJ6gx
 5nIQpxRuSkRTu92o41/eZezgu2nbpiVU7wSZHqW3bmMcc3OPk+5fRIyBwlCPGfiopyvdFlejLW
 jWVmDJ6+lDID35RCHzYhqkMlGNgEn5TxqWq4Vvnlmjf/cfxBYQ8nP0nAQAA
X-Change-ID: 20261112-hantro-dec-size-check-f8a4b2872656
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=3936;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=AnmcDpSh4a0ICFWpv7bCIJNR2fZkmfcDN6qrm/d/3aA=;
 b=xIsvKBCuMMnLt1RGCi1TnT6KmypjRcHXpUMcpazM2PVrSKYL2s1H9AfyeQs1+Kiw0MiaJAWFb
 J7rI1sOdMuaD9RYr7F8jkA+zmnV8WRLHVjx7v2s3cyyaQ9Y8m+Pf5+J
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

The CAPTURE format of a Hantro decoder can grow while CAPTURE buffers
are queued. Patch 1 refuses a job whose CAPTURE buffer is now too small,
patch 2 a reference that is. Patch 3 makes the G1 VP8 missing-reference
fallback use the decoder buffer, and patch 4 fails a job whose decoder
buffer could not be allocated instead of programming address 0.

AV1 reads the primary reference's segmentation map at the current
format's offset; "media: verisilicon: av1: Fix two reference reads"
fixes that [1]. HEVC (G2) references are not checked: I have no G2
hardware.

device_run() does not hold the queue lock, so S_FMT can still change the
format after the check.

Tested on an Orange Pi 5 (RK3588S) with the series ported to a 7.3-based
tree, where patches 1 and 4 check in device_run() as that tree lacks
Sascha's ->run() rework. A picture decoded into a 640x368 buffer, the
format grown to 1920x1088, then a request naming it as reference: H.264,
VP8 and MPEG-2 refuse the reference and complete the request with no
IOMMU fault. MPEG-2 needs "media: verisilicon: Fix VDPU2 decoder error
handling" v5 in the tree: without it the zero-filled test stream hangs
VPU121 (buffer empty) in its first request, before patch 2's code. A
forced decoder buffer allocation failure fails the job. fluster H.264,
VP8 and AV1 results are unchanged. Patch 3 is untested: no RK3588 path
uses the G1 post-processor. v3 was tested on the same tree plus that
VDPU2 fix.

[1] https://lore.kernel.org/r/20261119-b4-vpu981-av1-refs-v2-0-7c270158b20e@gmail.com
[2] https://lore.kernel.org/r/20261130-hantro-fixes-v3-2-5324f239c22e@gmail.com

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Changes in v3:
- Patch 1: the VP8 decoders read the picture size after the check
  (Sashiko).
- AV1 film grain off under-sizing the CAPTURE format (Sashiko) is fixed
  by "media: verisilicon: Set need_postproc before resetting the CAPTURE
  format" [2].
- Rebased on media next.
- Link to v2: https://patch.msgid.link/20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com

Changes in v2:
- New patch 2: refuse references smaller than the CAPTURE format
  (Sashiko).
- Check in hantro_start_prepare_run() and use the ->run() error paths
  of Sascha Hauer's series, now in media next.
- New patch 3: G1 VP8 missing references use the decoder buffer.
- New patch 4: fail the job when the decoder buffer can't be allocated.
- Shorter commit message and notes.
- Link to v1: https://patch.msgid.link/20261112-hantro-dec-size-check-v1-1-e5f1180b625f@gmail.com

---
Arun Iyengar (4):
      media: verisilicon: Check the CAPTURE buffer size when a decode job starts
      media: verisilicon: Don't use a reference smaller than the CAPTURE format
      media: verisilicon: g1: vp8: Use the decoder buffer for missing references
      media: verisilicon: Fail the job if the decoder buffer can't be allocated

 drivers/media/platform/verisilicon/hantro_drv.c    | 35 ++++++++++++++++++++--
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |  7 ++++-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c | 19 ++++++++----
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |  5 +++-
 drivers/media/platform/verisilicon/hantro_h264.c   |  5 +++-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  4 ++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |  7 ++++-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         | 13 ++++++--
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       |  4 ++-
 10 files changed, 83 insertions(+), 18 deletions(-)
---
base-commit: 04b69b3a8acc04460cebf03820e2ee1ec77b549b
change-id: 20261112-hantro-dec-size-check-f8a4b2872656

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


