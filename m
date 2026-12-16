Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435964;
	b=N3BJnQi83taUCdZYq+HIos+7KZyONNOzq+n1BaKNQU+4CkH5kMBN4dF7MrWYdIwbl3ds
	 iFNsSH1pcYlyoU2XaxftWMNzZKH/ZLzSDKMbNYhlOxKv//fwTQlAGPfMgRCT3FC/ybqEW
	 +bZzl9AmCB9QNRJyLutQoR7Bfdf+N+fGFTt5U6gYAmYjqSIyIbOgWo6jGR8w5zcUUwBbX
	 7x5jiEnfSLA9uT/8NchSzV6ZkGdIdVmG/TppN5N5J8kpe8wvPI0KH3+7oG8ePC/GBMijF
	 Fy24MsS9pw1OeWKmq+GN8P16G7x8LGQBPmNezOsVuoRFgwfieG2scTs4Zc6Esn2qNbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L0Z+ZUBhEetxexSNwj7CTsEQ2IMtYMiXqm5m9w88D4Y=;
	b=jibHVi+wdZ3UswYt2qHwsHAnPdpa3tpkGm6LY5vEY1s/EOuxYxOnZ6t6SXhLKrXRg3YK
	 VXwQiBROY9vLRfmV1H775go27lgrv48uQPvExuJumvSVbdAZ1RS9Q9GwlavfYDTvTV9Bs
	 9IWcCLhX4dc/rKfPg3Dc/EmYohC3sa9iJWb2hT4e6lMuL4IJvtiyjw2EEtuP6pr6QecJT
	 wKfnzTOkvPgg9TOObeDupaQ10cSi4F4g18Wdzu4GP5U7JId29bSQiD/4uXhuAD7JKTV4c
	 5UsUsvmNtQJHAUuw5EEB5zYZzdrkAFSKB7F5TdEKrlngvFHK2cObD3ad7F63N4mmk6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n024lmZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3531606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3531606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n024lmZF
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso254043a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:46:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435962; cv=none;
        d=google.com; s=arc-20260327;
        b=MvY8BBVkgR4cpwPTc2u/PcDC0GlaKqXX44JCkq5qZ12zk/NbXiNGJg2TW5trPjjYge
         525V5DOvurwR4pW2t/lJLpPyS9zsaIDBVkFdJyrEyx1Q3sie8EgNTSIGvW/HLzEFThS6
         n5e4yRYEuebG6fuo/Ru0+ioNYupgLaN48tNyRQ3sw53LAO/rjuPwNdDYFfa3ipiI5e0e
         Gh7EuOl3WSi3d1LcJ4svcQ6A6bqXIe2BaVnU1G7I+EY6YE5j/MHmhgvMy+pd8kvp9M/U
         3GQDvREppoNgH98V7DC/ttPl5T83PI44AtArYB0fg18MnPLZtUWr/vWwm/CpZcu1PhzA
         q0XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L0Z+ZUBhEetxexSNwj7CTsEQ2IMtYMiXqm5m9w88D4Y=;
        fh=Cnui3WLobU4k/R+oEvPs1H7N9zq0Z3LxskJV3B9x3ww=;
        b=ox5LFQOhc/+V9FOTdsHBhh53Jhw1hRtBWRlnebFtRIsKVf+nAU5do8p3TUKEk8rEP/
         COIw//6EqDIou/BT2SB7q5MnBh4HYmMP5Luu+Wjs5UzMIO0whOIyEPdSKjK0vLzdlIIM
         L0m8z8PLwd8yUqSeBNSs3fnfxLSKzY8uR8pFYUjHMViMu8FB4N1ePfX1Xund7Ntx1k2Z
         8zL7Nf6aHeGPPwfRB2VDzqV/x/L5dp/sgtp8mYLQdo5D+iZaLgtIlmmJufj1ZrpD1eKi
         Y805Vk7V6gTfMOpF6S4uRyKSn41r2oHWX6O8e2H9DY2SJyXz0yNuLiyt/TkdIUF/NpSL
         Q25Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797435962; x=1798040762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0Z+ZUBhEetxexSNwj7CTsEQ2IMtYMiXqm5m9w88D4Y=;
        b=n024lmZFDUlll9c3tUaIaHOKV7a/a0Nq7K8Ny6j9rGmgOPhOnu72uJbm+2uonP4TTP
         7EgIQFQbCoTx48rrFR0CyhWX3urqkIPNlk7fRqA+KXh4PoyK7OYI4RK+34pVdleLJ7rT
         fXytd46oHDEZ7eZEhO58TjVifdRa28M3N9U2yCQJPJPb8mQHG84xcZyd/xln2Hh9PqQ1
         CN2Ns9PqVJtNQiLdEJtCZVqQqygDBlW9HI4a+Kw7ZvrHsbb0TUu1L07USvVo4RntHVWo
         F8R+BQhaIKhIn0IWRUoTlR126tS4lK7XXHxWwCvlWhtbLTrRWUjpRJ7nQOltliSjCT/j
         jGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435962; x=1798040762;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L0Z+ZUBhEetxexSNwj7CTsEQ2IMtYMiXqm5m9w88D4Y=;
        b=FhxzNJg+gadJQYV0+vb75TA7asQoIccwAAYsH2ib0lcFOeNF8+P0/1Eyus/yB62NHG
         tI1qROoSzZtXY/8wKW7L2G5r0ssxO3ur4SQT+VUxM7fITS4enxvJQwxenkNKLHpceaNV
         2A2VLBOUirGgSAjntLJrwOOguseJjS7TZ2reRSYDeaZ3/O6FmoAMmIlmc9wQbZ5obNOh
         Wf+ecf3Wng2R1su5ety9IyJxaZNIVfZsxRLlMeBh+by0oSyq5fhOyvCxcQGgWRlCN/nN
         6HqV/X6+KOGWMtfJ0X1CmVkPd7dM7iS6Ik7/AXWSmQqeyTEK7FRERECJAZABoAWE9G1W
         bIKw==
X-Forwarded-Encrypted: i=1; AL+hErH63VHNBe9mnFzARUkJP23XBuPs6kAdsMUIG2yvdtyqqjjzqkqF1beJ2MdLRLD9HNEW/1VVpIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW7j6nTxTkYhuWafnw4ufOyqkfkpZt6sNqQzZt2wQ9LUSWdC5S
	oQVDYWt452gAejLazzUe7MkKpi7hKi6R/5Y97VOP5P1gDfYtJ2MNePgDoAR+7dlYyNKxggP6hN3
	vet9ScGXf22bM50odFQZF3HKLM05l6FR8BYd66smCHQ==
X-Gm-Gg: AZFdTZe6xRDv5XSJxtZC4ZAqrIQD0jZeVR70M9ini39jen49Up+/d3bVG1PIr6C37rl
	wySsVYtuBEZdHQb+xwrtBQLg9hp1KshS82GN8wM3WV8zNxhhQ+d7qt5EMyy46E0Vcwc4b+q+IIU
	bocz/0jZbYwQ6GXV8S8zzVr7Ge1IgNvGFCRf/1mEqbCvD+V3YfQnzgm9/ShwCmqdHrIHANNt9gA
	2/f+sM9j6BlIhGNbk5FEpaQaJAbpunwkh+0tmSAZfRMLaVlhVoF3q/fLC+Bn7r+JeRBTNakUZJ5
	FQdqKfKMVMOzFPhFqPedqInBHnqNVG+LL2Dp53SpJW08ZAP8D/IsGehdrDDLXSihmnN7rz+FiUZ
	+hIbplm7Qat786bVuAWC6bAmQHwhoBWIW5HASOFLJr/7QuHAFAgtjUJHZBQ/+HRtzBv+ThC5SO6
	TVmjEPmy/R+PsNeg==
X-Received: by 2002:a05:6402:438b:b0:6c8:2c89:5c1a with SMTP id
 4fb4d7f45d1cf-6ca905b89f9mr255025a12.5.1797435961980; Wed, 16 Dec 2026
 07:46:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215150529.304774-1-lukasz.luba@arm.com> <20261215150529.304774-2-lukasz.luba@arm.com>
In-Reply-To: <20261215150529.304774-2-lukasz.luba@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Wed, 16 Dec 2026 16:45:50 +0100
X-Gm-Features: Aa3M54px-bMkjebt2tudzwHROEjEQ0elR5ttRW0rsXeA2f0otfH8JPJTuhp9pC0
Message-ID: <CAKfTPtBA8fnmdHQyo6Um2uWDDJ_aM95Se8O3cLGB+chuZpFHgw@mail.gmail.com>
Subject: Re: [PATCH 1/2] sched/fair: Use one EM table per performance domain
 in EAS
To: Lukasz Luba <lukasz.luba@arm.com>
Cc: rafael@kernel.org, mingo@redhat.com, peterz@infradead.org, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 16:05, Lukasz Luba <lukasz.luba@arm.com> wrote:
>
> Energy Aware Scheduling (EAS) estimates the energy cost of placing a
> waking task on a CPU by comparing the energy of the performance domain
> (PD) with and without the task.
>
> Each call to em_cpu_energy() looks up the Energy Model (EM) table
> independently. RCU keeps the table alive, but a concurrent EM update
> can replace it between the baseline and candidate estimates.
>
> If the update lowers the cost of a performance state, the estimated
> energy with the task can fall below the baseline without the task.
> find_energy_efficient_cpu() interprets this as a change in CPU
> utilization and stops evaluating candidates.
>
> Use em_perf_state_from_pd_all() in find_energy_efficient_cpu() to
> look up the EM table once per PD. Pass the same table through
> compute_energy() to em_cpu_energy() for the baseline and all candidate
> placements in that PD. The existing RCU read-side critical section in
> the wakeup path keeps the table valid throughout the comparison.
>
> Fixes: 977230d5d503 ("PM: EM: Introduce em_dev_update_perf_domain() for EM updates")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>

Looks good to me
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>

> ---
>  include/linux/energy_model.h | 43 +++++++++++++++++++++++++++++++-----
>  kernel/sched/fair.c          | 20 +++++++++++------
>  2 files changed, 50 insertions(+), 13 deletions(-)
>
> diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
> index c909a8ba22e8..e7117b617dac 100644
> --- a/include/linux/energy_model.h
> +++ b/include/linux/energy_model.h
> @@ -224,10 +224,38 @@ em_pd_get_efficient_state(struct em_perf_state *table,
>         return max_ps;
>  }
>
> +/**
> + * em_perf_state_from_pd_all() - Get the performance states of a PD
> + * @pd: Performance domain for which the states are requested
> + *
> + * Similar to em_perf_state_from_pd(), but accepts any RCU read-side
> + * critical section. An explicit rcu_read_lock() is not required when
> + * preemption or interrupts are already disabled, as in the scheduler
> + * wakeup path.
> + * This function must be used only for CPU devices. There is no validation.
> + * It is called from the scheduler code quite frequently.
> + *
> + * The caller must remain in the RCU read-side critical section for
> + * the entire duration of the performance states table access.
> + *
> + * Return: A pointer to the array of performance states of @pd.
> + */
> +static inline struct em_perf_state *
> +em_perf_state_from_pd_all(struct em_perf_domain *pd)
> +{
> +       struct em_perf_table *table;
> +
> +       lockdep_assert(rcu_read_lock_any_held());
> +
> +       table = rcu_dereference_all(pd->em_table);
> +       return table->state;
> +}
> +
>  /**
>   * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
>   *             performance domain
>   * @pd         : performance domain for which energy has to be estimated
> + * @table      : pointer to the performance states table
>   * @max_util   : highest utilization among CPUs of the domain
>   * @sum_util   : sum of the utilization of all CPUs in the domain
>   * @allowed_cpu_cap    : maximum allowed CPU capacity for the @pd, which
> @@ -241,15 +269,13 @@ em_pd_get_efficient_state(struct em_perf_state *table,
>   * a capacity state satisfying the max utilization of the domain.
>   */
>  static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
> +                               struct em_perf_state *table,
>                                 unsigned long max_util, unsigned long sum_util,
>                                 unsigned long allowed_cpu_cap)
>  {
> -       struct em_perf_table *em_table;
>         struct em_perf_state *ps;
>         int i;
>
> -       lockdep_assert(rcu_read_lock_any_held());
> -
>         if (!sum_util)
>                 return 0;
>
> @@ -267,9 +293,8 @@ static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
>          * Find the lowest performance state of the Energy Model above the
>          * requested performance.
>          */
> -       em_table = rcu_dereference_all(pd->em_table);
> -       i = em_pd_get_efficient_state(em_table->state, pd, max_util);
> -       ps = &em_table->state[i];
> +       i = em_pd_get_efficient_state(table, pd, max_util);
> +       ps = &table[i];
>
>         /*
>          * The performance (capacity) of a CPU in the domain at the performance
> @@ -375,7 +400,13 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
>  {
>         return NULL;
>  }
> +static inline struct em_perf_state *
> +em_perf_state_from_pd_all(struct em_perf_domain *pd)
> +{
> +       return NULL;
> +}
>  static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
> +                       struct em_perf_state *table,
>                         unsigned long max_util, unsigned long sum_util,
>                         unsigned long allowed_cpu_cap)
>  {
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..40e0629e9075 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -9755,7 +9755,8 @@ eenv_pd_max_util(struct energy_env *eenv, struct cpumask *pd_cpus,
>   */
>  static inline unsigned long
>  compute_energy(struct energy_env *eenv, struct perf_domain *pd,
> -              struct cpumask *pd_cpus, struct task_struct *p, int dst_cpu)
> +              struct em_perf_state *table, struct cpumask *pd_cpus,
> +              struct task_struct *p, int dst_cpu)
>  {
>         unsigned long max_util = eenv_pd_max_util(eenv, pd_cpus, p, dst_cpu);
>         unsigned long busy_time = eenv->pd_busy_time;
> @@ -9764,7 +9765,8 @@ compute_energy(struct energy_env *eenv, struct perf_domain *pd,
>         if (dst_cpu >= 0)
>                 busy_time = min(eenv->pd_cap, busy_time + eenv->task_busy_time);
>
> -       energy = em_cpu_energy(pd->em_pd, max_util, busy_time, eenv->cpu_cap);
> +       energy = em_cpu_energy(pd->em_pd, table, max_util, busy_time,
> +                              eenv->cpu_cap);
>
>         trace_sched_compute_energy_tp(p, dst_cpu, energy, max_util, busy_time);
>
> @@ -9853,6 +9855,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>                 long prev_spare_cap = -1, max_spare_cap = -1;
>                 unsigned long rq_util_min, rq_util_max;
>                 unsigned long cur_delta, base_energy;
> +               struct em_perf_state *em_table;
>                 int max_spare_cap_cpu = -1;
>                 int fits, max_fits = -1;
>
> @@ -9929,13 +9932,16 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>                         continue;
>
>                 eenv_pd_busy_time(&eenv, cpus, p);
> +
> +               /* Get snapshot of EM table data for computing energy */
> +               em_table = em_perf_state_from_pd_all(pd->em_pd);
>                 /* Compute the 'base' energy of the pd, without @p */
> -               base_energy = compute_energy(&eenv, pd, cpus, p, -1);
> +               base_energy = compute_energy(&eenv, pd, em_table, cpus, p, -1);
>
>                 /* Evaluate the energy impact of using prev_cpu. */
>                 if (prev_spare_cap > -1) {
> -                       prev_delta = compute_energy(&eenv, pd, cpus, p,
> -                                                   prev_cpu);
> +                       prev_delta = compute_energy(&eenv, pd, em_table, cpus,
> +                                                   p, prev_cpu);
>                         /* CPU utilization has changed */
>                         if (prev_delta < base_energy)
>                                 return target;
> @@ -9958,8 +9964,8 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
>                             (cpu_actual_cap <= best_actual_cap))
>                                 continue;
>
> -                       cur_delta = compute_energy(&eenv, pd, cpus, p,
> -                                                  max_spare_cap_cpu);
> +                       cur_delta = compute_energy(&eenv, pd, em_table, cpus,
> +                                                  p, max_spare_cap_cpu);
>                         /* CPU utilization has changed */
>                         if (cur_delta < base_energy)
>                                 return target;
> --
> 2.34.1
>
