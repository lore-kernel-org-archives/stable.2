Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581318;
	b=svG6ZFj4mmKxoTIyYwg/aC5T/UKXYovPgtwWw+zefe1xM1KiS+7vKnwzpQ2467QqWgRe
	 t8t0D3P902IP8MF0CVuyDYhp4siUK/UQL/6r8jkK1yjO/v/0kQRbX/rtguabDzVHt8Ons
	 rXkCpYXjltKn2hMqy5TV5cFaqGZDLWxUYfTekg/TKpiXIp4go6o8EG6MObwRNeIu/leEo
	 iY4ehhsJsmAgwshZXwrgBiY1EG+zvt8cOHh2g1JjpdzxdjCCExFS4nF+gpDpn44UYWh9O
	 ZYQ/BaKntmA4n7o2WPzJ4FzW2ohPrULVyxVIvRIaa3ZwOylKQVtpc2kmhZ2d9NN90vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Organization:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Virus-Scanned:X-Virus-Status;
	bh=9xiZnncCZY/qPrWTxrisKDweaTTy8pNG6QyqWdlfrnE=;
	b=BDadDU+SWZlK6jKUX0V3CTYcIX8XiOpSH3r25W+XJh9u/wi27LD1Th7pW9XlxBgN60GF
	 9jG2itAz3fEQ015u0mmIVzqrJ6JymQxVItbZxFYewtdjl/fpP+p591eroEqpzv4EgbUX1
	 VFnYQFzIAqfs3Ny/y5MClz9c48lH23lnL3Unf5NYkr+yoxLbvJQGHmc9dgbw2rJ7pi0vU
	 9l62M95yNrk1zie9EuUlQEjNdPnw07l/u4owSW4PH3q4+gnyjExH2CdnnlbxjbvO9LAnp
	 +HGMXg/xztPgFqgw2nPZrEItWJ5ZlxMmn5uEGURmUEFskRcUTGYxCRbgC9NJ+Z5IFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=qxIHbqwP;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2831E606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2831E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=qxIHbqwP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797581308;
	bh=9xiZnncCZY/qPrWTxrisKDweaTTy8pNG6QyqWdlfrnE=;
	h=From:To:Cc:Subject:Date:From;
	b=qxIHbqwPn8Db6QqrFNsETR/lpFiJaFWpE5c1hjS4FzdJNMXr+pxW8Dq2KCLR6I2qa
	 Tis5wqcU0WK/0KJvWdF57ZoOKmgzXk074+GT1iRi1tmXxvzs+bvRfCsPT2LmA+AvMJ
	 5IEmAfxdbCYuj3BZ2cdYLw09U3M3ZodYSt6/FnZc1cZQvzMLzlBcS7mf2gIpoJ57Or
	 WJSI/8JpyK2L7VQPsNX0H9kDmTZ06DnRz2IEmIqKVFfnck2h081YaWNhXTUf72Nvvh
	 QBaO58kXret4Sggk7MPe7QgZaQfk6cSWEPFHMLRR8JDrkLXy98c3X+HEPK+LC4moY7
	 6yytqyGRrOZIQ==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id DACC55F8E8;
	Fri, 18 Dec 2026 09:08:28 +0100 (CET)
From: Rolf Eike Beer <eb@emlix.com>
To: stable@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>
Subject:
 [PATCH 6.6] sunrpc: defer rq_argp and rq_resp free until after RCU grace
 period
Date: Fri, 18 Dec 2026 09:08:28 +0100
Message-ID: <Rzqa1-rPS1qTcIymL-oJGw@emlix.com>
Organization: emlix GmbH
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

[ Upstream commit c479bde671cbe2f9e152834a8b0eb7c3c295bbaf ]

svc_rqst_free() frees rqstp->rq_argp and rqstp->rq_resp synchronously
via kfree(), but defers the rqstp struct free via kfree_rcu().  After
svc_exit_thread() calls list_del_rcu() and svc_rqst_free(), there is
a window where RCU readers that started before list_del_rcu() can still
traverse the thread list and find the rqstp.  These readers (e.g.
nfsd_nl_rpc_status_get_dumpit()) dereference rqstp->rq_argp, which has
already been freed =E2=80=94 a use-after-free.

=46ix this by moving the kfree of rq_argp and rq_resp into an explicit
call_rcu() callback alongside the struct free.  Resources not accessed
by RCU readers (bvec, buffer pages, scratch folio, auth_data) remain
synchronously freed.

=46ixes: 812443865c5f ("sunrpc: add a rcu_head to svc_rqst and use kfree_rc=
u to free it")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260611-nfsd-testing-v2-4-5b90e276f2d9@kern=
el.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Rolf Eike Beer <eb@emlix.com>
=2D--
 net/sunrpc/svc.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

This is the fix for CVE-2026-89545. It had backports to both 6.1 and 6.12,=
=20
but 6.6 was omitted. I suspect it's because of collisions and noone noticed=
=2E=20
Compile tested only.

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 2541044149cd2..a54fc57f3def6 100644
=2D-- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -963,6 +963,15 @@ void svc_rqst_release_pages(struct svc_rqst *rqstp)
 	}
 }
=20
+static void svc_rqst_free_rcu(struct rcu_head *head)
+{
+	struct svc_rqst *rqstp =3D container_of(head, struct svc_rqst, rq_rcu_hea=
d);
+
+	kfree(rqstp->rq_resp);
+	kfree(rqstp->rq_argp);
+	kfree(rqstp);
+}
+
 /*
  * Called from a server thread as it's exiting. Caller must hold the "serv=
ice
  * mutex" for the service.
@@ -974,10 +983,8 @@ svc_rqst_free(struct svc_rqst *rqstp)
 	svc_release_buffer(rqstp);
 	if (rqstp->rq_scratch_page)
 		put_page(rqstp->rq_scratch_page);
=2D	kfree(rqstp->rq_resp);
=2D	kfree(rqstp->rq_argp);
 	kfree(rqstp->rq_auth_data);
=2D	kfree_rcu(rqstp, rq_rcu_head);
+	call_rcu(&rqstp->rq_rcu_head, svc_rqst_free_rcu);
 }
 EXPORT_SYMBOL_GPL(svc_rqst_free);
=20
=2D-=20
2.56.1


=2D-=20
emlix GmbH
Headquarters: Berliner Str. 12, 37073 G=C3=B6ttingen, Germany
Phone +49 (0)551 30664-0, e-mail info@emlix.com
District Court of G=C3=B6ttingen, Registry Number HR B 3160
Managing Directors: Heike Jordan, Dr. Uwe Kracke
VAT ID No. DE 205 198 055
Office Berlin: Panoramastr. 1, 10178 Berlin, Germany
Office Bonn: Bachstr. 6, 53115 Bonn, Germany
Office M=C3=BCnchen: Am Knie 16, 81241 M=C3=BCnchen, Germany
http://www.emlix.com

emlix - your embedded Linux partner


