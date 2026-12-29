Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586115;
	b=qu6dVRYXE9v4mB9PRNc6dSmFL8pIci8SlWyINTyr7SF9b6HbV+bLGWgvwQbnEEemdbLG
	 5e8/LvBerCunz484EYmuY6Axj2rb/78uQLNMTTZpyc6tvi7eHlju/013XXlXUc2+yTWtN
	 PpRLC80JRnKhK/UmL4No3LV71HiyGfbnMcRLHhrJOxvpKAm8lVeKDicfoZXRcPaKwwwy2
	 1aENJ1i64DAHzb0Uof5tXJgxpcBSeugUunPwS0yC+KbHZPWbfQUJXxOTPTUTX4EysXQAs
	 lt/BNOoI3ixl+3YCW+R7d1dN+YCSCJ+utLWJAGBwHuxvaKPCK7dM1ftlwaDF3RME/Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586115;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fNPx0DGrjr/OslaK92wFGjePjJk7hXWdpyRiHuYN8yY=;
	b=4xtDClFeb1ItgZxq7YOHyoMPfj/dmi/XCb5J4Eqv3FZnSsO2lsyuV3YGyL+1sOdExoL3
	 TlQIFMNfzGBND3J5e1OJ0dE0GmOZFl0SBVN/vA1BAmgor/6ztAfj83s+tXq8Kgk4GnS1m
	 3Mq/67i8JKhJGDiGrRoidVkPTVvbWo7FpoOYwqLtE8cqoYUzNfWU4IXzLmHE74zCFon5f
	 09l4ibvQpB69o2G1aiTa8OIQIDDFn/TKc+bAgTdvcbtf4bYj8WlXu7+Y+fEu+6ONWiy+n
	 62I6ljIddAWdajqwBVgtoLZhiBC6C/4ddtGwXcnD6GWPytY+JGLZ538g7wOhxZeUctw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktdG8K7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7181C606A683;
	Tue, 29 Dec 2026 23:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktdG8K7y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798586115;
	b=OgL0ZSHfedEPTmXtWyK9t38t3SMrutOT0J/KNaBDhYqNZOSU9XRqOFlpfyYyWpObABxh
	 DJRwkpaKXMeihjbF4QOpJdX6QEf1vRC4uroL3DfeUTLPKJAjKrVbBniKh35FM7I9J1kMF
	 DBurD4s5T1HLY7GXisCiraiqI+OU2ZMpgQpPtxJDuT8ulf2YxPH1KiWShL9G1DfwpDhsc
	 +NczCLELV+uuIb7PRpK0Vc2bu15TOecfrNcrgE+iNqnymFlDefwajZ37UwddB6e/79xOp
	 jX+qCZN6gwvPxSLLlLxH2/pLk6puRpOOhkZBFsPGHzU9ZHdmX7OuRpsFA3VGfQ8XRnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586115;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fNPx0DGrjr/OslaK92wFGjePjJk7hXWdpyRiHuYN8yY=;
	b=2mpKC6xMt9oePRffQl0Q1jedpndis/CvX+AdZXIMiIvDOl2wcq90lhjcAccy46hG7RxV
	 KB+Whs07dB0oxII2ovEsL/MEV18GosulAx2JMPT5ujsCbEFd3c9c8YE2+w46JJF6uO3yZ
	 bAH8CkNC7EsoXliSGOfsa8iV8mlqlIRFzXihiaT6zf0yRKWYV8t+bLNYvTYv4vJqUDe/U
	 h6jay0Lz7zi70VjWMvu9bkTRQry8yLNFNceyYtRniF8wUIQs27ukRAQL/3eL3kWVx2AIF
	 MnZ5TZ70yg8/R5CVvEp23cf/6d8MXldvPAGnagiI1Kx4GPkLL5qg5qA62FF6qmEcTDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43C061F000DC;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586115;
	bh=fNPx0DGrjr/OslaK92wFGjePjJk7hXWdpyRiHuYN8yY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ktdG8K7yRof3OyNoLnaQfTjs+gjG0vxGm7BIocb/aZ9XlkiAe2fraY1UyBo/9Rl+w
	 IvLF9I72G3dToiHNZ1x7e2F3XXin4it1Ar8UZCKjt09WV6vbh+yoZMWskyG9iWjjk1
	 zHncfyeK8O7FJBTLeUCLbX1B7KRHy+k4WHtCoxvojTNArm4c3lDls3RjVIpRS0wDBG
	 4B/ZseurIv1tkRyt1siQzx/QMO99kRC3cOchMsaBN8IioQSlb3n6xPx0mYaG2Tlu7a
	 aUO7v29QB6y50yBBtgxhSciKAhzGMqGQ5vytOtXUtz1e3SRAaajBhNRW3ieQUY+9Zl
	 qSS6IHkakPMNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4E52588FD;
	Tue, 29 Dec 2026 23:15:13 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Wed, 30 Dec 2026 10:14:37 +1100
Subject: [PATCH 1/2] mailbox: mtk-gpueb: clear rx_status before
 mbox_chan_received_data()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-upstream-mtk-gpueb-mbox-v1-1-e451d8ded5b2@retsim.com>
References: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
In-Reply-To: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Venkat Yadlapati <venkat.yadlapati@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798586112; l=3249;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=Adeg5uVzTMdY6IKgTwvlHOeFM1HcZ9heQ5tEKvEg4YE=;
 b=gfkQyFkyRMUzUluWRWvOJE5l3yLgIvkT91LIERreD8MWq47xtucuizJnMJjEWTx8E/gF4A7a4
 ExI4VBK9vigDITHb3MyfMGE+DFRD+goSmsmAPsVMXjikybDq0V9XI4f
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

mtk_gpueb_mbox_thread() calls mbox_chan_received_data() before clearing
ch->rx_status, so the client's rx_callback runs while ch->rx_status is
still GPUEB_MBOX_FULL.

In mtk-mfg-pmdomain, mtk_mfg_mbox_rx_callback() completes rx_done and
wakes mtk_mfg_send_ipi() on another CPU. During mtk_mfg_power_on(),
mtk_mfg_power_control() is immediately followed by mtk_mfg_set_oppidx()
on the same gpufreq channel. If that second send reaches
mtk_gpueb_mbox_send_data() before the IRQ thread clears ch->rx_status,
atomic_read(&ch->rx_status) is still non-zero and send_data() returns
-EBUSY.

Because mtk-mfg-pmdomain has tx_block set to false on the gpufreq
channel and this controller uses txdone_poll, msg_submit() in
drivers/mailbox/mailbox.c leaves the stack-allocated message pointer
from mtk_mfg_set_oppidx() in chan->msg_data[] with chan->active_req
still MBOX_NO_MSG, and doesn't start poll_hrt. mbox_send_message() still
returns a non-negative ring-buffer index, so mtk_mfg_send_ipi() waits
500 ms and fails with -ETIMEDOUT, returning while chan->msg_data[] still
points at the popped stack frame.

Clear ch->rx_status from GPUEB_MBOX_FULL to 0 with atomic_cmpxchg()
before calling mbox_chan_received_data(). Using atomic_cmpxchg() avoids
overwriting GPUEB_MBOX_BLOCKED if mtk_gpueb_mbox_shutdown() runs
concurrently, and orders the clear before the callback even for clients
that don't use a lock or completion. Because buf is already copied out
of MMIO, GPUEB_MBOX_CTL_IRQ_CLR is already written, and IRQF_ONESHOT
keeps the IRQ masked until mtk_gpueb_mbox_thread() returns, clearing
rx_status here doesn't allow concurrent RX re-entry.

On a Lenovo Chromebook Plus 14 (google,navi-sku5, MT8196) running v7.4
with the cabochon/linux rauru-7.3 patches and local mtk-mfg-pmdomain
GHPM/clock fixes, mtk_mfg_power_on() hit "Failed to set OPP 51:
-ETIMEDOUT" 7 times across 4 of 5 boots before this change (I didn't log
-EBUSY directly). Moving the clear before mbox_chan_received_data()
stopped the timeouts across 6 subsequent boots, excluding an
intermediate failed clock-gating test boot. Five of those boots ran an
earlier atomic_set() version (including 11,556 genpd power cycles on one
boot), and a follow-up boot ran this exact atomic_cmpxchg() patch across
600 genpd power cycles and 5/5 s2idle cycles, all with zero mailbox
errors.

Fixes: dbca0eabb821 ("mailbox: add MediaTek GPUEB IPI mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 drivers/mailbox/mtk-gpueb-mailbox.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
index cb5d830f76..6640ae33bc 100644
--- a/drivers/mailbox/mtk-gpueb-mailbox.c
+++ b/drivers/mailbox/mtk-gpueb-mailbox.c
@@ -116,8 +116,8 @@ static irqreturn_t mtk_gpueb_mbox_thread(int irq, void *data)
 
 		mtk_gpueb_mbox_read_rx(buf, ch);
 		writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
+		atomic_cmpxchg(&ch->rx_status, GPUEB_MBOX_FULL, 0);
 		mbox_chan_received_data(&ch->ebm->mbox.chans[ch->num], buf);
-		atomic_set(&ch->rx_status, 0);
 		return IRQ_HANDLED;
 	}
 

-- 
2.53.0.697.g625c4fb2daa


