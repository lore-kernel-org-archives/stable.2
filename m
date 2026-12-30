Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621779;
	b=kAOpqr3pzcwWEtPevEpFMajJz3N6MtKmPOvOBgCg194WmHQkwffiJtpWCAeTTMoaO3Re
	 Jj+jPjBheyZhutpQb+8ecBtQWXiVoT0ucbo9ioUQk/+uqnuT1fs0AXKhX3hMRdrn5ZBiF
	 BfzUEgQ8zDMcJ/trT9IosrKBCZ596tmiCoOPsmWJk6xeMknqTV2s9Pyfo20mqPT1D1VOd
	 J9RDzwV3k8NVM5Eu6ZhafPnjpqnJMHlpWJ0f19/krHgXp2VVfne+ApUUo6xj5kRmmG0ON
	 xjkB8cDoQAXAomVTAY3tKPREGKD6Rqr2hU8GuoJDWfc29n2x9/U6GO1wBz0fJhDEu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621779;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8vLuLRYgptbdYxt9W9r+rdTzK23JoCzbDzGLu/hl/B0=;
	b=u+/P5FjrB1zhe/rBh89BYyw8Os8WLEFG6KQM0+aMrwcohJUOXbSk3W0sJITacNYrd5sO
	 ZxKDhcVao//xnGCwtUCISGPxzdBb+6JGLz+aTCyrvZRlL8oRMRjDFmgvb8+MJ6wtoKDPY
	 irj+wrAvAXvKmdCECdWs0DZeQeEtM/7WgcMiawoEdw5bG1b9ndwfMDQQ412e2Yyl4xzcF
	 zhRrKSiZ4tvBqU3bbxPZDCyrBCfRihwRiXw2IyPVWTBzLAj9IaWEM1qtaT0eREFvGVRON
	 ++x36B8jEud7w6nrbOxQx+25Zvbu89O4VcwhiEa5CHB8eGfU8DDLMHj5yikI2OxjMYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UH0Z0GcN;
	arc=none smtp.remote-ip=95.215.58.28
Received: from out-28.mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48AB606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UH0Z0GcN
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IMe9c/CypjTlyiucH7Frb5Gl3NSK9+qzNo9cFzOAMUE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798621775; v=1; x=1799226575;
 b=UH0Z0GcNriiKqAq+nn7OrjzE8V3ya3ATKmD2qL5pHqBmga5zlvo50RFyvy24GtlT5qVUbdn6
 JYQ9SombpSDGGFP8crLarsJoxwCYIDuISDsDFdjanM9jZ1Zwn2tvAVRn6UWMrHAVSp4qqLutdPn
 J0ynVuaw73DvIW38O0fjXuSg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ea87c39772f475a;
	Wed, 30 Dec 2026 09:09:35 +0000
X-Mizu-Trace-ID: 2ea87c39772f475a
X-Migadu-Flow: FLOW_OUT
Message-ID: <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
Date: Wed, 30 Dec 2026 17:09:27 +0800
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
Subject: Re: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
To: james@jamessawyer.co.uk, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 James Carlson <carlsonj@workingcode.com>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/29 22:43, James Sawyer via B4 Relay wrote:
> Patch 1 fixes a kernel panic when a multilink fragment arrives in an outer
> packet that was reassembled by IP defragmentation. Patch 2 fixes a
> use-after-free that Sashiko found while reviewing v1.
>
> Tested on v7.4 with KASAN, using network namespaces in one VM. Fragment
> list support was turned off on the outgoing veth device, because veth has
> it and physical NICs generally do not. PPTP and L2TPv3 use the same
> receive path but were not tested.
>
> The PPP peer can trigger both bugs. The reproducers are available to
> maintainers on request.
>
> ---
> Changes in v2:
> - Patch 1: move the check after the test for old sequence numbers, and
>    skip frames that hold a complete packet (Sashiko).
> - Patch 1: unclone or linearize, not both, and unclone only first
>    fragments (Sashiko).
> - Patch 2: new, for a use-after-free that was there before (Sashiko).
> - Link to v1: https://patch.msgid.link/20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk
>
> ---
> James Sawyer (2):
>        ppp: do not overwrite the frag_list of multilink fragments
>        ppp: fix use-after-free of the multilink queue head
>
>   drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)

I don't think PPP Multilink has any active Linux users these days, as it 
was designed for slow serial links, not for modern networks.

Given that it's outdated, unmaintained, and flawed, I'll consider 
removing it sometime later.

