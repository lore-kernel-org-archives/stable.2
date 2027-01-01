Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823573;
	b=3nalWHzbZ5DB5kgYTD0YdA0D8VHywJet0WDPsl8108To0Hkc/N3MvFrgKnnbcrdUSTQe
	 VqYGzHMbYYuiUv5nEi6jqdy/iOcbzp1g5DiFij4I8cbEsNjHyQ0SMyTNBMr298f0m6w+B
	 V75iPtuTs5iquG7jp+d779r3QW8wsa5xInImPELugpQTO3MtxehCqzNPp9VU/ZjJeq8Vs
	 krEFx6pRmCmSxvKIuh2xcrmcJ+8UwwjSqrc42lqxZxqT2DGg+YFJAC1jKA0IcTkbLrSqn
	 dFFJBEWDb/XA0z7UAcwotsq9t/Ahr0FZSSBe9Tukg2cvygionJiiSGBdAUaG0YMwjOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
	b=beTiq7RevuhthXDNDv+WYc6GRkx1QtXR3fqTRvtQrlNZfku1PgBHNoJHkkaHgvjmHORN
	 e7JM1i8R1EGobP6aPW2tIU1yFtCgk8R+njbK/rqdQmnzZ2XWI08kWBoP7cQoO8AncaYUB
	 4bWDq89edky+0yJdtDhvVRu7mztTAknK/IhwaXl9zB9XStkiBUqYn9uOqrIWwFih8XauQ
	 fkSQ2sUaIrj3hiyMOWB7PNdyM4M3BJqtsNZeVTb5/O6pvuQGipUHXrsdrqsqzyb6pJYIy
	 xSLXq88X9ZbeVCqabZltcozhn03/f0rntO764JB4zNnHI1P91OPQePxBUmV03KWLRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3+PqeD;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21CA606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vK3+PqeD
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7607efdb3so78264405ad.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 09:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823572; x=1799428372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
        b=vK3+PqeDhUQR84yAITQjlnITHr3x1aSXYqLQqJKaB/TEq3HsMCJcCl7iXlbeNpMEvO
         Pc+4b6bEVl6ZQpunGNRAG0WPdZfxHQ4O4rhvuYhSOySi868DpuJ6HiurEVHrGQypK0pT
         Ir7F4QKIo3etrUTJNVkhKASE2EOOrbkBc7IHmeW6WfGw67Ng6feyqgQMeUy+MybUBUT7
         wPSbsrSQR1i+EBmXWbPpBbfC8HKFfF4pxzBBelp7pr3/S0cPVzsCns3h6IB/VeoSzuCR
         ahqaOl0nzB6Yq1TfQOb6JJzrGl/b6k99ltjagOBnbg1cnJ6TnTUBkhBQ0xfDGQDInjdB
         HZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823572; x=1799428372;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5/vgUNuCkCGB3LlcUlzrBhfACjCvcepe6/mhWEFkLw=;
        b=wmzzoVO/+dNAGX0YEOoeGEPKsPrfDtx8N0GGPk36rQ6B4QTH7rDusRUOFJ0KwhYWRx
         SOawqCoZinonlHSdXHb1iGynOx/AAEm+J/P3WbMuQj1rApft7n7NrtzHobuB4pv7uE5L
         +FjvyR8VcrHVvr1aKbgMhKvUfb2T+YvVvbjdZuJYtu+2hr3YTwaR9tCU/pck15r6poWn
         MXO8VOkJJTkdJJasPZmpbqzSYfbtaI0af2XxDZRWW3qBUXi3I/ug5FzGPHrLMxjXoJ1z
         ns+QOVypfXeFkKB97bJWHO3QCh2tcGejvXj7CxKFrhBQ8S+QnRwnrfD9ClJo02ZfQCT5
         +zwA==
X-Forwarded-Encrypted: i=1; AL+hErH/X4KR/S1M8DRQRZ7fFABbN9SQPvGbjoQZxtkpCCQ8jzWddpCqF+ZthFwF2hYW4gKY6KS86Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn8t1ipPmsEYTxN3stWaphgm5dadhw6Z49CAAQVW7vLbuM3ZnB
	Y92BTUZKOMFA8Ojm+73ZoM31PKV2dt3pdRp5qatUDCSRvJTo6jBziP9S
X-Gm-Gg: AZFdTZcPfTtDkN+9Lu8TJXaD56PR5u82esmJjgdeqXY5RWobR9yiULw5yrFY6yLRFcz
	OerLz3JNz8E/ETIWYHP02q6JA9T4Jh3QE/CN4UdmZPKpmevGdsfpNPSP4xJWLehw6Ji0cCSanO/
	xSy7DIxH1f1YZlleta/x4qsLInICN3sdxw5j12ohwFDbnQSqAPjbN/OCK24YXp26dHm4gNju3cc
	pGzayPWV/DO3QtUPse1oEsSDn50tMpZlqvRwYHTlaOZ4qf+roypESQ7v7P5edf710U0pHJsLR+4
	cYs+ooDqPBAgyID/XMO6ny9JU1C4RgP4XI/eLZ5m7D1F/ueC7KN0FlA/5fMpxYBMNBaySkV72RN
	7JIqMNTODETBR3zZALJDMCb0KY1WpAmUuZOfjSuTPuCeQzTbfmMFqN/Epm/usznQgfiVFM3goXt
	h3nnBGVahU7cH7SfyBdPlqErC9BkJ0horpdMrhv0vHG84VVHxXdRD5Rp3FAXXB9oSkBOZ74EZdc
	+IpX7COE1jIFkasSdNJMDFM+Haa2bHYkjN4yghsAJkNxafmuk89B8dtvsoHmo6zeXAR+NbN0Rf1
	BeJuY84LyumPCebhKZ722pKKvOiEaFRGgSMlHTThK0B0D9xjXVhl0w/BOQJWj22+DSoRNbzM+CH
	MclUE9so=
X-Received: by 2002:a17:902:cf42:b0:2f5:7ba1:2b15 with SMTP id d9443c01a7336-2f772386f2bmr269438965ad.56.1798823572204;
        Fri, 01 Jan 2027 09:12:52 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ff1855sm89832985ad.51.2027.01.01.09.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:51 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	Michael.Hennerich@analog.com,
	nuno.sa@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	eblanc@baylibre.com,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: adc: ad4030: do not divide by a zero-rounded PGA gain
Date: Fri,  1 Jan 2027 17:12:45 +0000
Message-ID: <20270101171245.1083542-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ad4030_set_pga() turns the requested gain into a fixed-point divisor
and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

The only range check is in_range(gain_nano, 1,
ADAQ4616_PGA_GAIN_MAX_NANO), which lets very small gains through.
mag_bits is 15 or 23. With mag_bits = 15 a gain_nano of 1 gives tmp =
DIV_ROUND_CLOSEST_ULL(32768, NANO) = 0, and the division is by zero.
Architectures that trap an integer division by zero, x86 for one, oops
on a sysfs write. arm64 silently returns 0.

Return -EINVAL if the divisor rounds to 0.

Fixes: 185f7b6cee61 ("iio: adc: ad4030: Add support for ADAQ4216 and ADAQ4224")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v3:
     - Use a mag_bits value that the driver really has in the example (Jonathan,
       sashiko).
     - Sent alone, as the ad7768-1 patch of v2 has been applied.
    
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable.
    
    v2: https://lore.kernel.org/r/20261221094625.69396-1-vineet789thakran@gmail.com
    v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
    
    No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
    SPI slave emulation rig for them, so this is a code reading fix with no
    kernel-level reproduction. The arithmetic was checked in a small userspace
    program: built with -fsanitize=undefined, it reports "division by zero" for
    gain_nano = 1 with mag_bits = 15 and 23.
    Compile-tested (no new warnings) with the driver and its dependencies
    enabled; checkpatch --strict is clean.
    
    In ad4030, gain_nano = 1 passes the in_range() check and gives tmp = 0 with
    both mag_bits = 15 and mag_bits = 23.

 drivers/iio/adc/ad4030.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..7847d6e278b09 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
 		return -EINVAL;
 
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
 				     ARRAY_SIZE(adaq4216_hw_gains_vpv));

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

