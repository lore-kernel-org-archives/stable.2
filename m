Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901324;
	b=IQu/2ciaNoM9OEqLXgEP4XMRlOM6vKA9OP3HU8Yh97K7acKnD7DK3nI0ZdnFt9q/Qvul
	 8ITGZ/KxhXlU1Utgdku+hwweuwnW45IHWVxW0UOMOT3yA/0MK/6VPwIoskQE/L/G72YXy
	 u6NiCat+SdaPZg67V4IqjLPnv2pSp8qd/3KgHpB0s7A5Hhf1JRHj30nQFDrA5oepRp9Wt
	 rDO0N2ZkgFQZdVvi9psJ7c8BswB0XA+DJStNGdtVW0ypQOX+bMFi2peX/58MPWXPN9TDj
	 gFTBcqGvaaelNWv/J/LD5JcB4JgIWScaeK1hHR46/kM7LPXM9aHufNDt9d01RxLZE5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
	b=PPg9Ge8567vzyVXMtMBbINoQAji8m232Nq3Dj7ejYEIb1huIN6ozFfWqtwe1UH8ve0wb
	 Ag8zS+P2y30R9VAyk0AQi7i0VxNVC4V5FbvGVdl62zM2YZQ++9AMe6zUj6FRbJzYaOCuo
	 zFvaxbb8OFW8ZJjWjCwXln2It6m2MOHRX7emCdzZ0oen7mkOe9fDKO4K2HyNK2H4JfZLz
	 McPsgLsa8fsoo+MR6EngQtfpbilL9W82SwcKiSzmEQTgHSRfxs4DLfqgy2CVJgo6Lvv4z
	 uR3R//hqNkozB1kK3xacnuJ8vZx93kEJroxjb9253Ts/FJbG8FNNcLEQ+yXs3nfGYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8262A606A32F
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 21:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8262A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=eUk+ed5i
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386d1859e1cso3389080eec.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 13:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1795901323; x=1796506123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=eUk+ed5iedn+RHHuIC6Q0uQ79rjx4AhUEYOxxbnb/yq8+nWb5D4dgGoK9HJtEchFcl
         tUgG5IiLuqQqhKhN1af0PLHWlrNK4pGYRP4LgQuMakBrMDjNRYq+f3iG48hRShZRsdFO
         PgMjY7D+0KCUNpLEVD9Zj8o781sn5PzxAqCsKFz6uAXcANH32CEor8qSFNBm6RCOwEAR
         exlLMyZ6KxIfhZCs8AKON/w+zrWvvRQ7zdgalXZg+GUE0OGOIfiEMwYmffjNA02MRuUu
         6jAY2YzTfPyK36XxuNR02q8D9D9FoW8zBDDxndhOWLJCTQHgW5fyBZ4UQp3nNNPD+/Aj
         /EUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795901323; x=1796506123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFOCZcSYTWsx3YZH9Zv/NMs4CquYt+PTZ517HZOjZeA=;
        b=VkJiq3rN4OmUE3LKroY0KfGzQYQeE1w6LXI5Asku+YIuo+X0jwQJf9fetbzCi7d/qm
         DW843P2AscQmbNgaojw4NThXpZoq05Mvxr7XZV+dgXu533f8I1Fujg27M3PvveTINZcD
         HANTfPBEWk7/QFHNrJjW2WWUpg/1+khFyjihn4b/Y4afOuOCWp9Om2wGs6wpNCusY9wt
         bvF4OWBlTgYYRagEljUJ6y0hih2xu1HBkO25QPKnWMqOyIL5eWpeXjUlC9rxW0U9PXLR
         djfMaNR7KXhTRw/PSnbQ+FE7JRvMtWJ2KbEOLMhYq034eA/f/P2WkSxDd7lj4OtXf09f
         qdaQ==
X-Forwarded-Encrypted: i=1; AL+hErHFXJ27MU4VX3rqL4ID6cFiyjGO1k+1a4ca9+AQ0dfpf1RgIeAhvOIchPKEzO6fmB4fT9KQNDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IFCmW6zh6nFiSSg45GE4j3rRzyY/YdLwXdwuSyWyo1tH5XdcB
	/Ylx08BZ9xZ0w6ZSq8chxjMk2b9BXbI1I90K+Rp4qxW5rSpfIST03FJ4QAmLN6VJJ6JAjfr4vJo
	gR+Ks2SDh6Hq57x8nzkvD7QnUOtt926yNRVvC6TpP1FgwZ1h3re+MhxjNGRh/pv+CHz6OLuQHWD
	zbtJjA8Q/fpVyTfxoLL4BYvP5x5HaMc9YCnOooORAQl9JO4BzrzltVvavA1DX07L/xVCWLYR25B
	JSpIeZ8N/qHgt8RxdQi8t8=
X-Gm-Gg: AZFdTZd+h2z9J6pfISRSOaFlr1ZiyQGah2qgjD6+iq7jJpOi2NrBhq+9qjxHJP+6aOp
	9uUY9nIx2akyOgC+HifDGnOzZYl8A0vb1oQu4fnhJ2WnWjgMVkHw3zbYXOmDXvHxocie6IR5qCZ
	2ZZLEoc8W4+ztM37KwH9UTsqsT29HO4vcOO2KEeB1VRedW6HJmh3aGT+qdMbS63fv/i1zOAGUpA
	2oClKtfcl05SHTvIJ8m1r8Vg8PhWUgcA5gHjoIC+DEAkmDjP2kCkILSRbOaK0+4sKao+vI36jdN
	Wtnk+9RJeXlMDDrtu9/AWW2GUOtsDu4cY6GUScq5zjDAxPASvn3k/UThbd+rtRIV3tz4/8QhZDM
	0kWITMwiyx2ENVAr03yCUm76Na47Yhs9NczkgkiI=
X-Received: by 2002:a05:7301:dd8e:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-3866c8ebd4bmr26842985eec.12.1795901322397;
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385617ecc68sm4318007eec.0.2026.11.28.13.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 13:28:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 5530134031C;
	Sat, 28 Nov 2026 13:28:41 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: Li Xiasong <lixiasong1@huawei.com>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	stable@vger.kernel.org,
	yuehaibing <yuehaibing@huawei.com>,
	zhangchangzhong <zhangchangzhong@huawei.com>,
	"weiyongjun (A)" <weiyongjun1@huawei.com>
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Date: Sat, 28 Nov 2026 21:28:41 +0000
Message-ID: <20261128212841.2101295-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
References: <3e8628bd-2171-4e70-b448-4feb8a7e9eba@huawei.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 26, 2026 at 08:20:21PM +0800, Li Xiasong wrote:
> On 11/26/2026 4:29 AM, tmenninger@purestorage.com wrote:
>>
>> I'm still working on a reproducer to give you a tested tag.
>>
>
> Thanks for working on a reproducer, Tim.

On v7.4-rc3, over pNFS/RDMA with one MDS and one DS, under sustained
reads, restarting the NFS service on the DS consistently produces this
on the first restart:

    refcount_t: underflow; use-after-free.
    WARNING: lib/refcount.c:37 at refcount_warn_saturate+0x68/0xb0, CPU#4: kworker/u385:28/21602
    ...
    Call Trace:
     <TASK>
     rpcrdma_ep_put+0xec/0x100 [rpcrdma]
     rpcrdma_xprt_disconnect+0x400/0x4c0 [rpcrdma]
     xprt_rdma_connect_worker+0xd4/0xe0 [rpcrdma]
     process_one_work+0x1cc/0x420
     worker_thread+0x1a8/0x330
     ? __pfx_worker_thread+0x10/0x10
     kthread+0x101/0x140
     ? __pfx_kthread+0x10/0x10
     ret_from_fork+0x2a5/0x360
     ? __pfx_kthread+0x10/0x10
     ret_from_fork_asm+0x1a/0x30
     </TASK>
    ---[ end trace 0000000000000000 ]---

After applying your series, I no longer see the underflow;
use-after-free. This is fixed by your third patch since the same WARNING
still appears if I apply only patches 1 and 2.

There's no device removal in this setup, so it's presumably the
teardown half. In the controlled run (3 below), the failed connect got
a DISCONNECTED event without a prior ESTABLISHED, so the put in the
DISCONNECTED handler had no matching get.

This one hits on an ordinary server restart. Since you're splitting the
teardown fix out for v4, could its commit message call out this
underflow on a failed connect, and could its Fixes: tag point at where
the failed-connect lifetime bug came from?  3/3 currently carries

  Fixes: 3f4eb9ff9234 ("xprtrdma: Handle device removal outside of the CM event handler")

which is the device-removal change (v6.11). If I'm reading the history
right, the unbalanced ESTABLISHED get / DISCONNECTED put came in v5.7
with

  e28ce90083f0 ("xprtrdma: kmalloc rpcrdma_ep separate from rpcrdma_xprt")

For the device-removal races the series describes, several thousand
unbind/rebind cycles with varying delays never hit the described bugs
on v7.4-rc3, so I threw claude at it.

I now have reproducers for the failures each patch addresses, and ran
them against the unpatched code, 1/3, 1-2/3 and 1-3/3. Each failure
reproduces until the patch that targets it is applied, and not after:

                                       v7.4-rc3  1/3   1-2/3   1-3/3
    registration vs. removal           FAIL      pass  pass    pass
    removal callback vs. unregister    FAIL      FAIL  pass    pass
    removal during a pending connect   FAIL      FAIL  FAIL    pass

This reproduced with rpcrdma.ko built out of tree for each variant, so
every run used the same kernel. NFSv4.1 pNFS flexfiles client with 16
RDMA data-server connections on mlx5 (RoCE). Removal was an unbind of
the mlx5_core.rdma.N auxiliary device from mlx5_ib.

Races 1 and 2 required a diagnostic patch with one-shot, time-limited
holds, placed only where the code can already sleep. Case 3 needed no
hold.

1) Registration vs. removal (1/3). I held one rpcrdma_rn_register()
   between the RPCRDMA_RD_F_REMOVING test and xa_alloc(), until
   rpcrdma_remove_one() finished its walk.

   Unpatched: the rn was published after the walk with REMOVING set.
   That endpoint was never notified, connected on the device being
   removed, and rpcrdma_remove_one() sat in wait_for_completion() until
   I forced the transports closed.

   With 1/3: remove_one blocked on rpcrdma_device_mutex for the hold,
   the rn was published before REMOVING was set, it was notified, and
   the unbind completed on its own.

2) Removal callback vs. unregister (2/3). I held the walk just before
   the first rn_done() call and force-closed that endpoint's transport.
   If the owner reaches its kfree() during the hold, the diagnostic
   patch quarantines the endpoint instead (poisons it, does not free
   it), so the walker can report instead of calling through it.

   Unpatched and 1/3: the owner unregistered the endpoint and reached
   the point where it would free it while the walker still held its
   rn, so rn_done() would have been called through freed memory.

   With 1-2/3: the close blocked in rpcrdma_rn_unregister() until the
   walk moved on, and the callback ran on a live endpoint.

3) Removal during a pending connect (3/3). I pointed one transport at
   an address that is routed over the RoCE port but never answers the
   CM REQ, waited for the connect worker to sleep in re_connect_wait
   (re_connect_status == 0), then unbound the device.

   Base through 1-2/3: the removal callback did not wake the worker.
   rpcrdma_remove_one() waited about 78s, until the CM reported
   UNREACHABLE. The failed connect then hit the same refcount underflow
   as above. A DEVICE_REMOVAL event was delivered to the destroyed
   endpoint, and its rdma_cm_id was never destroyed, so
   cma_process_remove() waited forever and the host needed a power
   cycle.

   With 1-3/3: the worker woke with -ENODEV within microseconds of the
   removal callback, remove_one finished in about half a second, and
   the device rebound normally.

I can post the diagnostic patch and scripts if they would be useful.
I'll rerun everything on v4 and add a formal Tested-by on each patch
then.

Thanks,
Tim
