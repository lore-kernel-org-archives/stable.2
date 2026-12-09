Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826681;
	b=e0BEK2LF74gY85OHj9lySHsv/zY6bXIa0e7kofR0/whHOfs2hZOnaOF3HhhOge5796NQ
	 GM1pbOtROWcHfPdJ9phvvck8ML0c9mtwmCkHeqn2Rde9MvoKi8Y0qCuF56MJrsvYXQZ24
	 ZH4CYCUIxELYd8ry5goOyZekUHlm7+s9eiWfCsXlBUpxqqs7EnwXanfq3/kZPu/gBK6sa
	 xZDoVAH9i6BE0wKJf0suPaOhGRQHaA+EvwMQHFlxqJ67NpksCyhr0CQMWeuGOVbuYQnk7
	 p9YHrJ3FRU0yx4gjOxyeywBaZ/V3kUJw+K+lSxQfjVfe6s2ZXFYgMe9GfNONAOVT2bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826681;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=SCyEbIrb4EwY6TMYc5+Og88gxCqs4XqyUPyQpCRWmhs=;
	b=5Nm4aaOmKijCzDjdp+YUgznUZuxbHepAAeILn2wsDSNF+wRvORRet/wEsLTD5IcFg4z3
	 OhRMMfZWoLUYCCet6/N7JQ6LkK6DRrn9SalYUKLri7o81TmQ/51JZ61FSWf0OtUsQCg4l
	 IR6GmxHexm1AMrViYcMi7I7PZYjpu82DaoF4xIYcwO8s4VAhe1e0MuNyxDEETkp3yMSV+
	 io1DXvZdS3aJWn4VSdo8fvUzBw1iY9QVa/QXjncpugXx3j8XEGHcBDtH8jz3HnM8GZhvA
	 9oezVW4BA++rOMO4hGo/930ypMV72gvMLbvHr0ZKuKF77oJK7xBIExyaCowF8cqAINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNPh0+aF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECF0606A334;
	Wed,  9 Dec 2026 14:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNPh0+aF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24271F00936;
	Wed,  9 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826681;
	bh=SCyEbIrb4EwY6TMYc5+Og88gxCqs4XqyUPyQpCRWmhs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=PNPh0+aF/DAf5ftq2eQXKwHbL3vGbB1z+hMyqdFPS8BBKUzw+vXxUzcWS4GoTvCpM
	 C/mUkRdGIjVVJR2WsQqFHDuMO1kFSbkdQXYfwX8fMZRY7TzLBqueuO1dePbIKV9lEj
	 KTBXrMBTwQGx3FPCtyzGu50/zZ4zGZZafxPPbL11U7HRM79Ka/RWRSY0vHQmKKEfho
	 y4wnWUZMRKaQe6xHSFVKGHfPa2LopDjcOUwb1psVAIDwB674rC/+0S+ApjwRpY3gqr
	 E6RIq+AO1kjNZqyNWAszj0xxHZk4+tlQNy3tCnsAE/ZVFlybuWkfUy40BC+nAid0aA
	 OjXFOgpQI6bjw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 33D5278006B;
	Wed,  9 Dec 2026 09:31:20 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 09:31:20 -0500
X-ME-Sender: <xms:OGYZa2rOA-2slzg9jtTDKyz7dzkggsGvIazudwECVIULIUCKHtCOCA>
    <xme:OGYZa_fyWGeJlAbYHGof-mZbV3mFpxFh7-sQIvFdS-JYKcy3de9nOUvFrxj5maKm4
    pRqhEL1Zc6u-oVVQoslDjDAJMxZV6VUoL6RcDrBqjFpUxQV_CuhuHku>
X-ME-Proxy-Cause: dmFkZTGmm0GzSz5/5njXvJUQ2iZVErq+BawYnmjPb/XbwB7LJa4q2yPAY+EXDURn65fdHZ
    74RRq9UNuw3exUfVWhTIpcUHSTbLdMXIKIxqiTotOzP9q8EBJGcM64jXM1YmZze/yZfyKs
    xR8oou2eF9/wzTYkO1CC9gri1JA6Rx6npdu1SLOKgXQeJhPPVv4o6AFUCsbE5y/9Ld6GnQ
    wzHFHvfu3Pf+5ROdrmDpyogVVy5YqMNda3/K7ixrM81JJhVte77JPHFqdVGqqOUuhQfTDq
    SfQ3S7wilJzGDY3BdvmB4L8ZP7iMWxR7t7kuhZYKSMN1wQVNuaPdybUQwX6ucx5dnNzcOw
    f5dzAQQa3C5DM/LamY81SYFsyOe2N1S7tT6mF9JqlPMe6zndxbrcmwHNOce3isNhV7oIdq
    CKILOaFiqXd9wzTpdKIA8s/t4Qf0PrbQ/2SvcF023twmCqhxmjiVRuyr9Ln9oDc/26VoqN
    6kkmTgr3QJZ06xCy2Gusr4SQbm8WnKpNQJ328npyFqCXJPDFgR0/SmmbYNuTcQtYKucPAt
    xkn8NMse5cx12INgl6anK3sC2gNa0rfPL0eaYnIKtBAHvOj6z9yn8Tjunph2+P6iZHO9FM
    yA+BiA9mGfrcBLsiNNSXhME4TEqhS7q3gOOsA8KF0J2DO5AUT+skNznORaOw
X-ME-Proxy: <xmx:OGYZaxQUgIncq-uK41sWVSbR4nobcuGu4Qbw6DuF7_rcedlC0nQ1Bg>
    <xmx:OGYZaw6JMRPYOks1D16PZ3fS39MavtkPukJBWRWYLbcegJDSF_Zb9w>
    <xmx:OGYZa8aW3dRDPvrjqmWSXLAVFJ8Dp8bPhxOCkLGvPcxek829HWMtEg>
    <xmx:OGYZa8azfLAybEbLdG1VfmzcO7y6YdVPxJQ55xHEfbbwfupRPL6rjA>
    <xmx:OGYZa302kbh9fvhW3ALiwb4GeW7Sy86hqPDFRMehf8hxsf9evW9JY4aK>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id E98ACF60088; Wed,  9 Dec 2026 09:31:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AYdJPS_l6_-o
Date: Wed, 09 Dec 2026 09:30:59 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Rishikesh Jethwani" <rjethwani@purestorage.com>
Cc: netdev@vger.kernel.org, "Jakub Kicinski" <kuba@kernel.org>,
 "Sabrina Dubroca" <sd@queasysnail.net>,
 "John Fastabend" <john.fastabend@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>,
 "Simon Horman" <horms@kernel.org>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 "Willem de Bruijn" <willemb@google.com>, "Tariq Toukan" <tariqt@nvidia.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Stanislav Fomichev" <sdf@fomichev.me>, "Joe Damato" <joe@dama.to>,
 "Alice Mikityanska" <alice.kernel@fastmail.im>,
 "Randy Dunlap" <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, stable@vger.kernel.org
Message-Id: <1796814038.1.18709.0@kernel.org>
In-Reply-To: <20261209030310.1207320-2-rjethwani@purestorage.com>
References: <20261209030310.1207320-1-rjethwani@purestorage.com>
 <20261209030310.1207320-2-rjethwani@purestorage.com>
Subject: Re: [PATCH net v4 1/7] tls: device: keep tls_sw_fallback() from encrypting its
 own output
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 8, 2026, at 10:01 PM, Rishikesh Jethwani wrote:
> Make tls_sw_fallback() pass unmarked skbs through unchanged, and clear
> skb->decrypted on its output. Backport commit 7a4b2f431908 ("net: don't
> fragment decrypted skbs") first: otherwise fragments of offload
> plaintext can also arrive unmarked.

Hi everyone,

This intersected with some TLS fixes claude was making and it flagged
the patch.   The bots claim they made a reproducer, but I'm not sure if
the race they mention below is expected.

[ ... ]

> +	/* Pre-offload data or tls_sw_fallback() output */
> +	if (!skb_is_decrypted(skb))
> +		return skb;

It looks like TLS data can also be in an unmarked skb, and this lets it out in
the clear.

If one thread enables TLS while another one is still in send(), the data from
that send() goes into a new, unmarked skb.  The next TLS record is then added
to the same skb, because tcp_sendmsg_locked() doesn't look at the mark.

The bots tested this with a module that makes veth claim TLS offload.  With
patches 1-3, the TLS data was readable on the wire.  Without them, these
connections hang instead.

The same race can also trigger the new warning in patch 3.

With the change below on top, the peer gets all the data, and the TLS part is
encrypted.

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376a9d2ef..63b91b8403e4f 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1253,8 +1253,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 
 		trace_tcp_sendmsg_locked(sk, msg, skb, size_goal);
 
+		/* TLS offload data needs an skb of its own. PSP marks its skbs
+		 * without the flag.
+		 */
 		if (copy <= 0 || !tcp_skb_can_collapse_to(skb) ||
-		    unlikely(skb_frags_readable(skb) != !binding)) {
+		    unlikely(skb_frags_readable(skb) != !binding) ||
+		    unlikely(skb_is_decrypted(skb) !=
+			     !!(flags & MSG_SENDPAGE_DECRYPTED) &&
+			     !psp_sk_assoc(sk))) {
 			bool first_skb;
 
 new_segment:

-chris
