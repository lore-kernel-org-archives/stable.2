Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654800;
	b=YSiesUTjM5z7DXYgQYnNEIjFXNDNI9NBFT2vERFYcAD+RJimWQUsYPt0ZOUJuTVa9m0c
	 GEs+dEwQBPEUdf9PIen7XFfgImnFvx4VncnVjWNT1mQBb0Vi4rPc7XlT/XbpgSqUOyLr5
	 DgK0wNO0fjey3dczD9lKXGGl/6OOeE7RdeQYgKt+0KFbw3ogxCJAjaYhBt0/M/+ZUA3wX
	 pQeygDtdjD5rfS8Kj2qhN2DuXTA8ZEGWFtGUOv2xDeYL5qRHjPmXYGVJlB8KJTnSp+/6f
	 Jnw7tAnTqZHlQFv+mqNGBG7rqkYzxyclx858oPkoMAh+q57K74b4yiR97UMXidQiaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
	b=P4EJ/8rnAZ36kkYyAghOHUVstlZHRbczh4bwTJY/Yub55J8zpLUHIWQH5mpK/nS4w6Wh
	 oYuhr2wLC9q2RIp6R1q0I/1GltoGgALNoyznq79N/Eg4R53EuHmPCX2ofUhV21Igkh3/o
	 3Y78q9Yz3ePwcTsobJZClHMLuC96HOMrP6EBfZtQuKtvtpy+eQXbEspTdAuQx0mP9zoOn
	 O38ysL9Cc4PodYPib3yYlyh+8grulPwr8fyjNsDluhcO9gI7NfJGQtA20zZ/4ZPf/tX/h
	 6Y07lGP/KzpAkJfNT2ru2+v5BctdFGZ6ImapLC7WQqLDwq16jn5icSm/MOiqBCecKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FA5606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FA5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0GDiz7Gc
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f138cc0a18so9762525ad.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797654799; x=1798259599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=0GDiz7GcK1vy4+6A8WABKAq5QEfGLAGCHA8Ztk1gqj0O+/Sn2oheNftxT3pEzExCT9
         3UWDPOGflkf+9Mf3rC27qlzbKLGLypd0UDPEk7Of/GC+VeTmyQtf8160OlNcPzuvq8Be
         HxQdZqd6j4Mou3Nx/7WxLhfmFzcqTx4PwHCOOEiDHScvls0jSP90KF0n3Oa5hhChmezl
         Eor3UPZUJ/wv7QZZ+GRLeOPUhuJn/5FtWt6nYk3YMrV+2VAokuu+VjofbZntt1XrN1Qc
         NcvlMB8lFA7hI5I5Ac+IijgXt4uc54DcAcdGTJOjXbBxibnqMlD2UmUB06T/gUPs7TF0
         RPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654799; x=1798259599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H18siwo9aCkM0d6sjyLSvas09jxWQVyK06gy0e5yoUk=;
        b=sQhrPjsa948jaUVUPJhg86YpPuHCo3w4oL9qBG6COoLloYU2xVrF7XnBaFEk1Ook1o
         O6Hs41x9HkJGC+u/ApyL8oeze5mNedA1/p5raXqIrFinP0djTvZ1zfxydS7daAqkBol2
         7NmkDuBjutJxAHt2D9+qsAWMzJIqLuuIP284wZBFl9Hb3FUv54UzqjQ6ZC5DtlFVFRR1
         J4+z1dacMFKOwD9td2DKZzd3phh6Yf+bjVmLdcnsA5uiR287mVpkOuGap0s8+zFsrIUy
         DjxkDXzf2QKKfZvvD9WtjYGMWgUFO5nQ92S+r+pgxyvsB+vArKYXKUf/Y+y8gcGF0MNV
         ao7g==
X-Forwarded-Encrypted: i=1; AL+hErGdfKgqzb4epE8Dz6KQ/zebFtgdMthycacGIMaz/7/dPF2tyOFaG3+pd1tqCmhmpoc0LlQ+xzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuh2H0FZ6g+D8FyOdK8PV7LwyNxnInxtL+ErhrMv1uGohXjazy
	qdXUHoYbl1PR5pxZ7Xpk2Jn5RpLue4fOZA++abJrnfF4jcqwI9BoqwUc
X-Gm-Gg: AZFdTZd+uxmYZa/1UKIUYsA6FjIrQEvUMC9Y2zbbPrJtnppR93vz3Ue5SQm4axlYpIP
	XQDWW3Fq28tkNRsc/lLpEPSajP8brLJDMC2EJTN25XdTcQLZPtzvyPzK+PKUIPr5WUX0Wo1PpdY
	uOvEuUWfif4vAj6jy1Frymgv9FeQj3vilW7B51/iQmvMWRmSpKg4pQIf2RRLgx5sT7U8A79/GyV
	7ZL9Lg3JieB3vnZSOzjj6C/mrQQTCNxII9ohc39cYGi++Mbu170zDx9mLN7px5yzNfCQsJJ4+9k
	N2fzGi+7Kg2IrJdd7D2H6rqr8d2kbooir2tH9yTsnGRjN1T9lQWra8Uh0XZbBCuSt7oCO2HTB7j
	FP/Gq2r6FdmLjzNZL2TEfHcwmZtQwCwR65yLikRd+GIjArQgF4lKIkCsBXnzDDo272mqE4J9V+c
	rZIjaW5n0qQpa4IyLhhTRoNPNbC4AptqUkv6krnHq2+W7jVbM63Ltu1pxZsFnghM8H12uEYRo2q
	oleuSdzDWs/JsRbtJJiilhLlE8FrM2/JttBp64ZGl9sdQBIvQrxMv0rwt9ThQ0Z4ySyFvBKj45h
	olCKWj60Z6W5enOPDvPCGa5Sd6dxwCmX8/VQRPgCBtNY/ktCrxniWdY0b3A=
X-Received: by 2002:a17:903:2448:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f590d922e8mr4372355ad.15.1797654799130;
        Fri, 18 Dec 2026 20:33:19 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51b9d2sm3245595ad.64.2026.12.18.20.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:33:18 -0800 (PST)
From: l1za0.sec@gmail.com
To: aconole@redhat.com,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: horms@kernel.org,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Sat, 19 Dec 2026 12:33:10 +0800
Message-Id: <20261219043310.3857143-1-l1za0.sec@gmail.com>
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

The packet parser initializes the neighbor discovery fields only for
solicitation and advertisement messages with code zero. The netlink
serializer currently emits those fields based on the type alone, so an
upcall for a nonzero code can expose uninitialized key data.

Use the same neighbor discovery predicate as the parser when deciding
whether to emit the ND attribute.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 net/openvswitch/flow_netlink.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
index de0053f..783dbe4 100644
--- a/net/openvswitch/flow_netlink.c
+++ b/net/openvswitch/flow_netlink.c
@@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
 			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
 			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
 
-			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
-			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
+			if (sw_flow_key_is_nd(swkey)) {
 				struct ovs_key_nd *nd_key;
 
 				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
