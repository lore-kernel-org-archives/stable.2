Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628493;
	b=FKU9ewfKotwzmO7BRJCksNimzdaOjtiH5O2jwB0oI3qLf9FSYv3Et+UQQKjDaRhZTK0o
	 LUPbONsSpDbyQEryR3Mwq65i9WPU9y34TyWYf1QkQcRX0gkqjPueWb1GBAV6abBNQukT8
	 OCeOdw6Ji997ID1yP/HmK6xxsyiSkycJ/pNH3/TfTd1ml4iY3tUDghBOzuqRL0IGGDU9S
	 +3psmUVkACLZy4kCsgY2lwNZqfXrEksMUwTEHZvSP34RDSYqqEPGnHnnbeWW+UvTa3qZ7
	 rw9aymMWu3JNsqBvzPVh/3yLnC95iemFGPA422ei30E2qUZ4KK1z80OmVxXU9Avukww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
	b=Vb1AL+tSG9RaPqunmIi+pXr/Mxc/kTsj2OXj/NuwG0KfJ8WpZoGeEZmqZBxNtGRWKGaV
	 dYoWYrECcuJmkoP5n61kx52+YDKCep4ptSJqcqICyILt1O4hN+/wvaaGe7Itn/aYjktha
	 WVrbgGIi2B3b1C+oeaqZU/LrSajOWovG3KS+MyqTEgQUrTlji7bcZPmO3mlsP6firEbTU
	 UoZ4IZK0VesKk/GORH44cBegH8pPntqBybt1kMn9XPAFi2l5Y/sZIEMdDmhrBPmfdwec3
	 nBXwz7PNDA9rLjJB+CO6IVWlfonbGuvzUT7yKxu1V8eUxOQ6GH3y/FzHRr21ptyZrbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F6D606A339
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F6D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SodIBtuw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1820473f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628491; x=1798233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=SodIBtuwMabeWiJrcD30Vp+22NIVdBmtowkVn2CGk5jDT3QBpLumTmuKRXG5yPMh+q
         V41o1h98XS5u/s/wsHkVpYTu9kE5MLDv1lhf3A5Gek0lJbmCyx5nQERgjes6q4ubFPCn
         NZet8nsGPUZXafz/4dRiVRLbK6dQNUrNKH0/zbkJB5lIxsyQR68nLBCm7jothVpCCNw8
         xHXAjkNp2F6nvZUy/f6l+nPTC+XXKihlx2tSepBaqhavOQkOB4yCgzC+PjjEiTMXLJMC
         0hSLb7rrTOlI9Hg0T4m9/q7FwmFkGMT9no+/eVoG+/bv4nxjKEvaDjXwlZV/OHrF6o8r
         EH4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628491; x=1798233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCOCGzfAGGHfJLTPAYBx/PiBzD9Vc7devKo6iSoUpPk=;
        b=mmOtgtDXWyjFN+GPnQRXdQ9kBLK2Opio9Q9xo55thzHeJ8UtCDXmlY1rjkwBWS+iVE
         64d8PmBD3bIhkrubTGRiAw8ZyqN7YqmU/Qs0k3miNFLbj1nTJaHUOgRINE+qwgG5GkQj
         KyGOPwGoe6/2dTjpzNP/q9rKyO+2b6gbSUhPnImeTKmZgljgeoKfN6cWMoUlrCaVRD57
         0kB0BLlYWcd4g7MnE0EbSKGi3LFogt43R4XiCUf7j8R5ew+wFeiWH3kQOxdosnmgCDWe
         VnPxBQtZMXf58VJxPPKe52VZFSpA/kWw79g4kpxfBonG8HxaaaoXyFuLSMKcSxl7gsEo
         HOCQ==
X-Forwarded-Encrypted: i=1; AL+hErGcQ2hYnr1+9BzpreoQT/34iqDDa4/8qIeo05WABrF0rSY0nYRQHQBefB9Dsnh5iS1LC4jqmQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFC5K+Myl03Si4DASrTPYIiIcT635kZYoYqSzPWMAI1lVLlGLV
	3AnooKokKQpSYqy5VKbuAqG7semz4Z7s2X/ZVAHUJfOj3goj7nyByuo=
X-Gm-Gg: AZFdTZdirJulfnNkWUOA5hDojNTMzELj95oO9sVZEiHHmUv7E6BSvSV7qZ2nGHh+utI
	qkQln6Cp3r2iIRiaBe8amzP/AwY4LyQ46Nmrkaebe2hCC59kgCfkeAfhGn2l+1DfMpSu/HvmHQe
	/SqgkOirSrLQtQt86ciWDTQpZqO/PCTZWB83Dw7ufl/uJ3UZGB2BuphCSx4WiX1VQj9tdkV5N/8
	AQgYtZQS5PE92FZ3gQ3k+diIUlwvW/7MlYJ1Hd0WZcyRdzq0IHmwVOwYZU14ZyrVrr5/Td0J9jA
	BbwMtoxajvCBb8guqQOxgRhk1tq66KiI5fuSZMPjQavVy4XM7sLBliJr+7RzHjMfzO6zfEOZbzd
	Sip7by+dLXuIP5AU/t6zgn1tTWNJuWm8MP4j2cU+QykzXQej/mee5LwJ3h72zKgzDK1n94Ch2BG
	tjVZz98V4xiuMT+6PAV43WsOuHZwEVlkFSSF5x+98uLWnrtSoLGZxeycpUBVx0bR6PFWGCspKaC
	jufUrFTxdb6jecLk0JB9RquC613MjxUmg5d+NLBWYBVY5Suj1PhYLpQouuwvrCt18JfzpdlniGa
	jGiJYiMpxMT4e5hDaeO8noBO5oQwDzxoDGF1
X-Received: by 2002:a5d:5d0a:0:b0:4ec:c9bb:3842 with SMTP id ffacd0b85a97d-4ed71b4aa41mr5830124f8f.48.1797628491485;
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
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
Subject: [PATCH v3 nf 2/5] netfilter: nft_meta: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:38 +0000
Message-ID: <20261218211441.2833814-3-tristmd@gmail.com>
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

nft_meta_get_eval_skugid() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: afc2125de7414 ("netfilter: nft_meta: no longer acquire sk_callback_lock in nft_meta_get_eval_skugid()")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nft_meta.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/net/netfilter/nft_meta.c b/net/netfilter/nft_meta.c
index 01cfbaa365250..abf0bbce9bfda 100644
--- a/net/netfilter/nft_meta.c
+++ b/net/netfilter/nft_meta.c
@@ -17,6 +17,7 @@
 #include <linux/random.h>
 #include <linux/smp.h>
 #include <linux/static_key.h>
+#include <linux/fs.h>
 #include <net/dst.h>
 #include <net/ip.h>
 #include <net/sock.h>
@@ -135,19 +136,17 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 			 const struct nft_pktinfo *pkt)
 {
 	const struct sock *sk = skb_to_full_sk(pkt->skb);
-	const struct socket *sock;
-	const struct file *file;
+	struct socket *sock;
+	struct file *file;
 
 	if (!sk || !sk_fullsock(sk) || !net_eq(nft_net(pkt), sock_net(sk)))
 		return false;
 
-	/* The sk pointer remains valid as long as the skb is. The sk_socket and
-	 * file pointer may become NULL if the socket is closed. Both structures
-	 * (including file->cred) are RCU freed which means they can be accessed
-	 * within a RCU read section.
-	 */
 	sock = READ_ONCE(sk->sk_socket);
-	file = sock ? READ_ONCE(sock->file) : NULL;
+	if (!sock)
+		return false;
+
+	file = get_file_active(&sock->file);
 	if (!file)
 		return false;
 
@@ -164,6 +163,7 @@ nft_meta_get_eval_skugid(enum nft_meta_keys key,
 		break;
 	}
 
+	fput(file);
 	return true;
 }
 
-- 
2.47.3

