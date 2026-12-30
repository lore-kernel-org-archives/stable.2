Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663267;
	b=hush+RKjU8YUtITleqG4kOGetRY3ety55ATQqWaxh/8NHHUUXqcCG9vgz7E9dK/pMV47
	 tjluqRk6Uw5jWyLNuswkKerj/6TkDgp43FagLs4FbXrN1mYDNygSZb8Uvgwvwkpgp18zp
	 WmjoqT1RkH9zGFq/P8olA4C4kRmedTxMH14Nz+DIeFF9uchZasD+nM+1JINij8Wv8DkmW
	 tH40IDsowoxQe9FHQm8hIwRAm6GhzhrgppKAxZaioTHApzVSTDCNtwAKkyljaVD+b7XWo
	 AZU/ArZ+o3Vl2aVpqh/kjWvul+LZsKS39Yk8SbTKxfsLtSopTYTULP4J4LVg4hT2iZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663267;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y6VwuffeyzM1eDnFdQ1ex+x9v199QM+Vz3eNPyFG3gk=;
	b=jh86hmd01ZY2OOrG9pKC85Pwhq0quBPwKe4zzBVGzw5SDz3v9t8S7N5+w6qJpcDjYeNX
	 I+D9qKHlYdX1b4k6Q9JAtehs7jeBX4V1q3fPY8DwDxnthS0HOtr4L/6GdmGZDDqRwftYI
	 k1slohDA5sGimjf4iY2/zJ5UcFSkfSeLgOJ7Zu+GIDKODgySV0ZVvGd6WvIeVWYVQqaMN
	 pCa1pqPH42fBh0IrUYRArijTV1LnHMdLsv2p8es3EI9vWlhTwftnakL1OdTI7A9YwqZDh
	 MDDs4PY4LRRDfdCyOA3wKNeNJm72mA35Ofz5ScVuDyvirvgzygUSGJco8WjoId8Myxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqYPljF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7A6606A31F;
	Wed, 30 Dec 2026 20:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwqYPljF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E822F1F000DA;
	Wed, 30 Dec 2026 20:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663267;
	bh=Y6VwuffeyzM1eDnFdQ1ex+x9v199QM+Vz3eNPyFG3gk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LwqYPljFJEtQb26/y9o5w63R+BIo4MnE6gF4KOSra9f+UdPAlVG48xobQV9EeRu02
	 6oXj/0zts/i+XJo2r4DCSMr7VR80GMtCVYhP53fPkjXBvODoAFoaiDRcq6ZAj6c/PG
	 qdAp4BT+9rSx9/WyxwfhFT/xLRe3uX4cHVXioBYfO0rkqPpHTSPEWB6OFQMfqK7T/D
	 BcUfZtVHpRuOLyt286QlrVdXea6VFG+uH/TO2d4ff0NLSXS18oL7qjaVgqVqGrvzbg
	 m/IhaqluWLH2q5oT1b7kmr97289xiCHZFiEB6AUPCcEEzNFHC6a1khvNicZgpyo3gj
	 Iz4ZfjalnKLAQ==
Date: Wed, 30 Dec 2026 12:41:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Minxi Hou <houminxi@gmail.com>
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org,
 horms@kernel.org, i.maximets@ovn.org, i.maximets@redhat.com,
 jesse@nicira.com, jhs@mojatatu.com, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
Subject: Re: [PATCH net v9 2/4] net: openvswitch: do not record user
 features when the change fails
Message-ID: <20261230124106.5f013ed0@kernel.org>
In-Reply-To: <20261224065246.3615325-3-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
	<20261224065246.3615325-3-houminxi@gmail.com>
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

On Thu, 24 Dec 2026 01:52:44 -0500 Minxi Hou wrote:
> Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/

I don't think the exchange here warrants adding Reported by and Link
tags to the patch, it's a distraction.
