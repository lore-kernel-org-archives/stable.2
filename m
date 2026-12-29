Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528835;
	b=huqP3AbrWFDv/GCgyZNCYZ8AG1jvi0I+aFGKjSkd4kqRD9Cpax9a5nLuvUcdjB9hqMc6
	 cs9op5QvO38bk8tfZNcbsLyuNNDMMiUpaDbUPXE51+bPuqPcPVyqSmpLdwbC+iDxZSiLH
	 hP/ixWqGC44pVjzAZf3EqOAkyHtU4LGFc69kaYZ4/JDwbpuNMclhw/13AHO3Du/T3kWit
	 Axq8GmZCdFnZhsIRKkDlyWJ8znwFGm5PYZX4tkRhkqz/TlX3zjeW/M8jk/Nktzh1Ex5Fd
	 Y1bIik70SB/cV4F2GjHsCANnJZtFpZW5VPilMv/YLRmC5d1Ub+e6h13b/LIvITVYGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
	b=Oz1ZIiPwRXXV7p5wlEnCoqqKoFgfkR6Q4hIDC9B3joOBtVngGyjDbl0yOgq7RP5zF/Va
	 p6kLDY/qm7sgpoUtetzv88Xv7/g0k3qXXzg+6+MpimaGwTgxrrpakJK8YKKo/oBh5zDV0
	 vDEK/ylNqhJRnkhgLQcEnaPRHIt+QhbbIMR73q5DTbkMqqCEKd8PwFsqfDviyPZFAoV61
	 ze7LP/WCTcnsewGonXcf48ac2VMLw8W1lXmtnqFUpkyoj8nTKfVME+5hl3KJX0g3soVUh
	 BssDEFltSR71JCFlTshqTW6pIgVkHgSIjC58/HwYf5IS9tQH/WuDI3uUQg380KWLeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLL5J7g;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C82F606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C82F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VoLL5J7g
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso2421098a91.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528835; x=1799133635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
        b=VoLL5J7gndxzXjHfJZEhq8Uqdrw8xKPzOglHrC/tBzrhjz2BjME85DU52rDmdS52ls
         eQ00DT2Sm07YyFdcFw3HyxKWRHjn0U9yZjs7DgA0eGPnVRaKngEZST8lrtI0bcw8CvfL
         4sJ9b7hutbCap289UJlpU2N2hxjBwcUB56RDhXBicKQlKW4xttvAKQviPMmj9xF7JQqO
         Q/bdC8Sdfi26ZraxqctVshuNtt0E/g5tzwQ32k/IlGk+XHGIbxptMjlV2haUKXWeIxh1
         71MpupCC4hU5v2cYfN591KL7CO1GJ+fAoLpuEqvJdRJ/ZpBb3TyLGlKaNmcJnq0ypC4i
         L39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528835; x=1799133635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
        b=eAQOgM7Fb1n+nlS3Nk87PADjEs28pmLuqD7yCaK5yw3wQF78IehZ83IJwuZN5VCb+V
         kmcBK4eXLSj+l4Ut8Wmv7cNKUiwm927ok0nHWUJP97WVrinYIp6iIQEsM8Rx0O7/nAKk
         JbY3YeLEzir0HTYvruueyZwvMRBj2Px2R0QNq1ClT9bmvbvRVFNBMK8TjI1IB5S8bOKI
         EsWtyub2EzhoAHmhyFfAIR2crzZstMeJizoZIsorZr6eKEUeOUDLzgQRzpRMkGOE5FSj
         7K6i4Md2LmA66QHM9IYe/e4K8wZ/jgj0zC9Ot6ICGA/+5+SQd6DpC43D2pyjMWdG9VY/
         x5SA==
X-Forwarded-Encrypted: i=1; AL+hErEv4n5CsscF9de+apoKsQieJ3/EyDRNiLXhe9J8jfIcNZ5S6UvfUkokL2+KWBSwCPw6FiDQbP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfOgqasoPX5ZkmBUJ0UQxSHLIHWbn1MD63UXi0l1Qaw/WEReOh
	3yMyvVJHId4ai4IsbLfNV/vSCYbcp2C/UB2phc52WvAPpCN8RLq3rP9t
X-Gm-Gg: AZFdTZfdFH29t8PoLCgOSlAvRZZX5s8XYyOOZEEiT/CnYm0bvInCiM7HBN9eOkOv4IU
	OpWhhzUpqr1zV0AgRTRtTC2o7gQFWuJ5jFnqLX1fb9D1jrquxlCRvScuhhWmGXMfMx5XJIUJPQo
	Whwji6XgaaS3jWH4o8t4q6v4RFs11cTge15llb9c97buL/J2lrMwxZDjOoq7xydApQ8heS6/O+Z
	X+YL2fz/CMkrE4MemIWtLiYFQy/RqHp/v4j94ZozTusJfM9yNlOwknAHZUeiP+920Yv3Zp6H/hK
	okjECQXo7mb2t7f+SPO9+1K9cMFCtwd+jV43LpVBr+LS5/6kksCA01hx8fs0WOna5F5arbsvD5I
	I0WQxLHuN3Fnq/qzA9JSGHepAetC8ryKI8Qm6vwDCOM6IzuQWfSSyoiJcfxpREZm1RwFpnpH7ET
	MC5mujr4bXyYg8H48cYy6XL7EWVD/qAv1W2RNP6ifa9B6GKO6oJes401O9he4nuUPXWTE4xOu72
	f2qVz1ZuWQYiLpxbTHGIaUJn3aQyRwacORJ3YyN+js00rxZcJ/KtwSFNVDq3ZnjPIzvXEctRK1V
	moJLbTCtltVuHkZx3nihMeFRVEDZCIg2F4+9JndvhBkEuJvjBlkJ2lr8qcq24TelDg==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr18621442a91.41.1798528834727;
        Mon, 28 Dec 2026 23:20:34 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:34 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 4/5] xfrm: hold the netns and the input device during async crypto on output
Date: Tue, 29 Dec 2026 16:20:12 +0900
Message-ID: <20261229072014.142-5-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

When the crypto layer completes an output packet asynchronously,
xfrm_output_resume() goes on with the netns of the state and with skb->dev,
the device that the packet came from. Nothing holds them in the meantime
for a packet without a socket, for example a forwarded one.

If the netns exits before the crypto is done, already the release of the
dst uses the freed netns, because the dst_ops of xfrm are part of it. ESP
and AH, IPv4 and IPv6 are all affected:

  BUG: KASAN: slab-use-after-free in percpu_counter_add_batch+0x148/0x1a0
  Read of size 8 at addr ff11000006b0dee0 by task kworker/0:1/11
   percpu_counter_add_batch+0x148/0x1a0
   dst_release+0x113/0x190
   skb_dst_pop+0x146/0x1f0
   xfrm_output_resume+0xf7/0x5b40
   cryptd_aead_crypt+0x326/0x6c0
   cryptd_queue_worker+0x109/0x1b0

If only the device is deleted, ip_output() passes the freed net_device to
the POSTROUTING hooks as the input device.

Take references to both before the request is submitted, and put them at
the end of the completion callback. Do this only if the algorithm is
asynchronous, so that nothing changes for synchronous crypto. If the netns
is already going away, drop the packet.

The input side got the same treatment in commit 8045c0df98d4 ("xfrm: Fix
dev use-after-free in xfrm async resumption") and commit c16f74dc1d75
("xfrm: input: hold netns during deferred transport reinjection").

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. The IPComp part was only compiled.

Fixes: d7c7544c3d5f ("netns xfrm: deal with dst entries in netns")
Fixes: 28f8bfd1ac94 ("netfilter: Support iif matches in POSTROUTING")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 include/net/xfrm.h     | 23 +++++++++++++++++++++++
 net/ipv4/ah4.c         | 25 ++++++++++++++++++++++++-
 net/ipv4/esp4.c        | 34 +++++++++++++++++++++++++++++++++-
 net/ipv6/ah6.c         | 25 ++++++++++++++++++++++++-
 net/ipv6/esp6.c        | 34 +++++++++++++++++++++++++++++++++-
 net/xfrm/xfrm_ipcomp.c | 16 ++++++++++++++++
 6 files changed, 153 insertions(+), 4 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 571907e7d51..b24d2922273 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1838,6 +1838,29 @@ int xfrm_trans_queue(struct sk_buff *skb,
 		     int (*finish)(struct net *, struct sock *,
 				   struct sk_buff *));
 int xfrm_output_resume(struct sock *sk, struct sk_buff *skb, int err);
+
+/* xfrm_output_resume() uses the netns and the device that the packet came from.
+ * Nothing else keeps them while async crypto has the packet: hold them before
+ * the request is submitted, and put them when the completion callback is done
+ * or if the request does not return -EINPROGRESS.
+ */
+static inline bool xfrm_output_crypto_hold(struct net *net,
+					   struct net_device *dev)
+{
+	if (!maybe_get_net(net))
+		return false;
+
+	dev_hold(dev);
+	return true;
+}
+
+static inline void xfrm_output_crypto_put(struct net *net,
+					  struct net_device *dev)
+{
+	dev_put(dev);
+	put_net(net);
+}
+
 int xfrm_output(struct sock *sk, struct sk_buff *skb);
 int xfrm4_tunnel_check_size(struct sk_buff *skb);
 #if IS_ENABLED(CONFIG_IPV6)
diff --git a/net/ipv4/ah4.c b/net/ipv4/ah4.c
index 6fd642d2278..35431be512c 100644
--- a/net/ipv4/ah4.c
+++ b/net/ipv4/ah4.c
@@ -120,6 +120,8 @@ static void ah_output_done(void *data, int err)
 	struct iphdr *iph;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct iphdr *top_iph = ip_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -144,6 +146,27 @@ static void ah_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			    struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -238,7 +261,7 @@ static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph;
 
-	err = crypto_ahash_digest(req);
+	err = ah_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 111bea0bd26..1263b81d210 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -211,8 +211,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -237,6 +239,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -245,6 +249,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -501,6 +507,32 @@ int esp_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 }
 EXPORT_SYMBOL_GPL(esp_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -597,7 +629,7 @@ int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/ipv6/ah6.c b/net/ipv6/ah6.c
index ec9aba2bc6e..c32aa08bcab 100644
--- a/net/ipv6/ah6.c
+++ b/net/ipv6/ah6.c
@@ -320,6 +320,8 @@ static void ah6_output_done(void *data, int err)
 	u8 *icv;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct ipv6hdr *top_iph = ipv6_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -345,6 +347,27 @@ static void ah6_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah6_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			     struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -451,7 +474,7 @@ static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph_base;
 
-	err = crypto_ahash_digest(req);
+	err = ah6_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index b287c807b01..64f14f011be 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -246,8 +246,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -274,6 +276,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -282,6 +286,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -533,6 +539,32 @@ int esp6_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 }
 EXPORT_SYMBOL_GPL(esp6_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -629,7 +661,7 @@ int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index c2cc88c8c36..c84d71a86f0 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -264,19 +264,26 @@ static void ipcomp_output_done(void *data, int err)
 {
 	struct ipcomp_req_extra *extra;
 	struct sk_buff *skb = data;
+	struct net_device *dev = skb->dev;
 	struct acomp_req *req;
+	struct net *net;
 
 	req = ipcomp_cb(skb)->req;
 	extra = acomp_request_extra(req);
+	net = xs_net(extra->x);
 
 	xfrm_output_resume(skb_to_full_sk(skb), skb,
 			   ipcomp_output_done2(extra->x, skb, err));
+	xfrm_output_crypto_put(net, dev);
 }
 
 static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 {
 	struct ip_comp_hdr *ipch __maybe_unused;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct acomp_req *req;
+	bool async;
 	int err;
 
 	req = ipcomp_setup_req(x, skb, sizeof(*ipch),
@@ -286,9 +293,18 @@ static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 		goto out;
 
 	acomp_request_set_callback(req, 0, ipcomp_output_done, skb);
+
+	async = acomp_is_async(crypto_acomp_reqtfm(req));
+	if (async && !xfrm_output_crypto_hold(net, dev)) {
+		err = -ENETDOWN;
+		goto out;
+	}
+
 	err = crypto_acomp_compress(req);
 	if (err == -EINPROGRESS)
 		return err;
+	if (async)
+		xfrm_output_crypto_put(net, dev);
 
 out:
 	return ipcomp_output_done2(x, skb, err);
-- 
2.43.0

