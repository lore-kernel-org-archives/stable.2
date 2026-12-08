Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751405;
	b=fKZqxdhCuuzro5bR9aYOQWCSVlrI8QD+xNN2ITbTX0rPOLFpGxlqd5fGR+H3xFPuQ27z
	 ctH50R81eTdnc9P/eM/aUoZ08rfK4IWrEC+NX2AkZIOAsc447GXAZqc5VP2AmdV/SpiN1
	 guQdddxKCZnF/A3/MzOuYr8lfIlIXI4PntIo2jFNquZPSXMC4vN8xRhes9iVOk3T4zlY3
	 QnDuRefDyYzJ1Uhdzf2FAqLpgjaGKldpUdTFm3Vexk6oe6GOOvoj3q3XiaLhc8FcznTwS
	 QrU5N/fs3aFt1Jf1ogbj2o7LYkR4ut2/ME5ycq3JtXXe+lO5TF+f5cJ2XX/0g2e2W6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
	b=v27X45228qHxhn0s5gr1jVl5f+dBtkl6P1msPOvIXx0uVI0ZeR1sf/5Gwkvb6SCZgH2X
	 QwTJhSTrbnCltIDQ8eamRdIZNAa+9g4tINBUA9KTkWdfGMXoOGaoUty7ASHQjDTtoSlqM
	 jJ6BqTNfk9RDqHVFmByRYiT4WANtYlp2N0cduVVGyXtSk9aoxI1DzDXnLK1+deCdLlKYT
	 lr8/qTUcNes1FkkQNL+4Gm47pbge5JMy2l1K2VNJmIXhd+azU+lx/nAdzYFjJLK7yevg9
	 vf+wB1KklhAwxr5OywnSqa8EjItg2RMfj8EvBU/iqM2Sxo9SLM2AaSL7qGB9y2RMUUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM;
	arc=none smtp.remote-ip=74.125.225.71
Received: from mail-wr2-f7.google.com (mail-wr2-f7.google.com [74.125.225.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C362606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C362606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j2PEbQIM
Received: by mail-wr2-f7.google.com with SMTP id ffacd0b85a97d-48e0c9bc8f9so38277f8f.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 09:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751404; x=1797356204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=j2PEbQIMf3UissXlNohpultC7lXLUWyURN3NIYUbUhHQEGUoatblWYgUJGGc/oSHoB
         TXUF8jVwBHH/cGCRjPBAKyQvogcbTVYIL0PhhKla3OiPlpZgiF9Sl7et/bZix/CTYzz7
         Z5VasfypVyBNzNpNFeZcfKiGC9UAwin0dKKNWs1INiSyFZgKLhM3XAP89g5p/APDpLZO
         I0GlLwv9ba4dX5scUCY9URKGxjyTpfooGNHmm3v/PdXRwAfq4kxKa655N9lrsSv4eUS9
         frAJvClqYgHFe9t59QO3Vw3Ot2v+O+kqAbpURRr+4dxTowSE75BtV4hHZDoGpLIf5Tzs
         tfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751404; x=1797356204;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SVGYO8IqMvdL6vmuHbd35RDrLj2PeyBFu08dSf5zk9Q=;
        b=0bWY8ErHNPnn+7W48K3GPXq2qgEXcTFF+44PmQAOsfBu17FbiRZ1GQVROku5NNZKNl
         WVnNtHakyIN6N/qnW6oIv1ZNsKc37kvA8jel/YIjUTuvvUV8yLOTXolgWcPZiV5nTOov
         kiy2YX59weRlYSsVqkHyxjUpMzWhVoD2ov1otgi8l/xnB/PWX5tL3qW5agpvVhme9Y2F
         5acRQuVBx51e6vSPI+lOMkbFc2JkHKNO6R4dtAQ25BNv63HzlNfalE2ad70ZpO22npQp
         ykvmAqeohQk927jtpSJJiLahgVbViJGlw1l2lbrX+eFGa1x7c3JzDU8VlN9gk5TBJJhj
         vlog==
X-Forwarded-Encrypted: i=1; AL+hErGORm36UzOe076KY+26IV2MPnNAvJ4siez8Xx3UPJitOmPu1SGvmq7o2raz+W1eHdR0FPdFOAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGemzFO/4/ZlXlb0sVyjh4QLhKvymKIOrJgo0I4sOIbHTAcr7Dv
	PnRBJ624M0WAktPk79H8yDTqOWpx8dwEC6bPrF3XJGUzB5ywqcO5jXWG
X-Gm-Gg: AZFdTZdCo5wlGwfbm30ez2x6qodkc5tsA6AQHerGucE1m5A0VRah2S8l2j4lwIg2WMt
	0jOqFxsApZb9XtMwiUvz6BM2z/HozRbUHUbDkx6wSn3yrLjgiNNlkG85h8lJiFSO6RM8Qs4GARL
	Js4Jsgery7VDgpO85EOxX7HBJj/xXmoegjRr/YEfdBLYL9wkmt+PkKMbhz0m5fpAlSIqccVVqN8
	X2SDJ79T3oHxaAe6h02/86Ap6p/WlV1ZA7SYRJUJMRmAUdiSR/FIFhjBFR7euI7sW3Yda5KDRld
	EtoDb60Xf7ge5Jf5W1qy0pmFFzlq8Kji2EBU5ZhP2qgRig9W6wGpaftKwfhmjrU5FPbF6GGnT/u
	cPz3GgJBxZmBSj4S9+KJW20gPoubD7hUD/5yow9IFzPKsSDYvRuEYlpb0VEb21ZFV/cJWmiKMNw
	aG3vephXU83PzxBy/hcRFS2o3c3LDEKe/lrc9owZtRZk/p9bL+1yDHfRCqBiB24dwcD93lcBRs2
	RQAsG87NwjUMw3TvKCNlGxc/os2jNG7ujBs+uT91Q17Qr4iQjbk5WuPPCWq6JlIkvGL6Rj7nxwa
	uydOLvrxNSChmBCrMP/kpuVY/qsNwx0PIw==
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr78574f8f.33.1796751403469;
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
Received: from 192.168.1.53 ([182.182.201.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1993sm386990f8f.41.2026.12.08.09.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:36:43 -0800 (PST)
From: Shehryar Ahmad <shehryar.amd@gmail.com>
To: jic23@kernel.org
Cc: radu.sabau@analog.com,
	Antoniu.Miclaus@analog.com,
	Dragos.Bogdan@analog.com,
	Michael.Hennerich@analog.com,
	Nuno.Sa@analog.com,
	Robert.Budai@analog.com,
	andy@kernel.org,
	dlechner@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux@analog.com,
	stable@vger.kernel.org,
	shehryar.amd@gmail.com,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Subject: [PATCH v2] iio: imu: adis_buffer: fix buffer ordering for IIO core demultiplexing
Date: Tue,  8 Dec 2026 22:35:16 +0500
Message-ID: <20261208173601.40035-1-shehryar.amd@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix adis_update_scan_mode() to iterate in scan_index order. The adis
library constructs the SPI transaction in channel array order, while the
IIO core demultiplexes the buffer in scan_index order, causing data to
land in the wrong slots.

Signed-off-by: Shehryar Ahmad <shehryar.amd@gmail.com>
Fixes: aacff892cbd5 ("staging:iio:adis: Preallocate transfer message")
Cc: stable@vger.kernel.org
Tested-by: Radu Sabau <radu.sabau@analog.com>
Reviewed-by: Nuno Sá <nuno.sa@analog.com>
---
Addressing v1 at [1].
Added fixes tag, and tags from RFC.

Link: https://lore.kernel.org/all/20261124213118.63979-1-shehryar.amd@gmail.com/ #[1]

 drivers/iio/imu/adis_buffer.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
index 9d317b627eb..5a3d054ed5b 100644
--- a/drivers/iio/imu/adis_buffer.c
+++ b/drivers/iio/imu/adis_buffer.c
@@ -112,10 +112,10 @@ int adis_update_scan_mode(struct iio_dev *indio_dev,
 		spi_message_add_tail(&adis->xfer[j], &adis->msg);
 	}
 
-	chan = indio_dev->channels;
-	for (i = 0; i < indio_dev->num_channels; i++, chan++) {
-		if (!test_bit(chan->scan_index, scan_mask))
-			continue;
+	iio_for_each_active_channel(indio_dev, i) {
+		chan = iio_find_channel_from_si(indio_dev, i);
+		if (!chan)
+			return -EINVAL;
 		if (chan->scan_type.storagebits == 32)
 			*tx++ = cpu_to_be16((chan->address + 2) << 8);
 		*tx++ = cpu_to_be16(chan->address << 8);
-- 
2.56.1

