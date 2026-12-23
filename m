Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031920;
	b=inuk8sQ2yZwJdVjM+2yX92Y9xiPDyeVvi6dy3TC7tZKSRgpF88YgRJh/U4lQAqojDLsu
	 c9SOjRInLIMIVrmuHVRBp5ubcMuYZs2RwJZaxtpnFlswA3BqXEMzrpOr8jx2246aGo9R7
	 0tiVKQig9PV5kQSvWaaXpGQdpkS9sxPPd/UycVla0CUI6ClMnQroaFi6P0wEjiIEGGMGh
	 5SSi1hylD8g5ctsOwtCkRCkOqvEJ13b/MqM9eFz7PClG1Kp61vQOEB/uD9F8yOCiy9jba
	 saabrSwKJ3/dRjVRlA4Br6qu00iC4uApbm+yctbOjys+jIHpjbZrQuQHEi25bW/4zhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JA6abHd1pvtY0qDWnqwZvrEgkg95SUrH4QumilbRp10=;
	b=i1fukqbFqN4dZ5hpwUmNAXNNB9uZWN3nYnNBee7it1dAdqyEOVgv9yJtwFT3cizv06mA
	 atN0yXDHysGoRqVUQiedN+UNp0uE5ifgXqdHccMy3f2ORqrOhpgvfCdPOUVKtK0ZIqhXn
	 GXxESrEg4xtqN9hhTwTQXgD0cVJctN2E/no8LQxF3dJzWvmySCUHexfmMV/Rq34tRFytE
	 LDUQ1yuVAENwqhxWuNX8PGkVW36AJHwQLxJoLi9fFwBCmQdQc0ICT+pM+QxmIevEJ5nFx
	 /mCvuttq8fZiEPgxfJPwrwAZSfUz7nrwHaxJEHCv4khZ4oXsmUO1wLfYCFLcUZeSGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+gzpTSq;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED03E606A31A;
	Wed, 23 Dec 2026 13:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED03E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+gzpTSq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798031920; x=1829567920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JA6abHd1pvtY0qDWnqwZvrEgkg95SUrH4QumilbRp10=;
  b=j+gzpTSqa/2lWevqfpfyJbGaGfCDI4+lhNpLl2uCQbkURSVrOIlwiKGO
   0O9TCCGCxcdQC1uRA2YabQsMHJ3hS9OQqZpexLMssNAxKn5h+HfdKfru+
   DtWXG8l1cxTr/vqfyJ4Rj01iTHdDoQ17OjeQ32P/I/jreQk270uu/NTZH
   T6qbF7DOGkCO7yk61wQJX3w3/iuJx61MX00WLcmQyxH/yj0s73LK2OXms
   l61EdK5fpNWfpQx8JSSNtb4eD5Unod6eyvhXG39SddnP2yTFcV6A40A4a
   +YBC1R+VgKR2yBS328v16x1HTaLih/WyN9p87K+UieJt62WVwp7D7L481
   w==;
X-CSE-ConnectionGUID: 7XStWNFpSoiJ7zkamnQ6pg==
X-CSE-MsgGUID: +2IlQ8l4RW6b8T8QprimdA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7008525"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7008525"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:18:39 -0800
X-CSE-ConnectionGUID: +PPAA+CqRHiFaS1ea1LFgA==
X-CSE-MsgGUID: l/M3EpeHR5Sq4478qvoA0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19023814"
Received: from mev-dev.igk.intel.com ([10.237.112.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:18:36 -0800
Date: Wed, 23 Dec 2026 14:12:05 +0100
From: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>
To: Damien Claisse <d.claisse@criteo.com>
Cc: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
	"michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
	"aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
	"maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default
 queue count
Message-ID: <ayvIpcAUnOzc/VrF@mev-dev.igk.intel.com>
References: <20261223114740.1528885-1-d.claisse@criteo.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223114740.1528885-1-d.claisse@criteo.com>

On Wed, Dec 23, 2026 at 11:47:54AM +0000, Damien Claisse wrote:
> Commit ee13aa1a2c5a ("ice: use netif_get_num_default_rss_queues()")
> lowered the default number of queues, and stated that ethtool can still
> raise it up to num_online_cpus(). But it also lowered pf->msix.max, the
> maximum number of vectors of the PF, to what this default needs. On a
> 32-core/64-thread host, "ethtool -L <dev> combined 28" is accepted, but
> only 16 queue vectors are allocated and queue pairs share interrupts:
> 
>   ice 0000:45:00.0: Failed to allocate 28 q_vectors for VSI 6, new value 16
> 
> Although it is possible to work around this issue with the devlink
> parameter msix_vec_per_pf_max and a reload, it looks preferable to have
> sane defaults for most use cases.
> 
> The vectors above pf->msix.max are reserved for VFs. Size it from
> num_online_cpus() as long as this leaves at least half of the vectors to
> VFs, and from the default number of queues otherwise. This way, systems
> with fewer cores can have one vector per queue, up to one queue per CPU,
> and SR-IOV still works on high-core systems, where nothing changes.
> 
> All VFs that could be enabled before still can. But depending on the
> number of CPUs and VFs, each VF can get fewer vectors, and so fewer
> queues, especially when the number of CPUs is just below the limit, as
> in the second line:
> 
>                            PF max       vectors per VF
>                        before  after    before  after
>    64 CPUs, 2 ports        36    132         5      5
>   200 CPUs, 2 ports       104    404         5      3
>   512 CPUs, 2 ports       260    260         5      5
>   512 CPUs, 4 ports       260    260         3      3
> 
> (computed, with RDMA and Flow Director enabled, and 2048 vectors and 256
> VFs per device split between ports, all of them enabled)
> 
> The issue was found on a machine in real use. The fix has been tested on
> this host, with a 2-port E810 NIC and RDMA disabled: with 64 channels,
> 64 queue vectors are allocated, and all 128 supported VFs can still be
> enabled, with 5 vectors each as without this patch.
> 
> Fixes: ee13aa1a2c5a ("ice: use netif_get_num_default_rss_queues()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Damien Claisse <d.claisse@criteo.com>
> ---
> v2:
>  - keep the default number of queues if the PF would otherwise use more
>    than half of the vectors, to preserve SR-IOV on high-core systems
>  - mention the impact on vectors per VF and the devlink workaround in the
>    commit message
> v1: https://lore.kernel.org/netdev/20261221170052.1434785-1-d.claisse@criteo.com/
> 
>  drivers/net/ethernet/intel/ice/ice_irq.c | 20 +++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_irq.c b/drivers/net/ethernet/intel/ice/ice_irq.c
> index cd59579568b7..15e7cdef969d 100644
> --- a/drivers/net/ethernet/intel/ice/ice_irq.c
> +++ b/drivers/net/ethernet/intel/ice/ice_irq.c
> @@ -104,12 +104,19 @@ static struct ice_irq_entry *ice_get_irq_res(struct ice_pf *pf,
>  }
>  
>  #define ICE_RDMA_AEQ_MSIX 1
> -static int ice_get_default_msix_amount(struct ice_pf *pf)
> +static int ice_get_default_msix_amount(struct ice_pf *pf, int total_vectors)
>  {
> -	return ICE_MIN_LAN_OICR_MSIX + netif_get_num_default_rss_queues() +
> -	       (test_bit(ICE_FLAG_FD_ENA, pf->flags) ? ICE_FDIR_MSIX : 0) +
> -	       (ice_is_rdma_ena(pf) ? netif_get_num_default_rss_queues() +
> -				      ICE_RDMA_AEQ_MSIX : 0);
> +	int target_vectors, others, rdma;
> +
> +	rdma = ice_is_rdma_ena(pf);
> +	others = ICE_MIN_LAN_OICR_MSIX + rdma * ICE_RDMA_AEQ_MSIX +
> +		 (test_bit(ICE_FLAG_FD_ENA, pf->flags) ? ICE_FDIR_MSIX : 0);
> +	target_vectors = others + num_online_cpus() * (1 + rdma);
> +
> +	if (target_vectors > total_vectors / 2)
> +		target_vectors = others + netif_get_num_default_rss_queues() * (1 + rdma);
> +
> +	return min(total_vectors, target_vectors);
>  }
>  
>  /**
> @@ -137,8 +144,7 @@ int ice_init_interrupt_scheme(struct ice_pf *pf)
>  		pf->msix.min = ICE_MIN_MSIX;
>  
>  	if (!pf->msix.max)
> -		pf->msix.max = min(total_vectors,
> -				   ice_get_default_msix_amount(pf));
> +		pf->msix.max = ice_get_default_msix_amount(pf, total_vectors);
>  
>  	pf->msix.total = total_vectors;
>  	pf->msix.rest = total_vectors - pf->msix.max;
> -- 
> 2.53.0
> 

Don't you think after the changes someone can come up with the same
issue from the other side (previously I have X MSI-X on VFs, now I have
less) and publish a fix?

Anyway code looks fine, I am not strongly opposite, just don't want
everyone to tweak this in code when devlink + ethtool allow any changes
to MSI-X.

Reviewed-by: Michal Swiatkowski <michal.swiatkowski@linux.intel.com>

Just curious, do you really have better performance with this number of
queues? I remember mailing thread when the
netif_get_num_default_rss_queues() was introduced and most comments
around that was that it is wasting of resources to set queues to number
of CPUs. For example [1] or [2].

I understand that devlink reload is less handy to use than ethtool (as
you said, you have to remove VFs etc), but can't you just set default
you want after probing?

[1] https://lore.kernel.org/all/20220128142728.0df3707e@kicinski-fedora-pc1c0hjn.dhcp.thefacebook.com/
[2] https://lore.kernel.org/all/1339595955.22704.352.camel@edumazet-glaptop/

