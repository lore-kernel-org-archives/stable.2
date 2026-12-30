Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614275;
	b=TNT2VykYKwa1u9Yf+4iE1ovTMSXOZUavz/iGLzc6GjpgKXSLhTYWWIVrketM2DX8hQxY
	 BtaFH6RvTu8iV6ClQUMP+A9yC2hM8+OlzlDXo+ZpvAhricHqO4WSbybHnZuQRFtaRQLq2
	 MC8OI4L/hZahHMaVqnQ142Dxce6U20Cdj4P2zYNqLstCWlrxIg3Fz/ZRB/aCvvw9PwEr/
	 TiYmtl5HbZmK4OptZUeOhLgd7/5h0dMiFwlP/wo8c25Ntc4nawMoZc5P/WZT1hkJpAA+J
	 fZVORzrK/92S0oaO5FjGhEp4Xpv0y6COjGMBFKwN33S04aggNrya5nrMhFnVoEQhoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614275;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Message-Id:References:In-Reply-To:Subject:Cc:To:From:
	 Date;
	bh=Z2rgXb43l5/XKeP5tkFCYtIVO1MbJRA8PdWuVpHA8HA=;
	b=s3JYNZoxQa+lECnNle1MCZpiMj1YOMNRC4eYJ//CPz6OgTwoH5i61sPHII8Cpw/dRUZu
	 24ra8DS4FB4umXhfEGT22jPCg6hPq1B5XHUewI1ty/+cjXutSRhUh/6CQf9cGlBXayl+5
	 EMu4CRL3jpIbRwgZm2FcdJd/Vl+CC563DCf7WLZPKSzAjx8tAxv/CriYEYpUT4egbNM0U
	 5h7yg1fADQbBGPRY6NY1+5/MWwpDKO0vgSPBtMALoK0hPn2DLYLQeAAAiSNq1onqIZ1WO
	 sqq0NVzbY+PtArqKDjFYklRcfVQmL5sxMC5pQQNoefntIInYQwUNbbchrzEWzoaxghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eu8JBYor;
	arc=none smtp.remote-ip=95.215.58.56
Received: from out-56.mta1.migadu.com (out-56.mta1.migadu.com [95.215.58.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887F7606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eu8JBYor
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Z/H5utC6RIUq6Q4nEGzdv0HZ+wUsKoqanez6aB6rtH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798614271; v=1; x=1799219071;
 b=eu8JBYorf2MeTbIvd4VUaEY4PU1+M20LkEjWPyDWDz+VxwHeywGP9sV089Jo2PEmfvdkJYck
 y0prtcai1Pa10LZR6Mix/egSbl74S97g3gHCuXOzi/VdsFG5dBvtZEUqJ6eV+O8G1IucJ5qivp4
 y6JGxgNIALlNIvEqNKivoPI8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 495262f6eb08f3b0;
	Wed, 30 Dec 2026 07:04:31 +0000
X-Mizu-Trace-ID: 495262f6eb08f3b0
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
Message-Id: <DNXVJPG65YFA.20UJNQG589ZIM@alps1.migadu.com>
References: <DNXV5G6IIFDW.ADEGFFCTPSHI@alps0.migadu.com>
In-Reply-To: <DNXV5G6IIFDW.ADEGFFCTPSHI@alps0.migadu.com>
Subject: Re: [PATCH net 00/11] mptcp: misc fixes for v7.5-rc1
Cc: <netdev@vger.kernel.org>, <mptcp@lists.linux.dev>,
 <stable@vger.kernel.org>
To: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
From: <gang.yan@linux.dev>
Date: Wed, 30 Dec 2026 07:04:31 +0000



On 2026/12/30 14:45, gang.yan@linux.dev wrote:
>=20
>=20
> On 2026/12/30 07:28, Matthieu Baerts (NGI0) wrote:
> > Here are some unrelated fixes for v7.5-rc1 (or newer):
> >=20
> > - Patch 1: reset MP_JOIN subflows established with a crossed SYN, as th=
e
> >   HMAC of the peer has never been checked. A fix for v5.7.
> >=20
> > - Patch 2: fix corrupted data with MSG_PEEK after a partly peeked skb. =
A
> >   fix for a fix introduced in v6.18 and backported to v6.6.
> >=20
> > - Patches 3-4: avoid a fallback, a warning, or a reset with subflows in
> >   the join list. Fixes for a fix introduced in v6.4, backported to v6.1=
.
> >=20
> > - Patches 5-6: close the subflows from the join list, instead of leakin=
g
> >   or forgetting them. Fixes for v5.17, backported to v5.15.
> >=20
> > - Patch 7: detach the MP_JOIN subflows refused when closing the socket,
> >   to avoid a use-after-free. A fix for v6.19.
> >=20
> > - Patch 8: drop the data without mapping when resetting a subflow. A fi=
x
> >   for a fix introduced in v6.12 and backported to v5.10.
> >=20
> > - Patch 9: userspace PM: keep refusing MP_JOINs when there is no daemon=
.
> >   A fix for a fix introduced in v6.4 and backported to v6.1.
> >=20
> > - Patches 10-11: userspace PM: limit the number of accepted MP_JOINs,
> >   and avoid a warning after a disconnect. Fixes for v7.3.
> >=20
> > Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
> > ---
> > Matthieu Baerts (NGI0) (8):
> >       mptcp: reset MP_JOIN subflows on simult connect
> >       mptcp: fix MSG_PEEK after a partly peeked skb
> >       mptcp: forbid fallback when queuing an MP_JOIN
> >       mptcp: keep mapping when flushing the join list
> >       mptcp: close subflows closed while in the join list
> >       mptcp: detach refused MP_JOIN subflows from the socket
> >       mptcp: don't pass unmapped data before a reset
> >       mptcp: pm: userspace: don't set accept_subflow
> >=20
> > Tao Cui (3):
> >       mptcp: close the subflows from the join list
> >       mptcp: pm: bound extra_subflows admission on userspace PM
> >       mptcp: pm: tolerate extra_subflows reset on disconnect
> >=20
> >  net/mptcp/options.c      |  9 ++++++
> >  net/mptcp/pm.c           | 14 ++++-----
> >  net/mptcp/pm_userspace.c |  3 +-
> >  net/mptcp/protocol.c     | 79 ++++++++++++++++++++++++++++++++++++----=
--------
> >  net/mptcp/protocol.h     | 14 +++++++--
> >  net/mptcp/subflow.c      |  9 ++++++
> >  6 files changed, 98 insertions(+), 30 deletions(-)
> > ---
> > base-commit: a786e9f71866ac875e994e166e555e1da57042c4
> > base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.g=
it main
> > change-id: 20261229-net-mptcp-misc-fixes-7-5-rc1-affdbc69d63e
> >=20
>=20
> Hi, Matthieu,
>=20
> Thanks for preparing and sharing these fixes.
>=20
> Although they are described as unrelated fixes, I believe patches 5-7 are=
 very likely related
> to issue #583 [1]:
>=20
> I have a local reproducer for this issue and have been iterating on patch=
es to fix it completly
> with our local Sashiko reviews.
> =20
> The kmem_leak reported by my local reprocer is like:
> '''
> unreferenced object 0xffff888108888c40 (size 2968):
>   comm "softirq", pid 0, jiffies 4294700115
>   hex dump (first 32 bytes):
>     0a 00 01 02 0a 00 01 01 00 00 00 00 97 3c 10 27  .............<.'
>     02 00 07 11 00 00 00 00 00 00 00 00 00 00 00 00  ................
>   backtrace (crc 23754ae2):
>     kmem_cache_alloc_noprof+0x3d5/0x620
>     sk_prot_alloc.isra.0+0x56/0x1d0
>     sk_clone+0x4c/0x1240
>     mptcp_sk_clone_init+0x32/0xe10
>     subflow_syn_recv_sock+0xb99/0x15b0
>     tcp_check_req+0x604/0x26d0
>     tcp_v4_rcv+0xc91/0x2cb0
>     ip_protocol_deliver_rcu+0x96/0x460
>     ip_local_deliver_finish+0x375/0x610
>     ip_local_deliver+0x174/0x460
>     ip_rcv+0x423/0x4a0
>     __netif_receive_skb_one_core+0x14f/0x1b0
>     process_backlog+0x424/0x1450
>     __napi_poll+0x9d/0x3a0
>     net_rx_action+0x4f6/0xed0
>     handle_softirqs+0x212/0x980
> ...
> '''
> Very similar to [1].
>=20
> The issue is related to a passive MP_JOIN completing while the msk socket=
 is owned by a user
> thread. The subflow is then deferred through join_list, but the teardown =
path can miss it or
> refuse it without properly completing the subflow cleanup.
>=20
> I applied patches 5-7 and tested them with the local reproducer. The test=
 passed and I could no
> longer reproduce the kmemleak report.

Sorry for the confusion in my previous reply.=20

What I meant was that Patch 3, Patch 5, and Patch 6 are closely related
to issue #583, and tested this whole series in export branch:

- Patch 3: mptcp: forbid fallback when queuing an MP_JOIN
- Patch 5: mptcp: close the subflows from the join list
- Patch 6: mptcp: close subflows closed while in the join list

>=20
> It is great to see these fixes included.
>=20
> Tested-by: Gang Yan <gang.yan@linux.dev>
>=20
> Thanks
> Gang
>=20
> [1] https://github.com/multipath-tcp/mptcp_net-next/issues/583
>=20
>=20
> > Best regards,
> > -- =20
> > Matthieu Baerts (NGI0) <matttbe@kernel.org>
> >=20
> >=20
> >=20
>=20
>=20
