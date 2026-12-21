Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=bCCnSQAEFJGpr+6Idmvqa4QTGp+doWx6CrOSeAmj8Zzd4R2KpFmm0CX69MJjPCsnbEWH
	 YJRsHqVyCYuHRPfK2GWhdE8R5+l9zLwUYCmg4vXmnfAGsuhhJcyueGU9rjSGJlUZ2WLyQ
	 nCBSwpH1SXaKFsIKlQpsvX0M6xDKB4A5TIYu3nVsNaQRerXIvP1jQYNVrMBPVznfOXhbE
	 gpgrz7jKgodJywVQAnA7O1vOGQt6AVdteE/E0NHk3Q0aQiSVFh+FCLk8Wfju93Jiq2/zw
	 qM3WcFVLRKkO5PlwAknf/Tj3jitgozt/nPEFh/O1oXjp8go2nXzzSrMQh0iMRNKYNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
	b=FU2DmHdyJxVWdgrKTILrvTAf1zI4ybwAa2bS+Ae1h8x94rVsDt8RwUCJro8hYavl6x9a
	 RJ48HmqozP4LC/Ao+qBjjeyryUiQfiKl9jUUN3uZyU3O9LGISg6H8fonSBQvFK6vsHoCi
	 s5OGeJTd8E4JwHSQz8viWzCdw0sOB1LVPWMat1gpk0kl1WSw9PopcLQeFCUNfDL8/0EKK
	 lXH0djEjS192xPJ6Wkjl7e+l+RuMfUsr9UT7GNPuZRXsSeb8We1xBtevG5lesx+h2K790
	 hrcN5tXtbvd7lAzmBEByDsp5LoFS4iyX7eNGEYBbBfkhwo24idm1eb9x08kGq8By65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B86606A688
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B86606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r48XAuDN
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5607935b21cso11115931cf.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816231; x=1798421031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=r48XAuDNfjZuzXX50IJ81g2rR7dJNLYC3UjlnDaPO8RWfQ415DwItc0zj8XklZug1K
         UYYZoKUHqzypWIlcD1h+cLcA3uRcshb3WvsHNp4B9Xp4qYTzoOOwhzgdY73roQAcHeFn
         dBXlJRaeUCV9njDfVCaFQ7QX4Diaw02bgSWcScp7drl4CN82OMWSBPQbL0qEcYq64L1y
         1F8oOwaZnYLYc3HmHFK9LMr6l7njkY0iyPiKXSyWRBbaJQa2EuYrpSviUb29Y0iXkG3W
         +u4Ovi1MuJlBHV/dd4+meXTqBV1ePEg9U85oh85GJvX3sDdc4N8kAKtJvO2U/6kfzvMq
         +DRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816231; x=1798421031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3mTcg0cZOfAx8OmW7OfQn3iY8QY/iEzE3vVNliK2yU=;
        b=UtrYpTcP0vpCclGzB1o14MZt3iuRjH6LdFN9+6NJu589OvIoeJM4x+jzGdCbh2Cu5d
         VxK4vCeobqqs0s6lkaVTRwAAYlq4yzIR8vPLJwUYw/+1yE0hgp4UECq2dHURnkq0FaK3
         +iWYbpOd8b5iCVTbaTVCOenspkK0K/Rvt3zQ9trC8bC5bEPJHFBhkUwPQYNDOFrmqZbW
         Sb5xRjwh1VOqIyY+m5xFjHYjTHwXRLC91tQA4cqRMixtcRGpbwY52lTH2HBHEkmv0ePb
         1bf1NVeLbhWzMO+L3IgpxLDIekVpWRqct5uWVp/OzNKX5297KVBJq2uZVHw/X/iq5Hq7
         EEyw==
X-Forwarded-Encrypted: i=1; AL+hErFAcmodqP/QIklUqNQzR6QcBhiVZ5K2lW9Ey/pao9jKSI4SEPfBg63kXOSRyB4B70dSec8D6yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2rCXi8kem7P8qKALYTdbs0yiJbzyfET2mo5MYjIR31O/x5eWY
	Lxs/8tMXBwadeS3VjnQDd/7aE1t1GoAZuDAyOootcVHVKPJe6WTeu68o
X-Gm-Gg: AZFdTZfwi2AQB9bHF3eUNQLPsoS3PCa5+TY/t3qhyx4U7QJKoWgwJc5b2rF7MdjGivT
	yUnlYuPmGeb7LKrmLxhuj88n97nJ30+769aKeyqEvP+kBcWAxupfsI27SC7Do8Q3+P/mmhCEJx9
	4tg/79OK5JRJpaBiMrC0tG2No3uXMbX92k0vmU+f4bXqHq9jK9vx8PCagyUOPhJcEKK1Go6ko95
	/ZCDm+6JDFWF1WET7wohkLXopcqb5pdCEVj02Dl45OuNpKFYAvdeGu2sCG6IPDfWuPVhizNIqX7
	C+m49ZahULDNZ0L0xxYZAohSBt83PRBxjRIiDIiLnISSr6G+Y5kLCnE1+w5GMh73zPEmuTVcOje
	abJOTnh68RpZvnun13BB4MoTylHj0Bn77LB2HMjyJyngCqj+OcSGE9sI4rsbM2Zy65N1lOCNKqU
	k/1KQUVQUs73v5KPerP5U0IrRoSPwMiB+Hwvw1QTEp3nCwVmnAkambsU2P5NytrLcQkmxO0D8ab
	sdAoC3y+s+ZCVvIibW15e1xsa7v10l0vr+5JIMXJgfgRHyO5NSlRxTE/s4gdRnd0nFdk0HF1B9m
	qTvuqSBWfODfsZ4CecFei53uG+04MxskiUb75OQcYOR2HMiUh7meBptOyzILYlChuzKrlinueO5
	B+juhnkH02i7A7+yIUOPP1MJmYDFFGjn7Pica+HuG/jebaOqlLyQ=
X-Received: by 2002:a05:622a:13cd:b0:560:7442:4c8d with SMTP id d75a77b69052e-56074424e42mr72088251cf.7.1797816231644;
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/5] slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM
Date: Mon, 21 Dec 2026 01:23:36 +0000
Message-ID: <20261221012340.24138-5-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

On an SSR/PDR "down" notification, pm_runtime_get_noresume() does not
wait for a runtime suspend or resume that is already running, and
ngd_up_work calls qcom_slim_ngd_runtime_resume() directly. Only
qcom_slim_ngd_down() takes ssr_lock; the DOWN state update and
qcom_slim_ngd_exit_dma() are done outside it. A concurrent callback
can then use the freed QMI handle, release the DMA channels a second
time, or overwrite DOWN, so the next "down" notification repeats the
teardown.

Wait for running runtime PM callbacks with pm_runtime_barrier(), and do
the state check, the state update and the whole teardown under
ssr_lock.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index e34db60d4..317473c1a 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1528,9 +1528,18 @@ MODULE_DEVICE_TABLE(of, qcom_slim_ngd_dt_match);
 static void qcom_slim_ngd_down(struct qcom_slim_ngd_ctrl *ctrl)
 {
 	mutex_lock(&ctrl->ssr_lock);
+	if (ctrl->state == QCOM_SLIM_NGD_CTRL_DOWN)
+		goto out;
+
+	pm_runtime_get_noresume(ctrl->ctrl.dev);
+	/* Wait for runtime PM callbacks running through the PM core */
+	pm_runtime_barrier(ctrl->ctrl.dev);
+	ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
 	device_for_each_child(ctrl->ctrl.dev, NULL,
 			      qcom_slim_ngd_update_device_status);
 	qcom_slim_ngd_enable(ctrl, false);
+	qcom_slim_ngd_exit_dma(ctrl);
+out:
 	mutex_unlock(&ctrl->ssr_lock);
 }
 
@@ -1558,12 +1567,7 @@ static int qcom_slim_ngd_ssr_pdr_notify(struct qcom_slim_ngd_ctrl *ctrl,
 	switch (action) {
 	case QCOM_SSR_BEFORE_SHUTDOWN:
 	case SERVREG_SERVICE_STATE_DOWN:
-		if (ctrl->state != QCOM_SLIM_NGD_CTRL_DOWN) {
-			pm_runtime_get_noresume(ctrl->ctrl.dev);
-			ctrl->state = QCOM_SLIM_NGD_CTRL_DOWN;
-			qcom_slim_ngd_down(ctrl);
-			qcom_slim_ngd_exit_dma(ctrl);
-		}
+		qcom_slim_ngd_down(ctrl);
 		break;
 	case QCOM_SSR_AFTER_POWERUP:
 	case SERVREG_SERVICE_STATE_UP:
-- 
2.34.1

