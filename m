Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587156;
	b=lfVL95hcdVIMh0ESkO1faKKpNKfRXe7cVtd9edfvFzj9S+6UMpp40Kr7utPSmztk/ZJF
	 UINv8e7u2FmgmudgqHLm/+dtU+9WMlYZuixN9j/mXmY5UDyx+cJq3OULQOm7VGfLDWvit
	 2EtNictmYA7aXhju559plOYBDVQrVN+QVH1y3904pPmU0voIp9jhWQ1aPODDKj7k4oaLF
	 knDRG5sEzz0SiMBibsihI41tIrK2BgtAbZApIxMbyY3lnYjHgFL/gpPQa6+jDk0cMdfL8
	 CJMyCorBpKFY2KiZ8rKDJtioDEWHPF3TSr4QRnK+qCK0J7WsVd84khHztBKaE11CNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
	b=qwpinZcX8XQMlMuU7Sy831zC2DQKvi/T1jYmpRHnr6ab9CcF1OSvFqa+k0IYrV5SJLLH
	 TIjDjmuXHkZPWb22TA+ewzjE2zQ31pAwWl+jIlzpIlct2IZWEy8V4M9QiXtX7gUzbb+q6
	 kKdmewTP1GbK08nMyU4altV11MeqmCkqqYERE/Fp0+uKpYTWig0G9kd0Hd8qWY2HymRg3
	 qtDaPVMPUhr5NW3OpJlgsmq2sNQcsoMDonDemMTp+XkOgJSY8K6yUFPkElPdXgN+5Ivtx
	 HgaRRFWbsdZ8rzkgU77pUYOL+U7LU0c1lpKmPtDt08WJ9fRCboEE/KTsl68EZcn9IEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C0D606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C0D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L76lDewg
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56c8410f28so1244333066b.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587154; x=1799191954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=L76lDewgPnqknlhTAnLZkquJY/2cN8svuNEn/030Wsp0cgjeTTOrHv8Y1Bw4pR7G9g
         GeALILQKNPcYX7zirJRA++ZrrsfwOL+SB4thIAavYvAyHOD9VfOkrIM7cvROhbqeX2JD
         17DU3WNIlnDWX2yGDtGO9m6O8NNScSDXd2VHxI7xApfnBcY4CmQJr6FFaKwed1tcwj9D
         tQxJX7g8SwyfNIA0sFhsug1vME0hDRNc71i6jvU5l2Rws19FRT/KmDbrBwnN6RKK0Hqe
         BIfAsKsQuNRH/HdinIEr36UdZqw1iIO1bYY4E5HjOrClRqI4UyyigBqXgi3RCIpszi2G
         QuLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587154; x=1799191954;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SRD0DDFy669Z3oRaqZ5pBU1GRluLns05EIUcpLl991k=;
        b=Uj7y8I8TqWRNJHdsZsy1UBTJXH7eXGT28zHD2BjRpGct1P8kat0jcfQOUVAiGl92AA
         sn3dNWzZsZ37P4Xi3vKLwZqp9prvdjqvQLpuDvU+UgSaSuLlyxAU74cQmg1yqK+XsKuq
         EsBPyCyy0/USAJrhWq+6EEaYuRBVF9spSZoGbvkFqF185En5yY1MYWj1WT0vsk4WG7Ng
         hxk8mes4SftHk90d6OM/DYWG0VQy7BeOIq3Pfaq4lRfDTUvlLX1dTkhaZiod1rnCyb08
         fVTMIgJBn0KUe+OkKOVSJ/wkXhzhw25/6O2aa40aBI8FugGXBR+NQKa2n6J3+WQetJZ7
         QYFg==
X-Forwarded-Encrypted: i=1; AL+hErG0XS3phDNH8L28XD9B03X4J+dVCP5UUkI5MYYQVYwZd5K4u1UxEIaIz7/ZEuejHXNFM9mlY2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSqxM+9fZe/fC1JqFYaGWgIp1ROgU00JE34jEN/pOs5Gt3taNl
	y72HYUBYqXyVkr01m56zPjNtcBRRlAOGpB/iek+fnKE/PzEkLK0xj39Z
X-Gm-Gg: AZFdTZcU5A+HpEOkF25GfUp0UgGHPVpmLzT72Naqnw2ActbFjl415pBqEWBWGa7Zs+h
	nExanA5sF+OmnHKAxiBnacOdZYP1PFRNta2IycAOu53nUk+Uu/hNKDQtV9YC5B9OWTg6ATsYdhR
	qOu3wpYE5seG8XIJKEeuesDmf5bzHTc7n7aLxxH/cRd6dEvsaKhuP7lXx/jRwMg7DV7IZohsMJQ
	BU/R35FSovw2k1fdlUNH4YX1nRcE7fATr2fWPPiLFbSlgVSLFq86BzizF1LdMbwzhlLrvMuJR4C
	acXIBt/Ufy8IbD+bk87c3Vp8moaozjNKhnj/B/boGj80inmptji9XNidpMFRtDllOzod5uanfzh
	583CbBTxalQHJ6i06yD09t2NQ1xMiNE135JVIqKcyyeXSK8AB5lpxCN+1ddFjdubGNDoosS1462
	ak4M9G0847Np9F7XBkQpKk2hD86+isDJ2NZkFWBtYmIxFcMGr5xdOGnl+rIkPn4edStBM0CGzE3
	/V1IL3RZ2GW3tUL5ZSJqRFC6+VrZHujlnqAFGsHMy9LF7DbtEhGjNCXqVIKH5laXSCsIplWWncG
	kKGFnZtnYm9+F+Rm9A/lanSYRuedgWpjx0lFSfFgu9JNgb35eFSvIsKI8WVTulB8DFyoLvxihW3
	iRKS3vZQyzCvpkl1IBqdAphLRTUgkzJAwrzfpLzbQI3Uh7SrUwpyng3VeDaKu0NVssPuYOduvrZ
	JF1EalE1EyymJjECOZ63rLLngDNemY+wK63ybWGZ7d
X-Received: by 2002:a17:907:3d52:b0:c55:1e95:d68 with SMTP id a640c23a62f3a-c59ea827582mr1510620266b.23.1798587154140;
        Tue, 29 Dec 2026 15:32:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddf3sm914069566b.72.2026.12.29.15.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:32:33 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in bpf_xdp_get_xfrm_state()
Date: Wed, 30 Dec 2026 02:32:25 +0300
Message-Id: <20261229233225.1738174-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The opts argument of bpf_xdp_get_xfrm_state() can point to a BPF map
value that another CPU or user space may modify concurrently.  The
kfunc reads opts->netns_id separately when acquiring the network
namespace reference (get_net_ns_by_id()) and when releasing it
(put_net()):

	if (opts->netns_id >= 0) {
		net = get_net_ns_by_id(net, opts->netns_id);
		...
	}
	x = xfrm_state_lookup(...);
	if (opts->netns_id >= 0)
		put_net(net);

A concurrent write that flips netns_id between the two reads unbalances
the get/put pair:

	CPU 0                                  CPU 1
	read opts->netns_id (-1)
	skip get_net_ns_by_id()
	                                       write opts->netns_id (id)
	read opts->netns_id (id)
	put_net(net)  /* no matching get */

The unmatched put_net() drops a reference the kfunc never took on
dev_net(xdp->rxq->dev); repeating it can destroy a live namespace and
crash later users.  The reverse transition leaks a reference.

This is the same bug class fixed for the conntrack kfuncs in commit
fdeba03fea78 ("bpf: Fix netns reference imbalance in conntrack kfuncs");
that fix did not cover xfrm.

Snapshot every input field of opts once (READ_ONCE(), and a single copy
of daddr) before validating or using it, so the netns_id used for the
get is identical to the one used for the put and the lookup inputs stay
stable for the invocation.

Found by my audit of the kfunc set with AI assistance; analysed and
fixed by me. I have not reproduced this on a live kernel; the report
rests on the source defect and the conntrack precedent above.

Fixes: 8f0ec8c68175 ("bpf: xfrm: Add bpf_xdp_get_xfrm_state() kfunc")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 net/xfrm/xfrm_state_bpf.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_state_bpf.c b/net/xfrm/xfrm_state_bpf.c
index 4180c317f9bc..5cb9e6056d9d 100644
--- a/net/xfrm/xfrm_state_bpf.c
+++ b/net/xfrm/xfrm_state_bpf.c
@@ -67,6 +67,12 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 	struct xdp_buff *xdp = (struct xdp_buff *)ctx;
 	struct net *net = dev_net(xdp->rxq->dev);
 	struct xfrm_state *x;
+	s32 netns_id;
+	u32 mark;
+	xfrm_address_t daddr;
+	__be32 spi;
+	u8 proto;
+	u16 family;
 
 	if (opts__sz < sizeof(opts->error))
 		return NULL;
@@ -76,23 +82,38 @@ bpf_xdp_get_xfrm_state(struct xdp_md *ctx, struct bpf_xfrm_state_opts *opts, u32
 		return NULL;
 	}
 
-	if (unlikely(opts->netns_id < BPF_F_CURRENT_NETNS)) {
+	/*
+	 * opts may live in a BPF map value that another CPU or user space can
+	 * modify concurrently. Snapshot every input field once so that the
+	 * netns_id used to acquire the namespace reference is the same value
+	 * used to release it; reading opts->netns_id separately for the get
+	 * and the put lets a concurrent writer unbalance the pair and underflow
+	 * the netns refcount. Same class as commit fdeba03fea78 ("bpf: Fix
+	 * netns reference imbalance in conntrack kfuncs").
+	 */
+	netns_id = READ_ONCE(opts->netns_id);
+	mark = READ_ONCE(opts->mark);
+	memcpy(&daddr, &opts->daddr, sizeof(daddr));
+	spi = READ_ONCE(opts->spi);
+	proto = READ_ONCE(opts->proto);
+	family = READ_ONCE(opts->family);
+
+	if (unlikely(netns_id < BPF_F_CURRENT_NETNS)) {
 		opts->error = -EINVAL;
 		return NULL;
 	}
 
-	if (opts->netns_id >= 0) {
-		net = get_net_ns_by_id(net, opts->netns_id);
+	if (netns_id >= 0) {
+		net = get_net_ns_by_id(net, netns_id);
 		if (unlikely(!net)) {
 			opts->error = -ENONET;
 			return NULL;
 		}
 	}
 
-	x = xfrm_state_lookup(net, opts->mark, &opts->daddr, opts->spi,
-			      opts->proto, opts->family);
+	x = xfrm_state_lookup(net, mark, &daddr, spi, proto, family);
 
-	if (opts->netns_id >= 0)
+	if (netns_id >= 0)
 		put_net(net);
 	if (!x)
 		opts->error = -ENOENT;
