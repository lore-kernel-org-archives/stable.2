Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191143;
	b=RLpOwHa5RYVVr+Rs+waFjAMKYvANlEwqhXtxqDMDy4rRLSzEkeFyJT4gkyfQN+7rQIay
	 EI3rZ+btUtoHLDoQ0wTrRHFi0nSH0cp+co8NhY5hjPHyo+lEtWeHbO2LmVV0C4BIYm7hV
	 vHwpAwR4Tl8Shb/mVw6ZM5/PXHIqcbbvAKPf7Pi0lUtZxoOttRhrYdfft+LBXVEIzY0E2
	 dSczFoEzA0KedEPxEp+vuRKXrqtcn2DE22plVOI/lpto8XKu1fZrd3VQYmz+RfWMo+I4g
	 NPpNqeHdHZIj40mxNosCsIOwgHez5o7QEK/sHF3kgENmcpbqgsFAzhcVaAXMY08+7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191143;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=w0ULAt1w1jkGziV/w43cQDOp+SAqJzaQFgYgFmXdhWE=;
	b=PZcuhQ99QoZjOy3hzQxVTL7qyqHm6K6sngVgHBEmNhC+bz600yWwoEjcKch366wLSfIJ
	 zPeQhWgwgXy27/o/ynnMVZIspfRzPpZorIqoG2UJ53zoELbh3VfTVuYSyYjznwWBNGMHi
	 ZEkzDxiX8swNW1TSeuQMcanFOzA8OqRHUv9MS55o93weaYMhQvEi2CJP3ysXpZqGAvPGq
	 4s+oA2ZjZBtHfTafSYJjtpep27wXDXDBuZljQ2Cht6bBjWxmCoJDU+GROK7kvnukCXaap
	 9EZdZ9uXxPnJSOSC7kSgejr+XyB4n/TAwbuJOUPgGi2u1z0rJVXFV7z9oj3ftAAivNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xF1TCPUO;
	arc=none smtp.remote-ip=91.218.175.47
Received: from out-47.mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF52B606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF52B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xF1TCPUO
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=TTkpQ4yr6gceACfvs8FiFuRu1K+6/WeHrJPlzU1BMzM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798191140; v=1; x=1798795940;
 b=xF1TCPUOc8zICFlkaQN1XkWnvZs5EnyoQHw3Q31cR941SaUJaEtYBc8sbWojEmPiXCMVwmXv
 /5IyJHlRhxK0YQiDMoGFvRb343KBnTDGJVN4YZmHQ50a5Vc3ycqkCRPimyjM2206HJasUfOj78v
 M/xdJ5F7rtPZyWPV++BC5AEs=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db3b03e61177b4f7;
	Fri, 25 Dec 2026 09:32:20 +0000
X-Mizu-Trace-ID: db3b03e61177b4f7
X-Migadu-Flow: FLOW_OUT
Message-ID: <8ea9d58c-5e01-46f6-99f8-d3c874fb6b71@linux.dev>
Date: Fri, 25 Dec 2026 17:32:12 +0800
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
Subject: Re: [PATCH 1/1] tcp_bbr: fix a connection stuck forever in PROBE_RTT
To: Tao Zou <zoutao@linux.alibaba.com>, netdev@vger.kernel.org
Cc: edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, stable@vger.kernel.org
References: <20261225062035.28489-1-zoutao@linux.alibaba.com>
 <20261225062035.28489-2-zoutao@linux.alibaba.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261225062035.28489-2-zoutao@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/25/26 2:20 PM, Tao Zou wrote:
> BBR leaves PROBE_RTT only once tcp_jiffies32 is past
> bbr->probe_rtt_done_stamp, a 32-bit value. The connection can stay
> idle for an arbitrary time after the stamp is recorded, and once the
> two are more than 2^31 jiffies apart (24.8 days with HZ=1000) the
> after() comparison reports on every check that the exit time has not
> arrived yet. The connection then stays in PROBE_RTT forever, with
> cwnd capped at 4 packets.

Not forever, after() becomes true again once the delta wraps past 2^32.

> 
> We have seen connections stuck this way for more than five weeks.
> 
> Store the stamp as a 64-bit jiffies value and compare it with
> get_jiffies_64(), since the time between recording and checking it is
> unbounded. On 64-bit builds sizeof(struct bbr) is unchanged.
> 
> Fixes: 0f8782ea1497 ("tcp_bbr: add BBR congestion control")
> Cc: stable@vger.kernel.org
> Tested: build only, arm64 defconfig with CONFIG_TCP_CONG_BBR=y.
> Signed-off-by: Tao Zou <zoutao@linux.alibaba.com>
> ---
>  net/ipv4/tcp_bbr.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/net/ipv4/tcp_bbr.c b/net/ipv4/tcp_bbr.c
> index ecf11be46f38..b1c76b9988a4 100644
> --- a/net/ipv4/tcp_bbr.c
> +++ b/net/ipv4/tcp_bbr.c
> @@ -90,7 +90,7 @@ enum bbr_mode {
>  struct bbr {
>  	u32	min_rtt_us;	        /* min RTT in min_rtt_win_sec window */
>  	u32	min_rtt_stamp;	        /* timestamp of min_rtt_us */
> -	u32	probe_rtt_done_stamp;   /* end time for BBR_PROBE_RTT mode */
> +	u64	probe_rtt_done_stamp;   /* jiffies64 end time for BBR_PROBE_RTT mode */



This is overkill.

Please see how PLB does it:
	/* Note that tcp_jiffies32 can wrap; we detect wraps by checking for
	 * cases where the max suspension end is before the actual suspension
	 * end. We clear pause_until to 0 to indicate there is no recent
	 * RTO event that constrains PLB rehashing.
	 */
	max_suspend = 2 * READ_ONCE(net->ipv4.sysctl_tcp_plb_suspend_rto_sec) * HZ;
	if (plb->pause_until &&
	    (!before(tcp_jiffies32, plb->pause_until) ||
	     before(tcp_jiffies32 + max_suspend, plb->pause_until)))
		plb->pause_until = 0;

It handles the wrap with one more before() check, can we do the same here and keep the stamp u32?


