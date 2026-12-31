Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749009;
	b=WSEfS4leLl0P+aWNV9SDxx5Nx6NJvQoFAX1psxUXk+dIawDlYguXKYasvtlzKprNx05A
	 rNq3T7HrqGe3AtmH3QOEKQJhddELFvwnJGwZF4y8VxPO2qVn6BM42ctUK3sCrjdpb5lZy
	 /LRI3f32x/k2QEkU6XyyyYM0U/XxdmBdoxCOMQXa61N4FTiJA20/Ki4TmdI2WsoZbI3nr
	 QObVaWOUxVuRjVVbLHN9e+ngqXkz86/isbguwqOHUPO/7ZRlHFpv++SXR7P/ljCWjoQRB
	 Hfg9SixbnRAZMZq1WKanl5IruqhrR8D6b7q9L8QMhzPYTfkNltqnj2zKxmUUDnRt6fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
	b=vSbxdKr+uS+55rFXe/vqYDCtV/oDm1E317mj5AR/IELWpFhpNAD2Ng3f3k9aLlBuAyGz
	 lI/Nu8LDqst+X6ZsF7xBDCNIr3hfobyv6EaBSHl4JfL43PbWhkCBhOCx4k3NX4EWIjqmw
	 XdGZR/E8+hgp+Qal0puPKFJ5uWcvG1ecSJfW8zf3XD+Q3b5IRLR4QUOEyeTcO6lsrGaAs
	 T0U/EgCFiNRpQrqQGQRwzX+jynJR2foxXdgREYYxoq3zApsAis2DN+4+LdM/Ct+SB6B+t
	 GhLPkW/1b+Cckr886WC1KvmjG7F86KzLFqoKBV6lNIuDc4p+54lQdIgG6fKMiwUEr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0462E606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0462E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso15353886eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749007; x=1799353807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=C2L08kqTsKdWgJJL/os9kc9us49wkmoP8O3SdtduGioeeQWWJBmijU2amiNfcXuRgZ
         1PS5JH9KAGd+iy9GYm3upTPijlc3iMRHrZLwxuE7IDDQp3f2E/G28ySHiek27edPWTb/
         q5N1dFLcO/g1X+DSwLe27XrOIhhujo49bTWO0DuGzKzOF0L/2n3GtCU4SsdaAo3t/n8Z
         KDzLlBFb2KD6ev/e+gDSa9FxpXBRVeYQ9cMEbD0Oqtyq9dFZvqS/VlLTQ2988TGp+pjG
         o0oUDS41WAMPQLEgJrSyxuV/CV5Xpdqe41IHUamwjbb23xOcmmZlZ8CKGJnvN5ojfZ++
         6TPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749007; x=1799353807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=W8dpCVuO4x3YQDhndPuK0jRe6a4cj+VjE8cLUZy7P5c9JFVoKEki5L1ihXz8NEFTu+
         gz1sQ/iLZfkz2/7AWsf2ykSjWn8fSWoyzHYoGW5X3mUGikJlZly5R3SpFcere/6lMJ3V
         pDA5lT28OskGzjk055Nxzu90Bgmf/fwhhgVjnzwzfkazDmq09TIvLxtBHDvdnQwbOYi9
         yzJKIeFJjEYskmp78VNs/PKM6D2HI+y4+Pa/5KU2tdBkvwNnPSN1PE1F5tu/2iBVsQRU
         z2ex3VZO59OpAL3skrXflUibnphbc+iQmHK3Rp1t3JyNcHsN2Z8CmOR9oIbjTNbyTWxw
         gHZA==
X-Forwarded-Encrypted: i=1; AL+hErFmjYZXB5BkLx6v8XN6i8jamj9oPsM4OLlOHfEMFsqjl/W737SKrr/jnPCMqXwYdakoOsiUaKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHla0uDREd9Bc3H8Lv/1dbmkHWwwF0MuX+MUEIofFtfvClMZSsK
	xrhRS89tYvDQLPDKrGNlGlozM1I1VXEZLrhJWYEWcJ7cEXl45WlRM81w
X-Gm-Gg: AZFdTZcdXYqTuBhOYuxs+Qxk1VwV0QLmUEGOsYHAu4HBI5omgX5DC8YzePv98hRCi3K
	DccSCKl3dlV3crPqOVZL8LZwvcOoD7zR4z8RbY54Spu7Kzsa8t2ceXqKzN3NDqw+FcHHStD/acE
	aOCNPn8bcTMprswNyhihK/JRaKNgTii7zIWvjBDxZS9i5h+Rmfz8XVX2JftTxTs35A5inHJEP4g
	fmt1Q60/eB+oSbxS2N0Zn4q1YmvTIj4MtDFjyT3IelfDJcPVhHG6Fy2UmXDxYj8PCAfFT3JJBeC
	KspMcZwLTD+w+yO8BSyaH4DqZYOkI+dSOowE9p14WXluJSyKf0srx+/XN5a309ejLMJWRR7P0cg
	HvhnFysjB1Ov1jSbCGLtLO31tkhaPVpuuWDm5dVpGUASzxk3wvzF71BUH3xBTLUIrGFfa7h2l8x
	xJoDs+9BS9VAVF1YQ0C50GnIlO/cAaFeTVsveGsImeiAsNFghn1/NamHkpQeyTrVBhvT4+OfCaR
	JILpoct6Vmj25fI519YFqZewTgVe8+DlahR+kFAev9lF/qU7r5Lt6tVWxFo3/MHdfSPpezxHXs/
	xbKJvy8AZvFqb6OkV8XPAMkLHK1BeKNetiI=
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr47493174eec.11.1798749007028;
        Thu, 31 Dec 2026 12:30:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm72740811eec.20.2026.12.31.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:06 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tracing/osnoise: use xchg for timerlat kthread release
Date: Fri,  1 Jan 2027 04:30:02 +0800
Message-ID: <20261231203002.3226915-1-0xbeac@gmail.com>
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

stop_kthread() clears per_cpu_osnoise_var.kthread with xchg_relaxed()
and does not hold interface_lock, while timerlat_fd_release() still uses
a non-atomic check-and-clear under interface_lock. If stop_kthread()
runs while release is between its check and put_task_struct(), both paths
drop the task_struct reference and release also overwrites the NULL
written by stop_kthread(), leading to a refcount underflow.

Use xchg_relaxed(&osn_var->kthread, NULL) in timerlat_fd_release() so
only one path takes ownership of the task reference.

Fixes: b484a02c9ced ("tracing/timerlat: Drop interface_lock in stop_kthread()")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 kernel/trace/trace_osnoise.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba422..51ad5b8 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -2633,10 +2633,15 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 
 	/*
 	 * We are leaving, not being stopped... see stop_kthread();
+	 * Stop_kthread() clears kthread with xchg_relaxed() and does not
+	 * hold interface_lock, so take ownership atomically here as well.
 	 */
-	if (osn_var->kthread) {
-		put_task_struct(osn_var->kthread);
-		osn_var->kthread = NULL;
+	{
+		struct task_struct *kthread;
+
+		kthread = xchg_relaxed(&osn_var->kthread, NULL);
+		if (kthread)
+			put_task_struct(kthread);
 	}
 
 	mutex_unlock(&interface_lock);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

