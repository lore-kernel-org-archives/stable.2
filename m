Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592592;
	b=CtTO1F0ejSavBWCDcXwrPjxeFdiLAbsS/zpakqN5uIeuUku3LY9lVjonlW1r5Tbmi903
	 LsdFhQXGgBsgRyVkZlb77mkVgLiTbZQb6i+EgMO3A8bq4B+Y+WIJaAx7t/F3uYv/LdDHX
	 EX7cIg5E+1LlydZTwLXNSWw6QwR5eFhCpQx7rlYhCNf58Bjz9zMxu1UXLU7+e7p4H5Wu+
	 qM1flOquTb+t5ySrhg/10VnnaZYDCR+OMLKXQGSKA85BI0vkRh3P3jhIjSOlFNNudIhYT
	 PUhEf7mqVOhd0OVEfM45qbJL1YM6kXvD+UraFVoafz7R76SkRgX8Yx9bif6YskNeCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1diNQO+rAeAJREORYY17ws4Gv9mGdXD+gIDX5NhzD4U=;
	b=CmNeogGOJLpPv98sws/RLKJlx0FqNs27E3RyW25ecoUbFqnqsndI496jfXPFDdBz14vK
	 CmM03Xn9CwXt6pK9HrCDyAGyidyGivkrvi9Vio89fYUn+AiA/Pb2nAnh1CCLpESsEZwqw
	 RPHh/Slk9SUq5in7EGh6sx5Od1RlZnBtglAyFpYk9Sawt//V08KCl1J+c60eVVBFj0/9N
	 SQ+RU4H/UvXPE80e6q4EortrGSyqYwQ0Bm8eOHBOcJ0YAg03xxCNuROljY55mbnpnYYPj
	 2ohIdVdAA0C6R7Ietsgtnz0AaIpgPd/rCHO6eq+t4fY0G5jIZeUGSgHp6Oin0kbJS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEmXvb4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685A1606A31F;
	Wed, 30 Dec 2026 01:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEmXvb4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D661F000D9;
	Wed, 30 Dec 2026 01:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592592;
	bh=1diNQO+rAeAJREORYY17ws4Gv9mGdXD+gIDX5NhzD4U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HEmXvb4M3kJ2F8XsF4F41s7AjEeG1KbTFQZufp1VdUZ8sM9uR23eNFs2tgbMNOm34
	 +AbcKEEV7Qy9pMvonbN0Em/ghW0vqZOg8EpBJkQnzRYA1G1L7260enr6ai4FzLvVfj
	 ReWKTfUrI60iY/93uuNHxwggzg7HE100XSi8usO8eZzH3EEUCGnh3xfjwkKSGHPn72
	 c+OXCEBncGRdkFczDsRkZY3KNCfkOMPbJ6hVKQjl2BkTST+y5fyBXmwrxl+015vECg
	 BYTfGosGAeybonfJRw7S8SDOcnvTPQxIlZHZlXQhc/8SbprlpxOJD3QtPiQ5PB9YLZ
	 haFLX49Hox8bA==
Date: Tue, 29 Dec 2026 17:03:10 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: luowentao077@gmail.com, netdev@vger.kernel.org, jbenc@redhat.com,
 fmancera@suse.de, guwen@linux.alibaba.com, dust.li@linux.alibaba.com,
 hangbin.liu@linux.dev, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, willemb@google.com,
 kuniyu@google.com, idosch@nvidia.com, razor@blackwall.org,
 roopa@nvidia.com, aroulin@nvidia.com, petrm@nvidia.com,
 antonio@openvpn.net, ecree.xilinx@gmail.com, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 1/4] vxlan: fix multicast join rollback and
 group-used checks
Message-ID: <20261229170310.4d630ce9@kernel.org>
In-Reply-To: <179811334788.179043.2588362689499549910@kernel.org>
References: <b4ed5625-4af6-429b-93bd-c8e81348b156@gmail.com>
	<179811334788.179043.2588362689499549910@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 11:55:47 +0000 netdev-bot+sashiko@kernel.org wrote:
> > @@ -263,10 +270,15 @@ int vxlan_multicast_join(struct vxlan_dev *vxlan)
> >  			return ret;
> >  	}
> >  
> > -	if (cfg->flags & VXLAN_F_VNIFILTER)
> > -		return vxlan_multicast_join_vnigrp(vxlan, cfg);
> > +	if (cfg->flags & VXLAN_F_VNIFILTER) {
> > +		ret = vxlan_multicast_join_vnigrp(vxlan, cfg);
> > +		if (ret && vxlan_addr_multicast(&cfg->remote_ip) &&
> > +		    !vxlan_group_used(vn, vxlan, 0, NULL, 0))
> > +			vxlan_igmp_leave(vxlan, &cfg->remote_ip,
> > +					 cfg->remote_ifindex);
> > +	}  
> 
> [Severity: Medium]
> This new leave runs for both callers of vxlan_multicast_join(), so it
> also runs from vxlan_changelink(). In that path, can it leave a running
> device with no membership for its default group?

Looks legit, please fix
-- 
pw-bot: cr
