Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797132581;
	b=Jey86aEagPMByxIDkopuWnHONKYlGtrTx0T0JKcDqPZg4roTAZ+AfEQuw8Sd8O9MzzAL
	 LI5JxI1FmhlV6fujnjXcu7uIx08iEe0EQrC9O9fDxayYOFuEdrztQRK6bZP+I9TaBqtW5
	 JpP5N20pyhvAtkTRhFc/n8Y6KyvZ+sTBspPfZJgQhU3MWlTRTTnPml04Q1YrCwdOWfzuO
	 EtW37VVgOmRYiRG8spWAUB+IcjWPanHNeXvIATtNqWuRYBO+kaD6RW8Vwn9gt1jggDJv+
	 XeRZuog1T16f6ndfnu/mzWqe/BiZ7tWqJp3qocxGtqVTUsNa8F1u4KaUSpJJaKTfLaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797132581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
	b=xSPTREpagYR9/VzrAa7Ef8dH2xqkxSRrfmDKRooCnngxO5gE/zZY9idxZQYuqXL+5Cl3
	 KqW410Y0XjEu6k/Qj6dXRf1VnpMqPbu3bO710lcRunow4aRoUYKuvwScavhDC0TtpM78n
	 XBsmCnomBo/Q/iQLd3rYlf98FJMKyDP2NsasO74J4KvdkWkA1I7CNPhfe+q205ghdpb+T
	 1fpRcFAA+NWSz7m85FQlqPj900pLW1+kWjEbNeu4OG4GNUK0OZODH7ynsCSUNVyTkadIq
	 kyZvq0K1M57uofyPi9ga67Q7pVg+E8K9Ps1t4oHwK4GLcPPlirmIgTwTUmeQ+h1EF1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5kUYAc7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EE0606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5kUYAc7
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68048ac7992so2059435d50.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 19:29:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797132580; cv=none;
        d=google.com; s=arc-20260327;
        b=EQ/z4rzK0jcig50+Vd8TDdpXYeSWC1dwxJAn/EzzEx0o/hjKYF/tQdtPL+Amkso7xm
         ZNQb3BGwinuBrMY3MqhcTHkyGk8OlDvJMVXXmHNxtJNC2mmH01mGRh1FgefCibi39BEb
         RhiL4oyEBtREmwNhq1CLHGj2RPkjYAU+s9n4KELd3TqURR0RZ03l3pe+oSUHrxbfI0WO
         kCqkZsNbsdqpWg20zEm2YGUZ3n5yvzeE67YN/lIN8YDSe/mT0jSvUoOiMENU4I5t0C9q
         dPIXhNRr7ns7nu5GyEviAJegwbCA89Hdr21UUJbeg/N2yGjbQS4AjMK+hxvhnLKhYN/P
         vTHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        fh=wZq/YL6wfMSYS9FixrqTAH22CCj+o81AuQNTO0k0tTY=;
        b=bXPwptY836b9ElrIZOAGSFW2hOi7qdkmR7UHd0nxaPhgQMtCGvW/fw/0x/iCtcCdub
         /sEKVnjLJWzMXrg6kfDejnL+NMdi+X2apEbzDFNxO/DAtUb4JueVjDlmsgKkfJDDLSmw
         Q8N3qHwrODBkxL3oWdpzTnPz+zjtC4Ed9GYOUH2Tiy/rx7QCtvf70nRXYNvj7RpXu/TO
         ggM13n7P0kjmFbqKzYyz3zfDCiZg2xozxh7pRPj5me6ygPeu0D1dpkpT1h6EWicBcvxm
         tGRBie6gyIJBuAJpQq2xq26sBj7OW3zqKgPBqsW1aHVpJAyaO84lxMSiOab7Jj0EK0sI
         dLiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797132580; x=1797737380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=Q5kUYAc7n3VGXja2vyVk8nbXJDJRv/fqZ+hLXsg2syNxGGOe3JplVPOo0H+a+LwD1c
         4JvpA7KTKadQvGb0vhkGDHNeX+bhaiKnJDquy8eU/pArFJ1QJDgOSohu+9KMbKuEPtQL
         qbOpnruIqTOApWeXaiNPqw2TShzF67Oa5Cx87IlsFtqjyXCIlAp5elaXUwPb2OV2j8/i
         7IG28kagf1vTiHcHY4K9noNj7AAwhfmuEyHWlT3XKb5TOohT9QHeLmr5XdpoEFmK4kdb
         Debpnaz/IV6oIOrFATATi/xjii7zd53174mVlFhUfqnuGWI6B6T6rkpDxImY33KFq+27
         QxNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797132580; x=1797737380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sOBxrhjHtm4zcuyorrbf11ohNpuFOHc48zK4F+pVT/g=;
        b=c80FekPCm/rCILsoW1mpb593dcAJJ8rifhP4ICWdvqCWpEnw/BTm62oMxv1x44XMOe
         j6CYWnHk9aIO9moGWQWp2GchABZ3E68rBdtdqhwLXIdTPaRMNqjs26Pcdpy5nTqvT63c
         06EiHTS4NRGg5m+yzBftPcBorBFvdybErCQgkKkuLT/g7Ac+jOQqZscLg9huebONGZ/k
         mANTbAqOkvMu3QcWTnvFRKsA3JTFOwJoI4U+/r04R5yn0Idc57cWMlaIej2As2NNL7c5
         6r07QGpBzEWfe0YsKz/n6vFkEWaj0LCzhFzKojeCw2Hz25R0jdGHavU42RRyjzrPFvky
         dMDw==
X-Forwarded-Encrypted: i=1; AL+hErHfyChzF/2J+spnhRprUcZcCeFmxbZ3yE5HKCbZe2lQs/xI8WSv1s9pRMAPWmsoo71pay+vg6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyLNOXzSmwFScFaYmmrflsjH9/TVl9j/+E44ZhX/v/XzryBu3m
	w+50bcNjBRbUI86LZXoqzw0sqbHiTzxaDe389HM7HGvTUKmWCQHofYQB4FvwLfmZr68aZZKv3Qm
	7Nh8Co3jcwDmU6rLH3FkvTD/1lZZIxOs=
X-Gm-Gg: AZFdTZe05hX8Ehk2XHEIRMNKIPHShfsyXNny6vqbMgNvJHu03rPQqFMfvjXKT8xRRAO
	4LIONhX0pFgKhSZMcEAYyZ1VtyAwj61vQkM+yMxWWcQZ+0Oh69UELwiIzsblwRCjYjTXUjQ3r/u
	KinWnxJs1ToZDHVdlg+6PKVBLXgCfHj+oQeWqCyr6D7zayLhDgfwWoqwo4JB7/DKHgbMLSnHQf3
	+SCQbAQdHeTgGOgySkV0hdCm0lg41sX5rUQUeRwiVPpt1yimRtFfTffxhwLuO6JgNoMCrW6plCu
	SQgG46SdaS0VxK7mpGrBhm5anEdt7km+uVMf/bDgOs6ApnOAgx86oZyHkNjRd6Hzn2MEbCv49te
	h23Ztuf1dREZZzgyoCD2jJ6KKkE/6svnJdH2a53ccmluEqwRTi4yAXPQcABxB7tI8lIu4gSBpD5
	ZV9XzDK9eu3YzUavldRbjK6jV+UuKJgghwrIOzqh3t6goCdg5kyNd1d8f6lu4U46kJZyx2Dafhr
	pD7Pptz
X-Received: by 2002:a05:690e:140e:b0:67e:58f:5736 with SMTP id
 956f58d0204a3-68067df6275mr625603d50.77.1797132579752; Sat, 12 Dec 2026
 19:29:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
In-Reply-To: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
From: JonathanBT <thamrinjonathan@gmail.com>
Date: Sun, 13 Dec 2026 10:29:27 +0700
X-Gm-Features: Aa3M54rMkTl15PF6tMVxN9VgASQOvot11SkvY0cBPi9xocdhoSnoJCQtMl2U6es
Message-ID: <CANdk078P_30OFkrU37_E5Jy7YO-JGzN-RMofR168cWU5smv=fg@mail.gmail.com>
Subject: Re: [PATCH net v2 0/2] vsock: account queued skbs to a memory cgroup
To: thamrinjonathan@gmail.com
Cc: Stefan Hajnoczi <stefanha@redhat.com>, Stefano Garzarella <sgarzare@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Self-NAK for 2/2: a guest can send OP_RW packets with len 0, which
still get queued on the host socket, so charging only skbs with
payload leaves them uncharged. v3 will charge by op (all OP_RW,
control packets not charged) for both patches. I'll send it after
the 24h window.

On Sun, 13 Dec 2026 at 10:06, Jonathan Bastari Thamrin via B4 Relay
<devnull+thamrinjonathan.gmail.com@kernel.org> wrote:
>
> vsock skbs built by the virtio transports and by vhost are allocated
> with GFP_KERNEL, so data queued on a socket whose reader isn't reading
> is not accounted to any memory cgroup. A socket's buffer can be raised
> to 4 GiB - 1 without privilege, so a task can hold far more memory than
> its memory.max allows.
>
> Patch 1 accounts skbs built by virtio_transport_alloc_skb() to the
> sending task's memcg. Patch 2, following Bobby's review of v1, does the
> same for the skbs vhost_vsock_alloc_skb() builds for guest to host
> traffic, which charges them to the vhost device owner, normally the
> VMM. Both only charge skbs that carry payload, so control packets
> (credit update, shutdown, reset, response) never fail because a memcg
> is full. Charging the receiving socket's memcg instead would need
> sk_memcg support in vsock, so I left that as future work.
>
> This was found with the help of Claude Code while reviewing the vsock
> buffer size and credit handling, and confirmed with a reproducer on
> v6.12.121 (KASAN build). The code is unchanged in current net.
>
> Testing on net (7da4f133091d), KASAN build (v1 of patch 1 was also
> tested on v6.12.121):
> - patch 1: the loopback reproducer is stopped by the memcg OOM killer
>   at memory.max, and memory.current follows the queued data
> - patch 2: a test program that drives /dev/vhost-vsock as the guest
>   shows the same before the patch and is stopped by the memcg OOM
>   killer at memory.max after it
> - tools/testing/vsock/vsock_test over loopback on net with both
>   patches: 44/44 (test 33 only prints a G2H transport notice), no
>   KASAN or WARN
> - checkpatch.pl --strict is clean
>
> The reproducers are available. I'm sending them to the vsock
> maintainers privately.
>
> Not covered: rx buffers the virtio guest driver posts from its refill
> worker, where there is no task to charge. Also not covered:
> virtio_transport_collapse_rx_queue() copies queued data into new skbs
> allocated with GFP_KERNEL. The uncharged part is bounded by what stays
> charged in the queue, so it is an undercount rather than a way around
> the limit. I left it for a follow-up.
>
> An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
> SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
> could break users who raise vsock buffers for throughput, so I went
> with accounting, but I can switch if you prefer the cap.
>
> Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
> ---
> Changes in v2:
> - Add patch 2, accounting vhost guest to host skbs (Bobby)
> - Only charge skbs that carry payload, so control packets can't fail
>   at the memcg limit (Sashiko)
> - Link to v1: https://lore.kernel.org/r/20261211-vsock-l2-v1-1-762f8b0382=
16@gmail.com
>
> ---
> Jonathan Bastari Thamrin (2):
>       vsock/virtio: account TX skbs to the sender=E2=80=99s memcg
>       vhost/vsock: account guest TX skbs to the device owner's memcg
>
>  drivers/vhost/vsock.c                   | 7 +++++--
>  net/vmw_vsock/virtio_transport_common.c | 6 +++++-
>  2 files changed, 10 insertions(+), 3 deletions(-)
> ---
> base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
> change-id: 20261211-vsock-l2-c062f141cc3e
>
> Best regards,
> --
> Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
>
>
