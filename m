Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797217622;
	b=t1oDvJaWmbwvKfaLKPvseQ9LEtpPagMQk9pgsnCYQqdigq4Lr8Lq48PiLmNd3AA8fft0
	 XNa3nookbTczmgrK/c4Zt7y/h9RluLux6YvtruN5kuZHyUuqtDnB0G3pUpPJqbiW6uaev
	 BKQeDsNSmkGAYgNFzxLvXIGlNAsg2M5VgspP4U8FAA8MWWJ7F2iMch8K3CUc7pqWZAFSi
	 fP1tpBoQG8hf1AI0PLaQPUIX+GQ+VGDb111BtPwSjhU0CKLipw91xPj7vdb17GHWGh66g
	 9lBSZ1lsbVKbV5uzdjGk2RS4C60ZxlhbX+ls1ckKLs1ZY3lJcl6VTAAx/fLnnYDy7Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
	b=xS9APkgNiZVqRWJp+TY8umyQNXTLa6MIg8XoZRGMid89Bjz4q7xpr2C4S8cZ3ZvTfbSt
	 7ggAWz8J1SS+OG8F8EkB4wy8Ixf9S2PJ8b7qcAdiSBHEqa/Oq/KcjS7JjJSSWVegoLa7e
	 RKUrjW/HiAorRHlMOZHtVRvaGGV5/+qJ8b88iPjWiVQJcOQ9kfCNupDBlcmhzK+UaF8z1
	 2vswifq9qJPRmUEtp8rK9kk+k/TvP5BeSUo0XDi58pfP5AE6yP3hrUj5edr0nrTP3+/lI
	 CvZYHC7unUJHrV84KUvLMUJFRoOvixitlmmMgCkZSiKJQkdlo/ZoDphQwFHKcUAP/SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+IcUr7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC24606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC24606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+IcUr7i
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so518083b3a.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:07:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797217621; cv=none;
        d=google.com; s=arc-20260327;
        b=e/cC8tgFSTk+Pa65JMqu0rR10/az30QkbQPxSi65opCQ2I8XphNAHBweL9t7KFgZ/L
         lU+x//4YD0gm4r/U/PflpzGlKZHVMJ9K1MudoiuNGM/InX77N4//pQyzk1bw5bO0CBZc
         Ou6Jwzfd62zyq6uENkXCdQqKI465KNF3eFWmLKBgLi1DrdA5Lfq7vPoG2/tdTD24dR8R
         kxzVuyGmT12aUbDDYmVnj7zJivBVRYfHMkHASQ6UcfCg2tIpwSjV85lNmtJBib5LPtFU
         OSZZ/ZJAaA9wtjCZREXmn3jsDUC5rc2xneylMezbpm7TXbpPj3IF6/xTzCJzztWnm/8g
         k0Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        fh=RJU/MkpNRivIiLtIT9IFRUA0SHLaRSOSvEVSTCMYUVQ=;
        b=XE0YkwKH86NnSolg/vVMX92A82Ze9YWM8xfw4i6NNIMo+DZYldKN3q1hHnCuaFfFzM
         iHGUffglN1gCRtScgjJpe0s6h3USQEbGT+//35sbP4Ef0N23lxg6vQOU09lD89lwcMat
         Gn4WHhq1AwFBcqUpLDpTTeD8cM6CQnqg0nZ3xFO6wEPiE1iZE+C7YHWfvZSrWs546ZhM
         qQuu7jjXMoS+zMckUfJAxSOxXolGOuA5r2ce4nOYybneKFbvmULClD+ELBH+5xuqT/SE
         /CFkFz5SsaSTcQQPSGgVUNex5vadVDT/Ct6B18BsrdchfBpHZyg2sZPMHB4FLan2zZ5C
         PaDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217621; x=1797822421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        b=J+IcUr7i9ybIZ9f/JmAkyfgfD5aS3xBIZPe2MkPkHcj08R5fsluCFZ81lzfZB6WD5X
         KCOIP0uxyUINGAUYxbpMhL7yHY5DM6RcBWd5HrztWhWjn4tKGjAhKNVp6hBmCptUA7XQ
         EAc0oxwCLaXaWFxvJIgKHGFEShmliyJss6imELmMphtmIMNVYP8Ofqa89u79Cdz210JL
         kKnh/VqZwLuYOnld28o17qaiHVqRTfZ5HAL3gnV3ZLFOzV61ubX5B/xfc4WNcYKEOlsT
         HiDF09Xs7I8tN7bgn9lJ0YEcXJdSiOsfov6pZQ3gMK59KaLNUFKXH33OTpRPkoJlmUH9
         +dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217621; x=1797822421;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        b=Q/4eakkSrHHNUU6X3tmg1ZeeYK1kR2AOL7EqlnTK5MNzEkSidrlSg44yG8TzfqK5rq
         jYNIZqp2bkJCcY1LhP8j90itoFP8U15gv0+oHuFPfuUPDVYx0wVTDKGl3Wu9oZut8qv1
         rUz0puhX4BhSaSO1hIAgREA100FzMCa8ZXNFF0r6l5CRuR4FLfgVAgQ/nilD/BWMqhGL
         VjhkcTR4wYKWv8F7yaSV9QkBAczsnThn9Sd/ndvJNZKUmCRTmpzLNx4TbbJped6qzy9V
         b/0NnYNQ3oMQAA0GRkZlRdgnGUW8WfRx8U4uoJd5flAWhkGYayH82qQvT//NuLzLV/vn
         s+Rw==
X-Forwarded-Encrypted: i=1; AL+hErHcVhjkdmD8skg1ZeDdgz2mBmMOpqZndQ449eHYeNXPVsfJ8UinunHDoPIa0VvfIf0FYscUfSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGazDx1SQhu4iW4yqxzdVSI8hv+XKy4496tqLDGPF32if7meIJt
	TxUOTQUNdWWW5X5Y3VE2BWLt774AvO1QcUkmb8mcw/lNMLaCpFlr2XH0DmWSQngi2ZTj8Vni/7t
	KEaqsXCuaxHZXLDEG1u7Kn5g461Cqkts=
X-Gm-Gg: AZFdTZccRwtTXjxVgZ3bvNQfWJBNbMq162zSJH1cuqiXdZ0OTWbWhrt3B0MopYUTBpP
	BuWEp2CtaoufI/L8vwZGzgdVksG4D3j8gmLvznXNy0Y6FZRldpWhVwCwlARqGSYlCHV7WKct+V/
	fPP47C1HNhafr8nHiHBfgVcJBr0znJmThGhcmL192pZ5kngDlsmimfJVT4saN2KKGV9i92AGmqK
	O6m3BH/HUTK1Qvn/DWpyVq74x+nPr0FmZQuwHNZBF5tQ4xEJZWjlaW0gmZFhp0E7AkDpSF8YZ4C
	w5LRWmyWX0IpCBmWjuXiUzMPcnyjf9msKPijGuwxqADCWPhm26lUAzxOd7QRRxaAQrCrHEYE9mU
	xhVKpqpplrTXUcuU/SkwKceTJEz/BOikCe9d63WQA6DGc9umydF6ujZSg444pizotVg7o3a2bTd
	xtUce9ciCxZTK8Gonu7xYkvd/8ieD15Kbk+KdnKhpyHa9g8iMaONpDmJM=
X-Received: by 2002:a05:6a00:3013:b0:8dc:85d4:56b with SMTP id
 d2e1a72fcca58-8e9eacb160emr3195347b3a.38.1797217620666; Sun, 13 Dec 2026
 19:07:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205144434.28458-2-kq5y@proton.me> <179683125243.3148.15522037471336125915@kernel.org>
In-Reply-To: <179683125243.3148.15522037471336125915@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 13 Dec 2026 22:06:48 -0500
X-Gm-Features: Aa3M54pyEOQHBwhJ6A0rs6WSw-uVeg_zW6rNsS-Nes-KXk0wpH6I7i6Lxjpuats
Message-ID: <CADvbK_e4AwpT3hta2G97XXva9SyLV5rBJRo9ts2Ew_yc_2_Bxw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] sctp: admit remote error notifications like
 received data
To: netdev-bot+sashiko@kernel.org
Cc: kq5y@proton.me, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:47=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] sctp: sctp_ulpevent_make_remote_error() thrashes memory on
>   unsubscribed sockets
> - [Medium] sctp: per-cause skb alloc and memcg reclaim loop under memory
>   pressure
>
> Pre-existing issues:
> - [High] The patch adds receive-buffer admission (the sk_rcvbuf check
>   plus sk_rmem_schedule()) to only one place:=E2=80=A6
>
> --
>
> sctp: admit remote error notifications like received data
>
> This commit adds a receive buffer check and sk_rmem_schedule() to
> sctp_ulpevent_make_remote_error(), matching how DATA is admitted, so that
> SCTP_REMOTE_ERROR notifications no longer go past sk_rcvbuf. It also make=
s
> sctp_cmd_process_operr() keep walking the error causes when a notificatio=
n
> can't be built, so causes such as an unrecognized ASCONF still get handle=
d.
>
> > diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
> > index da899e8168d91..394f776c71d13 100644
> > --- a/net/sctp/ulpevent.c
> > +++ b/net/sctp/ulpevent.c
>
> [ ... ]
>
> > @@ -389,16 +391,29 @@ sctp_ulpevent_make_remote_error(const struct sctp=
_association *asoc,
> >       /* Pull off the ERROR header.  */
> >       skb_pull(chunk->skb, sizeof(*ch));
> >
> > +     /* One notification is queued per cause.  Admit it to the receive
> > +      * queue as sctp_ulpevent_make_rcvmsg() admits DATA.
> > +      */
> > +     if (asoc->ep->rcvbuf_policy)
> > +             rx_count =3D atomic_read(&asoc->rmem_alloc);
> > +     else
> > +             rx_count =3D atomic_read(&sk->sk_rmem_alloc);
> > +     if (rx_count >=3D READ_ONCE(sk->sk_rcvbuf))
> > +             goto drop;
> > +
Please change the check to:

        if (rx_count >=3D READ_ONCE(sk->sk_rcvbuf) ||
            !sk_rmem_schedule(sk, chunk->skb, sizeof(*sre) + elen))
                return NULL;

keeping consistent with the one in sctp_ulpevent_make_rcvmsg().

instead of if (!sk_rmem_schedule(sk, skb, skb->truesize)) below.

> >       /* Copy only this cause into the notification, not the rest of th=
e
> >        * chunk.
> >        */
> >       event =3D sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION=
, gfp);
> > -     if (!event) {
> > -             skb_pull(chunk->skb, elen);
> > -             goto fail;
> > -     }
> > +     if (!event)
> > +             goto drop;
> >
> >       skb =3D sctp_event2skb(event);
> > +     if (!sk_rmem_schedule(sk, skb, skb->truesize)) {
> > +             kfree_skb(skb);
> > +             goto drop;
> > +     }
> > +
>
> [Severity: Medium]
> What happens here when the socket is still under sk_rcvbuf, but the
> global SCTP memory limit or the socket's memcg is exhausted?
>
> The rx_count check passes and sctp_ulpevent_new() allocates the skb
> with GFP_ATOMIC. sk_rmem_schedule() then fails, firing
> trace_sock_exceed_buf_limit(), and the skb is freed again.
>
> sctp_cmd_process_operr() no longer returns on a NULL event, so the
> loop does the same for the next cause, and the next. A maximum size
> ERROR chunk can hold roughly 16k 4-byte causes. One chunk from the
> peer becomes up to 16k alloc_skb() / __sk_mem_schedule() /
> kfree_skb() cycles with the socket lock held. Nearly all of those
> notifications will be rejected too, since the memory situation is
> unlikely to change between two causes.
>
> In the backlog path (__release_sock() -> sctp_backlog_rcv())
> softirqs are enabled, so gfp_memcg_charge() returns GFP_KERNEL. Each
> failed mem_cgroup_sk_charge() can then go into try_charge_memcg()
> direct reclaim. The process that owns the socket would stall for the
> whole chunk.
>
> Before this patch the first failure ended the walk, so this
> amplification could not happen. The cost was that the ASCONF
> handling got skipped, which you rightly want to keep.
>
> sctp_ulpevent_make_rcvmsg() checks sk_rmem_schedule() before it
> clones anything, while here the check comes after the allocation.
> Could the admission be done before sctp_ulpevent_new()?
> Alternatively, sctp_cmd_process_operr() could stop building
> notifications for the rest of the chunk once one is rejected, and
> still walk the causes for the SCTP_ERROR_UNKNOWN_CHUNK handling.
>
> [Severity: Medium]
> Does this need to check whether the association actually wants
> SCTP_REMOTE_ERROR before doing any of this work?
>
> sp->subscribe starts out as 0 in sctp_init_sock(). On a default
> socket, every cause in an ERROR chunk still builds a notification
> here. enqueue_event() then throws it away in sctp_ulpq_tail_event()
> or sctp_enqueue_event() when sctp_ulpevent_is_enabled() fails.
>
> Before this patch that cost an alloc, an sk_mem_charge() and a free.
> sk_forward_alloc dipped to -truesize and came back to 0.
>
> Now sk_rmem_schedule() runs first. With sk_forward_alloc at 0 it
> goes through __sk_mem_schedule() and __sk_mem_raise_allocated().
> That bumps the global sctp_memory_allocated, calls
> mem_cgroup_sk_charge(), and may call sk_enter_memory_pressure().
>
> When the event is freed right after, the path is sctp_sock_rfree()
> -> sk_mem_uncharge() -> sk_mem_reclaim(). It sees a full page of
> forward alloc and calls __sk_mem_reclaim(). sk_forward_alloc is
> back to 0 for the next cause, and the whole cycle repeats.
>
> A peer can pack roughly 16k minimal 4-byte causes into one 64KB
> ERROR chunk. That is up to 16k charge/uncharge round trips per chunk
> against the global counter and the memcg, for notifications nobody
> asked for.
>
> The chunk may be processed from the backlog via __release_sock() ->
> sctp_backlog_rcv(). There softirqs are enabled, so
> gfp_memcg_charge() hands GFP_KERNEL to mem_cgroup_sk_charge(). Each
> round trip can then enter memcg direct reclaim while the socket is
> owned.
>
> One possible fix is to check
> sctp_ulpevent_type_enabled(asoc->subscribe, SCTP_REMOTE_ERROR) right
> after pulling the error header, and go to drop when it is not set.
> That would skip the allocation, the copy and the accounting on
> unsubscribed associations. Would that work, or is there a reason the
> notification has to be built anyway?
>
You may add a bool notify, and initialize it to

notify =3D sctp_ulpevent_type_enabled(asoc->subscribe, SCTP_REMOTE_ERROR);

and then only create the event when it's true, set it to false if it
fails once, like:

                if (notify) {
                        ev =3D sctp_ulpevent_make_remote_error(asoc, chunk,=
 0,
                                                             GFP_ATOMIC);
                        if (ev)
                                asoc->stream.si->enqueue_event(&asoc->ulpq,=
 ev);
                        else
                                notify =3D false;
                }

NOTE: you may need to move skb_pull() out of sctp_ulpevent_make_remote_erro=
r().

This way you will address both concerns above.

Thanks.

pw-bot: cr

> [Severity: High]
> This isn't a bug introduced by this patch, but the same problem exists in
> other notification builders that a peer can trigger. The admission check
> only lives in this one builder. Should the other peer-triggered builders,
> or the shared notification path, get the same treatment?
>
> In sctp_sf_eat_auth() in net/sctp/sm_statefuns.c, every authenticated AUT=
H
> chunk whose key id is not the active one builds a notification:
>
>         if (asoc->active_key_id !=3D ntohs(auth_hdr->shkey_id)) {
>                 struct sctp_ulpevent *ev;
>
>                 ev =3D sctp_ulpevent_make_authkey(asoc, ntohs(auth_hdr->s=
hkey_id),
>                                     SCTP_AUTH_NEW_KEY, GFP_ATOMIC);
>
> Nothing updates active_key_id here. A peer using a valid non-active key c=
an
> therefore queue one SCTP_AUTH_NEW_KEY event per packet.
> sctp_ulpevent_make_authkey() calls only sctp_ulpevent_new() and
> sctp_ulpevent_set_owner(), with no sk_rcvbuf or sk_rmem_schedule() check.
>
> sctp_process_strreset_outreq() in net/sctp/stream.c has the same issue. I=
t
> builds a stream reset event for each RECONF out-request whose request_seq
> matches strreset_inseq, and strreset_inseq is then incremented:
>
>         asoc->strreset_inseq++;
>         ...
>         *evp =3D sctp_ulpevent_make_stream_reset_event(asoc,
>                 SCTP_STREAM_RESET_INCOMING_SSN, nums, str_p, GFP_ATOMIC);
>
> The peer controls request_seq, so it can step it forward without limit. T=
he
> other sctp_ulpevent_make_stream_reset_event(), assoc reset and stream cha=
nge
> call sites in stream.c look similar.
>
> sctp_ulpq_tail_event() only checks the subscription and RCV_SHUTDOWN befo=
re
> it splices the event into sk_receive_queue.
>
> sctp_skb_set_owner_r() only calls sk_mem_charge(). It never raises
> sk_memory_allocated or charges memcg.
>
> So a subscriber to SCTP_AUTHENTICATION_EVENT or SCTP_STREAM_RESET_EVENT t=
hat
> doesn't read its socket would still keep notifications beyond its receive
> buffer and outside the SCTP memory limits. That is the failure the commit
> message describes for SCTP_REMOTE_ERROR.
>
> >       sre =3D skb_put_zero(skb, sizeof(*sre));
> >       skb_put_data(skb, chunk->skb->data, elen);
> >
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205144434.28458-1-kq5y%40proton.me
