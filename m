Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876892;
	b=WlNCcmRNpp7WOdv0lcZqTvtzlHuaOEOz1cVDyIoUqLGZqgHvHVk28Mu6K4ykLRvVZwzd
	 wJdzzuXxRjUz1VS3SxyUDZB7UP2oqPpHEV4X2SBoGqF+eMmjpdoI/NSr/f1MJdKWW9fit
	 07Txpp52Y79rNUzoc36jNIkSum96cILs39l14Wcn4BBP4F17Rt6PJ+7TcloD+kJ/AxVbm
	 4doby5SkFo6PHgxlHGWB253/JMWEr2CzUJCouZwQRmUDggWIEOBTn99qsciLfAXshQxTi
	 UoXMVse+Hu4CwOVpS6aFhRBqKsCERxwH9G6XlEIhyydtYQ9gzlXhd2+KN/dJonKMpAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
	b=tUvdEOzmE+8cN8db5K0WD4WRSb1AW+mmLZm/5UOU0E7oOeLYLvMZALRO5j85gCuQiH4T
	 n3wxZ0D47+K0gubuFwHiueP+xSoAwi/mWg+f1iRJ2cXdvx/iRGWnhnc8dZEdxOb2QSlcX
	 /sJll/coIQ2TCVUhYJm87BOF3yXNuKpGlvIDbXMgwiQiLdYpIw8M5O62juVQg+poFzouD
	 a4lD+o9AuW0IRoLE4cVcb+1KNv2DM4J55Ude1EvW+EnMIdMRPYYdUUH6QOjTL7wTAwZOv
	 HhxWNWOMGQ5iiTHqR9Zyhcoob2XsIu1b++ZFgWDjwc36AnMgXCIH620AjZSY9MS6aSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3YoI6wa;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B92606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U3YoI6wa
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so217794a12.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876891; x=1797481691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
        b=U3YoI6waIT7reA7yl28Oak+ODFuSiCeHmL1yzJ0IlLPyTJgvH/lYSisY1lPAIEuVzs
         9Nt6dSYQxNXxEiALz74sJ0ip/Wd9936pFWzCTpKSjIzgQ0niFnc7wwwg9jKAXV3fxS1n
         Hp/tXCRGuq+xs4vGfOXWT5lCwT4D24V2pWFfsO+p5oALwTDax/kBUYlzVMDPZwzJJVOt
         VZRlL6pvQqzmcX6DjHYaeKNcEuYzVe7uOsG/C9f+/jee3X6oZtHOmho78hbd6MpCLkRH
         t6DXt/Fc/eVBcjBYR6DMxO4TVZ9LBpnHLtw8GJwcWU7P4rutiGyIusbg04GggjKWQVmh
         npsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876891; x=1797481691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNMYwbsxpNEOHamHYSDK6Sh7KaR+QDAvluFwBxKtyww=;
        b=mfE3srnAv3m5QE1srR2xof5xhgshnWtFWtz1KX51nQK/aEq+FJN4TiD7jPgxeWTuws
         a8vKTp8h4jl3HCAvWCa438AMA9t5b1rO38+9lFux//CnBQcY5muOdNtO6fQfF0KMVnww
         XaG5gtfAJHfl/5YmKJGN8+Jby1hX9cGQFgQxvg1MlQaJxF+zvvYosCI94vp6KTzEVwNY
         RLrJVpWIwMIDVpicUxueeZLy+cBflxw86KTgnE5ehdC0jcQ2+YbCFXm8nKL9fhfkdtiw
         g3hVbduZ8sya6O+OGPMrrobWh+M1oqUKOBvWrxM/aP0gZOHG80J70Jzlqavgbc562YEl
         K+gw==
X-Forwarded-Encrypted: i=1; AL+hErGgDGF7j9HUZw66YGRxJVgppP1SXcACM9h3bJH/Vvo3GNvbH3OCi4Km4Fw50vDyftYOs8RSds4=@vger.kernel.org
X-Gm-Message-State: APuU4Z991sVjR1M1A0k7sCcAgS+VuTyWy0Tr8W3pLl5bcUt3kKsD3dfc
	1g1takCjQSO+WxteXdWD+TiF3RWMsbHAXK1idxQ64QoABqHWqTU5WQpQ
X-Gm-Gg: AZFdTZcNtFsa6B96nMKE8QpJ4ZmG/dIqODW+KJpAdPLY++PxAIIOKiv9umjl7I3HpjH
	gT7iPBRzN0XGSy57otg/ljpA7CxvTlyCbwbyPNfmZvrkD7ih6EG21lvUzxCQR1rDA9saxv08VTh
	CL58f0+7shGY9U3ydCfPAqCGI1vUqzEP7rnrkcNPTkD82exCIjIO1VmhiNkGILeiQM5dYY7SFY1
	2yDgxSkwIVzXLXGmCxN2NAQB9xtARb3dbrg0ILuEShh+amOoxK+XY1usDChdlK+0VSQHesGv19d
	ZrigdPKXGJgQkJkyjPOBESE8fCsFMU9tSqOnOcnvojNrnck2IAqIlGWLcGMFMR69ZAzoNv4YvlU
	3d78fPCydcCtSwZyWXWW3nB8ko3AokNum4WXtC6EoLxaBIsGVD3qG11aI+MotbPwIJTU3MLqxl9
	w2HGOjCiwn66aQe2Je9nMwsNKpIIGIQjaMK8FN7eNHjTPZCaryHEKjd5Z5ovBT/DKjc6XvObU4x
	YlIFrB8KvygXa3DdIfSb3oBGm6CAR3a9D2iZnypOcavnGUzviX7lDUl5w6M8DhoO+JhGFwXBFaP
	BWAJK4e+ryds0WU8A+6waMmXSpVn2j9nbL25YrzfAgler3FYLv2zuCt0ltplUd3BseLFTe0PoK2
	GanFMxTyLYSvn8YITKw31VYH19Qs=
X-Received: by 2002:a05:6a21:60c3:b0:40a:4b4e:e078 with SMTP id adf61e73a8af0-41c5aff8e77mr5461538637.23.1796876890871;
        Wed, 09 Dec 2026 20:28:10 -0800 (PST)
Received: from wr5220g5.labs.lenovo.com (n11212048147.netvigator.com. [112.120.48.147])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm2573848a12.20.2026.12.09.20.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:28:10 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org
Cc: Samuel Mendoza-Jonas <sam@mendozajonas.com>,
	Paul Fertser <fercerpav@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	xuyq21@lenovo.com,
	lvsr1@lenovo.com,
	stable@vger.kernel.org
Subject: [PATCH net 1/1] net/ncsi: hold the command skb across the response timer
Date: Thu, 10 Dec 2026 12:28:03 +0800
Message-ID: <20261210042803.3044594-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210042756.3044177-1-xuyuqiabc@gmail.com>
References: <20261210042756.3044177-1-xuyuqiabc@gmail.com>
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

ncsi_xmit_cmd() arms the one second response timer before it hands the
command skb to dev_queue_xmit():

	nr->enabled = true;
	mod_timer(&nr->timer, jiffies + 1 * HZ);

	skb_get(nr->cmd);
	ret = dev_queue_xmit(nr->cmd);

If the timer expires in between, ncsi_request_timeout() calls
ncsi_free_request(), which sets nr->cmd to NULL and drops the reference
it holds. skb_get() keeps the object alive but does not protect the
nr->cmd field, so the second read can return NULL and __dev_queue_xmit()
dereferences it while reading skb->dev.

The window is small, but not zero. Anything that delays the sending
context for a second, for example a printk() blocked on a serial
console, makes the timer expire in the middle of it. This was observed
in the field on an NCSI shared port, where the crash was a NULL
dereference of skb->dev in __dev_queue_xmit().

Take the local reference before arming the timer and pass that reference
down. Once the request is owned by the timer it is not used again, so
the single reference is enough.

Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yuqi Xu <xuyuqiabc@gmail.com>
---
 net/ncsi/ncsi-cmd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
index b3ff37a18..09a957987 100644
--- a/net/ncsi/ncsi-cmd.c
+++ b/net/ncsi/ncsi-cmd.c
@@ -321,6 +321,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 {
 	struct ncsi_cmd_handler *nch = NULL;
 	struct ncsi_request *nr;
+	struct sk_buff *skb;
 	unsigned char type;
 	struct ethhdr *eh;
 	int i, ret;
@@ -389,6 +390,12 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	else
 		eth_broadcast_addr(eh->h_source);
 
+	/* Take a reference before the timer is armed: the timeout handler
+	 * frees the request and clears nr->cmd, so it cannot be re-read.
+	 */
+	skb = nr->cmd;
+	skb_get(skb);
+
 	/* Start the timer for the request that might not have
 	 * corresponding response. Given NCSI is an internal
 	 * connection a 1 second delay should be sufficient.
@@ -397,8 +404,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
 	mod_timer(&nr->timer, jiffies + 1 * HZ);
 
 	/* Send NCSI packet */
-	skb_get(nr->cmd);
-	ret = dev_queue_xmit(nr->cmd);
+	ret = dev_queue_xmit(skb);
 	if (ret < 0) {
 		ncsi_free_request(nr);
 		return ret;
-- 
2.43.0

