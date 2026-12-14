Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277879;
	b=Bf9hQLSh8ElJqgsFeh9N6JIlO7GHvQgHmbsGtS5FjHyB3EYUvwFv/tFPLLwdyh0/CVvJ
	 wMSo2D5OG8KMLirZzAaUvYUA9j2m/qj08OPLRWcE3ETIZRD/E6mJrlj5ENMXtdaha0HYF
	 fSkMrjLOufsquYmgpm1/EQy5UzoNL/Kb1oHPzjSgOmXn3Xs4+lZh8xO/XuHTo2flDx5Gs
	 JluBqE/Y7GZNNWQNAsLvwyxf5QVWs5g0hk1meP2Q/yZqNs1HsXl7zdVASgdMYjRuK3Ne3
	 GCUX2iW9dt+57Nb9lgbCwh+kVnTTuznZ8OhTqLkrILUagimMQZVEIcZIiYs+o8Wr1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277879;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=6hxXgdNmHOcWOUPbfe81buBQedgugzNFr/SynDJPOVg=;
	b=n8K5pyV4hqITRCy2/H4liYremIS4ppe8js1saY2OCHNfXKJBQrT4vTUAEjxIMAxsFW3+
	 VdEIaDepZxgeohkZdXHq5HfUIarN31OVzO3225mntLioZ7P4/zNMnzdfM4CH+8LcCpaxw
	 ZhNlZq2QjVpJlU22cHnj9IL+627Da7yV9WpGLvrxcUQ1ZsuEoHe7Jp7IRHOP/DjTCgvSU
	 hZ7C+rAyobSC8hh18757BevucNn1TNVdYR8uFBJFCNFYvNEOKvdpEXJ9d4FGEnDnCXKfF
	 1U1OVPzfpRJt7RQ0PrfkLbSc8C/eEBaBFSFjsaG97CB0na7fxMBul8A96ZlrWdQG6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dWHymznk;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B17606A31D;
	Mon, 14 Dec 2026 19:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dWHymznk
Received: from omf11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2C436120326;
	Mon, 14 Dec 2026 19:51:10 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf11.hostedemail.com (Postfix) with ESMTPA id 91EEB20029;
	Mon, 14 Dec 2026 19:51:05 +0000 (UTC)
Date: Mon, 14 Dec 2026 14:51:04 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>,
 <stable@vger.kernel.org>, Junfeng Guo <junfeng.guo@intel.com>, Simon Horman
 <horms@kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek
 Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, Clark Williams
 <clrkwllms@kernel.org>, Dave Ertman <david.m.ertman@intel.com>, Mateusz
 Palczewski <mateusz.palczewski@intel.com>, Leon Romanovsky
 <leon@kernel.org>, "Rafal Rogalski" <rafalx.rogalski@intel.com>, Shiraz
 Saleem <shiraz.saleem@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, <intel-wired-lan@lists.osuosl.org>
Subject: Re: [PATCH net] ice: fix HSYMM register out-of-bounds in symmetric
 RSS XOR
Message-ID: <20261214145104.2dfa313a@gandalf.local.home>
In-Reply-To: <f33fc080-712e-4f1c-8838-84935ce35d77@intel.com>
References: <20261214145324.2823469-1-poros@redhat.com>
	<f33fc080-712e-4f1c-8838-84935ce35d77@intel.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 91EEB20029
X-Stat-Signature: p9h8uwngjrkra1ui5xydn1dd99iygppn
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19bkWcxwzbE1IzmmWZ2FtBsaZLXcU7XIaM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=6hxXgdNmHOcWOUPbfe81buBQedgugzNFr/SynDJPOVg=; b=dWHymznkQPZAQjb8BG/EGiE1oH4xPxiwFNXstpDtCr+vZAwnG1hBF2s02lwqieok2Hiz3vVMFNhRqJZE0lwyuHYq1Dcb9vqa7YbzYdzx7mb+DK0Y0JImIWdPlQ7DXZfTMwozKf6u/VKOrq3e/EeSjwUiacOBsBY4FlNd44M1kG4=
X-HE-Tag: 1797277865-670230
X-HE-Meta: U2FsdGVkX1/+/lIbFuM3AkTyQIvl2yCA11PXi1WgAQ0fhhckzecQ6IvzBSkP0ZhiLf6ZcJWZnwr9p1QdV93ig7N9WApz8WEfszwObLKTnxuAgXJLQvUyoukGxQrGg0tjGmT5o3sVwxHhX20k9EaR4iqDFABUBxN9wrtBb3+I6GNsgUI3JJMI1S+PxJcHCCPzWJcLWjpo6zQpJpsZxegmw6r/0VqtJB3fyAQTtjm5yAlMJW39ikKe2hoII6g/PEP4/Lqg4GWjycUZSOyBPmZOXKsL+yqszvmlWP+NALNMHsd1ndMW+Uc9TFZwnTF7B8j8CYKHdV8fohNM9JUqZOk4uIhTD0/FGIT6

On Mon, 14 Dec 2026 15:53:00 +0100
Alexander Lobakin <aleksander.lobakin@intel.com> wrote:

> > Found by an AI-assisted review of the ice symmetric RSS path, verified on
> > E810 hardware through the complete VF virtchnl chain.
> > 
> > Fixes: 12ed3e5a03a8 ("ice: add flow parsing for GTP and new protocol field support")  
> 
> Cc: stable here with # 6.19+?

I don't think we add stable tags with a versions anymore (like the above "# 6.19+").
The Fixes tag takes care of that. When there's both a Cc: stable and a
Fixes tag, it means to backport to all stable kernels that have that commit
in it.

-- Steve
