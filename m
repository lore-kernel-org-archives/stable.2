Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996992;
	b=zOfch4jWP/HIUUDNrWku1Ts78IcRCo/9myvA2PrG6bbASdvGfKoZbSyFeDqWbsEGIJGg
	 q+rDTjS0wWznRO4mt566MHepz6Q2qweKyhvUDdBZNCmeGGWeSOdJLkLdp5RjKNJ/zXAQ/
	 sjsTs1ANW9g1ZAliT3l0jsIhm6Ohu9Wo88Yrh7dzqUnEi+f2UL6otvl5KqPSpq17ddC+i
	 SGbfeLyxPPfkEqpcf0225qvz6LU5OVsWQYvvAtkj0foXhL/ooiGH0WwYMqGai90ZtrSKH
	 phXPjQZD7WsFTP+EqIUWif3n7aV0iA41MvlNujm0r+O/8QwVnvPE8O/5FxA478zs71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QnKGNfqOPUxx/K1uXnVFVmjRQ4vgrwXji9qJU1IrpxE=;
	b=mEAhke1d6UN7nMRudi0NKQBnzeAdl8tItqarQ4P7eYflFhV5rd6qWsIp46GVvxXY1KDv
	 4+1vKeT/OqkMv0fmB6hY4ziOs9AWC2iHU26OgFeWuWKpZuXt3wWix4ge1wKK5WTTJe/Yq
	 /ZA3Ogbl5TKgPDAjroh+3tL2hGWQrXisDLJby66kRb4P87K6RMdXbnaOxuCrJSgz5vAGZ
	 ab9yjpLhyRxoGPthvzg6/3IwXvyYjDTvV6l+c/Go28M4sSenH4thkLJnLYb5UT/VHYnLa
	 BNe5bq+RfBUmeFpIRlyzgAb5FDSKZ7Xeo7vFBC5T9pfni8RSv/XDbP81zuhdUlRZKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEAcOq04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F7606A31D;
	Fri, 11 Dec 2026 13:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEAcOq04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57DF11F00A06;
	Fri, 11 Dec 2026 13:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996991;
	bh=QnKGNfqOPUxx/K1uXnVFVmjRQ4vgrwXji9qJU1IrpxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZEAcOq04KH0wus1H9TDJZ09f+6piW78Lw6MJuQsZDg4HxTfXTvvZD30Y+xLfdxi0N
	 q006pTuA9Pi4JfcYPIhyxyjNTPe2t5wOB2e27qG36G1C+kwiy9LX677Lf6LmVNCiPm
	 zjfF8sK8D9tntMm6KULQ/PDY6vSjaxlkPE5G3IeGBKBmUDqq4BeT08tXn8NjspDeCg
	 TNqm2aUw7DAJ5xjD3rPb6O14x3gyZrGd6Ia0HQrGVMl6rsfhQ7D+oDnCCmhxXDAdf1
	 fzRtB3iJzuD1LenFtTeMKYWnbe3Ta5N70oRauf6pqNcfB7uBYA/9vAisIuugEIWPlt
	 4LuSRDRsXXo9Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] can: f81604: Cancel clear_reg_work on f81604_start() failure
Date: Fri, 11 Dec 2026 13:47:48 +0000
Message-ID: <20261211134857.3855305-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

After f81604_register_urbs() submits the interrupt URB, an incoming
interrupt can schedule priv->clear_reg_work.  If
f81604_set_normal_mode() subsequently fails, f81604_start() kills the
URBs but leaves clear_reg_work pending, which can cause a use-after-free
after disconnect frees the device.

Cancel priv->clear_reg_work synchronously after unregistering the URBs
on the f81604_set_normal_mode() error path.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-c36e5ca4-049f-4841-8a98-1c33c62e9cb4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/usb/f81604.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index fa14b6839e05..4c3e22110a19 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -826,6 +826,7 @@ static int f81604_start(struct net_device *netdev)
 	ret = f81604_set_normal_mode(priv);
 	if (ret) {
 		f81604_unregister_urbs(priv);
+		cancel_work_sync(&priv->clear_reg_work);
 		return ret;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog

