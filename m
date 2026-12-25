Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165697;
	b=tFxLXl9oEjf5nVRVFKnNBJ4L4cmy3B8+/Nwi02xmN8nejUq3wNiOqChBQ+39wkrBKci4
	 x29V+M4JBmIktX4xGsCllaXmFGmmIG/AhtaHkB4ELcRn6v/jrTLSv78MDy+ge1Muq7iR+
	 Sw79l3Tutb7Nhj3oa6b9jxO0cnK3ExVIUL5BcCGMjVG+MTPqoLYQf9asFa0eb23gVIp8I
	 7r0TA0ubU0Z9DYtAmDI3Jbg7sSDWslazNPUfL9XXecAPw2MUGANR6uXRLpB3qAIL1M2On
	 nGY063ZHdorEDDdV2m7PpAD+1f6LAs/5p2ycpQiyAuxnT/LQd2Ogc/ovmswsHmVzxCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165697;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ipEFaqp8+OfnMcUwGZhTzGjMMrkK/gPe+ZJMiUdmx/M=;
	b=UA5ptRJ/ZC/YKToQF1ZcmURwRK2zoy3mDxyz/Z8aXYlUYCa+B3nxFNU2l+V0fa5XF/a0
	 7ezoBQQAgjqwydw+9cmJPO2t08Z39QSjYZdKXBmuWlqv8z747sQA5tBtwKaTKJLPLn91t
	 BuwKMuWW5LQPYqVAX6iCZetnvlc33DKPwpomJ6Q0memwtvIvX4bf3pZqo6ytB/Pgv4K6S
	 szFnGKH7G0WOz8GyhxWHn4vFBgfsL9S9VLGlK6HCH82p47/QR9H+UmvIEjLq3UBaa3v6j
	 QZzAxZN3Rt8HV8vetDlwHgWKpPDcsiF1FOCZ6IqSVNHbNMDWvBm32h1pZFvgGt2N14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KaYkU6uv;
	arc=none smtp.remote-ip=95.215.58.102
Received: from out-102.mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE63606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KaYkU6uv
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fbTZozX2she3xAGPlluAzU5uL3IwH5JwuLR3qtkI/Dc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165694; v=1; x=1798770494;
 b=KaYkU6uvjCpsiXaJuOTyfWifzfSznwhyDb+F0VH+Ux7GUVEI3NDx1XyndAvrG4/OzPC2N8Cg
 f+fFhD70/lHwcatD/LFZkUy4ewvtGn9eJsoG8eG+/V1KAPjV7F0ZrYxPsaaCA8zYgtBcx0gdWJo
 Caaa8Hgw/y9BK5Jkq//AlnnA=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a84e41471de603d6;
	Fri, 25 Dec 2026 02:28:13 +0000
X-Mizu-Trace-ID: a84e41471de603d6
X-Migadu-Flow: FLOW_OUT
Message-ID: <e665cd56-11e4-4f52-9b3c-33f5f95ffbab@linux.dev>
Date: Fri, 25 Dec 2026 10:28:05 +0800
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
Subject: Re: [PATCH net v2] net: initialize ICMP error queue opt_stats
To: Weiming Shi <bestswngs@gmail.com>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A . R . Silva" <gustavoars@kernel.org>
Cc: netdev@vger.kernel.org, linux-hardening@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+beaa1ed2d7aaec16@bugs.sh, Ido Schimmel <idosch@idosch.org>,
 Hangbin Liu <hangbin.liu@linux.dev>, Xiang Mei <xmei5@asu.edu>,
 stable@vger.kernel.org
References: <20261222190014.1231546-2-bestswngs@gmail.com>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261222190014.1231546-2-bestswngs@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 3:00 AM, Weiming Shi wrote:
> ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
> building its error queue entry.  skb_clone() preserves the complete control
> buffer, while the IP receive paths initialize only the portion aliased by
> sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
> port, but leave the final byte containing opt_stats and unused untouched.
> A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
> forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
> from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
> its linear head.
> 
> Use memset_after(serr, 0, header) in both functions to zero everything
> after the saved IP control-buffer header, and drop the now-redundant
> zeroing of ee_pad and ee_data.
> 
>   usercopy: Kernel memory exposure attempt detected from SLUB object
>             'skbuff_small_head' (offset 72, size 59964)!
>   kernel BUG at mm/usercopy.c:102!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: usercopy_abort (mm/usercopy.c:102)
>   Call Trace:
>    __check_heap_object (mm/slub.c:8146)
>    __check_object_size (mm/usercopy.c:258)
>    put_cmsg (net/core/scm.c:276)
>    __sock_recv_timestamp (net/socket.c:1061)
>    ip_recv_error (net/ipv4/ip_sockglue.c:550)
>    udp_recvmsg (net/ipv4/udp.c:2034)
>    inet_recvmsg (net/ipv4/af_inet.c:896)
>    sock_recvmsg (net/socket.c:1159)
>    ____sys_recvmsg (net/socket.c:2918)
>    ___sys_recvmsg (net/socket.c:2961)
>    __sys_recvmsg (net/socket.c:2993)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:94)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
>   Kernel panic - not syncing: Fatal exception
> 
> With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched kernel
> on its first packet.  With runtime usercopy checks disabled and KASAN left
> in report mode, the same recvmsg() returned 59,964 control-message data
> bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 bytes
> differed from the prefilled userspace marker, including 6,288 nonzero
> bytes.  The patched build completed 2,000 packets under both configurations
> without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report.
> Networking selftests were not run.
> 
> Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
> Cc: stable@vger.kernel.org
> Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
> Suggested-by: Ido Schimmel <idosch@idosch.org>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

