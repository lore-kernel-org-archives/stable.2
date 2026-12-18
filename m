Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592966;
	b=DFcZswZ795jN1RcWzVqi3jyIDhazuADPurYFZzS3Za4DWv+WcOEe2So+b+9puDlcznaC
	 ry/nIxkGAtA8N+rZfZE0dBqnekUh4pTSki/4taQ7qYXnaQk11jZAlvvesM2bcpxmsysjb
	 RReb6/0VCJVgT78JqChHUUy36B/ZwS5mkXzhHmMFqR43VEPRaAhCbpoN2dqVQlv7cMYu+
	 v0GqYaNRJLGngyXyDdwsG1xHGlpnyHQeSzACuVc0D19r2guWbXmtVn4KtPg/5ZWYQo5la
	 IMnczk5mJFFFuLBSdp6PHiYXakvm/c6y15QIfWLZ4zYxhLhGm9Afsot9vQBwvKr8QuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QjIx6C14cA0hPI3kol/DSlabzPDfcmOMdfQ/sFCxGbE=;
	b=heQ/HMpPfM3dnPRDIZYujEn+gXr1tkRpD/WqM/cDTNXlcjXXAOv/sBSjnJkk5vmAXfm9
	 r70ZsZ+WDvPZPqvYSqK4OCtmHkZFPaKgOwqCdKALbDqp3Bb0DDqMDSvsL17LEfbhVwhlW
	 3Lqeh7SukueyIZRPimoXGRqC+p11jzWlTTvIN0Xt7L1MeyiLPXNCxYmcahvsxJONxMS0M
	 19sOLmMxuBIc88nlp1lLO54atBN/n6N26N2dUPLnT89pzCn0JGYhx2AvoxNU8vCEVcBxR
	 DR7dMLaxEb6E2S/IBWvT3f4Y5qW2Qb8oSvaJYrn5q2C70nNnnoDuuhqJm75EY6YWVKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=g1fj+uQZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tmd2ee5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.20
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [85.215.255.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB23C606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB23C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=g1fj+uQZ;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tmd2ee5f
ARC-Seal: i=1; a=rsa-sha256; t=1797592954; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=fCmLA1AKlOFhX4OQqHlbqltX3g3dkf0gtQo5+iCQq23S8KkHoBifTwfX+A2ty0Cc8X
    PC8i3AFBpa4brWXINGvLTVt+ugj//hc+mSusz8X2n4hBQr5r2lES1hu8xRW3DZEWkLX7
    IODfjvimnZZkWUwy3mzv/5Ezkiek2ZmcaKdka6k6dT/sy/SlY5+bOEcqFabxP7Gn31iN
    J+VHRb48ACWB4sZIwiyTHDe+s3WMQek42l7sVnSw9qDzMNqcIa1C1r+QGjuTLk/WbdvW
    bEiRkfQac/R8dqKVJXw3aCBBg5PKCmCAjFkAxnCCftDk8MJRBcmJ3gljozygK4i4vrIF
    j8Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797592954;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=QjIx6C14cA0hPI3kol/DSlabzPDfcmOMdfQ/sFCxGbE=;
    b=qtVYVIAqNRFpwsE46kSLCtBUtRxnEcsYzNiHAryPAE59nJSPiNmMQ40J7isCV4Zv6C
    IvU7V/ZW7U1paMYB72wpElKLnc8psmK8m4xi3oqGUuMkEsdqI9tSUboM+sYT07rUkym+
    BHsCWsHGoef1Y1MftWSnWAYT9FupJLoIvSc5OzXuHJzfPHmf2O2UjXSAU+0/clIFL5Ti
    fjBh20n19pVQt6PRUXoX5Jb4cGE5/JqLnmr8UUr8SE8XT7dz8KwEfU2suiRJ3ZJ4b0Sp
    IG3/3mqhHJTtJhqwhPscEWbMtGHmr5gziz+5lvQzzB8Wl/WXpFyQibWOzlH0vACUC2Rh
    D6DA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797592954;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=QjIx6C14cA0hPI3kol/DSlabzPDfcmOMdfQ/sFCxGbE=;
    b=g1fj+uQZeN3Rl8QplGHvsjlun/xjjd8oI1KewUY7zFrNxHdhW9SRrMdWM1QnOXqY9C
    FTOqHCeEu3HaOUmyoN7R9u/mp8yGYGSpZhPpIr2KkN5hXkk006yHSarGJdEq5H4SVLHC
    KU2I24Mafi28NAMNTo/Ypxk18Ftn3Mkshz+2olWSo2pNpMJm4CjnBRLKmdFLdpPGOfk6
    Ga8LWUpas17ExiNy4OTbze74mcVgnD1egRNUZriJ3okqYSQntL1hLDNZ/Edh1vMNSINz
    qCFANRxJd8zqw8nZ5Yp1gF5PeoZxWBlJcF22ddL+25qGWjHk3B08U48V0Sxm5yB/+iVV
    SEcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797592954;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=QjIx6C14cA0hPI3kol/DSlabzPDfcmOMdfQ/sFCxGbE=;
    b=tmd2ee5fONth7KDqIVW+Ou4vNcLLPKvJBTkdOhthsSbYWMO/j1Po9Mwa6G4LDkGPp3
    DDlOSZ7W/BXa7SBpOiCw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2BIBMXrZ4
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Fri, 18 Dec 2026 12:22:33 +0100 (CET)
Message-ID: <d5752fc9-8512-416c-b33e-cd0a4b0bb16b@hartkopp.net>
Date: Fri, 18 Dec 2026 12:22:28 +0100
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
Subject: Re: FAILED: patch "[PATCH] can: bcm: do not remove the procfs entry
 in bcm_notify()" failed to apply to 6.12-stable tree
To: Sasha Levin <sashal@kernel.org>, gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org, mkl@pengutronix.de
References: <2026121541-buffer-jawline-96d2@gregkh>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <2026121541-buffer-jawline-96d2@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Sasha,

thanks a lot for taking care of the backports of the latest CAN fixes
to the stable trees!

   f7c5b6e19684 ("can: raw: use a private mutex instead of lock_sock()")
   c781fc329528 ("can: isotp: use a private mutex instead of lock_sock()")
   bcea265a4c04 ("can: bcm: use a private mutex instead of lock_sock()")
   da0eaf6fd9bb ("can: isotp: reject socket options while a transfer is 
active")
   2caf66eca1bc ("can: bcm: do not remove the procfs entry in bcm_notify()")
   36da93199869 ("can: netlink: fix static FD-NON-ISO mode validation")

I have compared your backports with the ones I had prepared myself and
can confirm that they are technically correct:

   can: raw: use a private mutex instead of lock_sock()          [6.1] 
[6.6] [6.12]
   can: isotp: use a private mutex instead of lock_sock()        [6.1] 
[6.6] [6.12]
   can: bcm: use a private mutex instead of lock_sock()          [6.1] 
[6.6] [6.12]
   can: isotp: reject socket options while a transfer is active  [6.1]
   can: bcm: do not remove the procfs entry in bcm_notify()      (***) 
6.18 7.3
   can: netlink: fix static FD-NON-ISO mode validation           6.18

   [ver] = correct backport posted but not yet under review

What is still missing are the three backports (***) of

   2caf66eca1bc ("can: bcm: do not remove the procfs entry in bcm_notify()")

for 6.1, 6.6 and 6.12:

(FAILED mails
<2026121542-conclude-routing-943e@gregkh>,
<2026121541-margin-gravity-cd49@gregkh> and
<2026121541-buffer-jawline-96d2@gregkh>)

These backports need the same adaption as your 6.18 version (keep the
existing sprintf() with %lu).

Your correctly backported patches, including the patches that are
currently under review, also change bcm.c in these trees. So the
remaining three backports should be based on the stable trees after all
these patches in flight have been merged.

Would you like to create the three missing backports once all these CAN
patches have landed in the stable trees - or should I take care of them
then?

Many thanks,
Oliver

On 15.12.26 14:15, gregkh@linuxfoundation.org wrote:
> 
> The patch below does not apply to the 6.12-stable tree.
> If someone wants it applied there, or to any other stable or longterm
> tree, then please email the backport, including the original git commit
> id to <stable@vger.kernel.org>.
> 
> To reproduce the conflict and resubmit, you may use the following commands:
> 
> git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
> git checkout FETCH_HEAD
> git cherry-pick -x 2caf66eca1bcbe77e47cd52e183bc65c25fa93b7
> # <resolve conflicts, build, test, etc.>
> git commit -s
> git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121541-buffer-jawline-96d2@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'
> 
> Possible dependencies:
> 
> 
> 
> thanks,
> 
> greg k-h
> 
> ------------------ original commit in Linus's tree ------------------
> 
>  From 2caf66eca1bcbe77e47cd52e183bc65c25fa93b7 Mon Sep 17 00:00:00 2001
> From: Oliver Hartkopp <socketcan@hartkopp.net>
> Date: Fri, 20 Nov 2026 12:28:56 +0100
> Subject: [PATCH] can: bcm: do not remove the procfs entry in bcm_notify()
> 
> bcm_notify() removes the procfs entry of a CAN_BCM socket that is bound
> to a vanishing CAN device with remove_proc_entry() while holding RTNL.
> remove_proc_entry() waits for all running readers of this entry. A
> reader of /proc/net/can-bcm/<inode> that stalls in its copy to user
> space, e.g. on a FUSE backed mapping, therefore blocks RTNL on the
> unregistration or namespace change of the bound CAN device.
> 
> The entry has been removed in bcm_notify() so that a later
> bcm_connect() of the unbound socket can register it again without a
> "proc_dir_entry already registered" warning.
> 
> The CAN_BCM socket itself stays usable after a NETDEV_UNREGISTER:
> bcm_notify() only unbinds it and reports ENODEV, so the application can
> connect() the socket again, e.g. to a re-created CAN device. The name
> of the procfs entry is the inode number of the socket, which does not
> change until the socket is closed.
> 
> Keep the procfs entry until bcm_release() instead, which removes it
> after the socket has left the notifier list and without holding RTNL.
> bcm_connect() only creates the entry, if it does not exist yet.
> bcm_proc_show() reports an unbound socket as "unbound" instead of
> showing the cleared ifindex as "any".
> 
> As bcm_proc_show() can now run while the socket is bound or unbound, it
> reads bo->ifindex locklessly with READ_ONCE() and the writers use
> WRITE_ONCE(). The NETDEV_DOWN handling in bcm_notify(), which runs
> without lock_sock(), reads bo->bound and bo->ifindex with READ_ONCE()
> as well. bo->ifindex is still only modified under lock_sock(). A
> concurrent bind or unbind may show an intermediate state in the procfs
> output, which is acceptable for this debug information.
> 
> Fixes: 76fe372ccb81 ("can: bcm: Remove proc entry when dev is unregistered.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Link: https://patch.msgid.link/20261120-can-bcmlock-memcg-v7-2-f6b84f5257b1@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
> 
> diff --git a/net/can/bcm.c b/net/can/bcm.c
> index 3f4c8d828337..1595b7720c98 100644
> --- a/net/can/bcm.c
> +++ b/net/can/bcm.c
> @@ -219,11 +219,16 @@ static int bcm_proc_show(struct seq_file *m, void *v)
>   	struct net *net = m->private;
>   	struct sock *sk = (struct sock *)pde_data(m->file->f_inode);
>   	struct bcm_sock *bo = bcm_sk(sk);
> +	int ifindex = READ_ONCE(bo->ifindex);
>   	struct bcm_op *op;
>   
>   	seq_printf(m, ">>> sock inode %s", bo->procname);
>   	seq_printf(m, " / dropped %lu", bo->dropped_usr_msgs);
> -	seq_printf(m, " / bound %s", bcm_proc_getifname(net, ifname, bo->ifindex));
> +	if (READ_ONCE(bo->bound))
> +		seq_printf(m, " / bound %s",
> +			   bcm_proc_getifname(net, ifname, ifindex));
> +	else
> +		seq_puts(m, " / unbound");
>   	seq_printf(m, " <<<\n");
>   
>   	rcu_read_lock();
> @@ -1866,19 +1871,9 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
>   
>   		/* remove device reference, if this is our bound device */
>   		if (bo->bound && bo->ifindex == dev->ifindex) {
> -#if IS_ENABLED(CONFIG_PROC_FS)
> -			if (sock_net(sk)->can.bcmproc_dir && bo->bcm_proc_read) {
> -				remove_proc_entry(bo->procname, sock_net(sk)->can.bcmproc_dir);
> -				bo->bcm_proc_read = NULL;
> -			}
> -#endif
> -			/* Paired with the lockless fast-path check in
> -			 * bcm_sendmsg(); bo->ifindex itself is only ever
> -			 * accessed under lock_sock() so it needs no
> -			 * annotation.
> -			 */
> +			/* pairs with the lockless check in bcm_sendmsg() */
>   			WRITE_ONCE(bo->bound, 0);
> -			bo->ifindex = 0;
> +			WRITE_ONCE(bo->ifindex, 0);
>   			notify_enodev = 1;
>   		}
>   
> @@ -1892,7 +1887,8 @@ static void bcm_notify(struct bcm_sock *bo, unsigned long msg,
>   		break;
>   
>   	case NETDEV_DOWN:
> -		if (bo->bound && bo->ifindex == dev->ifindex) {
> +		if (READ_ONCE(bo->bound) &&
> +		    READ_ONCE(bo->ifindex) == dev->ifindex) {
>   			sk->sk_err = ENETDOWN;
>   			if (!sock_flag(sk, SOCK_DEAD))
>   				sk_error_report(sk);
> @@ -2013,7 +2009,7 @@ static int bcm_release(struct socket *sock)
>   	/* remove device reference */
>   	if (bo->bound) {
>   		WRITE_ONCE(bo->bound, 0);
> -		bo->ifindex = 0;
> +		WRITE_ONCE(bo->ifindex, 0);
>   	}
>   
>   	sock_orphan(sk);
> @@ -2060,16 +2056,17 @@ static int bcm_connect(struct socket *sock, struct sockaddr_unsized *uaddr, int
>   			goto fail;
>   		}
>   
> -		bo->ifindex = dev->ifindex;
> +		WRITE_ONCE(bo->ifindex, dev->ifindex);
>   		dev_put(dev);
>   
>   	} else {
>   		/* no interface reference for ifindex = 0 ('any' CAN device) */
> -		bo->ifindex = 0;
> +		WRITE_ONCE(bo->ifindex, 0);
>   	}
>   
>   #if IS_ENABLED(CONFIG_PROC_FS)
> -	if (net->can.bcmproc_dir) {
> +	/* create the procfs entry once, it is removed in bcm_release() */
> +	if (net->can.bcmproc_dir && !bo->bcm_proc_read) {
>   		/* use unique socket inode number as filename */
>   		snprintf(bo->procname, sizeof(bo->procname),
>   			 "%llu", sock_i_ino(sk));
> 

