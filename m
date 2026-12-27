Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365000;
	b=I6UBYr8BrDni+b5I3mXaqvoR1kd2VIB2O78o65y+Q26WQEejhl5pHWgdkg6wiPhNDeri
	 UJmhsfVP6a5wqz/iOfoZraaAiVrmubvqqzRhAoOywYC9Es9bWzotct2hiTWqP/LdGp5Ym
	 VaFGajTnGsa6HnI1e16903BZRlzYluCLt4yaCvRxR9+L4gwjquohvFJNIyzbyv9ecZ/jS
	 P11Pox3islry3oq+FoldqE7iRnfFui39ozIpzkkgMBl7cDFqvO6jol6b/1wOaMRulwwn2
	 Zwj950Eav9lopPxtZWq5GTqMTdCFOkUIT0HYpwKjVNoyExxWSc0h2gjkdhXw55VBlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
	b=O9g5PBK4LEXXDFe7GMP4mqhk0orSkioRCyeZ4yWVO6tZixHdpfNkW61hOw9uWiaUkM4V
	 SmrCzA2UGEyKeTvLpduBORqRrilcBVK33cVTCKY2ocsDgA7tcZy7CPdmBRnjqJQJz6OPm
	 N77zFIlOZAwbQq8o2Z4RYfF+ZsyS8P5aKfUH/pabTwPagR2QKL8SJNknuhfUMKM+/X/qw
	 nZCF+LMzgZb6ootGMRdPyMiJLfn3ILN7rYMBtUD3/gArinp3Y/ubg3aAkrj+NTJMEurgQ
	 RLjMHUqjtQ8lapsJpQ0/xZDKHSde4CbvCPXRsGIbsQ50X2+vPr51THkfAYvWwdPMq3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxFvqtf8;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB63F606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 09:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB63F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxFvqtf8
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so1168294eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 01:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364998; x=1798969798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
        b=TxFvqtf8LUu5YtdKUNlHhTpkbZUehG5jPCbPaZBv2KNgFVfnVGeNjPV0FES1Q7kA7i
         ZGtvOGne7ufKziAogWWaoJPvxVSztZ4EUogZwfAHVkXjWgMtdGB3qZUiJfrfEf8VpPTw
         598K3MP0QCasXn+rBXmArDCFqSg5HF66t2uyGnO/7dfUPF46ZgGYVbcYVAkVvr9v3ht9
         vgYEmzgct4TWFmYDux9tUujIrYOFIm4g4TvvpZBeI+HRVDe6qvIFbdP2u3sOKlJBJt0V
         krSHnoDE1memP8LhEdyljVEOXEMuW6ndzCkij/NafyRpSwjRQcx1LJ7ZtTbRmprciIBz
         hQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364998; x=1798969798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
        b=FQ1B7umq/7I7S+qwIxSNdt1w2sMMs5oMUJdj7AJbz1Bam+wJ9Kv7xBjnZJzdQB+OKT
         npVJ1xYCWVJp7X7sB/LqpPyjAIXalct2S86V/wVH78g/qYUUe4bFRwKRDDTyRKFPKwFc
         74qkvAy7HyzqGmysdCbA1u8YRUj9GHXhQbkAD+uXwisEAsw96qf8ZsgBth3JvjfKHvPn
         JlJfOsnUOBBD2pInDCA9wQ3iR44IJfKz7ZGJM6e25QbYx8+saQn3DBXwEnN7xWi/5tT1
         QxE9nsWb2cGxNO1bW1cuFNbBRyImJBxzZw0/mX9g/eX31AyG4xBNcP76wRFd80UN+k0P
         NbtQ==
X-Forwarded-Encrypted: i=1; AL+hErFDddUtkA+lYs2h3eXv2GKgxULybCOQYv41SKMBKGE//jpJUJ9EMq+Rzoqff/o5sWvUTPOYrC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNcB5/tvRb+yMBjlvkW7q2zjrxt3xVymAVf2y8tDTczSqgppvs
	5V9fBnjAm52OFdu9fxdO/5/BGdQu7lh326rdoclSWbw83U9abOJt45Z8
X-Gm-Gg: AZFdTZdw2yQQr8ygyPtT3jkVeRtIRfXiumVZGqtCGIckK5KT/Hqn3JRR8asVeTlGAtm
	qd7c6Eyd2IjiwGLPap9ukRCY2NQn2KF5z1uLVpjUUEVaeNakMvTlai/LFH0g2LjQTX/J/LW/edK
	BIYEgzOa1X0kfCoCd9gOsjfkb4O6kmagljr1agk9P6ge3PWXGi3kvs/YfbLK5FreKCd3yE0wKY1
	uBkH08POIhvjGHlhb6vux2PMZ/Jl1rvnLI8LN8I6zkKGttg3Ph81cF6y+4JFnx2Y4ncG1/Kl0mY
	G57Wkrh9u7C9iAAOjkA66siTtKMhYxNTiU7vH0ADfcfhY/P/nA5jh1Lt87xGkit+lQzwJiETiFC
	ziboIhQ29taifibsPVPCmKWEIlnYJqAotgVDWj67nDRircsqsv5yu8kilk+7q2oYJelKtZ9pQUC
	UkEYzo8TZfWf+2pggrfQMpNG7okRLEjbN7vOt87+8PuocR/JK6uxyMyGn8ysvsYIHMwlJ6pOabh
	X+xlBuHne9q5gxpZqLReVp80vUy3KtSxWAHkWO9whtiQgyg8dZcBXwcOIyW3ZeW41RKLx+4CM8l
	KGaMD6a1zGNB4Eg9k8T1SRrzeisdfU+H/JAPXn95Cs/CCX/5e6rQ4BKsGReYGIcgwB2r962uQ+e
	1rgLnjKe3f8Y=
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr25049417eec.13.1798364997760;
        Sun, 27 Dec 2026 01:49:57 -0800 (PST)
Received: from navy ([38.114.93.92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm25109497eec.9.2026.12.27.01.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:49:57 -0800 (PST)
From: fl <navyi0206@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@xs4all.nl,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: vivid: round the height down in the selection/crop path
Date: Sun, 27 Dec 2026 17:49:51 +0800
Message-ID: <20261227094951.976-1-navyi0206@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.3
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

The capture buffer size is derived from fmt_cap_rect.height by a truncating
division by the vertical subsampling factor:

	sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
		   dev->fmt_cap->vdownsampling[p] +
		   dev->fmt_cap->data_offset[p];

while tpg_fill_plane_buffer() emits DIV_ROUND_UP() chroma lines.
Commit a2ec28dd2a88 ("media: vivid: round the height down to the vertical
subsampling factor") fixed this for the TRY_FMT/S_FMT path, but the
selection/crop path can still make the height odd.

vivid_vid_cap_s_selection() computes min_rect.height from
s->r.height / MAX_ZOOM (4) and raises fmt_cap_rect.height to it.  A crop
height of 68 therefore results in fmt_cap_rect.height = 17.  For NV12 the
buffer is allocated for 16 chroma lines (8160 bytes in total) while the TPG
writes 9 chroma lines of 320 bytes (8320 bytes in total).

Reproducer on vivid-000 (single planar, NV12):

	ioctl(fd, VIDIOC_S_INPUT, 3 /* HDMI */);
	ioctl(fd, VIDIOC_S_FMT, 320x16 NV12);
	ioctl(fd, VIDIOC_S_CROP, { 0, 0, 320, 68 });
	poll(fd, ...);

triggers:

	BUG: KASAN: vmalloc-out-of-bounds in tpg_fill_plane_pattern+0x5c4/0x13f0
	Write of size 320 at addr ffffc9000206ff40 by task vivid-000-vid-c/5189
	The buggy address belongs to a 2-page vmalloc region starting at 0xffffc9000206e000

The same path is reachable via VIDIOC_S_SELECTION with
V4L2_SEL_TGT_CROP.

Round fmt_cap_rect.height and compose_cap.height down to the vertical
subsampling factor at the end of vivid_vid_cap_s_selection(), before
updating the TPG, matching what vivid_try_fmt_vid_cap() does.

The media-ci review of that commit already flagged this as a pre-existing
issue ("dev->fmt_cap_rect.height can still be mutated to an odd value via
VIDIOC_S_SELECTION"); it is the fix for CVE-2026-139027, so this is a
bypass of that fix.

Tested on v7.4-rc6: the reproducer above triggers the KASAN splat in 3/3
cold-boot runs on the unpatched kernel.  With this patch the C reproducer
runs twice, G_FMT reports 320x16 instead of 320x17 after the S_CROP call,
and no KASAN report is produced.

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer planar formats")
Cc: stable@vger.kernel.org
Signed-off-by: fl <navyi0206@gmail.com>
---
Changes in v3:
- Fix the commit reference hash length and rewrap a long line as reported
  by checkpatch.
- Use stable@vger.kernel.org in Cc as reported by the media-ci patchstyle
  check. No code changes.

Changes in v2:
- Resend via git send-email: v1 was line-wrapped and had tabs converted by
  the webmail client, so it could not be applied.

 .../media/test-drivers/vivid/vivid-vid-cap.c    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b07..fc94f113441 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -931,6 +931,8 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct vivid_dev *dev = video_drvdata(file);
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
+	unsigned int vdiv = 1;
+	unsigned int p;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
 	int ret;
 
@@ -1054,6 +1056,21 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		return -EINVAL;
 	}
 
+	/*
+	 * The chroma planes of vertically subsampled formats hold
+	 * height / vdownsampling lines.  The buffer size calculation
+	 * truncates the height while the test pattern generator emits
+	 * DIV_ROUND_UP() chroma lines, so an odd height writes one line
+	 * past the end of the buffer.  Round the height down to the
+	 * subsampling factor, like vivid_try_fmt_vid_cap() does.
+	 */
+	for (p = 0; p < dev->fmt_cap->planes; p++)
+		vdiv = max(vdiv, dev->fmt_cap->vdownsampling[p]);
+	dev->fmt_cap_rect.height = rounddown(dev->fmt_cap_rect.height, vdiv);
+	dev->compose_cap.height = rounddown(dev->compose_cap.height, vdiv);
+	v4l2_rect_map_inside(&dev->compose_cap, &dev->fmt_cap_rect);
+	tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+
 	tpg_s_crop_compose(&dev->tpg, crop, compose);
 	return 0;
 }
-- 
2.34.1

