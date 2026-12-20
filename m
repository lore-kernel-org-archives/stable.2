Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805340;
	b=oUUC1Jq5QjmQQyyWyy0xlsfyTKlevvfadSzLGG2eVy4FMioa2WMfMv6euOsDOQko2JaA
	 MTP9pmugTKqj9MT29hMxtJYUbMj4JXJnWMQ1AOcqo7TI0w2DK+8h78SY7ZenCq6vyCm/v
	 0HB8AnEsv2xNLzHsZA27z6wOkJRRL3usU60mrEAr7HDM5ktg2D/CuqMZQX4lSuRR/YRfI
	 f+eqytTAdJpBijGomNGfDo5j/vwRxOqlw4bbBGulpfjT6dGUS4vxi+9f9zD6hqkXve7vC
	 HV2gn17WzI8Un/+rvYaFQuhRx7HOuHsFfIskH/lL4mXs/OTPBILMjEgEShpKCV+gI0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cZlDnQ2Xsdbh7OHqzVoqjfXW30492c+35I7iE33ezMs=;
	b=5MxjrjXOMGjoJXhT6xFA1SwITUnT4pQHAd657Hn2glYZtXZm9iZ9ce7jXEGViMJs3YvR
	 UsT17YJWkjQjNNXR8WUCQL6j4eMnCA67I1RgyNgdwhBNSA1hkeIyUnsHaOgfwcVbd3Dyq
	 QYsU2+iOA/ppenEwukPkLlAMp8kMsWMmJORmxskIzIFxbIK7xgJspFwZyyAupLNirkj93
	 ZaKegGwn+uhezVl6O4C6uM/9d/easDNX/g0cjQDXG2WlRqhpKzNG3YOfD9HN6cSPAJ2+l
	 10jgtbs0F9biczaMnZIiIR6DAjTFT2n5/4DzNtoXPlQrEW/wyH7/c8Oz45ceOxXavDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/u5S3Yi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21C0606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/u5S3Yi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4241F000D9;
	Sun, 20 Dec 2026 22:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797805339;
	bh=cZlDnQ2Xsdbh7OHqzVoqjfXW30492c+35I7iE33ezMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/u5S3Yiqlof1vYzowBQOUX7hn3pRgo1ZnqGedI+w70EUDVRQHQseXeMF6100L4zg
	 LudQAyZqMfraj03yIrUz/38dj/NxjviwFfd0CUTGkzdUpUFNTuTKBucNNQqdeuj4iM
	 0fDKowIlQk9kZkW92MB72OVqoGIuEw2r65Ft7SUHe+Uv8XAkVQC9+H/ikvheLTR3ol
	 3aRjBuu+z4bAm4mmh2XXz7KILLcCHwjnscni6x/aHGmKG9P9jzD1xzvOW4piHWZS03
	 mk+07UOL/rxXcs1sIWmAsSw6kMInMAwT74cvFiP3Ys+KIcPJmCiEMEVW2RkK3B7YzD
	 k0ytiG4aSG8aw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: close a subflow reset for a bad mapping
Date: Sun, 20 Dec 2026 17:22:17 -0500
Message-ID: <20261220222156.2504844-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122018-coasting-wafer-59f6@gregkh>
References: <2026122018-coasting-wafer-59f6@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 41cded202ca5568228236a121af8b3a2e3899565 ]

An MPTCP socket can stay in the ESTABLISHED state after MPTCP has reset
its only subflow because of data with no valid mapping, and recv() and
send() then block with no error.

If data arrives with no valid mapping and a fallback to TCP is not
possible, subflow_check_data_avail() resets the subflow: it moves the
TCP socket to TCP_CLOSE with tcp_set_state() and sends a RST. The MPTCP
worker then has to close the subflow in __mptcp_close_subflow(), and
closing the last subflow starts a timer that moves the MPTCP socket to
TCP_CLOSE. But the worker only calls that function if the bit
MPTCP_WORK_CLOSE_SUBFLOW is set, and this reset neither sets the bit nor
schedules the worker.

The fix used here is to call subflow_sched_work_if_closed() after the
reset, which sets the bit and schedules the worker. This also covers
the reset done after a bad checksum, when MP_FAIL cannot be used.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
and with a new Packetdrill test: data without DSS while the fallback is
not possible, here because of out-of-order data at the MPTCP level.
Without this patch, the subflow was reset, but the MPTCP socket stayed
established, with no subflow: read() returned EAGAIN and send() timed
out, for good:

  dss_drop_ooo_reset_server.pkt:30: runtime error in read call: Expected errno 107 (Transport endpoint is not connected) but got 11 (Resource temporarily unavailable)

Fixes: 40947e13997a ("mptcp: schedule worker when subflow is closed")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Add a Fixes tag. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-5-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted context for the shorter mptcp_try_fallback() signature and existing tcp_send_active_reset() path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 13e581a176de8..a4b605309e570 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1463,8 +1463,8 @@ static bool subflow_check_data_avail(struct sock *ssk)
 		}
 
 		if (!mptcp_try_fallback(ssk)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			subflow->reset_reason = MPTCP_RST_EMPTCP;
@@ -1476,6 +1476,7 @@ static bool subflow_check_data_avail(struct sock *ssk)
 				sk_eat_skb(ssk, skb);
 			tcp_send_active_reset(ssk, GFP_ATOMIC);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}
-- 
2.53.0

