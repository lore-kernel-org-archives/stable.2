Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010795;
	b=t4NEBex8P56wVCVmb+beC4y7hTwtNv3+CHGaGkrAZKB0PxtpUYqV+mySNIlxa/WLLhyf
	 L6vOOzzwbGPV5hrHTVuICi011DKriNLdHr7WwA5irNXA8eJRIP09y/7nIrbEEUJDhmXj+
	 zOTpVTC+EHcUxlB3zi1vBEu/7aU5vy9As6+XsJ6OGQe/jMcQD1RFZKEuE3VRgnk50HTt9
	 i8CbSiKSJYU/3sm3BjteFRv+pnzTMTJ/HJy2EPwZpIRSYVAIZpQp4jJR+m7qJPZhKGOP9
	 RKgIzOAjnxH2Y6Q9cFkmpJA4i+4WgWNSaV5plp5PhTl4LlxJt/J5FTMSB2gy8IdI2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
	b=aAvMKgOke2dw5yOoO1qQoc9jw6IcIG/0lxeAGjdXGNm18usoFI5lRH/OptpY0Av6FjVJ
	 gQZr5jVOPTK/s19m1JeLPSP8zUblWvSU8TubJIvfZDveIFj0+7DevOUmQTo6Q0QCdyQ7C
	 TxZRPypLjWuVWk6XWZPmGtCz6u8hn/MvRoRO/Ix4M/DETJ5IkiGaz0ep3iBfIh5+Oq8xf
	 2WW0GoATd3FudkYmqHRNgb1Uqjh0rrtknK4///V2/gmUWu+ggyAIl/ALWEKuAwEo3zBln
	 x0t2ijYv2IzEk8lqIfoZSKlZboBUy08GInIvHkkIOqmFqahXqBYJfIXXxPJbHqg0jxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F7E606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F7E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kBHP1464542
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5
	wLwRqXtk=; b=ekkH3EdgV8jy4rd6VekMLKsq4Jt02Gu8nvRi9l6MUnrBcS8Ce+S
	TswQ7O1b8OTW5rywxLZYZLLdgi6hDiXCgBYTXRSFMLBtQ1HTEoc8T7H4DeuKnmUV
	CrwTPoySjiZLI3ZrRfNAAL5cZe3c8XKj5684U7WuWhcb8wH36S3Hryiqm4vDxE1k
	Y3IxwuUPOXDs69cyuh+JS7qExsJKwezL9+wXs6sEr00hU2fB6Yk2gERC/ZoDYtZP
	93JJyEUYm848hX/35NaXQsaCHrJTzWMmISnkGo6XZ0ThM3VGlC42ngrS1dXeYSVi
	jP8yCeTP3wq72/6ndp0NJwDhvUcEvwwYHwQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsvs29-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3adeba76cadso6698507a91.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796010794; x=1796615594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=jDRNUO4MJVlkuBuLHV2qBQY6dJ4pz1mPLt1rIoz5f+fOUKK466ld7Tf8nMsQmA7ZGV
         qC5BAZ8aDybpvr7GCxwEbaJi8IP6Nin/UvqNHC8CYVq+54qoHOhFJIf3ZR2G1lBNWLdj
         wQtd+8AhlmJqbM+VF1kktuf51GoHtgW93vwyzBDzWchFc/XaEIzbRgMuQj3EvEfKs0Vj
         0qWxUR3fPyS1mE5d2e1OFg/u7ejZTpUaD+6EaQ6PyIFLNiUS5VhJyVXRSBgV3uwtv6DN
         Ilm+JDFDhgm38bSXGbX5iXBiPpkYONUY4AmhsOpXQdfxXoxaMvtgQtEy/gG+B23MdQvd
         89Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010794; x=1796615594;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=pWLD3286FG3tj+mGxI53ivra2rwfcrpD8iitjIV+9FXzw6k+E3AfDHNZTxp7DhLl98
         gdfWXHYuT1eooeomEYXUZT0BtQt09DFXlZWhBygbfs5DmKvuhJSRbt1RZ+N5r9UiESOG
         /a5zQVZTXY9VTEiZ3qFfJB1iDz3ivzfdw5InLnYzoLcISn1Brn5KM63CyRysQih0aJ6n
         hDdNQDDJOOS+rPSwM5bDKhmBHtmpOhWCc/b10fLM4DuvpCCN4sqEJc23zED4O4NsMl8r
         71BvLqbODD9bzdJ3pamWIj/P9O9Fdx8BLg/uRBP3D6mLqJbUAOMzgdoMIek2Qyr7B3A9
         tSBg==
X-Forwarded-Encrypted: i=1; AL+hErFlqAW6GOJlQkE0ttk8ehwV+8FOhkUwzdnKGeC5nbWIdQuXwpxAimZa9E40FkpZ+IRV+BlHs2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WiBFSaDTydRxfOh2OquTqZf34z2SiKPKGA8NQVGNQU8dfPFPe
	09AJ1qGthqIkfdcGyVjPzmg4LJmqcKnWQbi538SIWnUA7XdaCuT/Q3NUuhFVE6a7+gkVVEjN9Rc
	KgzHmur4e2SuRohWtMcyDMp9ZnLo9P1DVJfp5I5Ex1/BSA1EDUnSs9mIBNQQ=
X-Gm-Gg: AZFdTZdC6sHwzd9Weeht3FLNSlO8Eb0xfSUVdFOyXdUmep9J7JauR1Vv5Q2x7agQ6ZQ
	Vk/DY0lmHNkYYPUZtiZsqnNty2abYfIwYtMMtPYI7XqSK/AKFNnlgpl27Pj7c90um7xpLn5lj8v
	GpzLygT5clFEl4834vTkfDWGWIBw3aCkxl20vCHjfy8zqKjTqFvCfjcyDRkR2J7iEB14H9CHfD2
	IX+1GctHPWWXD6DkBLnFl+HnqT0uHDUAndFyRHKKfbmMXtC4vFoyESwEQ05D6dVvUW5jZSwB03Q
	t6rJVa2m/ubBr16iACM5UdqbtY3r7yKr9LsqK4hoeJFSndXOTgNTjxHK7RCk6/z7c/GidaqaGNs
	TijN5U71knPwMV20vyspS1rnbwUbGXq2ekaoAWJx/8AQ9GZXZft6yZSinnOqMKk1ykxMx4SeIW+
	BJRLyGbC/Z2PG55iaMoi84zGDJUp2L0wO7ayo9
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709120a91.19.1796010793564;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709104a91.19.1796010793099;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm23430972a91.2.2026.11.29.19.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:53:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
Date: Mon, 30 Nov 2026 11:52:46 +0800
Message-ID: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX1dsjWJ/irClB
 Hg77gP7hyHLARHZHUQT9emyn9rNjHP+RBhufSyB2Uibj1k8blRROwV6DBPO4+7mQYUyMArzL5e3
 hspgXP0WB3K3M6910nIxUhiopZpohnkO87TXSwQyKkqdX+2RFDmFkJJwd1lA8HzIugL0gwKmfGE
 5/Toq+rpZctOyHqSCLDr0P1cauMx/A7IFGefRtgvsbvbgnCKtsofFXPALr2BrphBfhDCa97MSWc
 OoMN3vGh14N6trx7u94GhLAn3F5sIGIXhzWxyWp6gvX2BCczhH7X7jdNA6sUTsqG6n3Ny4+5+sV
 gLyJCU0clZ5g3PdDvIfzmueRtQfv3wDuDyeLhvVCJ3yzz1odl5rs3vDdNzqlSitcAmyAdUNFfLQ
 mhp9KSl7kTH1yiyTrgXhQxFiH/fTscQkjU0ls9Z8yeJzRVMz/eI4DKzUcd47xMpTL1NRChPEZnm
 E6ouj9omqD/WHiYaT3Q==
X-Proofpoint-GUID: qvOxWeyAozGN5l_VBjSe2CrFOBXeZRzG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX8NRNhB+dD/SJ
 Bwem/bMi/HAY1trbMLWVzLa8ulRof9a41YX+U95mvRWcLgyFcNtVGtFz6Kn3ywo9HwI6E2Pv/qS
 g+Dw7m/04z0vsx50y5zjpreVIZpYkJA=
X-Proofpoint-ORIG-GUID: qvOxWeyAozGN5l_VBjSe2CrFOBXeZRzG
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0cf32a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NKB5VaQWgBQ8oi6KwrwA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300015

fastrpc_notify_users() holds user->lock while it walks the pending and
interrupted lists, and calls fastrpc_context_schedule_put_work() for
each context. That helper takes ctx->fl->lock, which is the same lock,
so the CPU spins on a lock it already holds. Since the caller,
fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
the CPU is stuck with IRQs off. Any invoker woken by the preceding
complete() then spins on fl->lock as well.

This is hit on every remoteproc stop of a DSP with an active fastrpc
user, e.g. on Nord Ride:

  echo stop > /sys/class/remoteproc/remoteproc1/state
  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
  ...
  Call trace:
   queued_spin_lock_slowpath+0x248/0x340 (P)
   fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
   fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]

Add __fastrpc_context_schedule_put_work() for callers that already
hold fl->lock, and use it in fastrpc_notify_users().

Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 5375847d8c9a..be183e55faa1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -661,18 +661,24 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
+/* Caller must hold ctx->fl->lock. */
+static void __fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
+{
+	lockdep_assert_held(&ctx->fl->lock);
+
+	if (ctx->put_work_scheduled)
+		return;
+
+	ctx->put_work_scheduled = true;
+	schedule_work(&ctx->put_work);
+}
+
 /* Schedules put_work at most once per ctx; racing callers may both try. */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
 	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
+	__fastrpc_context_schedule_put_work(ctx);
 	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
-		schedule_work(&ctx->put_work);
 }
 
 /* References held by ctx are left intact; only list membership changes. */
@@ -2808,7 +2814,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	/*
 	 * Invoker ref for a parked context is released by fastrpc_user_free()
@@ -2817,7 +2823,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->interrupted, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	spin_unlock(&user->lock);
 }
-- 
2.43.0

