Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533139;
	b=1lVwKQ+ApRNP6sUNoWfMUc1aVc8bCzb5CHo81BJSLyfJenXiwgQkJUB8eL/aiQsMiZcs
	 L3gPpSk9Y+UaG9o/+UyloZU7zjATuAtqw31D9jpCMCDsjcWOQdOy1fZkbZNgOKCDFEdQ5
	 oVxzloXvRhaNPDmVxeSsyhqFuecW8AwynylBNB6NauQPCmbZgLQlxiEAEyRd115TMyMT3
	 HeKH9suvWNZcHqex8NswrI/g+9LVr2eFrM3hgQeJ+wb8udHnqd7jgRIOlyYBcbCoP/xVU
	 YVgOJw+/X6vEZ46Eh2znPK52xpQ4G6H2YPg4QHsfizqgpdpfyUV/TG8I/fC6+tNIYmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
	b=HgAvsIwyFNKMljeKa4hcMDpz3uC0UyN5KHs2Sld8GONU25+WhKFqA1G0BW4oX2cKvX/p
	 Gsu7Bw8F1QpEhDG90q+TQTi2lqhT6OHAO1YxBEoH4aibkj83jblfVX86N4v2D3byBu2V8
	 zTjKdT2xoc0naUFNgVVJuLDWu6+0dsJzaRs/5wyjCUCBcgtI4RwQnoEAHBijahRpdRXt1
	 XWjp2yg4Q6SF4hq7ZHWdbehXQ9HV6vvQrhluk3B+WB74VdQtUvoHz62O6lnQI5nfrUEQm
	 8QtzKncmVL3+OixB7t1SGc1qjhbLfqNBiG2oK6Xsm1X5sNfqAl0dFindqPs7Rbzf+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GZewtx;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA39C606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA39C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GZewtx
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1216069eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797533138; x=1798137938; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=Z3GZewtx8Sp7k1ULMm4fpnMr56x89tgcfHDmLjDFliJaD5lYxltHIFIOOpVXyPBe2Y
         I2rNCOHDJlfFIl8K1PraIT1ajcGSNpBG2qk5sLmnJLtFOn56E40kleHOtnHnGhHW2RpV
         D223d774GMayVzgIIExrYDy9Ej/d/CASvYM1L4W9N6Bu79CqWmXkWRyrfuYkZZYWaITi
         9U4lZJLdPc9Vgvnxp0v1WhgrqMcdVtRhJCzXlKPLzpBKeaDjsum4/Ic1WLJLfIeUxObY
         y26BSCLHyw3gO5ndDRa1u99YqMCcY+9VqDegexMBxZ7AOCPoGuZRJ9+9o1UkF5c9psdV
         +riQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533138; x=1798137938;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpLKmd+1Vf8In2XMzOpBXIex53OJHwDX0yOhtHWJCY8=;
        b=C0C26fUJPtSXy3yPJh2faHglEPC99ZR9l5ejtJh2aMICaKc3jajWBenBFY/d+atV+G
         7d6boDVrGfWpp4HR5K15gOgPr9HkmMvRGi4vCJ1jBZcCY8lAuHVOYmttm01WpBvW3pk3
         FCa+eYHY1i7UrnI4Jyhx7t+M1GHpoNkcylUwjG3tuTmV8CihXpumFnB9gOfGR3eSJgph
         XFucfNv94A/T8kXbzdA2Ls/kcopRMuGb3auDjCrwKFXJ46pMxXgF+NR+mDx4L/RSlGKJ
         WZbOmfW14rNJtcX9ScMB26HX6kNH5rIn9Xrkf7v76mdDRAvLrwtbsk2cD03ZMqZHmy1r
         ihwg==
X-Forwarded-Encrypted: i=1; AL+hErFPyrMzcqw2zLqQxrYoPXWvh0T8sloQkVZya5Q6kY1epKFpPQ01SYrwajvXSgiWHG8GhJ1LNbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv3LNaNwyH0tKJYqJ2rbGGbbi1889AwewYr2+/I8zYjU45SrRb
	jghBqLUiZB8AkZEkrUSvRQWPoC7XMRe/prZCB8IRhCfLFCZR3pAMBzTL1MeEsNj3NPykVfFKtSo
	SzrreVqOoNw4vpIIgBg==
X-Received: from dycqw27-n1.prod.google.com ([2002:a05:7300:c01b:10b0:387:13e7:d0de])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:a508:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a725b311bmr3558530eec.7.1797533137426;
 Thu, 17 Dec 2026 10:45:37 -0800 (PST)
Date: Thu, 17 Dec 2026 10:45:36 -0800
In-Reply-To: <20261217074640.4124384-2-soolaugust@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209033523.680024-1-penghuang@google.com> <20261217074640.4124384-2-soolaugust@gmail.com>
Message-ID: <20261217184536.3185441-1-penghuang@google.com>
Subject: Re: [PATCH v4] sched_ext, sched/fair: Flush removed fair load on scx_switched_all
From: Peng Huang <penghuang@google.com>
To: zhidao su <soolaugust@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tejun Heo <tj@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, sched-ext@lists.linux.dev, 
	stable@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 03:46:41PM +0800, zhidao su wrote:
> If the intent is to drain removed on empty cfs_rqs before fair stops,
> the unthrottle path looks like the place: tg_unthrottle_up() re-adds the
> cfs_rq to the leaf list without flushing removed, and after switch_all
> nothing will. Or maybe throttled cfs_rqs can't hold removed entries for
> a reason I'm missing - would be good to know which one it is.
>
> Would a per-cfs_rq flush in tg_unthrottle_up() be the right shape, or is
> there a reason not to?

Hi Zhidao,

Good catch. A throttled empty cfs_rq can indeed hold removed entries while
off leaf_cfs_rq_list, either when a sleeping task wakes and migrates to
another CPU (which wouldn't happen on a single vCPU), or when a task
triggers throttle_cfs_rq() and exits right away so dequeue_entity()
unlists the cfs_rq before task_dead_fair() calls remove_entity_load_avg().

Flushing inside tg_unthrottle_up() wouldn't propagate past cfs_rq->tg to
rq->cfs.avg, and it would add work to normal CFS unthrottling. Instead,
calling __sched_balance_update_blocked_averages(rq) at the end of
unthrottle_cfs_rq() behind if (unlikely(scx_switched_all())) (after
assert_list_leaf_cfs_rq(rq)) should cover it cleanly with no cost when
sched_ext isn't active.

If you'd like to send a follow-up patch on top of sched_ext/for-7.5, I'm
happy to review it; otherwise I can put one together.

Thanks,
Peng
