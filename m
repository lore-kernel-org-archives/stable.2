Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303667;
	b=OZbfMLvYMzd+FDmNZceBpLW7ByN3HvoRR/9gu4cozVVaT+KoPvNwfMvkol0UGkRuR+pU
	 dvRRJG1XSTO/rZ8UznSqqn8fJAJ5UUV9AZKU2PBmtAsPRsKXJspu4EHsyl3Ik4gelZHhR
	 uPVdZRvIS4MGKXh0g4aENOJV1nufsE4cd084pv086wg6xaEFzGD+kQ5X4SyT5CxD9Msuz
	 RSp6DvtPGTgnkFpom+ucwJPjzYzSZyw0qw4Z4aSbLbN5M8C1U2VuRu1v/b5qzcynEdobW
	 Momq38FYeA6Ay+yF3NxKDuOjxkKQJS6/AnzNEtQx5v131iehpgvnn5Himc9kgCCK4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303667;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HePh8Ib5/T6f9m4S6heW9vGI6NMDBx+s56YS0Yw10FI=;
	b=gBqViKXp05bySB835I+no25MUtZE7xgR3rpdS7wz6up7zKX/4i65kcTIqik9QmlrOIvt
	 1fpzs68dbkv9XPVXSh0RBZ+d+mjYgX29JBu8iCy6qeU79fDa9Rw9yIpsyWCLZmV6fiwHv
	 Wa8ZQHyPjul/3Op978c43y58z3fqi2gvKob4HCyExCaKHIZwi8zdQyB0Vecfb1gmYH/k7
	 F2CkOwGUILPMU4zqvah/pgC6F9KmrUw4CpR6X+gYOEY7YbNZAtMDZKUIrd4nzX8Ncghse
	 gFCOC9UywGU3ZAfXxVcL55uA/UlgWCgTsIqXO9m8Y/OJMm5OOAH0gyzT/LNTzR2f7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNLHrg0k;
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436D1606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 03:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 436D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MNLHrg0k
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WR5/mfYv2Mjh9kQ8MfxGennqSn8vHZ8zbZwCKLb4foI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303664; v=1; x=1797908464;
 b=MNLHrg0koA8KmZEi3synatydHEIg8n5OGNtqd/f7lrYdue3ccuc6BSrALGbP/x5GJANxC4tK
 +6qagNjkg1Rqa4oyj+HYz9Q3otjKe3FOTkW8VofZe3TLJIlDFEx4SK8dgkzQWBUZsYR37XMJgHJ
 MCtBnm0cIW16ZU7sB0OI/D/8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98adb9f5047d0c37;
	Tue, 15 Dec 2026 03:01:04 +0000
X-Mizu-Trace-ID: 98adb9f5047d0c37
X-Migadu-Flow: FLOW_OUT
Message-ID: <fb457f62-c8c9-40a5-83bf-ad315d67eafe@linux.dev>
Date: Tue, 15 Dec 2026 11:00:51 +0800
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
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in
 tcp_rcv_state_process()
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S . Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261214062028.1840087-1-xuanqiang.luo@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/14/26 2:20 PM, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> past it.
> 
> tcp_rcv_state_process() currently only ignores segments with
> !before(seq, tp->rcv_nxt) in these states and falls through to the
> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> 
>   after(end_seq - th->fin, tp->rcv_nxt)
> 
> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
> tcp_data_queue() then treats it as a partial overlap, queues it after
> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> 
> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
> non-zero after EOF and causing __tcp_close() to see unread data and send
> an RST (LINUX_MIB_TCPABORTONCLOSE).
> 
> Per RFC 9293 section 3.10.7.4, also ignore segments with
> after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> (seq < tp->rcv_nxt and end_seq <= tp->rcv_nxt, such as retransmitted
> FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK and
> an immediate ACK.
> 
> Note that overlapping segments carrying new payload past tp->rcv_nxt in
> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> seq >= tp->rcv_nxt segments.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> Changes:
> v2:
>   - Keep the fallthrough to TCP_FIN_WAIT1/TCP_FIN_WAIT2 instead of
>     duplicating tcp_data_queue(), and update the commit message
>     accordingly. (Suggested by Jiayuan Chen.)
> 
> v1: https://lore.kernel.org/all/20261208085242.826100-1-xuanqiang.luo@linux.dev/
> 
> This issue was flagged by Sashiko as a pre-existing bug when reviewing
> an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
> https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/
> 
> Reproduced on an unmodified kernel and verified fixed with the packetdrill
> selftest in patch 2.
> 
>  net/ipv4/tcp_input.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index 61f42203dd29..deaab2efb6be 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>  	case TCP_CLOSE_WAIT:
>  	case TCP_CLOSING:
>  	case TCP_LAST_ACK:
> -		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
> +		/* A FIN has already been received; ignore segments at or
> +		 * extending past tp->rcv_nxt.
> +		 */
> +		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
> +		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
>  			/* If a subflow has been reset, the packet should not
>  			 * continue to be processed, drop the packet.
>  			 */
> 
> base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570

