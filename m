Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823565;
	b=FYf8i6wX9a/ZT2AwlVYpX+MaDNa8qTSzwEk/1jOp2dZPAhOK/HpFCfPbddyISL5YsAlJ
	 2aV/2xMMgO3QNGFAKZcbgSUulLPmpfW9axC9ArQuYnAkBU9QZ24rfLPU8Nt+qI7dasbku
	 7WjGJwonYbzH5xEdY5mqhgsRIuczDoEzpTKEeNQhERSaEScCfVul6FgJpOzrAsopUtASe
	 gC4lhRFwn8pLO+AdIkWqGrlMf1aFbVNU9TWUhDHgs+qJdzUjHXd7Pj9hbfChkbQcfvXsO
	 sjjBCLLw4At3nn518SkpS8iJsRYQ6Gnsc4P4jv9PKKmLYndODYAK8Rvx+VvvlKmr1hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
	b=RNBeUEQDU7NSsRQMNTFFuqRcqbv7qL3QS8DwBwkX61ZWn1kJ2hpVCjfKT6uXnkX7SsV7
	 GN7potDB06UIjg0+niweC6fMcIHRsEVdCDeLXpR5Dqux9MwzLor/IysqnbwvMFgYbxM/t
	 Cpwhw6tvSRbIxCQZoQFxLroZXxc0QjWqrVRgTXV9sA/QB3Od7Uoqro1iE64NpvK3NE8K5
	 pApESEa6G6uiGhQj4kwe7GnZOqQcR0Seb5/SdGhAGQixeEfo1NAEaPgRTbfsQFBXsXe+Q
	 vmjFtc+AvxDFMGb5n/A9DgPJGhr2DrLBLFW9ohOk0Ba/agkTB6gr2a3F6srnlRYATKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VK/52vjU";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A886606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A886606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VK/52vjU
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so4028899a91.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 09:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823564; x=1799428364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
        b=VK/52vjUqY7mtcNaCGjGgxJz3AeeQJkBf/4m2DquewRosJREzqp5yn2Jm7EEPbejh9
         +xOb9EBk0Grw/AsQNZMl2o2xmKmmeveFVWdPkz6Eir5IyLWGQaRcNrEumlCcOO8C4r/X
         3Wzjy+USZLcS91wBF55UT5dAuds+0xBJbNoxSVmBdGObwY1F47PlGOA2kqSZ5Jpl9dtw
         LDJ8cxrDNGjmH3xOhHHH6fe8Os/84ri/9FYyqyzBiXJVEIvbhVlI9ol4Dcqq0PWtZ/Lp
         mnrrVZt1xuadQ5xsS4t25ZsrFOGh75G2kypnAEf3rSyd5g7a7n6AjpMjpNqJ6gP6xlfp
         rrgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823564; x=1799428364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+nuI7gLnXe1HJvoFpqA0wRCiqNgQ4qdB0EQJa0/kL8o=;
        b=andOdmXypIjqIUL4k1YLTv7i+TIMcsp4wUG3pO7l9lA/2Gs0B7eUPAwVsb8yH/AKb9
         fDMkwKiHIizU5BtCA9ZIGDb8fBgPOQD98UsfiAvktAnJtkVZkEG7C/zzqcoNotuUYCaO
         AydmfhdNJXmEBJqWPn6R9VXKp/2IhPffnxXpxBYLWJcvwq+KuAuYhdeagdgrjU/ct7mv
         DSR0HqxP50KvZA0DCEucRGL+fDYFYoL3sVp/jITNn2vWpCsaj1IjFv7ENy594OYvqwT1
         vNoT+4eKuO7zcbl9AxSJFNql9Z8ZOH22pZgTqGbo+h0yLbl3kqwZxFnZGOumP6ipDyrD
         x84g==
X-Forwarded-Encrypted: i=1; AL+hErH8xAUXbV3ho+uiBIvbplt7oM4DHj1M4EJXof15c/PXTSOuj964Wu4b368JyxMCElzhtDza2sA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjbh4G4LPNWfWwaM0Z9Dgs34fG3H1+CkSmt7c8gZ5xkvoEIfDU
	uFvPt/e06WrycoXL0vLVGMwIiYCof/1oDiBDzajpBks5FM0eVaYHuKca
X-Gm-Gg: AZFdTZeWGhpP3KugwXBBILvMHFh9ppqQt/o1d19zyDbLg46oMKoFMzcc9M7O0HrCc/Q
	+2t2JRCwmn7vdGukrt7lSwyskc1caLLEJcdLim2U6s6QM7so4y+3CQOPIplMgKQXEfHGY93xgd3
	+2Pv1t4q7g3a0Nl1rNvCq4LEpwbggR3lvbWzOiRtbNBYeVqYkgcl5hQhpeUVdeiHL+MOuGOtf4W
	lQ9vp2rQDeZI51tx9jcWysELNyCRjt4p0ynMNmJFMST671iEttk2XVjlgkZkAmN/yk2EwJ5ovMH
	QsT4OLrG4hRinMqxOkq9ovk9xQJD4DHt2Ti3bScXitmTl0+oLzP5hu3A4cFJ3ycC6TvHh+LPvBV
	JAe0TD/AfFNGx+mSLI0VcXJ1O9c07mVPHT0Ki4PdgC4xop1lJ9U/ocQjg24LAA0NKGgeVtdbi+y
	ljMpZ2cawTzOn5F3E22oCMdKB4FJd+zjiFslnFhcxx7GJR8c/TPZ6K4xdJLPsKI3XLMZD2y7JyG
	180HJDfdXHCQ0Qv3jriMBxDh882I++bbHNijnkPWgAaTdPQsOfh+d56Has8aEBUW1MxJ5HDQ5Gv
	rdnAoNbpGJiPSP0izFmSm9yk8yfv3mnIRCDPjsJlRi8uBHH2p1GWCI9nkXhH
X-Received: by 2002:a17:90a:d88c:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3bbbb48b3afmr23923735a91.14.1798823564507;
        Fri, 01 Jan 2027 09:12:44 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcf781cd61sm13194222a91.16.2027.01.01.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:44 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	petre.rodan@subdimension.ro,
	siratul.islam@linux.dev,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iio: accel: bma220: notify trigger when reading data fails
Date: Fri,  1 Jan 2027 17:12:38 +0000
Message-ID: <20270101171238.1083397-1-vineet789thakran@gmail.com>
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

If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
without calling iio_trigger_notify_done(). The trigger's use_count then
never drops back to zero, so iio_trigger_poll() and
iio_trigger_poll_nested() ignore every later trigger event, and buffered
capture stops after a single failed bus read.

Notify the trigger on the error path too. Keep returning IRQ_NONE, so
that repeated read failures are still visible to the spurious interrupt
detection.

Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Keep returning IRQ_NONE and only add the missing
       iio_trigger_notify_done() call.
     - Dropped the Reviewed-by from Siratul, as the code changed.
    
    v1: https://lore.kernel.org/r/20261213104937.232440-1-vineet789thakran@gmail.com
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    BMA220 hardware.

 drivers/iio/accel/bma220_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c0..5e3da5c0990ab 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -234,8 +234,10 @@ static irqreturn_t bma220_trigger_handler(int irq, void *p)
 	ret = regmap_bulk_read(data->regmap, BMA220_REG_ACCEL_X,
 			       &data->scan.chans,
 			       sizeof(data->scan.chans));
-	if (ret < 0)
+	if (ret < 0) {
+		iio_trigger_notify_done(indio_dev->trig);
 		return IRQ_NONE;
+	}
 
 	iio_push_to_buffers_with_ts(indio_dev, &data->scan, sizeof(data->scan),
 				    iio_get_time_ns(indio_dev));

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

