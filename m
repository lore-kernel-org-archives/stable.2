Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272258;
	b=n6/1vJ3sxaFGyrCB3QF3IG3+vKkTFuGBydETafrX8pa/Fgal88FS99hdkgxE/WSmTUYz
	 a864+K8eFVxA7gFQBDq5C6lb6zhjwQBe21WIme8rewstkoLPZDYOD6ZZvKXDQeWIFa9Oa
	 AHRtJcajs8qXkmdNUOU0SdRMDSPLyQUMrRCqesCwny7eNXtXKei9kY5A6Pglz+/CxWzGI
	 asMYje1yeYDWygfQHV+kSa92SNWnJvgBSULbQKK8oUa6r6DYgfi1O3CiNlQ+OhnevLJll
	 Kg7dVE55m6aBIg5XZcWwllZEjoS2CRGam+40LJ5O/zjGFhNiC/EUzlrXBH8TRduACzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
	b=WqUfURCAYTk3tXjiOifAjlcLC0CBTcaJDBtQQRhIVL0ry38O1UQaX+9vCBPJEWAc9AOn
	 JTrgahHX73Ass80aUqyw9YmTe9Dn3sh4v1EFJQbLOjcyPeo6i5JJGJ/OeAC/uWvau7cUp
	 F76MYMAvKpXapBF6JSDrJwMpsxYFeyENfzLAIySnMUNQvcDYeEqHRqgAFX4k60F88EVn/
	 2SaYhPgaW/n1Z1EiFcpAeb//5A5EBIPL8XU2qrbaupm2Tzn1hqUI0wV0VShHKdFs5UP/B
	 un78CljOKH9EaQFbEmK6OBgaOGEZ1LOF3kpYlH+EtxZ5ZlLeRnRq31yVPjxq2AjAgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kmXCTVMv;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD774606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD774606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kmXCTVMv
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5376960a12.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272256; x=1798877056; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
        b=kmXCTVMvcnQq6jxej7r0tkQan1A1a9Ily6g3Kf7t5CWJdJbwZgUsonRVYGwP0c3Atv
         rUBeQlL0USBSI5OG6+ekXADOq15CNqV2ng9E4HJ//oYj7pNU8v45vwm3iwS/nYUjb4cQ
         HzrtEe8LKAt47RmIWXLNRmCBvL01HxDYWM26SgmUWamU+T/T1EKuvHtu8BR6TDrfzCrU
         4Mo1rvegY1Ofj2C7FELiqIOJg5TOAqRDRJ+uB7tfxw7LbepCLVDwB0Jfk6QwLKXGxd2D
         nM51Q+heIyEZztD7YB67xb+6pm10UnLJ8AInMM0hk4uJNsRPDovlF91VOo0gn+Q1LzJc
         F+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272256; x=1798877056;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/axj+Z+qtSI2hevwpRONuOlhu3GtayeLRo0dDoOrsWU=;
        b=aJ1AUF9JKWZhAPlzrX3N4ZlDCGmDkIVvN351YYkNED3i30RFO3XJY4u6v8GUdYZ1ni
         3rlCC9yPdC/JoMBF5upVv0jHmujbZZ69dF5djo84CW96Y4kw6a/iTR+iIMtMwAl5sMvr
         /pBIuGwagwkKAPpY3jY/IODgfdC2MvPhGd6Njfa1pXyM6zTatnUX3mgdQCltOMlAk9ZF
         LOn0dsgTuGmJRe4ce9UH/STomty6xD8yoQHHF2LmNDcTZEJQhJVRLJkjphtDFPKfsLO8
         63+1nibMy9P1Mj3JWucVCRfWDiLsbR57/OiY1/0hGAXQDuD1nxyuzlxyMf00CcovH3YT
         a4Kw==
X-Forwarded-Encrypted: i=1; AL+hErGfG6AAYWW0TaHWWYG7J9uscATS5mlzt1P65xtY4Lp//2bXNWP74V7ouaeH2ZS0A235Y2w+Dp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlj6Qo7Cnru8kErlny/IY1CxCVJehkqkzSaw+McrMK34gbbLkH
	KW44rZmtETD9HtUpJimjL2t0uXwVeh9TVUeRoXpHJOXynYIs8zM00GJ8GShTeJOU8oo=
X-Gm-Gg: AZFdTZfd96IdB8h2Ai466rd1wJLKGhD1vVeRZ5dkFCxV1+pcQuNrJWEazV4z5prd1nB
	Z0kao91WJZe9VtzFCprbZWEccedwqj1bG7PnUZOQBeSPcX9ilsuMjt2Es9zdZMvwEDH43aZMNdG
	aJ2kedB2g54UzAG3m0npUhZPy0tr3uhBZMMA2MLbKItYgcvyVM+v9a/AKlHApq4LenrKw3ZtE+O
	qWjodTc9bzCRWmr26hDDQXByfzQd/3ZsqTs3935gfGbbVr+YzF3E617JvWem6vwGTHxBd4+yJOI
	wIWmGNInJyN9ymfsV+cmv3NOaPE0xbQScY5h3g2VrKZpNUwpxGtBEiejKbJAmwdN/G+u4dO1zOu
	9WMFBUiPpMnvjbhfiiidonb0P5OveUVOnrr1RkT9eK1D5/TnBH5vBMwVf8tGfj2ylCRvMeKkR5M
	oI2mD1zGluzYeke1YIXG2W3LXYp260zIfW+co36CWYAq+FMohKt8xLJ/Q2jiPxbqFp9uUCcpjSa
	oXWn6yNeOnjf56vnIjHw1G2QSsppXJdJOYZ5AlgLXy8cUy0A9scl+irgk6UuG1nPsS68pL9zy62
	30Dd5IiCwTlKyZeUWH4zz1BV63FAyILX/jSSkikvySFJKOIjJb0mFiaL3E94X7vYw7vHQRI9v5x
	HiiCz9jtLC0TaunMc7wiJyCVbek9t8CB+Y8ajvgQ=
X-Received: by 2002:a05:6402:50cf:b0:6d4:4299:abc9 with SMTP id 4fb4d7f45d1cf-6d44299adadmr6111797a12.42.1798272256271;
        Sat, 26 Dec 2026 00:04:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2bf3afd00sm4175178a12.4.2026.12.26.00.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:04:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] scsi: ufs: core: fix four concurrency, clock, and MCQ
 abort bugs
Date: Sat, 26 Dec 2026 08:04:10 +0000
Message-Id: <20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAPt0L2sC/yXMwQqDMBCE4VeRPbuQxKC0ryIeapzY7UElW6Ugv
 ruxHj+Gf3ZSJIHSs9gpYROVecqwZUHh/ZpGsAzZ5IyrrXMV957XqBzmBI7yg/LDR2/QDNbEhnK
 3JPyHnLXdbV37D8L3OqLjOAF71G5wdQAAAA==
X-Change-ID: 20261223-b4-ufs-core-fixes-94f40e7d10f7
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, Dolev Raviv <draviv@codeaurora.org>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes four independent bugs in the UFS core and MCQ abort
paths found by code review:

- Protect hba->active_uic_cmd assignment with host_lock to eliminate a
  data race with interrupt and clock-gating readers.
- Hold clocks across ufshcd_eh_device_reset_handler() to prevent
  unclocked MMIO when clearing pending commands on clock-gating hosts.
- Handle ufshcd_mcq_sq_stop() timeouts in ufshcd_mcq_sqe_search() and
  ufshcd_mcq_sq_cleanup() by restarting the queue to clear SQ_STOP and
  propagating the error to ufshcd_mcq_abort().
- Include the submitted UPIU initiator ID in REG_SQCTI so MCQ cleanup
  matches raw BSG and Advanced RPMB requests with a non-zero IID.

Prerequisites:
- None (based on next-20261221). The Tensor G5 (Laguna) UFS series is
  stacked on this series to avoid merge conflicts in
  ufshcd_dispatch_uic_cmd() and ufshcd_mcq_sqe_search() and to reuse
  lrbp->iid for UFSHCD_QUIRK_SET_IID_TO_ONE.

Testing:
- Compile-tested with W=1, sparse-checked with C=2, verified with
  checkpatch.pl --strict, and boot-tested as the base of the Tensor G5
  UFS series on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      scsi: ufs: core: hold host_lock for active_uic_cmd write
      scsi: ufs: core: hold clocks in device reset handler
      scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
      scsi: ufs: mcq: include submitted UPIU IID in REG_SQCTI

 drivers/ufs/core/ufs-mcq.c | 35 +++++++++++++++++++++--------------
 drivers/ufs/core/ufshcd.c  | 14 ++++++++++++--
 include/ufs/ufshcd.h       |  2 ++
 3 files changed, 35 insertions(+), 16 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

