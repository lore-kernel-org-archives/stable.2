Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736632;
	b=EE9/YU4YPD8gc5azRB352WBhxhnxw8tyPzHLJLkYxZkxk0/d2jyqrg0oZuqMx9h5MyVB
	 oWq7RBUPB8ZBN7kZliYyINFV8LqQebi4iJKuNNoZJlKwSYxLyeXPZuZnxnfjvUgSkx1fx
	 p3QVLKma5ZxW4e88hfXRbe0DpSHE1o9qbQx6d6J5iDIZPBtvpwhPVYxyMmtk0Dc9StTgt
	 eXRNqxUYoPWerRwtEUgIGbTI1skFGSeERKxCQRhYlSZiwk/gcpFQmGKDuylRZQEsd/rUb
	 mp+IpRBLv9d2mvvXyQaBD7zJr9Omg7NZU4IGx+cYV3I/ZgwCtT77LjW3gqs7IkQT3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736632;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hsRkYEybTim1Mi7sGgeLFkxZ3nQtQN32GrwMjpaHLSQ=;
	b=CYYC8LPZwCEnAluChcoJPym61BkTE8vaEl+5ng1QYq7itCjjpyF8B4NdBsZ/G7gxvqBw
	 vAui4uVc2/xxs20JNqC7maaqPGPCEyPCrGqzYO2Kuuv7aVsQcvH7Ni4bunHmDURA6uLm1
	 5Wu9iymjVvh6UYhVP8K7GdxHsT2NzdUCS9ObRDnPL2BFFQYOKbY7eVa9C2C6fMe+IrRB3
	 EILbLxdgU+hO9tDOaGjVO/p1fuZuu6wBb18kFYR6J4xlIPILb7pKVSCFquHiV0rqU011U
	 HbAKKTv9GjaFPXhWqZTWBI0iHpiJd+kFJzDuCSDIfnlb+weoICtDEDbMSCR5T+v0Jog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB0VaDP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01EF606A31F;
	Thu, 31 Dec 2026 17:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LB0VaDP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8854D1F000C4;
	Thu, 31 Dec 2026 17:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736632;
	bh=hsRkYEybTim1Mi7sGgeLFkxZ3nQtQN32GrwMjpaHLSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LB0VaDP8/9oQChcOuSdlLaUfMyilY1Y8yQK1j4rcPL7r1LBwqqHKCeScJUPjoG51w
	 qPq5Nr1Wq5TRuQNeh/9oNH5KdNFRXDq6xf6sigwoR9zKF+b/0JoZcENFJ9+3PJspRf
	 AXKKMrPYghDc70ZWz8BBI6y9kHIKctg5Lru+MfbIpXmlQn7dsxiYmoiQfyLKk6qwg+
	 xg2+x2Xn92T0eB60gE8Z+bQ0LBz8brrEHoN3GBRQasCbWiFSBrqfsQX67ST4YPUxx9
	 rFLN+5JibtCGVtyfR4biL0X6FLlOI5YXKK3WpJh7DS/hjV/AzPbcjLw2PaI2tfu+Y+
	 EXoATdxPWP8eA==
Date: Thu, 31 Dec 2026 18:03:49 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Amit Machhiwal <amachhiw@linux.ibm.com>
Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Harsh Prateek Bora <harshpb@linux.ibm.com>,
	Anushree Mathur <anushree.mathur@linux.ibm.com>,
	Gautam Menghani <gautam@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] timers/migration: Size the hierarchy for uneven NUMA CPU
 distribution
Message-ID: <azaK9TZeTXeKCl_Q@localhost.localdomain>
References: <20261215194938.27061-1-amachhiw@linux.ibm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215194938.27061-1-amachhiw@linux.ibm.com>

Le Wed, Dec 16, 2026 at 01:19:38AM +0530, Amit Machhiwal a écrit :
> tmigr_init() computes the number of hierarchy levels once, at early
> boot, from the number of possible CPUs and possible nodes.  It assumes
> that CPUs are spread evenly across nodes: the node-local levels (cpulvl)
> are sized for DIV_ROUND_UP(ncpus, nnodes) CPUs per node, and the levels
> that connect the nodes (nodelvl) are sized from nnodes alone.
> 
> Groups below tmigr_crossnode_level are never shared between NUMA nodes,
> so each node rounds up on its own and may leave a partially filled group
> behind at every node-local level.  When nodes have different sizes, the
> number of groups at the last node-local level can exceed what a single
> crossnode group (TMIGR_CHILDREN_PER_GROUP children) can take, although
> nnodes alone suggests that one level above is enough.
> 
> This was seen on a ppc64le KVM guest with 512 possible CPUs, 64 CPUs
> online at boot and 8 NUMA nodes of very different sizes, when the guest
> is grown to 512 CPUs with CPU hot-add.  The same topology fails the same
> way on x86_64 (QEMU Q35, ACPI CPU hot-add), so this is not specific to
> the architecture or the hotplug driver:
> 
>   node:  0  1  2  3    4    5   6    7
>   CPUs:  8  8  8  8  169  101  99  111
> 
>   cpus_per_node = 64 -> cpulvl = 2, nodelvl = 1, 3 levels, crossnode = 2
> 
> but the topology needs 66 groups at level 0, 13 at level 1, 2 at level 2
> and one root at level 3, which does not exist.  The single crossnode
> group at level 2 takes 8 level-1 groups: one each for nodes 0-3, three
> for node 4 and one for node 5.  CPU 265 is the 65th CPU of node 5, needs
> a 9th level-1 group, and the setup runs out of levels in
> tmigr_setup_groups():
> 
>   WARNING: kernel/time/timer_migration.c:1850 at tmigr_setup_groups+0x6d0/0x820
>   Workqueue: pseries hotplug workqueue pseries_hp_work_fn
>    tmigr_setup_groups+0x1a0/0x820
>    tmigr_add_cpu+0xec/0x4f0
>    tmigr_cpu_prepare+0x8c/0xd0
>    cpuhp_invoke_callback+0x1e0/0xa00
>    ...
>    dlpar_online_cpu+0x210/0x290
>    dlpar_cpu_add+0x218/0x660
>   pseries-hotplug-cpu: Failed to online cpu PowerPC,POWER11, rc: -22,
>   drc index: 10000109
> 
> The WARN_ON_ONCE(i >= tmigr_hierarchy_levels) fires and the function
> returns -EINVAL from the CPUHP_TMIGR_PREPARE callback.  The CPU hotplug
> operation fails, and so does every following CPU (265 to 511 here), so
> the guest stays at 265 CPUs instead of the requested 512.  Kernels
> without this check (added by commit 6c181b5667ee ("timers/migration:
> Convert "while" loops to use "for"")) do not fail the CPU hotplug
> operation: the hierarchy ends up with a second parentless top level
> group.  Depending on the version this is reported by the single root
> assertion added by commit 868c9037df62 ("timers/migration: Fix
> off-by-one root mis-connection") and by a follow-up WARN in
> __walk_groups(), as observed with a RHEL 10.2 guest, or not at all.
> 
> Fix this by sizing the crossnode levels from a bound on the number of
> groups at the last node-local level instead of from nnodes.  Per-node
> CPU counts are not available at this point, because CPUs that are
> possible but not yet present have no meaningful node, so the bound can
> only use ncpus and nnodes: ncpus divided by the number of CPUs a group
> at that level can hold, rounded up, plus one partially filled group for
> every node but one.
> 
> For the topology above this gives 4 levels (cpulvl = 2, nodelvl = 2).
> For evenly distributed systems the tree built at runtime is unchanged,
> because tmigr_setup_groups() stops at the first level with a single
> group.  At most one level is added, which costs one more entry in
> hier->level_list[] and in the temporary stack array.
> 
> The bound is conservative and not tight: it may allocate one level more
> than strictly needed for some layouts.
> 
> Tested on KVM guests with the topology above, 64 CPUs at boot and
> hot-add to 512 CPUs:
> 
>   ppc64le (v7.4-rc7)
>     without this patch: "Timer migration: 3 hierarchy levels", WARN at
>                         CPU 265 as above, nproc stops at 265
>     with this patch:    "Timer migration: 4 hierarchy levels; 8 children
>                         per group; 2 crossnode level", all 512 CPUs come
>                         online, no warning in the kernel log
> 
>   x86_64, QEMU Q35 (v7.4-rc7)
>     without this patch: 3 hierarchy levels, same WARN at line 1850 from
>                         online_store(), nproc stops at 288 (nodes 0-7
>                         have 8/8/8/8/128/64/64/0 CPUs online)
>     with this patch:    4 hierarchy levels, all 512 CPUs come online,
>                         no warning in the kernel log
> 
> Fixes: 7ee988770326 ("timers: Implement the hierarchical pull model")
> Cc: stable@vger.kernel.org
> Reported-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> ---
>  kernel/time/timer_migration.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/time/timer_migration.c b/kernel/time/timer_migration.c
> index f920e73fff51..d3903a7ecd1b 100644
> --- a/kernel/time/timer_migration.c
> +++ b/kernel/time/timer_migration.c
> @@ -2109,7 +2109,7 @@ static int tmigr_cpu_prepare(unsigned int cpu)
>  
>  static int __init tmigr_init(void)
>  {
> -	unsigned int cpulvl, nodelvl, cpus_per_node;
> +	unsigned int cpulvl, nodelvl, cpus_per_node, ngroups;
>  	unsigned int nnodes = num_possible_nodes();
>  	unsigned int ncpus = num_possible_cpus();
>  	int ret = -ENOMEM;
> @@ -2141,8 +2141,20 @@ static int __init tmigr_init(void)
>  	cpulvl = DIV_ROUND_UP(order_base_2(cpus_per_node),
>  			      ilog2(TMIGR_CHILDREN_PER_GROUP));
>  
> -	/* Calculate the extra levels to connect all nodes */
> -	nodelvl = DIV_ROUND_UP(order_base_2(nnodes),
> +	/*
> +	 * Groups below the crossnode level are never shared between NUMA
> +	 * nodes, so every node may leave one partially filled group behind at
> +	 * the last node-local level. When the CPUs are not spread evenly, a
> +	 * node can also need more groups than a single crossnode group can
> +	 * take as children. Bound the number of groups at the last node-local
> +	 * level and calculate the extra levels needed to connect them.
> +	 */
> +	ngroups = DIV_ROUND_UP(ncpus, 1U << (ilog2(TMIGR_CHILDREN_PER_GROUP) * cpulvl));
> +	if (cpulvl)
> +		ngroups += nnodes - 1;
> +
> +	/* Calculate the extra levels to connect all groups */
> +	nodelvl = DIV_ROUND_UP(order_base_2(ngroups),
>  			       ilog2(TMIGR_CHILDREN_PER_GROUP));

I'm not sure I understand everything. But if the problem is that CPUs
can be distributed randomly to nodes, we can meet the following scenario:

ncpus: 16 nnodes: 2
node 0: 0-8 (that's 9 CPUs so this needs two CPU levels)
node 1: 9:15 (that's 7 CPUs so this needs only one CPU level)

And yet the result I get with your computation is:

ncpus: 16 nnodes: 2
cpus_per_node: 8
order_base_2(cpus_per_node): 3
ilog2(TMIGR_CHILDREN_PER_GROUP): 3
cpulvl: 1
ngroups: 16 / 8 = 2
ngroups += 2 - 1: 3
nodelvl = 1

Did I get something wrong on the way? Anyway node 0 would need
two CPU levels.

What kind of assumption can we make wrt. nodes and the minimal
number of CPUs? Is it possible to have nodes with a single CPUs?
Or even zero CPU? Or at least 2 CPUs?

Let's say that number is X. As in: nodes must have at least X CPUs.
Then we must prepare each node so that it can host at most
nr_possible_cpus() - (X * (nr_possible_nodes() - 1))

Careful though, I'm terrible at maths...

-- 
Frederic Weisbecker
SUSE Labs
