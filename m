Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825610;
	b=A1jO1Vq94T2wb6z5lOGDTKJpw0vhfyDA+28HMJfwn3MXNx2V9OsIi6wqO7xw2klfszpq
	 Q/pNYvF+tmbmAW2euXgO6cZ6mn9jAfVbNnCudL4teMjoojJ3w/mfiH5ZdLE3M9MxdK8cm
	 udohIYkgwTlF23XcQmSWeeSBx0XEO20t+kxYCtdvYBhTstIiIMBHnqH7cByqZdrGMibji
	 c64KxdNF8j5qVFmUfS4AdGapNieXpqNeYoqNPN1dOIR0xZSjAJm8gpv6dPNJnngxoUeNw
	 PLV+wQ66Mm6b3LHZ596INPdjWb6bPJQHOlyGZU2AO66pzOjJVKdzcYIv1MEu2kKVS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=PiinN2k0jznkLFNO1vc2EvFTw5GwYg8MqmG40Ecan7Y=;
	b=pf3k7MnVGulys4ljqyU+Z5qnaiWCpaTBC4rIDAuTmGasUnDCyCoHyOv0rxDpV+QmhL9p
	 Z8GPGSxktZ07EqmQR3zlyQtCUoT+5tMHdiinSWVWRTT2GiX2U0tLVAlMGnsxMJOdOApVn
	 zYUrwSNCtm6jk5i3Eluj69eJDUh41fVlmVJXDdBb+YILVwrUPoHDgv/UiMXf/Wy4N45ps
	 aqbC5NJzw6//hKo/dAPeDj6HIROcg5JAAUEQTMToJ3LPYMk0t52jZXcwBapNPiVqTzSq7
	 ia7YdZVRlauz4yExkEuo3E6WGKcYHF5gqgYdjPfsG+/2G0kNa0NLXyNRKh0cpKselFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=invisiblethingslab.com;
	spf=pass smtp.mailfrom=invisiblethingslab.com;
	dkim=pass header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=iQBhvxpQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BWMM5VuO;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C74606A68A
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C74606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=invisiblethingslab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=invisiblethingslab.com header.i=@invisiblethingslab.com header.a=rsa-sha256 header.s=fm1 header.b=iQBhvxpQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BWMM5VuO
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 196B214001E3
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:46:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 01 Jan 2027 12:46:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	invisiblethingslab.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to; s=fm1; t=1798825609; x=1798912009; bh=PiinN2k0jznkLFNO1vc2E
	vFTw5GwYg8MqmG40Ecan7Y=; b=iQBhvxpQ0OiqC7v/uE8gq0AHlKXnk1DuekT/k
	sOrPouMI9yDNdrdPgQek4WT2LaEGK68Y8zCbdZjez/7tl1JOM9E+eevIl+YLWqnK
	DQIk/Niz/P33ck0Fa8EnGnxJvF/1rEdIOWgujPdu8O2eTxQUYPKW4P23nyg+P1Sr
	0xyU4IxX/v0wC9DfzFHHgKBHJPc79Kgfp7S8WLec+dxuV+VBk10OW359gQ0we3MJ
	b1MM2eaX6HFhD4ryxIEtKwojD9VHOiGxkB/rrqUVMwf8U9w1dPAShjFX6D1cN1ok
	u2VaWhNPbuwtiQLPzyz6NZE0IuBbA/GKxnVOZpujDOfJAU5Ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798825609; x=1798912009; bh=P
	iinN2k0jznkLFNO1vc2EvFTw5GwYg8MqmG40Ecan7Y=; b=BWMM5VuOlAPtyk0Z/
	vRxF4Dukc4AW93KjOLJUvTWwpyG0KYmpny1o2aHg3fG0t/imteW7LfEou+C2ukul
	Qry4XIInSBfGcBCVyxDcQmQ89TS46B1/6/11Mee+Wty+sXePrTPOZX5ohm8bDptI
	e5GxEl0g+u398oAg84I3zJnIVyq2q3Zb1w2vH1GMZNlTOQqJ+ED8swQARfwj8f1j
	nGM9g9fGqHHIS8G4h0D2g0YiZIIIoJxxKbGqocLbqsmaRz7st6xh/sOpDuPYzYLD
	NZ+wpEgqVkxN7YLRGUebo7ElEjaoZa41tTsMvGps7LCNT9F/4xid9yJd6E2Lrww4
	VclwQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=invisiblethingslab.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798825609; d=invisiblethingslab.com;
	mf=PHZhbEBpbnZpc2libGV0aGluZ3NsYWIuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JGc0sGho3Lj6mzM9932EZr6bksGtGWvqrMZ/hmFPRBTY5Vk
	EcFaK3tmCft7uVfRMg4/arFQ1u0efmZ7qKJD9tyH2hWzVesyfBEg2uVYzxh5vXDh
	pXyxm0xUSRZR5FZs6DsqRlqWyGgAan5AO8jgdSHwSr3zTcPsoJA2WC/8pp1qrLJV
	BgwlJhYJB/fbVex4nSDGFChKulbA1Yo/eJTdjc+D3CnizwzIgTGAw+R3YPs1rMPh
	qoo801E/Cbi2l/6Gw6vRurIDagJnLWUHVl7VBgYOr6zYHP09UfnFk28VjDgi+88I
	WRZtWZiJOTSxli3x4Hg9hpvT55brmRWQcaAbbjg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:B+CxTxPVKU32fHqPGQAqmLt7bS+VfcY1Yd19VG5JINg=:n9v08r6A/gYcOhTeg+49nqaolGFOJnK34XmaoZNekD0=;
X-ME-Sender: <xms:iOY3a2i3M0R_HraRHfFZtCiT-NFTp21gsNqMZhEw_SGt2Y8aqOlDWg>
    <xme:iOY3azvTVtJ7vUz7KvnaHh7dVn7c6IDFYHHpeByD0EN_VU25Hbk03adq9bQIPvez6
    -zh5XXYiPZ5pY9JJeePX2St5FAlJjWtRinS6Zw9E02DBlt3dctQYw>
X-ME-Received: <xmr:iOY3ax_VEO_Erpkf7HXmhZCh9Ar4C3_XOXHV39cRCETVsCrJxyWY1-j0Ox5jhC573iimKnMotQKstSceBbqu9DOFkhNmZg>
X-ME-Proxy-Cause: dmFkZTGD24/jYJ3DGBRGSJTwaMbk+uoSjabn+F/OZxaTFQtIqvu/UOxLC2mKFJwRSR1WB7
    kJ83bTBsKJ1u1xjtWzehKrQ/DKxZoHxG9ccBXqSWM6B9/BJ+6brylDUO7xIY6ASCQ7PLrw
    9zib6egeUNf43xMlUo8IQGYHpAZlEJi4XfUWNp9Iqnr3te+H6zZakOWoWOtuYgaE+riNbM
    SqYW3Wl8dwDEAAVx7dEQwW5Y6/16YVsWBIDThP9aoJ3XpmRXXCUljZduLx2gBcuQrKvxhl
    l0BrdcQQjZDvpMKR155I/r5/m3hzYp7BBu+sLiXuWOdrjj+Qciiy0o69d1mQTzGZtWuib3
    WPIVpbB8joTbDhZHLc4zdofXWmDN3ZmYERePKA0ptQgei7LnNUJCUgfUUv5IJ5vPPhPXYW
    4Z0tb3W8UCduzHSqKK12Az4cp7jg1/M+kHSzzYIKVNsH9zdw9dNKFBFhk6+y4x8hihwZDa
    QXu/eTT9NZSGTqNoi1FaFvSwd32ZJbieWVK88io8OFcrONl4L3fJrTO8ejNc1go39XK6SY
    qt1UbEDbWJATflAs4adOZrroJeCnElnyW+Fxo6RDWCGKpMh2riy294oQzth2mlgNkgKZd5
    tqSX/8dnWDcbVPqR3cmdcKFB5mD+ZEU2hQdqtpIOR9lnUq2beCh87CtbCimg
X-ME-Proxy: <xmx:iOY3a5aL_uEVVTg9Q-awHKxXRX5ShUSXgO9i-4vFGKTqBf7fgJW98w>
    <xmx:iOY3a3qAiXT46O2DsRzNUEZ6cNk9pFu51tfGeJZxV60ZeHl206qFsA>
    <xmx:iOY3a22X8ZQ-b3zB-D1uvQrMSK6ZUMWSmgtc9tklYrzxNm5CiO59kw>
    <xmx:iOY3a3nvz7a3CDwP9c7U7LYtfjtBpG8ogdGAAFDlOSsvIAL-T_eejg>
    <xmx:ieY3a2oqOm6iKvXdm10NRLFRdE25o2XoNak7VlVgtEnmGJplNJuFZwlK>
Feedback-ID: i001e48d0:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 12:46:45 -0500 (EST)
From: Val Packett <val@invisiblethingslab.com>
To: 
Cc: Val Packett <val@invisiblethingslab.com>,
	=?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?= <marmarek@invisiblethingslab.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Boris Ostrovsky <boris.ostrovsky@oracle.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>,
	Jiqian Chen <Jiqian.Chen@amd.com>,
	Huang Rui <ray.huang@amd.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/5] xen/grant-table: fix tail run pointer off-by-one
Date: Fri,  1 Jan 2027 14:45:48 -0300
Message-ID: <20270101174635.42972-2-val@invisiblethingslab.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101174635.42972-1-val@invisiblethingslab.com>
References: <20270101174635.42972-1-val@invisiblethingslab.com>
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

gnttab_size points one slot too far, so seq_count undercounts by one
and the first new ref is skipped over and wasted. Use last_free instead.

Fixes: 02a9e681a3f7 ("xen/grants: support allocating consecutive grants")
Cc: stable@vger.kernel.org
Signed-off-by: Val Packett <val@invisiblethingslab.com>
---
 drivers/xen/grant-table.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/xen/grant-table.c b/drivers/xen/grant-table.c
index fc18fe4cf7a3..ea950a46ea0d 100644
--- a/drivers/xen/grant-table.c
+++ b/drivers/xen/grant-table.c
@@ -286,7 +286,10 @@ static int get_free_entries_seq(unsigned int count)
 		ret = get_free_seq(count);
 		if (ret >= 0)
 			goto out;
-		ret = gnttab_expand(count - get_seq_entry_count());
+		if (gnttab_last_free == gnttab_size - 1)
+			ret = gnttab_expand(count - get_seq_entry_count());
+		else
+			ret = gnttab_expand(count);
 		if (ret < 0)
 			goto out;
 	}
@@ -756,6 +759,7 @@ static int grow_gnttab_list(unsigned int more_frames)
 	unsigned int new_nr_grant_frames, extra_entries, i;
 	unsigned int nr_glist_frames, new_nr_glist_frames;
 	unsigned int grefs_per_frame;
+	grant_ref_t last_free = gnttab_last_free;
 
 	grefs_per_frame = gnttab_interface->grefs_per_grant_frame;
 
@@ -773,7 +777,7 @@ static int grow_gnttab_list(unsigned int more_frames)
 	gnttab_set_free(gnttab_size, extra_entries);
 
 	if (!gnttab_free_tail_ptr)
-		gnttab_free_tail_ptr = __gnttab_entry(gnttab_size);
+		gnttab_free_tail_ptr = __gnttab_entry(last_free);
 
 	nr_grant_frames = new_nr_grant_frames;
 	gnttab_size += extra_entries;
-- 
2.56.1

