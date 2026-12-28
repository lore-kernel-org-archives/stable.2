Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466023;
	b=c83mkXQ1W44+WMLS/m+VqJ2Q7a6ghD8Sg9O/UTuA19BRyIP8aG6kBAFHK/vSzdHCvyO6
	 wQuT+ysFbHuoBJZcKcnmskSjqMptEbNJHqe8zVxscMDIdxqEF4/Sw1odbz4p6au+VRijQ
	 ZaO2xIbdOcMl91s/br1SMLY4SDAYw1if7GKTjzhnfjlTgJXHFo447M3Fl0tRRsq+pX0Bw
	 FljM7jcDPoE43nRdjErr030Uzqpnk/08baUmot1gC0rDV9jNqVYFhKyGej/17lPB9GLfv
	 tK3W9ODg5cZjPM/acSmmT4D0r4tLFiS6/oCi+4PbSydlEYMI6dkN3aJwOzcKMuzNjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
	b=wIQoeG86enzXek0SEeEPdB2I2PSbMFghHSj0M7kVeI5LETQUK++zBAT+DvzMEKoOKFzf
	 W0563aGgGEHblrWBldEIbp79DVCv68V/sJzM+lCwR+1x1qTi6cqsJjOMfRYl52VR4TwkK
	 xZ0qWj2zchsxjDZTlkpT1yBEVQGnaDUUjLG47hnGsLHm8sGkAWgil3LJqwE7PNNA/qSZI
	 Jg8vVJ5VEv4aBwVeV2vGiwZDfrGHcTtKxmR7mUNvNvGjXuEN1SZgiFpMxwrYl8pTgv5SI
	 fdHK1r5niXkzhKKjUL5SnhgxC19/7sMaEohXuQj8Sy3z1ElxKgTlm/4gLYI/RTgTUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxFfD7V;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15B4606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxFfD7V
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4d7034a99a9so3415324b6e.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466022; x=1799070822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
        b=KoxFfD7VNQmK40GgaZfyPzoynHckVgtn6TmwXcbYV+czEOmWBCvARQG/+3AT1K612S
         Q8SGbOaYSW2TULrurO0EPre5m1Qe5UUV4OwRTvic79rTtE5STfsRvex2HBXob9oB2w+o
         iRDSp2bcnme/TwD/lI7MQpFS/mWaD/z38OTr50JBdYIzyA121RDc6QCcuiJl4YjgkLgi
         tfjhrGrxGxmkgD77xufeBhe6+Sn5L4rmTJuQEmCAMhvjToFkvrcxul4/FuH80cscIPVy
         OsfAFQLojKkwJfoKGZUiWDaQuLlQielzZoKLYmR/yz6qS6ezV/JJEXsCidG6iUHsCOF2
         sKJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466022; x=1799070822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
        b=ZCuLIGOiXkPahVSDT8BCtrETIqgGuB6plt5BD2IodoS0IoX7WE7FFeNlMHOtvk5Uwd
         2d1mN7UMVv1L91xfv4+pzxs6xDujxNmag/s3+BiRf+H5FuhijFG8Z6L2ZTc7gC+6w0es
         FCDEEMGvXAhAYcMVnKgPa7e80AG+tMe1fsW2L1Gyzbgsmbu4MqYftXysTseJmuGdRc6S
         pJU5zRdQtS59z1UnyUztm7K58bcCArvK71HP+bZp/yD83tVpHAK03GwAsrUalnxL/tTZ
         IzYe1PzCogp7ChtNIMm/ymoaO4sBZZF+Y28pNMW/1Mp5/JgyqjkS+xLBz5qMj13hSs3B
         v8lQ==
X-Gm-Message-State: AB4q+uGRBmHaJIa80A3KtFqAPxGTG88T6mZ66/dk5AgbOrYxJeklIdSi
	3t3lTcxX3Vb0ieu9q5EKZ7tl7KsuENnOWa8li42cUL/FRaLNnetjgEO0z7mCceLEvwY=
X-Gm-Gg: AZFdTZchv0i2E302LdmZv+stleReYrM4LHd9zmVZc+HlSoQVrWDvkiR+pdzAGX384eY
	mUbWk6RWRTfsYTSSpA76jw1sB0MKz3TowynL/CpfYsxl1UD/As+z1eFOWwRUpXoEsGNOYemlDL8
	tryVgxDfsAEea9ANFpSIwo57JwuoZi4vzJF8CUNhGEyIpfBbUtVQqtecxjsque8sdNhdhuubVMn
	hXD5+Q+JZEKwcxbVyG7NON9b3kB+rw14Cv2fzAJACU897GCnbtGljHYuVu+421ANhLc8G1IC1c5
	6eFh3OQGtax5dn7BeUi2I23nAgne7VRwud2MP5aQRHG6fNdjV5UCgJZYG+GjZe89SOKQGKXbiJ7
	tMmYhVC3ACtBEdCWPm1++GfwhlSx4IzvZffhkWAdV4g7AClPcwxWbmuTcxrfU0rUieUMxX6jjZw
	q4jqYg46BUocsP/v0en0uSkq+zRj8/NtkWSXlPOZeSTcilCtL74EfUp6dDTnPqFkXH21kbBEGS+
	6DywrjCr3YAZB4AGE1ZwUk6DzW6TWgndn3SVPznVfEOWd5sf2bnOQxteXGbCz7OnkwDErCN5qBb
	9oV+yp4CbmnUeNMR3eaunn3XlFAl6AMhtB9fEtMPirvmPoX3ErA/NatjGDpdkKISoS950ELF7Cw
	R5km8CCt5YZDuW0MmbtLye75GaaXmpBdzejvrsckx3Az9IyA7IU3GG8/sPTEtfknSVIPfE7ZWCf
	Q2NvldlKAtpBtE2uVm2/diTNay8Q4AZmuuvyBhCIE=
X-Received: by 2002:a05:6808:1703:b0:588:70fc:3f49 with SMTP id 5614622812f47-5899cdb9d16mr16553914b6e.27.1798466021684;
        Mon, 28 Dec 2026 05:53:41 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:41 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 01/15] ublk: validate physical_bs_shift, io_min_shift and io_opt_shift
Date: Mon, 28 Dec 2026 21:53:09 +0800
Message-ID: <20261228135323.3014430-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit 86f33ca9bea30cf011f2b1edad4593faea9c6e98 ]

ublk_validate_params() checks logical_bs_shift is within
[9, PAGE_SHIFT] but has no upper bound for physical_bs_shift,
io_min_shift, or io_opt_shift. A malicious userspace can set any
of these to a large value (e.g., 44), causing undefined behavior
from `1 << shift` in ublk_ctrl_start_dev() since the result is
stored in 32-bit unsigned int.

Cap all three at ilog2(SZ_256M) (28). 256M is big enough to cover
all practical block sizes, and originates from the maximum physical
block size possible in NVMe (lba_size * (1 + npwg), where npwg is
16-bit).

Also zero out ub->params with memset() when copy_from_user() fails
or ublk_validate_params() returns error, so that no stale or partial
params survive for a subsequent START_DEV to consume.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260506082238.22363-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 443054f89244..822f266705c5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -534,6 +534,20 @@ static int ublk_validate_params(const struct ublk_device *ub)
 		if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
 			return -EINVAL;
 
+		/*
+		 * 256M is a reasonable upper bound for physical block size,
+		 * io_min and io_opt; it aligns with the maximum physical
+		 * block size possible in NVMe.
+		 */
+		if (p->physical_bs_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
+		if (p->io_min_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
+		if (p->io_opt_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
 		if (p->logical_bs_shift > p->physical_bs_shift)
 			return -EINVAL;
 
@@ -2851,13 +2865,15 @@ static int ublk_ctrl_set_params(struct ublk_device *ub,
 		 */
 		ret = -EACCES;
 	} else if (copy_from_user(&ub->params, argp, ph.len)) {
+		/* zero out partial copy so no stale params survive */
+		memset(&ub->params, 0, sizeof(ub->params));
 		ret = -EFAULT;
 	} else {
 		/* clear all we don't support yet */
 		ub->params.types &= UBLK_PARAM_TYPE_ALL;
 		ret = ublk_validate_params(ub);
 		if (ret)
-			ub->params.types = 0;
+			memset(&ub->params, 0, sizeof(ub->params));
 	}
 	mutex_unlock(&ub->mutex);
 
-- 
2.56.1

