Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284685;
	b=hq1p7Vuga928Qi9YG/T3YrVKCDUPHBSAjCv1o/QNM/QZa4ct9TYKFtIZHav7fTG9t85D
	 HGyDzSXwLmATZxcVtAPLPUehOgD/ivr7Uduh6eVuxDPwmm2ZUJX7catbSBNuP0x/Rl40f
	 OvSACFa2JaPUgTOIz8lEUCV0dcowE0onwn/Ane8HwWqBQbB3HrKHSatOeopgBR/Cor/zl
	 lHbNNSofhn33cVOkVRd20LJ3UmFerr5JFf9zVR5r/OJsX3xrYK37e902dUvReRxGwXtYF
	 bDD4xZ/nLcu0NtihE6pvP3jtLMKwFBxYx0dLLNW6W8jbu1FWDm0vUn2OdOtHo8TlwrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284685;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=0UzvqW/tMmtFM5hwINFIww/3qrY/MW3nUxutKmBvIwAwBru67IXCfn6KyaO/3xes+4+I
	 QZHKHZtIWpYi7PF8hBZp53FnGuf/rU7tkMT2Ps6f5AcXrfM79kCYM6HbQzT0sqxLjrGOZ
	 8ROKY13J6rMG658qzC2NUzfGZ/Jd1I44vT7VSAR1Kwpko0/A78BHP697sm6DaQpgIcLH3
	 x8h0S6iGBM/siNJOX5LNn0lrkWqCHtKkUgzPwudA9JLDwqca3bbIdqIaqGIx1QuDmfzBP
	 2yNiIrcskb408UEAHACS3ncJn7j5tojlrOP44WXdjVu9boytbIY8hET+GEm/luo436g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eldare.de;
	spf=pass smtp.mailfrom=eldare.de;
	dkim=pass header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=ml03W+2W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
Received: from mail-200160.simplelogin.co (mail-200160.simplelogin.co [176.119.200.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5F1606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A5F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eldare.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eldare.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=eldare.de header.i=@eldare.de header.a=rsa-sha256 header.s=dkim header.b=ml03W+2W
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796284683;
	cv=none; b=jMU0l0cDZl0YpMOyIsIZbxYsn3b0sPvoC9xbIQWiIbtl9eXRGjZV/V+I0LnQaWNIr4yCpO20FZQlVzyP3uLi/Q3MQUUBgp8n6AXThXbULLSbUqPls0ANYTMz4AxdwHHPkP10uhlGVNwak/UqcQYHWR+MDf2T3oZ+f7aVGRzRkIt//NtwwZcXvQhEMxsrgcRNj1XMVLYcfq8C8PLAluXf9742KZJCUQ47UE54R04VUNd1O5UrbXoLHHOVKnkGrz/0Onyf/VSf2uriijOamtGh2edsVZYmVGUc7sCifC8t97rEqt1vllsBlhPZYjO30cSP7lY3nIC8s6S7d8+SIigfiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796284683; c=relaxed/simple;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=dRSTWMfQ+2oS+rb5flzx20TRSCvBoqS89XTuvIuR5CDe7fFlHLezv0lc/+g8vfMKNOb8PHgx4rxp+MouQnZMnGDLFslc7GTJNMaNmHDir8FYFcAHrW3A2O3iVngo2WWLLlsuQiubLUgGydeu1rEFKdNTBQky7tcOVz4QiurlgLwHmBG2XTOC0TSVxjl4noI0c2XWlndNFjqjDFkIt1u9Vjra/ZMWqF8N3cfNY0UtzL9JMJabGnVSn739/DbSVZvTh2D3NvC1EsaMj81Xu6poYp8OYg1qctdD2oUIh+tiyHgZ6luzRk3TK3D1o57QIZckoZyBI3juTA2KqmrLhJbVHQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eldare.de; s=dkim;
	t=1796284683;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kwhsOuT8YXtCAxicSHqBqj2gM5nLhACY+P7XlBWInUY=;
	b=ml03W+2WrgKxxVHXLCkiFRCp4gZBb8YRfNCyOnya27eKsVtlCPqf/BRKzIAMDYKzDdoeGA
	S0fnRn/PzrMrtcWY4KuX8Pau+tgWl591n2tqPQqqC+c0kuQFGPDwZ9dx9Clmk7kiQuHXeB
	qXACgSsCeSEamVPrOYTRWohJ2XOXugE=
Date: Thu, 03 Dec 2026 07:57:55 +0000
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data to
 read
In-Reply-To: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: jrmmhm.kernel@eldare.de
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,"David S. Miller"
 <davem@davemloft.net>,Eric Dumazet <edumazet@kernel.org>,Jakub Kicinski
 <kuba@kernel.org>,Paolo Abeni <pabeni@redhat.com>,Willem de Bruijn
 <willemb@google.com>,Simon Horman <horms@kernel.org>,"Michael S. Tsirkin"
 <mst@redhat.com>,Alexei Starovoitov <ast@kernel.org>,Michal Luczaj
 <mhal@rbox.co>,linux-kernel@vger.kernel.org,virtualization@lists.linux.dev,netdev@vger.kernel.org,bpf@vger.kernel.org,Sashiko
 <sashiko-bot@kernel.org>,stable@vger.kernel.org
Message-ID: <179628468236.8.3720263822159590406.1829255724@eldare.de>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
 <aw_g9_8PNUl6BI8o@sgarzare-redhat>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1829255748
X-SimpleLogin-Want-Signing: yes

On Wed, Dec 02, 2026 at 10:15:32AM +0100, Stefano Garzarella wrote:
> IMO this can go after ---
>
> Anyway, if you are happy with that and net maintainers like it, I'm fine.

Thanks for the review. I am fine either way: I can send a v2 with the
discovery sentences below the ---, or they can be moved there when
applying, whatever the net maintainers prefer.

Jerome

