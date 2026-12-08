Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723557;
	b=bvigsrirF9h//MyaC6a0IEb0MLi/SVw6xzG8WRZ1sU4ZwC7VulgpqQ5MsDmbmkJAREXj
	 ytjCvCGoD007RqtvBXIpRWtVlytRVuB6XNeCenSZlyt01kQix+6qF1+OowHRtfPGSXocW
	 W4G55dIUosKKBbY14YsHpuVTbUrSsyV9HUWf8w0g/XtMO6u0sZZ88fuMBjbTIzgOO3CKj
	 Ib6mHWTQMwtfp1SEKa2a7O8ACZbCLhkkD/8xg/q8wMaMaCxTje/qifRnq8mKw/GHDf8V8
	 /suNqh94bWx7wtWWUa2P/W/PrdEM7NCVa//zCnRjwPu4YDZ5AA72bHUzf+hdHr9QZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
	b=bvFSM+tQsZCLTtJplT4lt60KMW2l7x/d1LQqMi9VKeDa/+P97wyOWwoiUjkXxAUUZPMi
	 oFqExG+fFjyKuV1AnqaWt83mhs2B20Slv3IIrAuc+3HDaIFXCwmyLXiGNSY0KOl32kmOG
	 UDlVEL1u0FhVjs4Q3ndKim7iyAaIA2pcct7J7dP1upZOyDieUcjeUCa6i9n4B0TCGpGX9
	 HpytJ2dklYAFtedhvST5Lej5zc5/1lqT2lvSFo/vRrPe/uzgoEKOZqWclp3M9zinRNy3q
	 jsDOBWDK8v9TTQSRvseg9FgRfXM2PyV9Sqom22pRrUyq2ph4jZLc6ItTffRrI3IThBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYKgZzT5;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE18606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 09:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE18606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYKgZzT5
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so3580936a12.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 01:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723556; x=1797328356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
        b=lYKgZzT52Uu+z7r3rcVx5qpPR0vto6K1zgAzmCXAyB6afUYNDSlCj4bgR0hfUKCmVV
         ukvZhIt2ikHmvfTLLuULjEEatqJY/RRZbXQVZ2JH6qNXwzhnrS1RrfNByPB1Ri2cKIiW
         7PTaRpbDX2Ot2nee33S6Qg3oLkXcHq8S5pwmq8hA3mkg5RlPlSEY0/VrlJD4Zz307VqH
         edLi/9ViLNxrWuyekxELw3TdDQuQ/TjX43LkyJc91JAtzZWm5jdtLyM6GglbEQuu7Hij
         CC/nT3LwdQbY+CuowXMq4RdGXKxUC/WHt7HABM6+4ZpeZ9DCh+8DN/4TeVjQTBNcmo6f
         sf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723556; x=1797328356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4UymvFcDHjasVjdTWIvha8s8LftkUw3hyOCF5Rgq6Q=;
        b=bPEMBajIJDxshDfmaxx+b5F97KImZUWbM5mchAuIC7D3Wwj2W41DsYFpn8X7BmWInn
         F6UcfYAOBAN2WOx6gUZW6GXRIkoj3dnRDNMszRS0TbgkhiKvAsi9wj+n7Q9RYoktfWOh
         KqemjphtVK2/ED4J3L3SyXysLe0bTzGHTah9udIzyW+V+1rJlQgjohY5mtfeKzJMHcbj
         8kWbtiWjnHJ7cP/kwTRcNyo1iScOl16isW/1dtlOJw9PTTKYq0rJauPs2Rz3Ee4PgYxo
         yV0eULvlG58QeILgVjECRgix59dueMuX/YTWO/UULbXiZ7C5shN4MPxD3sOosUzYZ9xe
         MuAA==
X-Forwarded-Encrypted: i=1; AL+hErEd1D0GZAEWnekNdbd4UVkYr9p4VpKWHvkhZxhPfK1oZTeAuWQ/Xyaq/GVBGcM9dTuuOLVkHdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUeTQr7mC/Sz1arZcrDDo1PYhGuspcId8od8Yd7MwXC6f5T/O8
	0xw1UyWrd8X7ZKCKHTCKOtZ+dv39/V5KRLJoNuzrsWK775GoXMoiyOsc
X-Gm-Gg: AZFdTZfgjdRPLKI6o6edx0HvLxYS7AQzSwxYRspIisVbw85gZo6ywocwDM3A28275Kj
	0u7z9hpOwZF8jFeYYXJc0J8fl/gB05JNXO9wGvSBuuO5o55bbOp3a49Viy29CRmdagozcKaftSk
	43g/qLXtcC2aBUFQmMIRCwW8apSyAHQQ49t0D3xOKHx2gF5RnLSAAjPreu6OILubCEMqMEyxxD3
	bPqtAfhlMyaN7LbyXOldLASlqGb9c2ZfItk3YE7UADtc/3MzoaIY9BLXOhF+L1zbS5dgz1vxaWf
	a1GdycP39oIhJkeheYOxbeQOK59T2L1CVTc1+hZtW3WBMKefj5veDg83nMDzSWUhN4lqg3vxquj
	sVPuAMIOFVBbZ0qOSvBFNt5iTydoTsXY8CZjwKKvLT5Jt/65twFJn5/BDra2Ylr9zAxyPoo2mHK
	b8R0cYCrdHqnUEkX0UTDi6GEeCh5XM0wKCMipqF3kn22OMl3CrsqP/1dYoncv9lYuPcbGseCzL+
	tp/NkwPCMPFLivpq2wvHWCC1Uwjf5zqF53hx0QJAC6Cp7OajHBceEwNHuX2VejnHLMEApgGuAPQ
	eiwY9SGsSFYOw6rm502JchhFBa5VIR8dZp1th6mCpN50b1pbbwOc
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr13112925a91.5.1796723555797;
        Tue, 08 Dec 2026 01:52:35 -0800 (PST)
Received: from dell (pdf868d5e.kngwnt01.ap.so-net.ne.jp. [223.134.141.94])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm3395645a91.13.2026.12.08.01.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:52:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Alex Austin <alex.austin@amd.com>,
	Andy Moreton <andy.moreton@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	stable@vger.kernel.org
Subject: [PATCH net] sfc: clear efx->xdp_tx_queues after freeing in efx_remove_channels()
Date: Tue,  8 Dec 2026 17:52:27 +0800
Message-ID: <20261208095227.288494-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

efx_remove_channels() frees efx->xdp_tx_queues without clearing it to
NULL, while efx->xdp_tx_queue_count remains num_possible_cpus() and is
never cleared.

On EF100, ef100_net_stop() calls efx_remove_channels() on every
interface down. After a single up/down cycle, any subsequent
ETHTOOL_GSTATS query (ethtool -S, which does not require CAP_NET_ADMIN)
enters efx_ethtool_get_stats(), observes efx->xdp_tx_queue_count as
non-zero and efx->xdp_tx_queues as non-NULL, and dereferences the freed
efx->xdp_tx_queues[xdp]->tx_packets pointers, causing a slab
use-after-free.

In addition, although a subsequent ef100_net_open() normally
reallocates and overwrites efx->xdp_tx_queues in efx_set_channels()
(after hitting EFX_WARN_ON_PARANOID(efx->xdp_tx_queues) when enabled),
if ef100_net_open() fails before reaching efx_set_channels() (in
efx_check_disabled() or efx_probe_interrupts()), it jumps to fail ->
ef100_net_stop() -> efx_remove_channels() and frees efx->xdp_tx_queues a
second time. The same dangling pointer is also left behind when
efx_probe_channels() fails in ef100_net_open(), since it calls
efx_remove_channels() before returning directly.

Clear efx->xdp_tx_queues to NULL after kfree(efx->xdp_tx_queues) in
efx_remove_channels().

Fixes: 965b549f3c20 ("sfc_ef100: implement ndo_open/close and EVQ probing")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compile-tested drivers/net/ethernet/sfc/efx_channels.o with W=1 on
x86_64 (0 errors, 0 warnings). Verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest using a small out-of-tree test harness module (as QEMU does
not emulate EF100 hardware) invoking efx_set_channels(),
efx_remove_channels(), efx_ethtool_get_stats(), and a second
efx_remove_channels(): before this fix, KASAN reports
slab-use-after-free in efx_ethtool_get_stats() and double-free on the
second efx_remove_channels(); after this fix, 10/10 iterations complete
with 0 KASAN, BUG, or WARNING diagnostics.

Note: drivers/net/ethernet/sfc/siena/efx_channels.c has the same
kfree(efx->xdp_tx_queues) without setting NULL in
efx_siena_remove_channels(), but siena does not tear down channels in
ndo_stop (only on probe failure before netdev registration or PCI
remove/reset), so it is left untouched here.

 drivers/net/ethernet/sfc/efx_channels.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/sfc/efx_channels.c b/drivers/net/ethernet/sfc/efx_channels.c
index f4dc3f3f4..1a933c970 100644
--- a/drivers/net/ethernet/sfc/efx_channels.c
+++ b/drivers/net/ethernet/sfc/efx_channels.c
@@ -760,6 +760,7 @@ void efx_remove_channels(struct efx_nic *efx)
 		efx_remove_channel(channel);
 
 	kfree(efx->xdp_tx_queues);
+	efx->xdp_tx_queues = NULL;
 }
 
 static int efx_set_xdp_tx_queue(struct efx_nic *efx, int xdp_queue_number,
-- 
2.43.0
