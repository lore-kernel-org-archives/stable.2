Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628495;
	b=YBm//FO2vqrtAVLXlanWTxyp3v0xImxIyWKVASZkVIxG/FNAcALNzBUtmX1lfx2UfKVe
	 3haNC83XjF/bQT2tdm060Z4rcHg5pYJsPRIvT0un+S6TXGU3kyLZ0PN3TLrple/KCy4i6
	 Uf4PYQz0zKedJqG9rmPjUIKVR0cgycJhiGjdpgaFhScg8PJtWxMNjLTOb06TdKmI02zVX
	 Kudbl+hREme2HJWDie5FxPKG7wFT1bcrX7H2/O7yU9yj+UVeH1XYuq44szx91S+O5OOrI
	 4fFobVXnCH8pgh/UYMc1wYFFPpmaV3ko/z67tCWKpowdM9FP0uHAiwCKx1L0ozkOTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
	b=iSN9ai3HgAK1yKAtoCQl4uxyqZLMdT5HMx2PK6NCz9FcRczNfygmHITG0auYwuW4xXWJ
	 BbzSbpPjYchtHTw8uIOzGfgiCDO9VCyeTISiqaLORJdkCsUV04Nivh8PhvBP5yrSG1rJu
	 p7Wy/skcKwO9f0f6DLFPenysMWyCeRIK8+UbqZi+fGRtpU/yLMAlxBzQqtvH+mIvpPuoC
	 4BngwnKBVRHsmhajOJG9p8DMt23XmfiX4QU2LHbhG2ROmsRy/2hm0/k00RX7UvGd/v0v8
	 aKFVY9Fukh4/BWyknWQn3xhuDaWFE8IJYuVatY7/rnDh0h8TNO+eKulNMHGPs93l4JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kyq/iyug";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0931606A6AD
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0931606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyq/iyug
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so813588f8f.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628493; x=1798233293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=kyq/iyugwRsQalJxKggiq7B44XIZZw/w9jTdn0icjIg8qvXLqFFRaAwspyPP9GJJUN
         X4pj1h73LAoNPGmyV1Ikt6qrnlN2SA6eiaSjuusU5nKe0P8EanN9nxDxkS72URqeB1Ug
         +IfJ9jknvOdB7nmGjRQapM1zdtQ77cM3IevCQco37VjScD+C0xhnFGPF31dZah2P0BRo
         NKNtZpi87X3bsPi0LRS9WwaKrry0Av0TSrBzRKLy2D8JlWPfzirzjjSYKxWnFIK1QtT6
         KPcqx5eAUSO6izkc/Y2xaUaHKZSfaitnuNmB8mTMt48rMprBwVvbInJjTUxK9bShpku5
         nFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628493; x=1798233293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNNAm08cP271N9LGBeQtlWF1JZeboJ/spw7PqlsPQ14=;
        b=iB4Xv5aS6THRSQRLiBvwWS6ME/PHTLLLv+OcSaPII+D5ddS4ew3e2KRBA0UHqMVu6E
         20qHSp7B4xuvL9Lnn1D6b0LvzzlRqnrjk+6RZGTdETa1260JDkQjou5OB3jdG6H9BJaM
         5ICXSKgtTWPGZIRHb+V9IRuosBRv6DKOO7GxNoaEqjB9sg3niQr18rGzobO5fEAOczJy
         ftH5QtPVqQmDwCJ2VrO/NMjleNYiWLae8EWXrmL6jcyMccF/LIrSwQ5umYPRCf4NDzxU
         ikwepdJZpwNYcFOqlP4MwqtxrEfl1GO15c3/D+nwvaLepIzUQHafU3Y0BFb12OVLwTnU
         VPng==
X-Forwarded-Encrypted: i=1; AL+hErGK3jHaKaOLnLQVXf7ZjsE8XKDZBH2/tODaexX6f4RxgYjdSYI8No2G3we5al0Nb6K6hVGRgdo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcNB8Ldnb829gy3L2afgcWG5myXTN7gll+pTabLuacfOChm/ZS
	qBz1aeYYmLS6VjNvr9OyJjyuZxkA2g9JiXLMuJVM1Oi8b3lE6a/rRnY=
X-Gm-Gg: AZFdTZdkR0Tzdjy2HXNowX9j32JByRFbo+T6bH8rEkepyc7LhmmKHh9pmQV8e+iUdob
	rn/qldE0to8fUgkA2+WUBRC2G1q5xLRi+gzDtJEYTC/jj4MvBoNxKyykXujdtVWfoJBZfl3CMKK
	WMHInwQf/l9FspX7C6J1DAYatFO4rjTVzusMAEnr9pKj3+qlGrk33YRas7Zp5T7Dac0WeINJ/VN
	6N6C4n188LY0OBBNpRe1aoBrGcI8zKjMvluQtlUjTft07V4s2RS9tP79qw0a1s0Qih3ftdAkoSh
	X3eVFuAdwRQ9HwVNgSqfKNBFhAjfto/kenXRJ7utd4fKbLXYH51O9zhAQCs7qJ0j4h5Q2kMiXTY
	E+Yu1vhtAjurg1ovvymkuyv6aTSI60KeWu2kJ9COncmdMOZD7CKggCuFRDNpJ/dxgjnEkPCW6NZ
	lCuIgP79zL79i2YtgkBphGAeP1WPX7j0hYE5KIylOemLQ35paXRDhq5c4pxMa2mBdAI10N39Ga8
	hvt674h0LMj6dNC377PF26S8MfB8JKi6ZXw8ryrHzJB9IMco02YTZZgUuW2UHh75sV+ATR6c4AJ
	60p/I7anVrEm8gIAGKrhuu9ML694RIgsLNiV
X-Received: by 2002:a05:6000:230a:b0:4dd:4e9b:95fb with SMTP id ffacd0b85a97d-4ec1edcc4c1mr11589000f8f.53.1797628493044;
        Fri, 18 Dec 2026 13:14:53 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 5/5] netfilter: nf_log_syslog: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:41 +0000
Message-ID: <20261218211441.2833814-6-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

nf_log_dump_sk_uid_gid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: 5663ac3e54816 ("netfilter: nf_log_syslog: no longer acquire sk_callback_lock in nf_log_dump_sk_uid_gid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nf_log_syslog.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/net/netfilter/nf_log_syslog.c b/net/netfilter/nf_log_syslog.c
index c3fd398ffcd77..dd15409100eba 100644
--- a/net/netfilter/nf_log_syslog.c
+++ b/net/netfilter/nf_log_syslog.c
@@ -6,6 +6,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/fs.h>
 #include <linux/module.h>
 #include <linux/spinlock.h>
 #include <linux/skbuff.h>
@@ -168,25 +169,24 @@ static struct nf_logger nf_arp_logger __read_mostly = {
 static void nf_log_dump_sk_uid_gid(struct net *net, struct nf_log_buf *m,
 				   struct sock *sk)
 {
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(net, sock_net(sk)))
 		return;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
-	if (file) {
-		const struct cred *cred = file->f_cred;
-
-		nf_log_buf_add(m, "UID=%u GID=%u ",
-			       from_kuid_munged(&init_user_ns, cred->fsuid),
-			       from_kgid_munged(&init_user_ns, cred->fsgid));
+	if (sock) {
+		file = get_file_active(&sock->file);
+		if (file) {
+			uid_t uid = from_kuid_munged(&init_user_ns,
+						    file->f_cred->fsuid);
+			gid_t gid = from_kgid_munged(&init_user_ns,
+						    file->f_cred->fsgid);
+
+			fput(file);
+			nf_log_buf_add(m, "UID=%u GID=%u ", uid, gid);
+		}
 	}
 }
 
-- 
2.47.3

