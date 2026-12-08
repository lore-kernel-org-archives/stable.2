Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755399;
	b=o4FSMN1htcSQXLsYZw1ZeULihgkOnEk7SpmFGqYiU63wZFqY8tMIQ5GgpMoViKE8lcVy
	 AARvPnQjSau8av94+wCfnmCuWqpcKAwOajplcWP8TYIFmxt+XZHVsRMY6ZJCLK69/qUry
	 4Nn5tDFaD5dur6mJgJOFzopkV9MNR6emmNgF1Ss1pbtuLEBEIFCqV3jhK2WN2hjtrRVKV
	 Ia8MfOKCGv4ST5dnLwjnX4quEZhWrLJ9hwpMwoMYEkff4XEIkF0q6Au56lRJAKRiEyE37
	 Fy0VD5wrPJN8LXoqkD58WT/3ouJB6t41RcUNIyl+gAjYYGnb3Uo4v9Kz7nVJY/0imzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
	b=DpacBvd4aIiulobpPSx3mJDBQKJbobOLUHLThFZvVJWohHg97V/QAyVTKX+T+kEuqFcr
	 o+SXtX69ve9vjGct7z6VwK62h39rk0n/LzCMCLXyYBSTe7KpHGZ3TdzjTIjGLLKbw7Hck
	 +1iO5pqnlF2IfUs14Oy2MskLRMkdAuyukq3h55URqSIREmQCBxXAo3QHMvb56gYkEcs3R
	 90fvBKcRj2aRxNYjkQSHexzcvdLNoOsFxoLPfDyT2fEUEAIQcZXXw1cplAO24Lx0sybJT
	 D5eYFu5bbBtXfe6CBR7SmjNOq+o5taADUAiTMMMgP1X9dz6Xf2a9fFhG+TeUzbcYHZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2649960A2600
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2649960A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so134977f8f.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755396; x=1797360196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=vMXrNVKsg4uARo57FxOJa5t0h29VzZaYh+FN+zFMSPljxkNFA5fskjzsgxAnI+Kn/b
         UxqrBKxsIqDLOjnxXV/Hcnqi7Qknw4c2UDqwp7xrwZgqqRmvxwJ6YcotMOwoFrw/pglQ
         wNhAnqu0ODz8Jta2zPgU8/tRTPVb6nkJ4YHA8ivwGB0fXfhMeehUgzoxtb6FQkBd1QdX
         I3kSXG+J39k1BBbsVSb21fvDkLIUYcKOqJcslo269Nslrv04UelbFOJiObTIeEUfnVS1
         8F+YdwqdLuSyPQDDZCLUclMS6uYw0HydipZDw/SIINIpiPc9R3CF5yzjkQz9yfTCarzt
         NlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755396; x=1797360196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=c3HaDWzJHc52FOzl8RV9DCn1szNw+5DytoWA/7lyG1iOI5C1gdnqeHe4hFuNdwV7Uk
         dbluhfmWc8r8QOIJwhqb51Rtsmj1RhCyqxPUxV5U5zqosGbQistfaP+IS9YEzI1KWm/K
         hJ1/eXXITUQly4Bv7AHbCsTyxu65QGVkJkt7ZLObQ2HxCM1Y6tlCZctLiPom023+8NVx
         IkCPhO/N9pRQbQq6fLRQbducR1Xq6aCVHXwUHWvXrOulja3z+e89UNGymyUMKWlCPOHX
         Xz7msPVE6otJltE8IpsCLyZ1K0pNKgnhDNLRxP8Njy0DdK8ggjGUlX4mp4P60Lrnu9rk
         +xBA==
X-Forwarded-Encrypted: i=1; AL+hErHduvYy1pd2JLi2KiQ8EMu8Bhd74FWp2DlG9GRIypUg31oZiwYnCH7pwX7ehxQJZWDTA0DRTvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBCjmbef/V2OaPNiyM0Pglvor/OZhY2v/Gf7HlJ4Jm4P0Yts1X
	KrEFelgftQFq5q2tBdn+W7qha9vP/jYAMZCQxr+q43mfw/X4mWFF/VEX
X-Gm-Gg: AZFdTZeSNee7SKWkOGbc3Nd2FbLy69ql/Qzcjv7vK2k0YpH0ys7QiNWw4UYt4fM4SPr
	PwqLWqjZ5lJzWSi+CzeYKv19HTAVPN6RZKlQgBJkHBYxNSs//ZTYcwNLEZU+qRIkrv6+EwwZ/j8
	SRPYN+K2X2VcYUitUGKGJKEdgVR70HBndR0kwellRV3I1G0M360XhPISsHMgZQMn57UKWCk9C/w
	HUwGhpE3ON+GSyk8bQg9qLRaQT3ZVGJWKW6wITCzo3PB1san1W6De2XWWVde+ptJf2ZME0nJq6X
	uta5bgtUS3Jk6N2OKknyOM5atvuSeGrFWXG3Y/tVGREGTl3ZrltAGnoBmP9S+vmTboypp1n+o0v
	pIYqkwLRVSORXkjpvjDx2OMa9+MESZgZ5vRYBwg0d7yo33Zsz0guC/VwpzoIGHZ7CWLefgLUNeB
	49EWIZCGVq7+cC+ifDxJkaoUd80niQ35+OvtoWVViFaMb9OHL7V1f4ERJ39//KW9E5W43iGC7WV
	gL74cRqmIZix9vQtouhJt245PLPIn3Gg3aVNBbxwVHJV+5kQB04Mis4Vnz1NiNNJzLfP6QO2T4T
	ykHccj0fOJq0S+xXk8ybXqXiGx/QZ5MGu+U8YCHY4C32KCoAgWUtFe4J5k9SwPV+ItyPhRoNpRz
	rOon+b2FqGkC/yndRUSzmviW04jor9DJ8jNivXs74qdA=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr396176f8f.33.1796755396524;
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/7] media: iris: do not wait for the interrupt thread with core->lock held in runtime suspend
Date: Tue,  8 Dec 2026 18:42:50 +0000
Message-ID: <20261208184253.3579777-5-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_pm_suspend() takes core->lock and calls iris_hfi_pm_suspend(), which
powers the VPU off through iris_vpu_power_off() and its disable_irq(). The
threaded handler, iris_hfi_isr_handler(), takes core->lock too, so an
interrupt handled while the device autosuspends deadlocks the same way as
iris_core_deinit() did on module removal.

Wait for the handler before taking the lock, as in iris_core_deinit().
The irq disable depth is unchanged: iris_vpu_power_off() still leaves the
interrupt disabled until iris_vpu_power_on() enables it again.

Not reproduced: found by reading the code after the same deadlock was hit
in iris_core_deinit(). Tested only that runtime suspend and resume still
work (see the cover letter).

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2b..4176adbe22ae 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -398,6 +398,13 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 
 	core = dev_get_drvdata(dev);
 
+	/*
+	 * As in iris_core_deinit(): iris_hfi_pm_suspend() powers the VPU off
+	 * and waits for the threaded interrupt handler in disable_irq(). The
+	 * handler takes core->lock, so let it finish before taking the lock.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_INIT)
 		goto exit;
@@ -408,6 +415,8 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 exit:
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	return ret;
 }
 
-- 
2.43.0

