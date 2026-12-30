Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663307;
	b=3ylt63KyDetalqOqEn6dGFCU61CUZKB46pKdXWGie67BWAZGnzx7ftPmusDTIlEnyj/f
	 KrxxxBR9a5hQZd+ub0CEwfz3/4/3hpQ1foiWPVn6rEeAH6tGdpzGGLL8ydc0gM16KBAln
	 g9xpEXJ3Au7ynniAr5Src0KqtfwWIbI4VgKCgJxFEvB5tRT6xcGc+tbCGwOCxBs43+sFd
	 SbI5MiEwwMEHzNqbXk6XADiSuBDlvItL7XqzQ+930gqjds6TjWTOqEKx2AeEiUTuQzcbD
	 QkNr0utJ1n7qqxjyZJkXHbyaJJOqvRVsJFA+Yu1lffURHZlMn1zSxZvn8hOr7ZFx/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sjQmbdGR0Hj2xElYohUTlCVoBQHjzP2kvcTpvk9/xZs=;
	b=3AjSG6sj9M3M1p1fNvKKoBnA7W8smNd6zgvlgjCpVdDYV2CWAipYOT+NtiJoVWNSxSvD
	 vKCt/9V6rlZpDPR9TTqFyN141IZmbkzSa8s1olwWOxcTnF5OdAPEtuRq5nD8DoXTnDmDm
	 FPVBscxkq+MH6GgEuslRUB7WwOTKQ7MYuSPfdy9vkVBHpyZspxgzMFINTv6iq6QLfqcp6
	 LuXvpQUoScDFoxMyyn1HrvHYrEZH+BlpdzVjESoJw0DpdKuHjCerDDZaKB4O0xmaNB+k9
	 GJNZgRrJhZdRxzRoRdYEDqQ/tjP5S0YGQSa/5yiY5cwuPY1l3CoREQ97LWxuIpRKTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BFj/X86S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF0E606A31F;
	Wed, 30 Dec 2026 20:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFj/X86S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056961F000DC;
	Wed, 30 Dec 2026 20:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663306;
	bh=sjQmbdGR0Hj2xElYohUTlCVoBQHjzP2kvcTpvk9/xZs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BFj/X86SalBs46EhVETqEILhrvzgAyv4TPTayfdJCqwV7BJYWNDvLhE7+oYPsU9xN
	 2NDIBFxiPKVRY4kohvReBUgavrz4eYoM2VK9Z42LYY8WVgHbehubR+is9ZDpOWb+RQ
	 I/f10GHZQuAiDgfV4eUWLFvaGPCBJJbnNC261wgYlyJM5o9IE01mUyL9E4qt1bnj5P
	 hxE0T1fHREkKcy3BujlJprxcBFaj+pT7wcEZRPvGp5FNZuAQ2ALbYJ6umKqx5n3q3g
	 YEpvxma/hrOHX/hZkkmO3A/rtRF62pWWFg6fwBx0SpXzyozPzLxi/0KbD4qEYvKK1/
	 4ZE3FSW32yaXw==
Date: Wed, 30 Dec 2026 12:41:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Minxi Hou <houminxi@gmail.com>
Cc: netdev@vger.kernel.org, aconole@ovn.org, davem@davemloft.net,
 dev@openvswitch.org, echaudron@ovn.org, edumazet@kernel.org,
 horms@kernel.org, i.maximets@ovn.org, i.maximets@redhat.com,
 jesse@nicira.com, jhs@mojatatu.com, linux-kselftest@vger.kernel.org,
 matttbe@kernel.org, pabeni@redhat.com, paulb@nvidia.com, shuah@kernel.org,
 stable@vger.kernel.org, tgraf@suug.ch, willemb@google.com,
 zoltan.kiss@citrix.com
Subject: Re: [PATCH net v9 4/4] selftests/net/openvswitch: check that a
 failed set keeps the features
Message-ID: <20261230124145.2c92a3b0@kernel.org>
In-Reply-To: <20261224065246.3615325-5-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
	<20261224065246.3615325-5-houminxi@gmail.com>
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

On Thu, 24 Dec 2026 01:52:46 -0500 Minxi Hou wrote:
>  .../testing/selftests/net/openvswitch/config  |   3 +
>  .../selftests/net/openvswitch/openvswitch.sh  | 497 ++++++++++++++++--
>  .../selftests/net/openvswitch/ovs-dpctl.py    |  67 +++

This test keeps growing and looks rather unreadable.
Did someone specifically ask for a selftest?
Maybe it's time to give up and push just a the fixes.
