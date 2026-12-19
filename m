Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655669;
	b=0vGkQoNTDqHbnTNCQrb/ZeympPCz+mLZz0lC2GnsHKTwJWzd+07hzhj2SU8nB+wCm++g
	 j8MreYVvpu8Ke4pQQhiuAgnhWdRps8RbbDDGcIOJc6wIBvqLv+jmn2GeXD31EB1HCXjYP
	 gI9Wby4Yiiw0Zm21r2CYDPrpnxtdjr4my+Aeod3OC42WllZwNkH6SXQYkrF8ODBYLS1gG
	 +7KCZ2PfoyoK1mpY2IXNi30tNlRnKStoKr1nQfzcZwYMNneBHz4iwBdrIJrmAJ+WVCtJP
	 3GazQ7ECFisVrLR+JGwpaebRRFNiE9o6iORhdTEPrNKfVhTTccnGbWiCzUQoV9ROJAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
	b=4S0+IMAP53AsqsoPpx3+OAN77UvP8SsBtQGBDOK305O9upoI3qqwEZ55iOmkHGTpKzZc
	 tFHGLQnt5+8lSZVnSlGGqJQYIHcYyYs8W3H9qXRO5ljNh+odHsBPGqIIybEe5gCzlydEx
	 gpKXZBO94uMqrE/jsNEyS3qCR+n7BWffBnqmaGAciEaO7S+lktwhcmBmVqyb8Mzr/S51H
	 0pucLXriA+T3TW4j3cnxbNiT4o5QH+o0R8WGAfO+fR01Lhb9JXiFdevddqphcx048qHtv
	 MtfcW7xtlno6E+ak1B8OOmkPZJV3of2o7ZDBxV68sumS0slKvzy1XrrV+MRO0TH2UiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D6606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vjq6pJV1
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so798436a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655667; x=1798260467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=Vjq6pJV132CvJ4uOhqUbks2s0jxzl7plUZwz8gY7U9c8N8T4o6cV/jjA88Eg8+dTEP
         KD/FZTifFdImeDKqzIhsae6KVm3EoPg5gpAq/r3iDt0k0KjjWtbr+cO59HEXFlQuo4m+
         k74uZns3HkEgS5eIz4cbqvbEtgUOaSj6ZgKPWcT3vvAdQKP4b3VX2N7zSAtj//F18ceG
         cFPjf44VI5ZI5VsDCJl8s4omto0MxhhsTl/5Tg2SlJSu7vq+IzAFwAE3Td+hNEEK9aFV
         AeduNkENdDcLf2QYDXbTY0N+fEZ75X7f4QV3F65WC+jkOhJkhMfpLrXtWGtB+/1ZoOJS
         I3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655667; x=1798260467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=663jbswjo8xnidY+UYuI3OboMAa2Wju50/l2lPeTvI8=;
        b=CExdnFC36xuHhUP0yahLLABceBN0dAyXA/+6lFGFuKsCLXvrDBrvjizPvFMvKQSl1P
         VNJH2Wv7SxkR7NnzSWkTdZ04MUxr3jDi3NEjJ/fjifoC/DSU65MaAxgS8Na+rNJr8R4z
         y8qa6pRZqSVveIt+z0SIq/+kqrqNSOmxfbSop6KvsWGGsGB7OmGo6LvTd/Q6JU/Hc+OP
         XF/lbz1BtxVEyq2Q7pgO7blCJ2M63R6pOxMe+ha9cTtRcdb1EdVCjCPcuitnGxDGoDKA
         il6pz+yHQy7Op20cQDzOkOhTAwtYxGLnbu/iyn1tM4/sR7VleeldcX+p/Huz7kSI9l+v
         EGjQ==
X-Forwarded-Encrypted: i=1; AL+hErFv8sBiIex9UN4lp4oH2XM9+rZ01LBR5saCPMhPAW7oESpO61a3R7i2m/+rJufKGDUJ6byOi8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqGp9Ms7fi3DiEX8Hd3PO7M3troO9CJmMZe4cQsfYrOwSLe5oT
	W/mHIMpnk2ZEwMYJmscQTj5gyEoj0HcBpY2ViqlOi4RZ794DukcZ75Gi
X-Gm-Gg: AZFdTZdmUz/xfMAJTpgnmFFLzL3bpVF3P5oqgCm8vtcQJRFM+iaYA6UOHlwebjYuA+n
	JWQ26oIizt4MoF4Q0dI2puUEa6JgxsJly3AY2eyuHswcpuBi5nM2FGsakV9HdIRXp4IpIITlsiD
	tsY5cJRxancfMFojr6E/D2e74w5PLaI2kREWHFyTGTt42W89faMXV25MoqaOkWVRxh8Nfs6c17m
	dwKvm0Zx87bcsQVSfclJBONEvUBAqvgOP6jLlzpXyoIVa7xGUxS7wG1Sq2adSQg3Dga24rjgPsw
	OeLbO/Y6PgyMu4avFkIvxtZ/GSwm7OZlsbRXsHxh4YYJ22dUHLoS+B8+HrcilkoLj80vExu3Eux
	DHEZ857fLGDWDjarMi/pzBE79TTGcI7BtQdNvhEjNOw+Ry9jGmjx7vSa/2DZq2lDTTiNod7HTaa
	06p0XW/45UGFAHajauX/OqQf5PG1qWDIqgj60PUtVdCkuDrIzbwSXFGRCdVwu+G00EXM8ZowN8r
	tZz6OAI/W5lfDE0vetTe0ruxQZ3LGIOCvyBQVgJMJE/H9sECjKVwxu2o+lCI1/zuzUs9yfA5V7y
	VnjmuMPYcJDjdKkWfBIOHvJgkuFOU+rdi5+xaJBjP18gUOduomPFMc7FOt6i
X-Received: by 2002:a17:90b:35c7:b0:3b9:4bf6:4d6e with SMTP id 98e67ed59e1d1-3b9b4492330mr531376a91.63.1797655667436;
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm505872a12.21.2026.12.18.20.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] sctp: include the last complete chunk header in OOTB scan
Date: Sat, 19 Dec 2026 12:47:38 +0800
Message-Id: <20261219044738.3926117-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The out-of-the-blue chunk scan stops when exactly one chunk header
remains. A final four-byte COOKIE ACK or SHUTDOWN ACK is consequently
missed and the packet may receive the wrong response.

Continue when a complete header remains, while still excluding a
truncated header.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0ead60804b64 ("sctp: properly validate chunk size in sctp_sf_ootb()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/sctp/sm_statefuns.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205d..c319a6e 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -3799,7 +3799,7 @@ enum sctp_disposition sctp_sf_ootb(struct net *net,
 		}
 
 		ch = (struct sctp_chunkhdr *)ch_end;
-	} while (ch_end + sizeof(*ch) < skb_tail_pointer(skb));
+	} while (ch_end + sizeof(*ch) <= skb_tail_pointer(skb));
 
 	if (ootb_shut_ack)
 		return sctp_sf_shut_8_4_5(net, ep, asoc, type, arg, commands);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
