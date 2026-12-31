Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692459;
	b=JEko1NuNAxsF2vOo5rG3jRjCH6A28meSzsFrIdaqrbk1CSmEAS2ViGxPyJrH/Y/qRTAd
	 hi0YERuGdqMFhb+8htSKx/2dOkUe4f4FJTJE+ywxGSFGgncdLNB/IaPf51VDhqG0uza2e
	 E4o4BzIey0hmG839P7b46qDBsJWk9F6liR/Bb9TJ+e0UCDyWKrmFPART2d1tJpNV1pBC7
	 E3nwZCXD1FKHBpuil+nQBivfZqb4d7fYZzQ1ZkCwoybBsoC2wula4an433ruWCd5arjd4
	 IgIsJiy6iJob96e62WP4qWgJUdqULvA9qTd47MOO2Vh47b+Je3vb2/Pz52ZcYbf22Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
	b=Q+Ij4YqaXTTNKhH7z3g3DAe1IQd9ibJTpFaxeHP04Cl/AO4z8TiD5bLwv9ySByuyTW8Q
	 nSx7NlaH2s2lbVivM2JqhGqRm5ub18Rr+JtAtIRHBjtMWfb7qJdxFYKHxJUr4CoxOu7WX
	 vxFx6L0Nnx2kPTkuZUbnD7To+KtVqAWiw8pUa424ixogrsLJ8Atf3y68qlQI4U85Q8PxI
	 wwtAs/6NyK4gTZu7cKncaY95EBJw+3bj5RUqnV89dvvzQuFaJH9DlG3ow857FRfqmTm7n
	 Nbh7xOWe67sip5Rr3gOcoscu/7IXMCnCSmHL4t2vfO4nR0ZTzDumoi6OkdXCcaVEADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgSd9c32;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE58606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgSd9c32
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso4794611eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798692458; x=1799297258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
        b=kgSd9c325pGs1pVzae/C/XUl8mMNt/MKxLBgr6HK1iUudA2PSbtN0RCseKQ/kAIb76
         jvTVarRWYosYPavH1wirXN4F6Rb+RKUhNA+L7yAou+oMqrZ/xiT9ryBqwj8KKFhSlEiE
         2AuG6EjidY+fUNHuDnWPNNYt4mFsemSLgnOalmIyB47QtEhCPkztLOkIRWqLBhWYdYp3
         trnR7EywoM1YMEVpTRqJx32ipZfk1x5fZXU2cD/CxKci7D8JDROhLlStAEzpnkDyrzu2
         kkY8nac0gWeOSGxoWCbJQR8Tjo1W2L+802l9l3NOmQwxx0Ecp1yCSIuz3rNI+YIIGQl+
         wJ0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692458; x=1799297258;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWlCqZ+L28NGNMziV4MIM8fBtI3RP0kL46HRHK+hEeo=;
        b=AOqacke+xis1CKUDDbRFzFkFOK0e2X5c3WrlkbEkdgUOK0sh+HEBjAwgZZzUOKYig6
         E0t92a4b8vDVXsXEvwqhco0B1TlzPnkNXM7HcIm7RkhoxquqCnhoTUx8120ONmAcQm62
         L8RSLiZxsjaCDreZ0/SAzkoc2KqfCONSkWEd73mOKdj/Nc4QI4AI0mpy64OEXp4Kd3u4
         hJgKKoslYIV0wjRwz/jv2ajq/VLcpomVQACVkxZ4avy79TP+0xXwYaRcrXjy+bAppPj/
         aloNL+RZtPxfNQlcBuVrCOKNX+8/feI85ZlGs3YInkf+rfHdDrJNOGrovQtmNFegULOY
         CuLA==
X-Forwarded-Encrypted: i=1; AL+hErEqxgOpAgxN2wkQ90SjX04DGK2MbiReB8eXdTgX9POrbKbIgovOgETdgL9ydW2cx+omJzZuT7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgb3nYFUcjocEICvu14a3t4cK0ndaloBuCcNAiJpEjTuYvXVcG
	UjMcGvlInJ4gUGTgG3KCfHlkuAtTdsSma3eSlTJzZCD6BEti24mLIbTS
X-Gm-Gg: AZFdTZfVI7ziarWxPvUlWTDOxs93tTeuBRUvRXK6HNJSlX5EPOKyZM2/c6dSQWDNfj4
	CY8gc6dOk+geOlxgVCMv0vqyHwUD4q+u5WElapQcBCrnIaEOpXuQaM/iTsz1dv7kvbfMcNCrPim
	FLj8Irp8pp3T16XtA+82xW5m6dJP3frYli1xcrm4UCXz3Ter+7iwlqNO2ZoZ/ciYq9lpqcHtCEB
	jRJPF9ilpSbTXXFAC0dthnZHCrBPcRJEAbybsxhApkqG0BJmTGxxfGm/RrNLt15nwVYnVl5CtcN
	HzFHEUDwZTVxZQvJKFizYculgUOlc3XoNLp8LRwi52O38n5zdUh20RHKsBBmdkcC5W2Cw9ypqNS
	dZbmD8HDZPqti31ipiwsopFahogUCqp6k6CIA5eGKUMlxcfnvoJ6v1zFFMcANpMwKKtrTWTfQ1v
	OFVdp/UDhoIoj6rdbhHB+zTCGys0REyo/cscqdAnFEz0Kd3louxQ4ZSwfo55+UkcwUsWP9tUraf
	l7Ds9e+XBFXv+TfROx29JOIkL3+dndHPCijTyDUpqwlSfCNAzw0yFxSlowrTwdvFtnEUjD6HPqt
	yyf2arFXkCsfgTtVvMVAFa3TqVJqBL0BQMfva3WJttQyQN3AJBFuYkHiYwAvIWBFsViagZTFoV7
	PqFS3MKYFUietaTEvHXLNyeWUtapDDPAeW34lwzAfD4M1ryH4nZvQzBBVy0cjfM8cGX3qOYYw9p
	RBAM5xOjjH0F4t0AHWMzYO/eC1E/Px49AcUs0V2RF9miNA9hSkBzODMuGQIso=
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id 5a478bee46e88-38cff4f46f4mr30882964eec.1.1798692457621;
        Wed, 30 Dec 2026 20:47:37 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm73628888eec.25.2026.12.30.20.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:47:36 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <stfrench@microsoft.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: pass the client address to userspace again
Date: Wed, 30 Dec 2026 20:47:23 -0800
Message-ID: <20261231044723.429369-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ksmbd passes the address of the client to ksmbd.mountd in the tree connect
request, so that it can check "hosts allow" and "hosts deny" of the share.

Commit 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client
IP") removed the kernel_getpeername() call which stored that address in
conn->peer_addr, but ksmbd_tree_conn_connect() still uses it. It is now all
zeroes, so userspace gets "(einval)" from "%pIS" instead of an address, and
KSMBD_TREE_CONN_FLAG_REQUEST_IPV6 is never set.

Released versions of ksmbd-tools ignore both parameters. With support for
them added, access to every share using either one is denied, as the client
can't be identified.

Set peer_addr along with the other copies of the address when the
transport is allocated. Unlike kernel_getpeername(), this can't fail.

Tested with User-Mode Linux, by mounting shares over loopback from
different IPv4 and IPv6 source addresses, with ksmbd-tools patched to
support the parameters. Without this change, no client can access a share
with either parameter. With it, only the intended clients can.

Fixes: 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client IP")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 fs/smb/server/transport_tcp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 3b9033c12d75..b06c27eedcb5 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -93,6 +93,7 @@ static inline void ksmbd_tcp_reuseaddr(struct socket *sock)
 
 static struct tcp_transport *alloc_transport(struct socket *client_sk)
 {
+	struct sockaddr_storage *peer_addr;
 	struct tcp_transport *t;
 	struct ksmbd_conn *conn;
 
@@ -111,17 +112,24 @@ static struct tcp_transport *alloc_transport(struct socket *client_sk)
 		return NULL;
 	}
 
+	peer_addr = &conn->peer_addr;
 #if IS_ENABLED(CONFIG_IPV6)
 	if (client_sk->sk->sk_family == AF_INET6) {
 		memcpy(&conn->inet6_addr, &client_sk->sk->sk_v6_daddr, 16);
+		peer_addr->ss_family = AF_INET6;
+		((struct sockaddr_in6 *)peer_addr)->sin6_addr = client_sk->sk->sk_v6_daddr;
 		conn->inet_hash = ipv6_addr_hash(&client_sk->sk->sk_v6_daddr);
 		conn->is_ipv6 = true;
 	} else {
 		conn->inet_addr = inet_sk(client_sk->sk)->inet_daddr;
+		peer_addr->ss_family = AF_INET;
+		((struct sockaddr_in *)peer_addr)->sin_addr.s_addr = conn->inet_addr;
 		conn->inet_hash = ipv4_addr_hash(inet_sk(client_sk->sk)->inet_daddr);
 	}
 #else
 	conn->inet_addr = inet_sk(client_sk->sk)->inet_daddr;
+	peer_addr->ss_family = AF_INET;
+	((struct sockaddr_in *)peer_addr)->sin_addr.s_addr = conn->inet_addr;
 	conn->inet_hash = ipv4_addr_hash(inet_sk(client_sk->sk)->inet_daddr);
 #endif
 	conn->transport = KSMBD_TRANS(t);
-- 
2.98.0

