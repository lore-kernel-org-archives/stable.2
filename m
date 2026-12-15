Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301310;
	b=zdWKcp34Plxybd36Z4maJ077DgAz1RWgEtEEVQFcjL24RpoANfwfDnDgUdLfYiYCVUDy
	 Fuo/3D6b+hGHQ87kTb23Q4Ib0Dl8WSvrheiFR1wHfqLSW2vao1/uMeoPzRgpO9wOQMrvU
	 LkiInNHVqVLcvYlgSTFV4m/C5sGVKXCVDP1M9EwU3LGxeF0hdUtlxMotg1T4ou6tUTAMg
	 OdNrH7OspOPqbyiXE6tBrv4JlBORCDRIKdWOqsTdHju6lxdSNTteE0fgxcHAhSIzNhU7K
	 cHfJvDS7Wvx35IWWAp2uO+dsoS2roBY3UqS6TaygwzZXXgl6La2TFRmFDPmc9CVUT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
	b=ZjJAgEj0JvNMbzMMxIFpfH49DoI1zr/C2AK8LPOk4P4ibvZrF6NTqrmjRwjYDa5LO496
	 ffFvtKl56HP3+r4Y2HNepbwmvPW1K6CVZa/i0vOTyRtBf5DKuD2TnnhdJWzcfobSLS+QL
	 ai+SVLO6qsEB2HpI0oPkMk9uso77VgnfQ5WnAqGf73zHwAwu2Qbe9nXNrzMmpPx9uUzPi
	 uprl6YaG445uGvTigJwDJZVJcGdDD0ci4PGbM9DlftEP/8GSQNv3H8SmzjvgXWw9CDz4M
	 xfe+o/lxWTQKrI1BN/MAh1SkkvlgozOtAi/HMPVsVMtxhH26NmCOg++ZPS7by6nvmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5522606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5522606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFOc9Pqf
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c92342b0dso48603685a.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797301309; x=1797906109; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=bFOc9Pqfyw88/pBtOjSeWmz4G2wqgVIFdYFSAywOS2NxUsoIPFsS5Kg3rg6IfaYo1W
         nghaZjtqPSfr8DL+TfF+4XwBAuss9x+ia4ZB2i4dnWkIJY99GQqjAl3CiYj0Zd/4yo/k
         p80toNaOvGyJgwyXwKOKxSmzCAsHbVYKgBCJekvBXXFEVzZe57yhRVEfU5SfyICFRdH0
         O+YSZYDWuA3t8CssNDkupz0/FFgy7t/HYHZGUCIQbCjRFEjrxSo+G9EUVvUoOBD/UPu8
         uD4bdATMwkIjjJjgXi8lter9Fx0Lnk8Hj9Q8nj2v5JYYFsw7P1NC2IH43PqJlZ78XYFj
         yj8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301309; x=1797906109;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHL4gS+ij8+UuK0glEfepWShGDcb/LL5O6ilK4gPD1w=;
        b=snaS/VfA+R8a2YYhb8gtBTVt7hY6OdkDpInP1ZxBXNcvsfwk6VDGP3v7JYNhGPA9zB
         GVSSRchcKR4ex1cXlV5z9UKsLTb48yydpe1Ks/X2CRPb7Md5pSGo2AhS3xEiXsmFvUwH
         z+DvSQNOnmJXrDaKiUT7JUmKnMpglF/rmMivhcnTc34/Z8s+tVv55a8RY/ITgczR0QiX
         tM9pWi1SeK3mv6LpkwO/ic8bMSBxCs1wia2Qc7+Ow3C2tH949n6Ojuf0423v0Yvu9xV3
         lSR097L8f8+qNO1znwFsV9ORZXoRDo32xZNZNQwyTdjDhrpCJORnS2yTeyM8etTt6JcI
         UWbg==
X-Forwarded-Encrypted: i=1; AL+hErEQ1z4Cf3wCHDmXrcDMirndM0nmDbizx8KvFo/iMr8aezO6ekQmhORv9MEifEgfCpa8hx0lYwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2z0dEv7NBbGYTUn7kH2XCPkvxZF19yw985s+HB6Mhx1KvcUyM
	0gb+icV0mSVPBOjfYqMLX3sBwFvpS7P5uIY6VWo+F37FRSF0sDEYMGFliYr5qipa6cH/lduoAn1
	H5Ux1Ktvyug==
X-Received: from qvbme7.prod.google.com ([2002:a05:6214:5d07:b0:923:e1c0:9c26])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:471f:b0:94a:b3de:28b7
 with SMTP id af79cd13be357-94b0027e5dcmr1724473785a.53.1797301308528; Mon, 14
 Dec 2026 18:21:48 -0800 (PST)
Date: Mon, 14 Dec 2026 21:21:47 -0500
In-Reply-To: <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207213652.1989-4-xiexinet@gmail.com> <179693874679.3148.16785131524602559735@kernel.org>
 <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
Message-ID: <willemb.34976ac9d67fe@google.com>
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
From: Willem de Bruijn <willemb@google.com>
To: Xin Xie <xiexinet@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com, 
	qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev, 
	bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com, 
	liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com, 
	lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
Content-Type: text/plain; charset="utf-8"

Xin Xie wrote:
> On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> > Is the order that verify_udp(..., input_order=True) checks here
> > guaranteed by anything other than timing?
> 
> > Is one second enough for the cutoff phase?
> 
> Both are timing margins in the test, not kernel behaviour. I have not
> seen either fail, and the test passes on the netdev CI in the normal
> and in the debug build. 
> 
> -- 
> Xin

These are deterministic test synchronization bugs.

Please make both deterministic in v12 and add
> CONFIG_NET_SCHED=y to the hsr selftest config.

pw-bot: cr

---

- Local batches 1 and 3 are transmitted synchronously in hsr_dev_xmit(),
  whereas SAN batch 2 traverses veth_xmit() -> veth_forward_skb() ->
  __netif_rx() (drivers/net/veth.c:326) onto softnet_data's backlog.

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.


---

- On CONFIG_PREEMPT_RT (which Patch 2 explicitly supports) or when
  booted with thread_backlog_napi, use_backlog_threads()
  (net/core/dev.c:219-229) is true and draining always happens
  asynchronously in the backlog_napi kthread rather than inline at
  local_bh_enable(). Even on non-RT kernels, ksoftirqd deferral under
  load/debug (especially when gso=True expands 16 aggregates into 512+
  veth frames on one pinned CPU) breaks the 100 ms assumption.

- If batch 2 has not completely drained within lab.observe(0.1), batch 3
  synchronously claims earlier HSR sequence numbers and fails
  verify_udp(..., input_order=True) ("input order differs"), which also
  aborts all subsequent ordered test cases.

- Fixing this is trivial and removes the sleep assumption completely:
  wait for lanes_hold(caps, expected, {5100, 5101}) (bounded by a
  deadline via lab.observe()) after batch 2 before sending batch 3.




~                                                                                                                                               



