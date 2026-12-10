Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869700;
	b=m0DCytCGEYstE6tapmP56CesqpPyTx4w5Q4wkOIouc8+K23f71RhEwCOrog13BOkhlBS
	 fH9ubxgMc+NhZPYjl5I/hYvecpSRw0wR8aThxCpg7Ofmz6OKlgav0jjd8L4TzVCHgY6kq
	 vesqTU2TolPK77go7nxcwoeVRNvzY+HSxCreQziE3ceY6SpLB2qjqJX5fuY4bPZE6DMyF
	 33lbXopuuEaMcTqUfIzuBgawsCrERFldkhZuzeVhI4DAsWuRpii0jmv+g5TuorFhulFKQ
	 uxdejk1M8rk7XyXdbG9hbYC2KD/sdHbOwbAuLu9ep7J7A5L2uTFZ8dYMsxMnNW5bvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
	b=aaIlJf0GTV1FviawzrWxYuIGm01vytyYs4hOdvNuB23S2W47eRpKpB5MCes7X0T/TWla
	 EPbjQBAOPCQ1+QuvWjRHRDoOhI4Rot0QRgmfxCB1l2eVsx4PSxIbaUlNNDu3ZQHVdl0gv
	 qyLuULVqU0VhUuCc1e0A+t9wyVK8W2yHpJPrPQZp6F7P9oacoNOBOQYEHq9gMtVc0JFuf
	 H5OCQLjaxv0bLVlj/iYGiHiidVr4777nFRahgSLzDrJQhbN99XxI0dzXeZIdLENvrbMqL
	 Phzmfr/gRXDvbK8Zq+0gyZt3KoGaaruJejuomgcJTWMWJY6JX51qrT7XWU1mTfCgTQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZxCqI4Np;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3C4606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=ZxCqI4Np
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93a40a9a01aso58060485a.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 18:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869699; x=1797474499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=ZxCqI4NpeWkNBYqkpfN/eX9ITa4W1DgZFkQGHYtpcTe1/pDPi/g3eu87vgZ5EwbFru
         SFL8M57uS4gATcU6k6tIe1vSts4v73Oy0YWvhsd9weLQsQx+ahHaBW9As9lIrJcoW4wb
         L6QtZuem0NyF0Qv2Ijq5SNvef7krbxxiA64zLkZ5/ciT6i2HFnOUC+ZH6z28RKsLB5GF
         0bVFSycezGiwxoc82RogIRUUDb92HEJALTbsizVxwmNldXRtMF6hadPvLFAkLIaFgoG6
         DXJpC5lwNkgcWSp6U2GtVJL0F0fHfyAYc5VT6uisqKwUfwZDzCBcZrfmByiHM2vIKxN9
         vUqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869699; x=1797474499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N++3u5O6MneBFBlRBpDZPp4WqsKPeqamGm0u4MnIdYU=;
        b=JlFjY2ggxAZnbqHUOkAgQEDah4s6SRolb9kNwmmBvRKI+5q0LyldXNDxXLTe9/7lGB
         koCmuMO+fTbduNCrl1xBDR3bmbmGspt+5nC2cNXLjd2miMX5vbwJ+OSIS9tVM/1YwqAd
         YZzjlvqqjA8Kccjg2bTN8B64SIYrvVIxqLF0okaCTA89KIUWFYLma5LxbiE86G+7tsed
         H8Z3OC1oJkjjcg6IbkxQTXn7qsecM8TlqLSvafHRMFPuTo3KCEjL+0UTQSJHyC1hyul7
         yKoQP5wLVtu/hh7Tl5s729cyZ5rpy+TprTSOl0TeLy1WuLpymlV3K2ucR0XrwInA75ng
         /fGA==
X-Forwarded-Encrypted: i=1; AL+hErHNrEXh4qzTSbCVqA/P/+bsYDeLaZPZrxjynkHjYbpiIwYPmUCPv3JnF4Ui9PkbN+0m/KRgGPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z84jnji/A+XH/FMAix31nzZnHd7bVDjJVtUDQnH82aTpZQbnTOP
	N9dXc9AEIo6q82ZRxSsvmyc9u1ajrduyh06d67PyBwnxF2CePDzkUDi2yftdQrJC8RA=
X-Gm-Gg: AZFdTZcKJ4+6IqvGKDpaOLRIV2JKAZZJAMR2ZNel7yIiE0/HjnHRjnr4TExX6aFLVvF
	Lki7+z6IjSiTcKguIjOfIeOyfWcVljpgk+tM1wM/VGBigP7S9A9BhCWjkzIYODQovX/wNRqid6Z
	qvX9NbMdjd0eG7njpCxOO1uKQ0ULOTbGVqU5khFFCu5SbfWqL6/P+nFC3ChF7eI/z2DNtiBIBuv
	Bu2VYvvCh/J5aiGuR35l19WKf8d1YKdCzztpQcvim01JyTmgV2bCXXPsnXWll3R1C/7hqNxhU+/
	QudUHoGFrdPuvO3L0J21bEdbZhaFgjvOnnkV4z4O+V2TRF9olI8lrc1/CWzS+pk9iAOWFm+f6Mc
	M1s7TBYCS6QwjnQ9uSOddnPv2fWyB2YkFOn/PHcSR3ggDsiPRmIX+39sJJW5M3ubJ/Fz5oSd0MH
	jPfbgXfpzEQCBuD15ef1E1N3m4NRA3vxS7avNtzp78iAE9yKZ1l+7Y0ZpZySMCE+Vl8sAflceb5
	0gSCMKi81ANa9p3ILTOgUsZX/fU8rlOLLZIDQDE5OzbsDqoHdoXIlXF0UModkJrlg4wDoTXmiix
	ZojWo9Ez3pAj7na8YDDWP24v3cmXgeKJuibQ6NuC4QyyT/i/MojDYmdTiNrnooiZRsdfuyVu1xv
	qeY5lVftaKPffvvJdF0SavPyMGoNg
X-Received: by 2002:a05:620a:1a12:b0:946:1dc:a276 with SMTP id af79cd13be357-94ad2dffaa9mr247424485a.18.1796869699318;
        Wed, 09 Dec 2026 18:28:19 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:18 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com,
	stable@vger.kernel.org
Subject: [PATCH v6 4/8] sched/numa: record VMA scan completion when the budget ends with the VMA
Date: Wed,  9 Dec 2026 21:28:01 -0500
Message-ID: <20261210022805.3519876-5-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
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

task_numa_work() skips updating `prev_scan_seq` when the scan budget
is used up - but if that chunk of work was the last chunk of the VMA
then this skip is incorrect (we completed the scan of the VMA).

vma_is_accessed() forces a scan of a VMA without recent PID activity
once mm->numa_scan_seq exceeds prev_scan_seq + get_nr_threads().

With a stale prev_scan_seq that check keeps passing, so the PID filter
stops skipping the VMA.  This is a bunch of wasted work.

Leave the chunk loop with break, jump to out only when the budget ran
out before vm_end, and check the budget again after the completion
update. The next pass still resumes at vma->vm_end.

Tested a 64MB VMA w/ 64mb scan size that no task hint faults on.
We would expect this VMA to be skipped aggressively because no one
ever faults on it.

Before: scanned 66 times and only skipped as pid_inactive 4 times.
After: scanned 98 times and skipped 96 times.

Fixes: f22cde4371f3 ("sched/numa: Fix the vma scan starving issue")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 18b77a31c1be..45c1e5990420 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4502,11 +4502,15 @@ static void task_numa_work(struct callback_head *work)
 
 			start = end;
 			if (pages <= 0 || virtpages <= 0)
-				goto out;
+				break;
 
 			cond_resched();
 		} while (end != vma->vm_end);
 
+		/* The scan budget ran out part way through the VMA. */
+		if (end != vma->vm_end)
+			goto out;
+
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 
@@ -4516,6 +4520,10 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		if (vma_pids_forced)
 			break;
+
+		/* The scan budget ran out on the last chunk of the VMA. */
+		if (pages <= 0 || virtpages <= 0)
+			goto out;
 	}
 
 	/*
-- 
2.56.1

