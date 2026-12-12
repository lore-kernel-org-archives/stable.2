Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797045831;
	b=MdJtM6mD4CVajM9p7/Mjd/UQvFQmoSoQRWRQ6zUV5iDoyjWsi7HWD7dkrqjZkoB1Hbc7
	 JGgr9849/cem7iJsQ5gBIh6bQmv0BNLoNHvZTTN51FGiaBEtmbLfSnILHv6zfJ5TDaYHO
	 VaCQMNx15lKyX2L57261bcZeKG4ramME6UwrHWLRYsxMNoWxRZyDiYtEb5LzOKhQCjfMv
	 +HxXYM0K1IdUFS2FItVsz8VeLbqLY1fozSoC8yiGEfaLySRyvT31KAC8lRS6sKDI+75gm
	 Uz27BhFmPe7sGROGJEILGXF8Fpy9jnBCxGe3AF0tKwIDU74m17rpUkNIPX+PJCjnwUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
	b=1yc7yTTjDnp8q5flejxzDMraowIw7hOZ4U3ACZrnA67PGJMmkD2IWb5SMIrkiIwCX3Dw
	 dEU8OYgmjkzHnR9VGkSwYzCiyqoz46IpXTaVWonJeFOlrgHaBRqHPhb+LR69b4Or+56fJ
	 JV1sq1945LU+4/EeJ4TKgpDGnsxXyfTbtNTRaoPJmon7Gy/bRUDBSK7sLP7JOQ9CPA9gz
	 zQLb+fWAzobkdNdNSNPmgFML4EtEmBIbRa+xbH57NLj3YTTMumf/8rn8Ibnf7JGnhUo//
	 xkLSQjjld80UMmWPbDJDeVUYHjDF38nJr+okT67iri9tbcV76wB1ilaMCGmIA9WU5Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPPyH3wT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35427606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 03:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35427606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPPyH3wT
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so14118717b3.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:23:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797045829; cv=none;
        d=google.com; s=arc-20260327;
        b=b3wrXpuNRg6XIAhEegiBNOyDHbxRVuXr5RLQKkJaakYPtyJ8mLLA42YiRsHVrp4Pjy
         IsDUDl0ONUXfMKj87Q8K4dgUqiOU9amT7mE9lXCddDHbANwHmCPscUk8RAUjkEARMMrp
         iVRqrGtrL0AiVImGhC+8DmP7/wqpEn0TSFCDXj30+5Mw2I1RLH+dQi+LTU3/YAowCW70
         T0+BpSbSq03iRzpywb3OeHtoN9+kRDhD+h6hau4bXlplFufZySEPA1pc+gquyM2Md7av
         otXnzSXYkZlaL/UZLEIqv2UvbN7s5zuoQg4stA23NwtAAHevBgIDnsnbHxlqoYomomsd
         AaFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        fh=KUvG+1Dgg3vbIL10crGLot4LLZEt3CnRY6gIsBgawVs=;
        b=Nj5IcwHQWbe/flr8I7DYL6NV/kUfug/xPTrmhiQe9663gdByE+qlrt/ZBuHeiKW7vH
         03BeTTlCDvgvFw+Vuw6OeKIoz+4xTKjKGvK9H/5kfqxbSYYzdS2BQC9knvDWRuA/NzcU
         bgksIVzPE4nKBOg41h7Pq5EqwtvYPYwny2UAQ14uQXhILtdFLMMFGCRBjR/QSuUf/5G6
         f4s2tYSBkaWeB25Xw2xTb9MH/+yyiHGkXUGvH+ammbZ3aiGfUkQg9gOzzHTRE6zc54gS
         dQl14raQ6+ZuRsH/eMCl0JHdNfdR2CkJMUbicqMm3/8qjPgsIRRrmfukn0bM7Sj6jBIo
         pt9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797045829; x=1797650629; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=rPPyH3wTc6bjCFjKGOB3PhwT9OxLRZ07d7x25DwO3Q87lkxWg6ZU02W8GpICvIfCIf
         7GppT/cwZtiDLU+DqSEtPpX5poULbajzclfLu81YN3zTqYgi9kA+7Bgw5by9MyLKAqAw
         0UjPEge5JgRTYNIQg/WIDmiF7foiczG2f0rOvXZA94bVT1gpFZGX4morJDWPE/sS8QPU
         eFYplh7Zh+FoeSfhqBGn9iwOZJ5GIbporV1L+ZlG5ipwglaNnf0yBvnmj4y94wiZ06Z6
         EM144SWRsi1+RyKnNCpNAjkgrqxTQBeuUWqmNyO7OzUR8ijpqdvaGz3FdOycXmjQSdjY
         kXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045829; x=1797650629;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yL/J8E9XZgHXI2sifr6b8kEZJoq0c8FZtbUdtAE8oBc=;
        b=WxclfoIePXgSoZ67kAgRlp026S6tmprhxJpPkRz5wyW3fMOuE0a5HtHvkBXY+/sM6p
         YwhIct27OAE+YoyJfa7uYjgEU5cWnhD2HIQJjCEevI0bLzRfFsIV0B8wxcsGOX5j8E8o
         FgaymAoauTluUVy1QMtGGFCwSByEIZZcednnVB2Tv+C8yINO6tf0q5EzAX32pwsirBwa
         reHXMMI4IDBM94CVed4FWEDQMLbQ36X1YeMipZpJjLZyJHycFh9GA24x5iCGHesiTOCQ
         WyUlrx7X0fyc7e3U8rAWQRma97TUHUXOJ57gQuxqTNaIHUerZ9gJVIpILg9hyA1iomtR
         V/bg==
X-Forwarded-Encrypted: i=1; AL+hErEfQmNwBtBy9u1lrQfkp+0JwDdTtUpxew+Kdqupw4qQmuASeEx85VJ3R7X9Kv/FKwxBKGK9naE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp8coCI7ZzXDR3PcnC9S0T8TMVcNWtbhapBZVMVw9KQ17zjr9R
	3fwfgb0KJwsTktKWH1jkegj95XQw2w0+GoFQkyEi8h5N9jNai9bIOzQZZ+YXKMK2915BMxyJ0o2
	03f39BbRff9cpagXQeRms3On8uUscbZQ=
X-Gm-Gg: AZFdTZfTJa+aeQKMlANRpRqE7/rp52ziiJ8KxIMFzs8/DiMUu/sr01cQf2v11ClkbBK
	bEVZ2MrggFipbN7EAmfF4KnwxGq/u4jCllq9JIgB01oXmqxtRrcr23UuInSOgv39QiR+eERnXCz
	MFTXAgLn4otU3tsKVPUZeG6aMuUKgOi/NaIYf9tB+1FocclU1y39FzxjQa12bSjyATFwN2wicBg
	yuK3DBuEJAByS4LyPOdYGvncrvyllfuRyEhykS7b3gd0ozEUIgmNu7Jxghryp1igeJlcRoF+c4r
	/Sve9Pl4uP5dLNki4KjiHiryQsgVHvHzwF+PFXiAXeQeiU5ymyIOh130QH4YiRS/ubKUUrnhaDP
	6ymQfty2kk2SMHmHpjz/vUIsMNJbjZf3YvZ2cOj/L+1v3sMs499YdLPQ7vHQOzIlwNVKQCHjRzm
	UWlWQ4qSVGDNuGfDdKdCQNkfI=
X-Received: by 2002:a05:690c:6989:b0:8b7:5eb5:9f72 with SMTP id
 00721157ae682-8b76fd1c732mr4442627b3.22.1797045829208; Fri, 11 Dec 2026
 19:23:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-vsock-l2-v1-1-762f8b038216@gmail.com> <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
In-Reply-To: <axyPnjL3LdXPtPBz@devvm29614.prn0.facebook.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sat, 12 Dec 2026 10:23:38 +0700
X-Gm-Features: Aa3M54rffMuHiAcIGCVFomJfvbeoY1wEh_bB-4cmbFXmjrcz-t_JLQRCHFumAQw
Message-ID: <CANdk078iLKjd6tbmRhiv1omuoPRWTWqCRuaPmjQRXLsnuMnpRA@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_net=5D_vsock=2Fvirtio=3A_account_TX_skbs_to_the?=
	=?UTF-8?Q?_sender=E2=80=99s_memcg?=
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bobby,

Thanks for looking into this. vhost_vsock_alloc_skb() has the same
problem, and I've confirmed the queued skbs aren't charged to any memcg
on that path either.

It turned out to be a small change. Allocating with GFP_KERNEL_ACCOUNT
charges them to the vhost device owner's memcg (normally the VMM),
since the allocation runs in the vhost worker. Charging the receiving
socket's memcg instead would be the bigger change, so I'd leave that as
future work.

I'll send a v2 as a two-patch series with the vhost change as 2/2.

Thanks,
Jonathan


On Sat, 12 Dec 2026 at 07:04, Bobby Eshleman <bobbyeshleman@meta.com> wrote:
>
> On Fri, Dec 11, 2026 at 04:58:24PM +0700, Jonathan Bastari Thamrin via B4 Relay wrote:
> > From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> >
> > virtio_transport_alloc_skb() allocates every packet with GFP_KERNEL, so
> > the memory is not accounted to any memory cgroup. A socket's receive
> > buffer can be raised to VIRTIO_VSOCK_MAX_BUF_SIZE (4 GiB - 1) with
> > SO_VM_SOCKETS_BUFFER_SIZE, which needs no privilege, and the sender can
> > keep sending until the buffer is full. If the receiver never reads, the
> > queued skbs stay in kernel memory which the sender's cgroup never sees,
> > so an unprivileged task can hold far more memory than its memory.max
> > allows.
> >
> > Allocate using GFP_KERNEL_ACCOUNT instead, so the memory is accounted to
> > the sending task's cgroup and limited by it, as AF_UNIX and pipe buffers
> > already do. This fix doesn't add a cap so a task without a memcg limit
> > could still queue up to the buffer size per direction.
> >
> > This issue was found with the help of Claude Code and confirmed with a
> > reproducer.
> >
> > Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> > ---
> > This was found with the help of Claude Code while reviewing the vsock
> > buffer size and credit handling, and confirmed with a reproducer on
> > v6.12.121 (KASAN build). The code is unchanged in current net.
> >
> > Testing on net (7da4f133091d) and v6.12.121 with this patch:
> > - the reproducer is now stopped by the memcg OOM killer at memory.max,
> >   and memory.current follows the queued data
> > - tools/testing/vsock/vsock_test over loopback: 44/44 on net (test 33
> >   only prints a G2H transport notice) and 26/26 on v6.12.121, where all
> >   26 also pass without the patch
> > - checkpatch.pl --strict and a W=1 build are clean
> >
> > A reproducer is available. I am sending it to the vsock maintainers
> > privately.
> >
> > Not covered: skbs allocated by the vhost worker for guest to host
> > traffic, which take a different path.
> >
> > An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> > SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> > could break users who raise vsock buffers for throughput, so I went
> > with accounting, but I can switch if you prefer the cap.
> > ---
> >  net/vmw_vsock/virtio_transport_common.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> > index 1e762a480df49..ab90046a038c7 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
> > @@ -227,7 +227,7 @@ static struct sk_buff *virtio_transport_alloc_skb(struct virtio_vsock_pkt_info *
> >       if (!zcopy)
> >               skb_len += payload_len;
> >
> > -     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> > +     skb = virtio_vsock_alloc_skb(skb_len, GFP_KERNEL_ACCOUNT);
> >       if (!skb)
> >               return NULL;
> >
> >
> > ---
> > base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> > change-id: 20261211-vsock-l2-c062f141cc3e
> >
> > Best regards,
> > --
> > Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
> Makes sense to me... but I wonder if it is totally complete.
>
> If I understand correctly, this changes at least any skbs outgoing from
> the socket to be charged to the socket user's memcg. It looks like
> received skbs are not though (e.g., vhost_vsock_alloc_skb())?
>
> If that opens a can of worms, maybe it can be future work. This patch
> looks like a reasonable stop gap to the loopback issue.
>
> Best,
> Bobby
