Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468703;
	b=0EY3NYqvrnCSFdF3t3Qd7H5x0LceiG/xJXZyEsU7g4Jw+na6tKGynlvuInY1Sj6wz29X
	 KmSrVq/yze/hJxDu4hwOhlNIFikqe1QTAqr59NClu+Z2kGbxFMOpAEpVoxSvDMEY0vmma
	 bDXYsmGpSj9u4fDLgj0TV4Hozac4tQZ6l3BInugfpl+g1yTOh4Uru+hYgqBIGdsiaKZB8
	 2JxJmNpbqNrfW1SsD7AdbPiv5gDhyHMLWFnQHcWJflI+WrXu6hCY/KQvyisUC7Yvv1D2w
	 2WzsaOCUDg7scaZSfx/OQlGoSdwOneBL6YUEndLZNVy0CBRqoUrBnvLe1988O8jRVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=I6Myq/cU+dPwPQiozh2BJ58kWPQsuHTch9Pt9X19QH8=;
	b=LJwFo3cRtIb3f3T9yf+pF061uMY+d8KYg6M5MFReGOZKZL30KRiNcKhGKVmgmCMOv9sk
	 061NmvaYl0FEWnrH7Uv1/AhnSGpMg9FJVbZpsHie58pd86osGm7H+OfV7rJx7mPcwLCaC
	 PM6feXwreR0qHIjHBj/qosSLap6EDcNbW3RVeWadya4fnKVSiRTEPejL9S1BcKZCcPAD6
	 FY42xM2xu7rqHp5cnFFqm8iZVFLp2CRwxzJ2wuoaKEYzJT/sI2aeObQBhNbXI4ccBilb+
	 GuGjwgi3I3VpIgXijP/La9Hb3UxQXiRNQfqodcDbQ31pwhbYeLfEqdZv+X3QZJRpWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QipKrtpR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD95606A322;
	Sat,  5 Dec 2026 11:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QipKrtpR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I6
	Myq/cU+dPwPQiozh2BJ58kWPQsuHTch9Pt9X19QH8=; b=QipKrtpRVtqSL5TV04
	sKgI1MeYhZ97pGJgk8S1fTHuVl4KF5vImwpwi6ZOHulmsU4r42WoqZ/Abm6+vYc0
	RDlypv/pulBzsHKoloNzFKswxx6In3FcFfK6xsmof0BNyuLhjUn8ymtVfLioEtz+
	DfUJKzcEImcT8kCVy1RjmDTrc=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f+rA7xNrW3FIMA--.8194S2;
	Sat, 05 Dec 2026 19:04:33 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] media: sti: hva: avoid division by zero for a large frame interval
Date: Sat,  5 Dec 2026 19:04:31 +0800
Message-ID: <20261205110431.54-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3f+rA7xNrW3FIMA--.8194S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWDtr43uw47Cry5CF45Wrg_yoW8Ar18pa
	y7WrZFgrWfJFs8Aw1DJw409a4Ykr95Jay8KFs7Zw1xu390vryjgF97ta45GFW5JF1xJ345
	ZFW0gr13GF4vya7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEtxhhUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QHLCmsT78HpmwAA3J

In hva_h264_prepare_task(), when the frame interval numerator is >= 536
the framerate numerator is computed as

	td->framerate_num = (time_per_frame->denominator +
			    (time_per_frame->numerator >> 1) - 1) /
			    time_per_frame->numerator;

For a small denominator this rounds to 0 (e.g. 536/1 -> 0), and the very
next statement divides the bitrate by it:

	td->bit_rate /= td->framerate_num;

The existing `if (td->framerate_num == 0)` test runs later (line ~761)
and only disables the bitrate controller; it does not prevent this
division.  VIDIOC_S_PARM only rejects a zero numerator/denominator, so a
user can reach this with a large numerator and a small denominator.

Skip the correction division when framerate_num is 0.

Fixes: ba4616b7d9b9 ("[media] st-hva: add H.264 video encoding support")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/st/sti/hva/hva-h264.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-h264.c b/drivers/media/platform/st/sti/hva/hva-h264.c
index b1c241f..1560e1e 100644
--- a/drivers/media/platform/st/sti/hva/hva-h264.c
+++ b/drivers/media/platform/st/sti/hva/hva-h264.c
@@ -667,7 +667,8 @@ static int hva_h264_prepare_task(struct hva_ctx *pctx,
 		 */
 		td->bit_rate /= time_per_frame->numerator;
 		td->bit_rate *= time_per_frame->denominator;
-		td->bit_rate /= td->framerate_num;
+		if (td->framerate_num)
+			td->bit_rate /= td->framerate_num;
 	} else {
 		td->framerate_den = time_per_frame->numerator;
 		td->framerate_num = time_per_frame->denominator;
-- 
2.53.0

