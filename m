Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970168;
	b=tIHcbx8jDGry4Tqz2jnDpZVQjCti4nTqs3NHXzgLUVPqRzdAfbga7uW6NJokBma/AAhi
	 KXeCRrIZwGGQhnBTTgYA1/ldQjT1yeohJq9knnDmUxt7LAkFLZTDRN4iSq8FKNJ6N/qq8
	 SsNPDybGQKu4b2R3Q5kZjIsT6RdLwpe0CbFC8BUj/G8dMOWPoHD+KI14LyLLmHaABpq1+
	 Twcagu6/+d8CZVB9cHESRXrDLLoMK32jKRft1wTpRUg2wzGTQpLZjJ5LfydxF66LOdz3c
	 VE8EAfbTwUQhFjWB2ORTS0Q98Xzcm3nfqN1P7F1Bi8m9wo0ws90o7USftQO8srHF4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970168;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eJYAdq7yhfqf/GbnKHl+Gl6oazhKa4SOTnplV7Q3NYc=;
	b=P996XipaPDcW4SD/sBLwIi21q8aUUblfSXYALk5/YpFP77kZYd6ZVqdfnonaN7Nbbq9d
	 AvsGFrmxDI0dum40GF0fdOy3HvTnfkbL9ZvyQgtIFQrfW+ChH5HF2qR7x531FaBVrLqWV
	 K8/UXPZySp/QnrluO9JnZqoy40ceK8DYg3rx7m+r0hyjGo1tfdhTn9Lul6nVvdY0T0Cxp
	 LXbsBgLpaoXSJp6g/Z0C7nU9KQJNtjTcu6XS29QMoAgiR1hVWP5xaQHYy8V9p2ROmqqIj
	 8yJeZ/jVUdrsNpLOlxU0SWBppVlZokw61bgMzjtbjlpVU/YdAzCAaFS2qU3rllfMzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n3bSZF9C;
	arc=none smtp.remote-ip=91.218.175.203
Received: from mta0.migadu.com (out-203.mta0.migadu.com [91.218.175.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E741160A2600
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E741160A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n3bSZF9C
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6ZhLGU5fgrIxZY9MxlWv8GhwBo+fHufLJ+2j6ZMjBcg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970164; v=1; x=1797574964;
 b=n3bSZF9CkOBEEqMMEW5lIi3wYE4o/EOwX3Gke9QUe4U2gXl/UqnRrwjBfzXZ6iwCQrPHNtYU
 T+5aHIq3wFZ2QedkbaRYsIH6zt6Thxz8WIWbX6OW/aIOPICW+LhlpExkKe5W9jTVF4jH/XO9Cia
 6X6wNLJP2+MsQjQKBEQtc0NU=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c65ccfa0b63b726;
	Fri, 11 Dec 2026 06:22:44 +0000
X-Mizu-Trace-ID: 9c65ccfa0b63b726
X-Migadu-Flow: FLOW_OUT
Message-ID: <2d554dd0-46fe-41df-9fa2-44fdbbab4562@linux.dev>
Date: Fri, 11 Dec 2026 15:22:31 +0900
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
Subject: Re: [PATCH net v1 1/2] tcp: do not queue post-FIN segments in
 tcp_rcv_state_process()
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, "David S . Miller"
 <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
 netdev@vger.kernel.org
References: <20261208085242.826100-1-xuanqiang.luo@linux.dev>
 <2efc76f8-ebd0-477a-a144-b8f4ed0013f8@linux.dev>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <2efc76f8-ebd0-477a-a144-b8f4ed0013f8@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026/12/11 at 12:24 Jiayuan Chen wrote:
> 
> 
> On 12/8/26 4:52 PM, Xuanqiang Luo wrote:
>> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>>
>> In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already been
>> received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
>> past it.
>>
>> tcp_rcv_state_process() currently only ignores segments with
>> !before(seq, tp->rcv_nxt) in these states and falls through to the
>> TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
>>
>>    after(end_seq - th->fin, tp->rcv_nxt)
>>
>> An overlapping segment with seq < tp->rcv_nxt whose payload ends at
>> tp->rcv_nxt and carries FIN (e.g. seq == tp->rcv_nxt - 1, 1 byte of
>> payload and FIN, so end_seq == tp->rcv_nxt + 1) bypasses both checks.
>> tcp_data_queue() then treats it as a partial overlap, queues it after
>> the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
>>
>> Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq()
>> non-zero after EOF and causing __tcp_close() to see unread data and send
>> an RST (LINUX_MIB_TCPABORTONCLOSE).
>>
>> Per RFC 9293 section 3.10.7.4, also ignore segments with
>> after(end_seq, tp->rcv_nxt) in these states. Call tcp_data_queue()
>> directly when seq < tp->rcv_nxt && end_seq <= tp->rcv_nxt so pure
>> retransmissions (such as retransmitted FINs) still trigger D-SACK and an
>> immediate ACK, without falling through to TCP_FIN_WAIT1/TCP_FIN_WAIT2
>> (where subtracting th->fin is still needed for the peer's initial FIN).
>>
>> Note that overlapping segments carrying new payload past tp->rcv_nxt in
>> these three states previously fell through to the TCP_FIN_WAIT1/2 reset
>> path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
>> seq >= tp->rcv_nxt segments.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
>> Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557a5260
>> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>> ---
>> This issue was flagged by Sashiko as a pre-existing bug when reviewing
>> an earlier posting ("tcp: avoid a stack canary in tcp_rcv_established()"):
>> https://lore.kernel.org/netdev/20261124130631.1886963-6-xuanqiang.luo@linux.dev/
>>
>> Reproduced on an unmodified kernel and verified fixed with the packetdrill
>> selftest in patch 2.
>>
>>   net/ipv4/tcp_input.c | 10 ++++++++--
>>   1 file changed, 8 insertions(+), 2 deletions(-)
>>
>> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
>> index 50c0da17923e..5215d99a5e54 100644
>> --- a/net/ipv4/tcp_input.c
>> +++ b/net/ipv4/tcp_input.c
>> @@ -7485,7 +7485,11 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>>   	case TCP_CLOSE_WAIT:
>>   	case TCP_CLOSING:
>>   	case TCP_LAST_ACK:
>> -		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt)) {
>> +		/* A FIN has already been received; ignore segments at or
>> +		 * extending past tp->rcv_nxt.
>> +		 */
>> +		if (!before(TCP_SKB_CB(skb)->seq, tp->rcv_nxt) ||
>> +		    after(TCP_SKB_CB(skb)->end_seq, tp->rcv_nxt)) {
>>   			/* If a subflow has been reset, the packet should not
>>   			 * continue to be processed, drop the packet.
>>   			 */
>> @@ -7493,7 +7497,9 @@ tcp_rcv_state_process(struct sock *sk, struct sk_buff *skb)
>>   				goto discard;
>>   			break;
>>   		}
>> -		fallthrough;
>> +		tcp_data_queue(sk, skb);
>> +		queued = 1;
>> +		break;
> 
> I think this hunk is redundant.
> 
> With the new condition, a segment that gets here must have
> seq < rcv_nxt && end_seq <= rcv_nxt, so in TCP_FIN_WAIT1/TCP_FIN_WAIT2
> 
> 	  after(TCP_SKB_CB(skb)->end_seq - th->fin, tp->rcv_nxt)
> 
> is always false, and it ends up in tcp_data_queue() anyway.
> 
> So we can keep the fallthrough, right?

Good point. Keeping the fallthrough avoids duplicating tcp_data_queue().

I will update this in v2, thanks!
