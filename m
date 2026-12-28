Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449319;
	b=YxhtNL1SIIIWsf1DNCdsfjkwR3k71TIv0RgZlEgPM4S5HeVWN6MiP0ckeZv+z9OjIdPj
	 ZNe6gGI2HRpZ2CsnwMmc9cMjEJfCdVypYM6+E5C/9Wiq5YAxU0iFtioz9OrdHYMGk39L/
	 d2cL03iqwu2eYPIRonxi3PeIBr0QzKO6f8s1oEBrfQUMs1EIv5wtgpbLH5agb4SqR08Jt
	 PIgy4VDkdjaUizwGUydB+mZR08b7K9OGl4xqxJdN01oFjilOQqk7ubo3kqzlzVRgXzsYH
	 lwC6Q68eouWrmcclA2vbe6PvtcHpXDhotGQb5cje3GF/5YpyGIHzcbXJ1V7GlYvCefA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449319;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Kb411UtJAyh+WYbUPg2ozlYtA4J77QQJL3Lzd8+2Ng=;
	b=Sr/2YJAMAPWC/eYs+wkl9TWPWjVQr8hBNTvd3HEeMMJ3VTnkTLJ3+NKQWFvs95Hn/fDr
	 g9g6jr8hl/dP0Vty4a57+vDZn3h1KxADXCub/zBV+MiJDRiYc05KbNmlFblUUekT3NrnJ
	 aJI/KpzZJuC8Uxfp2+IDh4Shg5nWWAALQ6NE6ahSKsXSgJ4NpnuS3tTMnixspknzpC/ou
	 iw0C2ioofMghI/eBR6XL0jETfIxy4cma6gLNLeBd3NPPkz/vnJWMSytb0nVPLbr6Gd30c
	 V3P113wdm6vi7q+cu/zEll/DhUtANgIy8MdPdDmDT0bKmTV7enLbjWJPT0fitmaWnNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08156606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08156606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2d2cb9f2029f11f29a56ed5b684f684d-20261228
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	UD_TRUSTED
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b57e1672-8241-4dbf-92de-2ba0d00e33ce,IP:20,
	URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-5
X-CID-INFO: VERSION:1.3.19,REQID:b57e1672-8241-4dbf-92de-2ba0d00e33ce,IP:20,UR
	L:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:270feb8e24ea1458911a848e653a06db,BulkI
	D:261228171512EOB7UDYN,BulkQuantity:0,SF:17|19|66|78|102|127|136|153|850|8
	65|898,TC:nil,Content:0|15|50|99,EDM:-3|-100,IP:-2,URL:99|1,File:nil,RT:ni
	l,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,
	BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2d2cb9f2029f11f29a56ed5b684f684d-20261228
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 921547738; Mon, 28 Dec 2026 17:15:08 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>
Cc: Minghui Zhang <zhangminghui01@kylinos.cn>,
	mptcp@lists.linux.dev,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH mptcp-net] mptcp: reset sendmsg info when switching subflows
Date: Mon, 28 Dec 2026 17:15:07 +0800
Message-Id: <20261228091507.92230-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

__mptcp_push_pending() shares one mptcp_sendmsg_info for all subflows.
mptcp_sendmsg_frag() updates mss_now and size_goal only after the
__tcp_can_send() check. If the next subflow is no longer sendable, it
returns -EAGAIN before that update. mptcp_push_release() can then call
tcp_push() with the previous subflow's MSS and size goal.

Clear mss_now and size_goal after releasing the previous subflow and
before locking the new one. mptcp_push_release() skips tcp_push() when
mss_now is 0, so the cleared values are safe. This guard is from
commit 42064de57fb8 ("mptcp: close race between scheduler and state
change").

Found by Sashiko AI review and confirmed by code inspection. Not
triggered at runtime; no reproducer. Compile-tested only with arm64
defconfig (CONFIG_MPTCP=y, GCC 10, W=1).

Fixes: c886d70286bf ("mptcp: do not queue data on closed subflows")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-213616@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
 net/mptcp/protocol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 5a138c81654e..761e489c3b61 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1849,6 +1849,9 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 					if (prev_ssk)
 						mptcp_push_release(prev_ssk, &info);
 
+					info.mss_now = 0;
+					info.size_goal = 0;
+
 					/* Need to lock the new subflow only if different
 					 * from the previous one, otherwise we are still
 					 * helding the relevant lock
-- 
2.25.1

