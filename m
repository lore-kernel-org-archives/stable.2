Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804273;
	b=VoosBMO86DBoXWNC6dd1Cvwc/FjTL1Dzh58pv4CWnD0+n+qdHjX0O7rm1gVRyMhkPhah
	 nUBZ3JIciUqdM3dQl8KH2Lb3XAocCtH6oaGvp/nO5BbZNvIqVTMq3d1/dInZ8LBYRmgDE
	 HKtqoyazq1QLmJI54vCbStgPIPz8Qzhz/sIMKqnNHQA2aFjR/n4wh5WyMgZhTKltQMcI9
	 YzMtPNwp9TbXGlJPNWt/br9h4GNmwUrGqPAI5tQPja0OuQl2EKxyHCI/DRTWeO3uNVchQ
	 JjP7r738x6p+RGMgCZaORMkrMUIGZZgVhSF3bOFquwonfw1aumXJdpOCkUm38KO8rdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=09HyHsSfDteh+7e/9qpVpAUJOC5eqZpuAsUI/7+ipzs=;
	b=UFi8i13afX4aS0CN+FlRKV0X8QLHoxuaIddqaP4YkWqYFCeigrcjQMqItjSMSFP1qk/Z
	 Ir9mbsEJ4DR/qnrNQzkJYIgDTt3PWlyOwIDEepOsyMRr9EzILvcQd6RuiiubJuiWluWnx
	 a8GtSoc0xNod8tt2v2cmusIkMUjJe9VG1+m2+opkaxS6twmFKV/BeojoTS8Wrk3UvB5X7
	 Z46PNm3tK4d8jNPQCzgoPU86MuOMSOUb3YhBOKr04o6HY9/kZzBSOhlK0ri0Cy1WuHrj0
	 tqWcbxzNpbyBZTDPTWl0bdKrbDY8uMQWnTZCe31A5OcIDVMP2r2YpWONJPTdF7Edckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mvista.com;
	spf=pass smtp.mailfrom=mvista.com;
	dkim=pass header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=UYcvVqAY;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E053606A330
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E053606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mvista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mvista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=UYcvVqAY
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b40a522c00so120672a91.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1796804272; x=1797409072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=09HyHsSfDteh+7e/9qpVpAUJOC5eqZpuAsUI/7+ipzs=;
        b=UYcvVqAYKj9Brn4JHXV4pRVCM3/nHsY10Cx5RnyB3p+iPmdpR5OhPGQi++/Cb+IzyI
         /3Cyp1BRFAnloN4wBEOKcIsR8YcmYkxgQHKIhUPWrFbvw7IkQI5BWeFOZirsC0nQT6va
         wJkw/AgdePucxv5VJYSgWcstwlHZiO4sAhUO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804272; x=1797409072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=09HyHsSfDteh+7e/9qpVpAUJOC5eqZpuAsUI/7+ipzs=;
        b=xiZM7VzH6vSf/agWBVfqIkLliuSYX8s5iZR0VOk/9UbgbXHtjemxgP399jwWneN5aL
         DUoTERYgssmCH8eKAcB3/EVrTAcZA7q5lpTZ6yuKOzDRtU/WmJdeoPenrzYlL+LHrliV
         6y1+PEWYVnp1uMEuDW9VDuiR3dcEpGyB97P8N4a7H8CBxkGnxALQvsDngPLSDyFuu8dG
         b7HnEhPAlfJ4+bH1OKh5A4llxzPH5kp9FQ6ZN+NPBuYh13ve35wv1l4fYaG4JpYHKK9X
         W8cnCAYTyMYSyxldPBPTnopl/9op7C70TEs/wBE6HaaIxOas097TfB2iQafsxKceYVVn
         NPuQ==
X-Gm-Message-State: AB4q+uFIMbQkwji7Y0DvEVLRbn3xZiTU6XFytzASCqf9+aH7wQKSNDYm
	GX71+knoAITuqMu+EpBFYIwW5aKyza0OhXtxdQRzYtea/vIq210/J3yiR/y9qcNtEDk=
X-Gm-Gg: AZFdTZfjPEzUTuKTeqGecqWyLuGDjW5+gFZk1gvcJUujf/YNNPpPpB4Vr1JFe1Eh3/w
	bHV/rUH6cHWlccEoHT1l16MtvDZtP/RbJBFLGNOS12NMHoqPH4N7sBX6avQKUKqb1o7M2wjaRfP
	1mYAuB9ZXXutyuaoQZ06qVdllxAdcSDArOIa7uiXt9scGMSfDgGVDaVQa1kidonLS0h+ABTYfWD
	+fcE5kZedcCCG7MeEbkylfhcjFacSqClus00c6utp9Zi+9NqWlS96O53enSFwtoU/AgsBTyUGq6
	F0EZFUxyE+qi1ZXeE9ch634KF7o+xQ0m8Bhg/b7mKGJoDhgtr0rb75dmXvi74dThLjEQ4CBdL4Y
	1drNNiySjFIhbgl1MdYffX+M4ewc+MHz+9yQj9VdrtG8NFNHj635kDcwD8qmBPS5ka8XHAPGS77
	BGSi2Qx15jYlTn5dW2AcWy+TmwrL0HKkV6pGZ1ewa4gOzm7lKq4LPCnIP6oRJmYzjnpSYAxxXyp
	b4/qS/hrM82b91raxZldDEcRl/7jDcYjjl8EWTbngDEUf+FUg3uGNve3alQVyzXR8VvZrYIw0zl
	vOj1BCyd2Qbe/iEBhJH0CdmAgT1PAglNMrSWEinvOtsa6DWfVDHBY7Np0dU6CREmww==
X-Received: by 2002:a17:90b:5148:b0:3b3:c107:8458 with SMTP id 98e67ed59e1d1-3b870b09a17mr3876271a91.5.1796804271888;
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Received: from [192.168.0.90] ([152.58.30.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e52b0325fcsm899434b3a.5.2026.12.09.00.17.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:17:51 -0800 (PST)
Message-ID: <11dff016-061d-4cf2-bf7e-12c02e8498ae@mvista.com>
Date: Wed, 9 Dec 2026 13:47:46 +0530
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
Subject: Re: [PATCH 6.6.y 7/7] nfsd: RCU-protect cl_cb_session to fix
 use-after-free on session teardown
To: Sasha Levin <sashal@kernel.org>, Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, skulkarni@mvista.com
References: <2026090302-liquefy-backrest-fcbf@gregkh>
 <20260905200527.607284-1-sashal@kernel.org>
 <20260905200527.607284-7-sashal@kernel.org>
Content-Language: en-US
From: Shubham Kulkarni <skulkarni@mvista.com>
In-Reply-To: <20260905200527.607284-7-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 06/09/26 1:35 am, Sasha Levin wrote:
> From: Jeff Layton <jlayton@kernel.org>
> 
> [ Upstream commit 01c5d5f58a5db9b0ee5afba2e49d3157788687b2 ]
> 
> After a DESTROY_SESSION the per-session teardown path can free a
> session while rpciod still holds an inflight callback rpc_task that
> dereferences clp->cl_cb_session.  nfsd4_probe_callback_sync() flushes
> cl_callback_wq, but once nfsd4_run_cb_work() has called
> rpc_call_async() the rpc_task lives on rpciod; flushing the workqueue
> does not wait for it.  rpc_shutdown_client() does drain rpciod tasks,
> but uses a 1-second wait_event_timeout — tasks stuck in rpc_delay()
> (e.g. 2-second NFS4ERR_DELAY retries) can outlive the drain.
> 
>      destroy path                       rpciod
>      ------------                       ------
>      unhash_session(ses)
>      nfsd4_probe_callback_sync(clp)
>        flush_workqueue(cl_callback_wq)
>        /* returns; rpc_task still live */
>      nfsd4_put_session_locked(ses)
>      free_session(ses) -> kfree(ses)
>                                         nfsd4_cb_sequence_done()
>                                           reads cb_clp->cl_cb_session
>                                           /* freed slab */
> 
> A second window exists in nfsd4_process_cb_update().  When
> __nfsd4_find_backchannel() returns NULL because unhash_session() has
> already removed the destroyed session from cl_sessions,
> setup_callback_client() takes the v4.1 early return so
> clp->cl_cb_session = ses never fires and the field retains a pointer
> to the about-to-be-freed session.
> 
> Fix both by converting cl_cb_session to an RCU-protected pointer:
> 
>    - Move the cl_cb_session = ses assignment in setup_callback_client()
>      to after rpc_create() succeeds, so it is only published when a
>      working backchannel exists.  Clear cl_cb_session on the error
>      return in nfsd4_process_cb_update().  Both stores use
>      rcu_assign_pointer().
> 
>    - Annotate cl_cb_session with __rcu.  All rpciod-side readers use
>      rcu_read_lock()/rcu_dereference() and check for NULL, bailing to
>      the appropriate error or requeue path:
>      encode_cb_sequence4args(), decode_cb_sequence4resok(),
>      nfsd41_cb_get_slot(), nfsd41_cb_release_slot(),
>      nfsd4_cb_prepare(), and nfsd4_cb_sequence_done().
> 
>    - Switch __free_session() from kfree() to kfree_rcu() so the
>      session slab is not reclaimed until after an RCU grace period,
>      guaranteeing that rpciod readers inside rcu_read_lock() never
>      dereference freed memory.
> 
>    - Pass the session pointer to the nfsd_cb_seq_status and
>      nfsd_cb_free_slot tracepoints instead of having them re-read
>      cl_cb_session.
> 
>    - nfsd4_cb_prepare() calls rpc_exit() when the session is NULL,
>      routing through the done/release path to requeue the callback.
> 
> Fixes: dcbeaa68dbbd ("nfsd4: allow backchannel recovery")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <clm@meta.com>
> Signed-off-by: Chris Mason <clm@meta.com>
> Signed-off-by: Jeff Layton <jlayton@kernel.org>
> Link: https://patch.msgid.link/20260530-nfsd-fixes-v2-2-f27e8eb4d974@kernel.org
> Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
> [ adapted RCU session handling to the single-slot callback model and flexible-array session layout ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Hi Sasha/Greg,

This commit fixes CVE-2026-89708 and this series of total 7 patches 
applies & compiles on top of latest 6.6.164 kernel source.

This patch series was also submitted by Sasha for other stable branches
1] 5.10.y - 
https://lore.kernel.org/all/20260906132831.874344-1-sashal@kernel.org/
2] 5.15.y - 
https://lore.kernel.org/all/20260906021321.760525-1-sashal@kernel.org/
3] 6.1.y - 
https://lore.kernel.org/all/20260905214332.701369-1-sashal@kernel.org/
4] 6.6.y - 
https://lore.kernel.org/all/20260905200527.607284-1-sashal@kernel.org/

This commit is already part of 6.12.y & above. But is not yet merged in 
6.6 & lower. Can you please merge the patch series 1 to 7 in the 
remaining stable branches to fix the associated CVE.

My apologies in advance, if I missed any communication which makes it 
obvious to drop these patch series for the 6.6 & lower.

Thanks,
Shubham

>   fs/nfsd/nfs4callback.c | 72 +++++++++++++++++++++++++++++++++++-------
>   fs/nfsd/nfs4state.c    |  4 +--
>   fs/nfsd/state.h        |  3 +-
>   3 files changed, 65 insertions(+), 14 deletions(-)
> 
> diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
> index dcb4f8785ec01..9cd9ed4b77eae 100644
> --- a/fs/nfsd/nfs4callback.c
> +++ b/fs/nfsd/nfs4callback.c
> @@ -373,12 +373,19 @@ static void encode_cb_sequence4args(struct xdr_stream *xdr,
>   				    const struct nfsd4_callback *cb,
>   				    struct nfs4_cb_compound_hdr *hdr)
>   {
> -	struct nfsd4_session *session = cb->cb_clp->cl_cb_session;
> +	struct nfsd4_session *session;
>   	__be32 *p;
>   
>   	if (hdr->minorversion == 0)
>   		return;
>   
> +	rcu_read_lock();
> +	session = rcu_dereference(cb->cb_clp->cl_cb_session);
> +	if (!session) {
> +		rcu_read_unlock();
> +		return;
> +	}
> +
>   	encode_nfs_cb_opnum4(xdr, OP_CB_SEQUENCE);
>   	encode_sessionid4(xdr, session);
>   
> @@ -390,6 +397,7 @@ static void encode_cb_sequence4args(struct xdr_stream *xdr,
>   	xdr_encode_empty_array(p);		/* csa_referring_call_lists */
>   
>   	hdr->nops++;
> +	rcu_read_unlock();
>   }
>   
>   /*
> @@ -416,21 +424,32 @@ static void encode_cb_sequence4args(struct xdr_stream *xdr,
>   static int decode_cb_sequence4resok(struct xdr_stream *xdr,
>   				    struct nfsd4_callback *cb)
>   {
> -	struct nfsd4_session *session = cb->cb_clp->cl_cb_session;
> +	struct nfsd4_session *session;
>   	int status = -ESERVERFAULT;
>   	__be32 *p;
>   	u32 dummy;
>   
> +	rcu_read_lock();
> +	session = rcu_dereference(cb->cb_clp->cl_cb_session);
> +	if (!session) {
> +		rcu_read_unlock();
> +		cb->cb_seq_status = -NFS4ERR_BADSESSION;
> +		return -NFS4ERR_BADSESSION;
> +	}
> +
>   	/*
>   	 * If the server returns different values for sessionID, slotID or
>   	 * sequence number, the server is looney tunes.
>   	 */
>   	p = xdr_inline_decode(xdr, NFS4_MAX_SESSIONID_LEN + 4 + 4 + 4 + 4);
> -	if (unlikely(p == NULL))
> +	if (unlikely(p == NULL)) {
> +		rcu_read_unlock();
>   		goto out_overflow;
> +	}
>   
>   	if (memcmp(p, session->se_sessionid.data, NFS4_MAX_SESSIONID_LEN)) {
>   		dprintk("NFS: %s Invalid session id\n", __func__);
> +		rcu_read_unlock();
>   		goto out;
>   	}
>   	p += XDR_QUADLEN(NFS4_MAX_SESSIONID_LEN);
> @@ -438,18 +457,21 @@ static int decode_cb_sequence4resok(struct xdr_stream *xdr,
>   	dummy = be32_to_cpup(p++);
>   	if (dummy != session->se_cb_seq_nr) {
>   		dprintk("NFS: %s Invalid sequence number\n", __func__);
> +		rcu_read_unlock();
>   		goto out;
>   	}
>   
>   	dummy = be32_to_cpup(p++);
>   	if (dummy != 0) {
>   		dprintk("NFS: %s Invalid slotid\n", __func__);
> +		rcu_read_unlock();
>   		goto out;
>   	}
>   
>   	/*
>   	 * FIXME: process highest slotid and target highest slotid
>   	 */
> +	rcu_read_unlock();
>   	status = 0;
>   out:
>   	cb->cb_seq_status = status;
> @@ -988,9 +1010,8 @@ static int setup_callback_client(struct nfs4_client *clp, struct nfs4_cb_conn *c
>   	} else {
>   		if (!conn->cb_xprt || !ses)
>   			return -EINVAL;
> -		clp->cl_cb_session = ses;
>   		args.bc_xprt = conn->cb_xprt;
> -		args.prognumber = clp->cl_cb_session->se_cb_prog;
> +		args.prognumber = ses->se_cb_prog;
>   		args.protocol = conn->cb_xprt->xpt_class->xcl_ident |
>   				XPRT_TRANSPORT_BC;
>   		args.authflavor = ses->se_cb_sec.flavor;
> @@ -1008,8 +1029,10 @@ static int setup_callback_client(struct nfs4_client *clp, struct nfs4_cb_conn *c
>   		return -ENOMEM;
>   	}
>   
> -	if (clp->cl_minorversion != 0)
> +	if (clp->cl_minorversion != 0) {
>   		clp->cl_cb_conn.cb_xprt = conn->cb_xprt;
> +		rcu_assign_pointer(clp->cl_cb_session, ses);
> +	}
>   	clp->cl_cb_client = client;
>   	clp->cl_cb_cred = cred;
>   	rcu_read_lock();
> @@ -1153,8 +1176,14 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
>   	 */
>   	cb->cb_seq_status = 1;
>   	cb->cb_status = 0;
> -	if (minorversion && !nfsd41_cb_get_slot(cb, task))
> -		return;
> +	if (minorversion) {
> +		if (!rcu_access_pointer(clp->cl_cb_session)) {
> +			rpc_exit(task, -EIO);
> +			return;
> +		}
> +		if (!nfsd41_cb_get_slot(cb, task))
> +			return;
> +	}
>   	rpc_call_start(task);
>   }
>   
> @@ -1162,12 +1191,19 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
>   static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback *cb)
>   {
>   	struct nfs4_client *clp = cb->cb_clp;
> -	struct nfsd4_session *session = clp->cl_cb_session;
> +	struct nfsd4_session *session;
>   	bool ret = false;
>   
>   	if (!cb->cb_holds_slot)
>   		goto requeue;
>   
> +	rcu_read_lock();
> +	session = rcu_dereference(clp->cl_cb_session);
> +	if (!session) {
> +		rcu_read_unlock();
> +		goto requeue;
> +	}
> +
>   	switch (cb->cb_seq_status) {
>   	case 0:
>   		/*
> @@ -1189,15 +1225,20 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
>   		break;
>   	case -NFS4ERR_DELAY:
>   		cb->cb_seq_status = 1;
> -		if (RPC_SIGNALLED(task) || !rpc_restart_call(task))
> +		if (RPC_SIGNALLED(task) || !rpc_restart_call(task)) {
> +			rcu_read_unlock();
>   			goto requeue;
> +		}
>   		rpc_delay(task, 2 * HZ);
> +		rcu_read_unlock();
>   		return false;
>   	case -NFS4ERR_BADSLOT:
> +		rcu_read_unlock();
>   		goto retry_nowait;
>   	case -NFS4ERR_SEQ_MISORDERED:
>   		if (session->se_cb_seq_nr != 1) {
>   			session->se_cb_seq_nr = 1;
> +			rcu_read_unlock();
>   			goto retry_nowait;
>   		}
>   		break;
> @@ -1207,6 +1248,7 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
>   			cb->cb_seq_status);
>   	}
>   
> +	rcu_read_unlock();
>   	nfsd41_cb_release_slot(cb);
>   	return ret;
>   retry_nowait:
> @@ -1339,7 +1381,14 @@ static struct nfsd4_conn * __nfsd4_find_backchannel(struct nfs4_client *clp)
>    * Note there isn't a lot of locking in this code; instead we depend on
>    * the fact that it is run from the callback_wq, which won't run two
>    * work items at once.  So, for example, callback_wq handles all access
> - * of cl_cb_client and all calls to rpc_create or rpc_shutdown_client.
> + * of cl_cb_client, and all calls to rpc_create or rpc_shutdown_client.
> + *
> + * cl_cb_session is written only from callback_wq (via rcu_assign_pointer)
> + * and read from rpciod under rcu_read_lock (via rcu_dereference) by
> + * encode_cb_sequence4args(), decode_cb_sequence4resok(), and
> + * nfsd4_cb_sequence_done().  Sessions are freed with kfree_rcu() so that
> + * rpciod readers in an RCU read-side critical section never dereference a
> + * freed session.
>    */
>   static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
>   {
> @@ -1386,6 +1435,7 @@ static void nfsd4_process_cb_update(struct nfsd4_callback *cb)
>   		nfsd4_mark_cb_down(clp, err);
>   		if (c)
>   			svc_xprt_put(c->cn_xprt);
> +		rcu_assign_pointer(clp->cl_cb_session, ses);
>   		return;
>   	}
>   }
> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 835035b7bbdb1..22da02c7e5f00 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c
> @@ -1975,7 +1975,7 @@ static void nfsd4_del_conns(struct nfsd4_session *s)
>   static void __free_session(struct nfsd4_session *ses)
>   {
>   	free_session_slots(ses);
> -	kfree(ses);
> +	kfree_rcu(ses, rcu_head);
>   }
>   
>   static void free_session(struct nfsd4_session *ses)
> @@ -2942,7 +2942,7 @@ static struct nfs4_client *create_client(struct xdr_netobj name,
>   	clear_bit(0, &clp->cl_cb_slot_busy);
>   	copy_verf(clp, verf);
>   	memcpy(&clp->cl_addr, sa, sizeof(struct sockaddr_storage));
> -	clp->cl_cb_session = NULL;
> +	RCU_INIT_POINTER(clp->cl_cb_session, NULL);
>   	clp->net = net;
>   	clp->cl_nfsd_dentry = nfsd_client_mkdir(
>   		nn, &clp->cl_nfsdfs,
> diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
> index 848ef26c20705..e575627972d03 100644
> --- a/fs/nfsd/state.h
> +++ b/fs/nfsd/state.h
> @@ -273,6 +273,7 @@ struct nfsd4_session {
>   	struct list_head	se_conns;
>   	u32			se_cb_prog;
>   	u32			se_cb_seq_nr;
> +	struct rcu_head		rcu_head;
>   	struct nfsd4_slot	*se_slots[];	/* forward channel slots */
>   };
>   
> @@ -381,7 +382,7 @@ struct nfs4_client {
>   #define NFSD4_CB_FAULT		3
>   	int			cl_cb_state;
>   	struct nfsd4_callback	cl_cb_null;
> -	struct nfsd4_session	*cl_cb_session;
> +	struct nfsd4_session	__rcu *cl_cb_session;
>   
>   	/* for all client information that callback code might need: */
>   	spinlock_t		cl_lock;

