Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613163;
	b=XE8kwqM10oLYYeO+7AfFF6tESF5W2ZqGovMSRPehz+r7ck0c3LpYKwIbLJ2c7vm/7Iod
	 Ft889iihRI56wMkaiMtRPlEWFQcz+5x4CEEQDkP4ujLDlmWb2KgLA187iQIqdUhq2HdWz
	 Th3A/GTITNp9jxaJC67avxD5Yu+xTa1LjWEbIVBGIzG5mBTDJO7Ljax+BtePmotG2MWVs
	 IvWWipFuXfl2BjXFHDjU+n5dbKrdUxigWVXbmC42mqZyVK7VBkQj41F+bW3e25/yEv7C2
	 ypsG/TkT86mkXabfj0560lfD8w5kJuk/2qYFjTjtRhy7qPv3EYR4YG527KeCSDP3tmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613163;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=NBAYBqZNvadP5tvuSjdLPYYFrQbMbUdQOWoMsoduvG8=;
	b=0hBsWl/NrtjsBIuJIj0qpFlfImHXEb3u6udfJ/ChZwEupD6wZY0auTxMnwponjIi8Jop
	 +MfMJpyX9KjnC62EMK7XGgT67zBIgGAmZ6LF2firZtuq0LBl1Vq/j9pOh+nMH73p1i/YF
	 Iz2Xo57BTdBH8KT75cqelqvH38nijIwkNwvyaSZC0UvUdz7f+vPYwmcZ+mqCFd/UnKLox
	 d8EOmH6CUMLncQ6EUKuaPfxTxlbDzi33JyqUTEDIVzMznHvgzaUmqXziWOUYnaDrzQRFx
	 tPnoQ8dxf+QllpnNnLGHyunKfWaElFSddH6MZFPYityp9eQENlnU60tTdcAAzZ3RswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PgN80uw8;
	arc=none smtp.remote-ip=91.218.175.179
Received: from out-179.mta0.migadu.com (out-179.mta0.migadu.com [91.218.175.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA74606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PgN80uw8
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=P8E5fACqGpKn4ATiEa8ThmuMr0C6CO6hQ1KO8wlSugA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798613158; v=1; x=1799217958;
 b=PgN80uw8wcGHeov/xgPMPqiEvymrzMRXhsdLVRkAWakJVdcVSvgm7NXfclMSUR7Ek1scy8nG
 QCgsAiMZtD+48J44dk7h9Qjoldf/gAYeYIyWqkMOI5mERSj0x5wd78q+uDUe9aV8DqaXjRSGqNo
 RKu31YrOLN7T+6vnRRty9GM8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bb8b244cc02f5ea8;
	Wed, 30 Dec 2026 06:45:58 +0000
X-Mizu-Trace-ID: bb8b244cc02f5ea8
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNXV5G6IIFDW.ADEGFFCTPSHI@alps0.migadu.com>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
Subject: Re: [PATCH net 00/11] mptcp: misc fixes for v7.5-rc1
Cc: <netdev@vger.kernel.org>, <mptcp@lists.linux.dev>,
 <stable@vger.kernel.org>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
From: <gang.yan@linux.dev>
Date: Wed, 30 Dec 2026 06:45:54 +0000



On 2026/12/30 07:28, Matthieu Baerts (NGI0) wrote:
> Here are some unrelated fixes for v7.5-rc1 (or newer):
>=20
> - Patch 1: reset MP_JOIN subflows established with a crossed SYN, as the
>   HMAC of the peer has never been checked. A fix for v5.7.
>=20
> - Patch 2: fix corrupted data with MSG_PEEK after a partly peeked skb. A
>   fix for a fix introduced in v6.18 and backported to v6.6.
>=20
> - Patches 3-4: avoid a fallback, a warning, or a reset with subflows in
>   the join list. Fixes for a fix introduced in v6.4, backported to v6.1.
>=20
> - Patches 5-6: close the subflows from the join list, instead of leaking
>   or forgetting them. Fixes for v5.17, backported to v5.15.
>=20
> - Patch 7: detach the MP_JOIN subflows refused when closing the socket,
>   to avoid a use-after-free. A fix for v6.19.
>=20
> - Patch 8: drop the data without mapping when resetting a subflow. A fix
>   for a fix introduced in v6.12 and backported to v5.10.
>=20
> - Patch 9: userspace PM: keep refusing MP_JOINs when there is no daemon.
>   A fix for a fix introduced in v6.4 and backported to v6.1.
>=20
> - Patches 10-11: userspace PM: limit the number of accepted MP_JOINs,
>   and avoid a warning after a disconnect. Fixes for v7.3.
>=20
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> ---
> Matthieu Baerts (NGI0) (8):
>       mptcp: reset MP_JOIN subflows on simult connect
>       mptcp: fix MSG_PEEK after a partly peeked skb
>       mptcp: forbid fallback when queuing an MP_JOIN
>       mptcp: keep mapping when flushing the join list
>       mptcp: close subflows closed while in the join list
>       mptcp: detach refused MP_JOIN subflows from the socket
>       mptcp: don't pass unmapped data before a reset
>       mptcp: pm: userspace: don't set accept_subflow
>=20
> Tao Cui (3):
>       mptcp: close the subflows from the join list
>       mptcp: pm: bound extra_subflows admission on userspace PM
>       mptcp: pm: tolerate extra_subflows reset on disconnect
>=20
>  net/mptcp/options.c      |  9 ++++++
>  net/mptcp/pm.c           | 14 ++++-----
>  net/mptcp/pm_userspace.c |  3 +-
>  net/mptcp/protocol.c     | 79 ++++++++++++++++++++++++++++++++++++------=
------
>  net/mptcp/protocol.h     | 14 +++++++--
>  net/mptcp/subflow.c      |  9 ++++++
>  6 files changed, 98 insertions(+), 30 deletions(-)
> ---
> base-commit: a786e9f71866ac875e994e166e555e1da57042c4
> base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git=
 main
> change-id: 20261229-net-mptcp-misc-fixes-7-5-rc1-affdbc69d63e
>=20

Hi, Matthieu,

Thanks for preparing and sharing these fixes.

Although they are described as unrelated fixes, I believe patches 5-7 are v=
ery likely related
to issue #583 [1]:

I have a local reproducer for this issue and have been iterating on patches=
 to fix it completly
with our local Sashiko reviews.
=20
The kmem_leak reported by my local reprocer is like:
'''
unreferenced object 0xffff888108888c40 (size 2968):
  comm "softirq", pid 0, jiffies 4294700115
  hex dump (first 32 bytes):
    0a 00 01 02 0a 00 01 01 00 00 00 00 97 3c 10 27  .............<.'
    02 00 07 11 00 00 00 00 00 00 00 00 00 00 00 00  ................
  backtrace (crc 23754ae2):
    kmem_cache_alloc_noprof+0x3d5/0x620
    sk_prot_alloc.isra.0+0x56/0x1d0
    sk_clone+0x4c/0x1240
    mptcp_sk_clone_init+0x32/0xe10
    subflow_syn_recv_sock+0xb99/0x15b0
    tcp_check_req+0x604/0x26d0
    tcp_v4_rcv+0xc91/0x2cb0
    ip_protocol_deliver_rcu+0x96/0x460
    ip_local_deliver_finish+0x375/0x610
    ip_local_deliver+0x174/0x460
    ip_rcv+0x423/0x4a0
    __netif_receive_skb_one_core+0x14f/0x1b0
    process_backlog+0x424/0x1450
    __napi_poll+0x9d/0x3a0
    net_rx_action+0x4f6/0xed0
    handle_softirqs+0x212/0x980
...
'''
Very similar to [1].

The issue is related to a passive MP_JOIN completing while the msk socket i=
s owned by a user
thread. The subflow is then deferred through join_list, but the teardown pa=
th can miss it or
refuse it without properly completing the subflow cleanup.

I applied patches 5-7 and tested them with the local reproducer. The test p=
assed and I could no
longer reproduce the kmemleak report.

It is great to see these fixes included.

Tested-by: Gang Yan <gang.yan@linux.dev>

Thanks
Gang

[1] https://github.com/multipath-tcp/mptcp_net-next/issues/583


> Best regards,
> -- =20
> Matthieu Baerts (NGI0) <matttbe@kernel.org>
>=20
>=20
>=20
