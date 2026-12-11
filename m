Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033217;
	b=n3NG/KgeAu0HVPr4eQ6XvHZmwiVMNLaPJ6n7paVWjnFZoqMw1H7JlXD1mbHMGkavY8oh
	 JLN4iAVlL7OuNlZlYbv4xKRub/sPRmn1/B52KuXfCXVSwkpIVIntQYViPMWq67+GfQVdC
	 ZAHHgUXGXvA9GDsvQj+0MmB0s2/H47UyQxhSbmoATex9/hm4zZ2srm+fUMg8Q740XhUB/
	 R37DQ+3mwLMn3e9ILvPDL+s+tfvbIvuf0fksfnCBHvy8IJNvIHptAiYO/yxwHaiyaJghV
	 ikbxM7HhqU/bzrGl0yYJfYfbwztLnoQ1jZNw6SYW6uArxVtS525rB3q0VD/6STRMf/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033217;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Rd5eqUf2tY/c9q6plJWnuQtE2IKvDSnrLOCh7tDp9yM=;
	b=UTeTmb1lzBGARYQFz+DaOMfovtplVoQ/dnI+ho+BpojJLG540vu/3CIyuLYyGKKm6AFH
	 WqLDd173+JNnt3H98RALC/zcp5n0nsSnPaPCygwKwlVxSmgVDakZ5vIWuETOJxZrrI1Tf
	 uKb48LYmZuGpyR+2PDBA7GyMeQ7jsrMHJadPTtUaIx7DLwYs73Z0QgEhfgUsuuMpI1QxZ
	 uE4pd4kCZoUrLwBX/LcQbJkYEk4VVpzYXI6mEC+Y7aS6um3nflRTn1OOtaALh1lYLMUOp
	 6O5g7UGCVsu96R2sKoqBzM4AyrQvNri5m3p1LLqWuKmlSnvkK7zQNQ+n9NFb5Losv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biDNVKl+;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A579C606A31D;
	Fri, 11 Dec 2026 23:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A579C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biDNVKl+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797033217; x=1828569217;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Rd5eqUf2tY/c9q6plJWnuQtE2IKvDSnrLOCh7tDp9yM=;
  b=biDNVKl+jjYzTTrzQWWiWNtu8D8a93/pzl8n0cH/nN91p7WaENfPSEUM
   ch7vrkNd03pXUl/EtjDKobCFug92k8fkL7brfBwijl1KDa1dGbj0u+gAp
   Ra++wPHGRYREhd4YlRakE19rroF3Z4YP3h0c0vNDs1k0+/iqqtBGO9czd
   TaAOWtZNI6+pfDpPUxihUQaVkOiecO7G3egwZpEHB6f5sgJn8pPpDi17F
   bpB8YEAzKCrtDv5FrQfiexyKSY3A+9Vytvi3SlMiMb8Pdfw1cF+llgmcA
   abkFrz9XRDdmHHMOj770YouD1CIz7nIxc/TkqBkjIYpDKXEKfQ4jeNP4k
   Q==;
X-CSE-ConnectionGUID: G3g6p0wfT42BdHzY037yxQ==
X-CSE-MsgGUID: Vb40nnxEREm5g63h67JEWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6081482"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6081482"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:53:36 -0800
X-CSE-ConnectionGUID: fuakSjr4TSS3qPG9cK/8kQ==
X-CSE-MsgGUID: N+zOKp2qSP6b3atMqSs00g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16196422"
Received: from sghuge-mobl2.amr.corp.intel.com (HELO [10.125.109.121]) ([10.125.109.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 15:53:35 -0800
Message-ID: <95d66ffc-6502-46c8-8dfe-73bae3d1d06f@intel.com>
Date: Fri, 11 Dec 2026 16:53:34 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/10] dmaengine: idxd: test a queue under its lock
 before quiescing it
To: Daniel Byrne <daniel1.byrne@intel.com>, Vinod Koul <vkoul@kernel.org>,
 dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
 Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
 <20261211152113.597556-11-daniel1.byrne@intel.com>
From: Dave Jiang <dave.jiang@intel.com>
Content-Language: en-US
In-Reply-To: <20261211152113.597556-11-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 8:21 AM, Daniel Byrne wrote:
> idxd_wqs_quiesce() tests a queue's state and type without wq_lock and
> takes the lock only for the quiesce itself. The enable and the disable
> of a queue run under that lock from end to end, so the test can pass
> while one of them is under way, and the quiesce then runs once it is
> through. An enable that failed after it had stored the queue enabled
> never initialized wq_active, and a disable has released it by then.
> Either way percpu_ref_kill() works on a reference that has no data and
> dereferences NULL.
> 
> The halt handler calls this for a halt that a system reset recovers
> from, and the interrupt thread calls it when it cannot allocate the
> work item for a revoked interrupt handle.
> 
> Test the queue again once the lock is held. A queue that reads enabled
> there has its reference. The test without the lock stays, as a filter.
> It keeps the thread off the lock of a queue that it would not quiesce
> anyway. Both callers run in the interrupt thread that also completes
> the device commands, and a queue's lock is held across such commands.
> The enable command of a kernel queue and the commands of a cdev open
> are issued under the lock of a queue that does not read as an enabled
> kernel queue, so the filter skips that queue and the thread does not
> wait for its lock. Taking every queue's lock here would let the thread
> and such a waiter wait for each other.
> 
> The filter does not help against a command that is issued under the
> lock of a queue which does read as an enabled kernel queue. Among those
> are the commands of an unbind, the ones that the enable of a kernel
> queue issues after its enable command, for the interrupt handle and on
> its error path, and the interrupt handle release of a terminate_all.
> The thread waits behind them, as it did before. This change does not
> alter the set of queues whose lock the thread takes.
> 

please consider:

    dmaengine: idxd: recheck queue state under wq_lock before quiesce

    idxd_wqs_quiesce() checks for an enabled kernel queue without wq_lock,
    then takes the lock to quiesce it. The queue can be torn down in
    between:

      idxd_misc_thread()                 queue enable or disable
                                         mutex_lock(&wq->wq_lock)
      sees IDXD_WQ_ENABLED
      mutex_lock(&wq->wq_lock) blocks
                                         enable fails after setting
                                         the state, or disable calls
                                         percpu_ref_exit()
                                         mutex_unlock(&wq->wq_lock)
      __idxd_wq_quiesce()
        percpu_ref_kill(&wq->wq_active)  NULL ref->data deref

    idxd_halt() reaches this on a halt that needs a system reset.
    idxd_misc_thread() reaches it when it cannot allocate the work for a
    revoked interrupt handle.

    Recheck the state after taking the lock. Enable and disable hold
    wq_lock throughout, so a queue that reads enabled there has a live
    wq_active.

    Keep the unlocked check as a filter. idxd_misc_thread() also completes
    device commands. Kernel queue enable and cdev open issue commands under
    wq_lock while the queue does not read as an enabled kernel queue.
    Taking that lock here would deadlock, since the holder waits for a
    completion only this thread delivers.

    Commands issued under the lock of an enabled kernel queue, such as
    unbind, already made the thread wait. This change locks the same queues
    as before.


> Fixes: 5b0c68c473a1 ("dmaengine: idxd: support reporting of halt interrupt")
> Cc: stable@vger.kernel.org # 5.13+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> ---
> v3: the comment in idxd_wqs_quiesce() and the changelog are corrected
> after the sashiko.dev review of v2. They said that the enable of a
> kernel queue stays off the queue's lock. That holds for its enable
> command only. The code is unchanged.
> 
> New in v2.
> 
>  drivers/dma/idxd/init.c | 23 ++++++++++++++++++++++-
>  1 file changed, 22 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/dma/idxd/init.c b/drivers/dma/idxd/init.c
> index 592651a96515..844a8d401894 100644
> --- a/drivers/dma/idxd/init.c
> +++ b/drivers/dma/idxd/init.c
> @@ -1251,8 +1251,29 @@ void idxd_wqs_quiesce(struct idxd_device *idxd)
>  
>  	for (i = 0; i < idxd->max_wqs; i++) {
>  		wq = idxd->wqs[i];
> +		/*
> +		 * Skip a queue that does not read as an enabled kernel
> +		 * queue without taking its lock. This runs in the thread
> +		 * that completes the device commands. The enable command
> +		 * of a kernel queue and the commands of a cdev open are
> +		 * issued under the lock of such a queue, and this stays
> +		 * off it. A command issued under the lock of a queue that
> +		 * does read as one still makes this wait behind it. Among
> +		 * those are the commands of an unbind and the ones that
> +		 * the enable of a kernel queue issues after its enable
> +		 * command, for the interrupt handle and on its error path.

That is a huge comment. A general comment on comments and also commit logs for this series. I'm guessing their are AI generated as they are excessively wordy and typical of an agent. Can we simplify and condense them?

                /*
                 * This runs in the thread that completes device commands.
                 * Kernel queue enable and cdev open issue commands under
                 * wq_lock before the queue reads as an enabled kernel
                 * queue. Skip such queues without the lock to avoid a
                 * deadlock.
                 */

> +		 */
> +		if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
> +			continue;
> +		/*
> +		 * Test again under the lock. The enable and the disable of
> +		 * a queue hold it from end to end, so a queue that reads
> +		 * enabled here has its reference.
> +		 */

		/* Enable and disable hold wq_lock throughout, so recheck. */

> +		mutex_lock(&wq->wq_lock);

scoped_guard()?

>  		if (wq->state == IDXD_WQ_ENABLED && wq->type == IDXD_WQT_KERNEL)
> -			idxd_wq_quiesce(wq);
> +			__idxd_wq_quiesce(wq);
> +		mutex_unlock(&wq->wq_lock);
>  	}
>  }
>  

