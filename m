Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199404;
	b=K+ws7abWj53D0OlmHNrx3Jlnc+MeWJiWBoOiY90ZmTXo4t/3ayUCuFiTwR03YP890KZc
	 BH9IeHcrlNAjCrf4ebPIQCIDNNQSZSbr17MbeAAjsDtQvreFqF3wAhovKT1mdWnRzBg8d
	 M09l3deRbHXM4/gwup0Y5wAZfgKAweGF7CY5YIA2nKsZbOaK/skjbxOp0QoeVOk+eWyyS
	 JsvyItsu/BPajgBAZbPlnsGyKsQS2aYhC6OihnkRVgRCCdhJrlh3x32yeF1x99UTTnjWu
	 uFi35wAs0cP0q9zcLNJ5C8MczXdumy/Jwl0XhBgATDnxk0SoIrBgxTMfrxPHPoqVWrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
	b=jyOIHPNpjM6acvCJoGw5xO/oZHKUXUnG1glXrrCvU9lhsQOc5/UtyD3/TEJcx2A4RoG3
	 fA2++1lVrshJcSiqJq70BDRlGzlch1bruCxvfgn3ij9u7IpNcm3CQmjD8yzXyILQPr1ok
	 n189HvGBYg+zfRjDo9VnFZ25m2aip5pEgqL74dYfioktwnTSFNALjK9sd+dYJAz4pjZ+X
	 GDBMihzQ/z+ixwrEyt6l3aRqysiWCZDDqztLOVLa7lvI3ifWJ1D/xOnlndeErQDYO+z+o
	 TZn76VadUeOV7fAr+bOzc12KVXEt+elUqeprgDqo8tXMjpAEqJfk3nuDxCcCKpLnt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I9V8B9vA;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE2606A682
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FE2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I9V8B9vA
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-702fd86d674so3567609eaf.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199403; x=1797804203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
        b=I9V8B9vAHbWeyUJEBdFdSEm0dMvNFYyG2p3i/H3tWScjHivtQ1ejAsvPvzBNa+tPqP
         Jw0kKioO8Jy+QnPRsbVn5/mAN5gLB3aCWKeSGdTKpfi1T7SXkp41I/BZVBBc0w1JLwZy
         V3IYOC/TLNDtNWCSNZxNq4bBpKhC5o2KpnpoemEFp5FHOPEhMa0cuDrFRTGSdCTyGtIr
         llcjyzoPATNudxt7i8fP7fJi4SOc105F2txU1OnElwWqobroU0TatBLnEDpgWcPcWKcH
         lCQMiL11fvvK/cP/BtPpBPO3nimfADbz9Qf9hd/Qs8mj+jOs5OuXKtk8mapFqkaPz6tX
         Nh3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199403; x=1797804203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1qxZDxfJtBPlBMVafMUiImgliF/tM+iZpLdINPVp50=;
        b=kJE4B3jlQHQvtSoSqE8rLrJGQ8N/TJScb4bq7kSbwKKqbhkSvBngvcJ90tZUZunqgF
         ONXIFyOuMvAgZt967CY3aPhMoAg9aaJ8oLdw+9ipISTuKCP+PBPjftHF6OGRBAiyYbsl
         MII0IU6Uz6sGxM8KJ8v6M2WoBJgst1xPMFl6oioWyaFM4/GYrvBJuJ622rXYRhA3tjJi
         8QBXHkOL2ZFZ2+7kxegnTzurAzCmuyVtCuezUHH8G4AWaL/urmM/y9W6VD0Tku83bI89
         m0Co4S9fpuUNKOaA8V3opqEmfyRWRowfxeEHfgzqZXPhdeqi2pfaih7nTJmR0m28N+Kk
         zfmQ==
X-Gm-Message-State: APuU4Z9Av0KOOnzbUUEKzp01+0qhi4RpyA/uNvmMd8R+iVQ4IF5HGgnv
	A+pzt2gBaf2bHrTFwcdFg4SCJkTthlQf2jDorb7AJW51dyinTt7gNm2jv37L5L+2uohc0falBCv
	g+89Lk+E=
X-Gm-Gg: AZFdTZd6PIY20GHd74nXKcLIZfaG4nfS+kzN2l64IjB24/JwgvJbUVR8fG8642KHmzs
	QzO2aMIM+pXlPgE7Y8n0X6vnnxM+MITeR0gpiMWddJjny2QYBl8SvAt9eO5GWz6PECQ1YKnKy7K
	tC7mFD8de032BLhHdyyyreyF+TnhIhexNLHzv+h/REzWLsBbmQClem6eSxox1p9QD40QmdA7eg8
	LvlKHZXOR2EnFKDay00dovVaRjtQX0/i3+d73PIeLn9VgAY3tHyErCweLcVCXoG6AGKzRVXHI7J
	1/ZW4T1qWp3QbqytgHvaju+3tpdbOZQe98Qkq7zSg+Sd5Bdt/9GScahAraupkTgNXRBX7hcLfDC
	j0Vy85jlJj8a1vvWMc5VDKAqPF9xOzkd048xYab6zOvW9/llLaOJmWVky/yY6bTNSKu93QYyuqB
	Yq449jl3E2RzDeowrt1arrhDL1pkSkgAQ9JDyhE0DQyawgQOuZqz24TJq333tkw2Z934ZNjSSVw
	Dr6YEFk+Q5abJPQkPsf9FS6fodt7CSyvkNwOG+Tr8OZmkwMsgWxWtbeIaPuqyv75khFKISa6/Qq
	h8MtX+73R2Z2ohry69J/7LuVn3Fix/NYN+Lyd+6PuMYCCFIm38Q1+XE+cRbBn1D4lAGjyWiXlN9
	B6dFRxLoHLfijCD1QVTe3WsgYSTCFZ2T0lYuQ
X-Received: by 2002:a05:6808:c413:b0:4d6:9153:2965 with SMTP id 5614622812f47-57fedca3833mr5945720b6e.54.1797199402981;
        Sun, 13 Dec 2026 14:03:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4156998b6e.11.2026.12.13.14.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/1] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:18 +0000
Message-ID: <20261213220318.2619562-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220318.2619562-1-axboe@kernel.dk>
References: <20261213220318.2619562-1-axboe@kernel.dk>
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

Commit 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd upstream.

RCU Tasks only takes a voluntary context switch, the idle loop, or
running in userspace as a quiescent state. An SQPOLL thread that always
finds work does none of them. It never sleeps and never returns to
userspace, being preempted doesn't count, and neither does the
cond_resched() it calls when need_resched() is set. As long as it stays
busy it's an RCU Tasks holdout, and anything that waits for an RCU Tasks
grace period, like attaching a BPF trampoline or unregistering dynamic
ftrace ops, is stuck until the thread goes idle:

rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
INFO: rcu_tasks detected stalls on tasks:
000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
task:iou-sqp-2487    state:R  running task     stack:0     pid:2488
Call Trace:
 <TASK>
 ? tctx_task_work_run+0x118/0x270
 ? io_sq_tw+0x3b/0x80
 ? io_sq_thread+0x2d5/0x800
 ? ret_from_fork+0x197/0x2a0
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>

Report a quiescent state at the top of each loop iteration. No request
is being submitted or completed there, and all it costs is a check of
->rcu_tasks_holdout in the task. This is the same issue that commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll") fixed
for threaded NAPI busy polling.

Cc: stable@vger.kernel.org
Fixes: 6c271ce2f1d5 ("io_uring: add submission polling")
Reported-by: Sil What <silwhat96@gmail.com>
Link: https://lore.kernel.org/io-uring/20261208141559.4153-1-silwhat96@gmail.com/
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index dd6f279ef17c..2db7c320b255 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -265,6 +265,12 @@ static int io_sq_thread(void *data)
 	while (1) {
 		bool cap_entries, sqt_spin = false;
 
+		/*
+		 * Ensure that even a busy thread will schedule voluntarily
+		 * when needed, so that RCU quiescent states are handled.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;
-- 
2.55.0

