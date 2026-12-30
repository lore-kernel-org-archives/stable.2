Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798672972;
	b=ga8TUhC396x5N9EKtcWmMK6ZqZlnGmEw7V7BNi2lWSTyRCBkW2AzrocmkN0vwP+YMZvJ
	 pEgXvkJLPRPlQYeZ8+eWSnv7bQ+Ns8b8RS2LrKHlDTkYuNbw/KWS38y5pIhYeub1Qcu5a
	 m5JawcCszQhuZD3EOg15IM7CbdfShqkTewbbVPtO4XdMSUvD5xWtXNEiNY5+UDacb4H4H
	 5bD8lE98s+xRhb+P9mlGxxmrUcCPw7+RivjTpuNJCNIPPIB6Nu0X8qflQ4uk+0jYudn1f
	 XGd35xCKMGh7aNVwaqFTJwyqOUi80WzJuStUc3fbT7kbOxhuFN7JkfNqbwtRAeI1MAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
	b=RVIrh+BmSzUDFVXQxWvRlwfdKsnE38hyOzbpjE1Q/kequzMfY03sOgMwNZycTns2hwsd
	 3SJsCOiixVJh9wwhxPBk0apsNffqpYkkoHiurvSKHpgYV1aMTyFWZIgTV64ZnJ+/Ktowy
	 N/xcEUdPKVNWYjsO7s75v3tQ216+HYG5b7kfN0XT5WwEdVTQhfL71gss0JE+VAGwHLD74
	 oNf78dU9eHtYssrUdBs37duLtGJuJVeeDu71Dm+Wv/DiZ0Ovdqrp4Wc4tyy7sFdV5J1Dy
	 WiwdjwNxs6JXHhoA3pwmsVkczEuU7wGHefvhkoUlNVPq6ab/GpDNQU0StqbdvAaMmTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8RjTr39;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AA5606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 23:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8RjTr39
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55eba406428so86319521cf.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798672970; x=1799277770; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
        b=n8RjTr39U3sa4IxZE/A9qNdBOfGRD+uvFhPH7DqGGM5KjPGZar8le6pkYeyOHZjIoY
         8dQrVIaJ45z7X7Q8HsNJN7MCnsr0ik6dC1l6e4+X7LOYNrvsU42nrbKTPwZAtx3FIPTj
         hCfbWnQNgFJ9MN4SsmWiYa6/kd4lULI9zP1AbSYlbK5X/fBZVXSyAtHeJ+caRmKtnaI1
         +ibhWlbci7tJQ1TmqWi/Q5daW3z/1/3HczEybHOKg9syIqgzJP9yCAmxnXZCESWgzvo8
         8uve1/n1D6uo3hcfuII3lmtEEbL08fI4coQ2mJ3nCQmjlDfpEhwFzQjpw3tayWHDNEJY
         XavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798672970; x=1799277770;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/Y87c3DYhfVa1o+vT9mUKtfM6ji3Yz5P896G0Awx37o=;
        b=z3i8SL1M0cqDZscNJbi+gBPPniqMFlxWYIFEdHThkeu8en8uRClVZ1PINaJhJjRZdd
         Pt0IbFgVfGlR0kZTWwRQz2NOoL125XOxvudXUBhf4LBKz71RTc4UqKz2gL6oTDSwWZrs
         GD8/38J3dAXLIUM/wRmEyKrdoT9ErgQeeRVZmp9rIKvu7oPEu9lIG3sUioUFEC3XIh89
         P0Pz954aw+3IhfVwYG4YQSlcz7fcd2C6N+Hutnt2IuccRfSDDOmRIGDGH3I3xjNSIbJX
         CW6K3NqC6dbZtnPmOJk+sPQXGiIYJxvK0OuIHlL6Knqsg0bJLF8pCJK8lnJ3ZtXngtGg
         j7Eg==
X-Forwarded-Encrypted: i=1; AL+hErHbRuBh3sd0m7XXZJxnsZU/uFi2tQ9+Nb2jxRv5k2dFG/j1GTkCDWOdQsXxY0FTC68j8Zz2vSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVS6Ka/fS/3A5m/K62Sap9vMU0nOoCqUqBz/0fkIFKyANt2ve8
	pIo0kwibW4oPuSJW2tzkkIK0rHkoQUGECyWVncmzkViFMGH7yWcDESrT
X-Gm-Gg: AZFdTZcseVkAs+XFn/tNoP0IPlQGqZF1XYNNT3lmbnn+WEVPhgPFjoVav8/WSq3C39h
	SiLvFWAHCWNhJNSiox7sB9FfLOPNHSP+saEtkpz89pNkPQeIaw72GuHrFemS9c4EYLck8uNctY6
	q3CwMIkZKTF7HkgBJea1FZ/sM2vgsHozWSRO01TZCrRJFfLLt9+1BNDmTh+Ig8g6z0DhaAGyJ8D
	8SK45EbFf5xEVez/l4XZy7MZMsxuF2wpUw4Xpq4Ha/McydI1ijGVxyN+jpy5fm7MxmWHUhOXVjz
	MZlvnw47RvagolFpHWqvpHiAkwEcQD23xbk95R9hzvryqHjz2UyVb7J3h0EtF+IC9bTiiD3l6zR
	a7PBpYrpq/4lALi13XPX8Ga+0EvxVaInf/TF47ulRJe+01wLLqQRessKflX9NNZqQeqETYFOEZQ
	ewQx23QxoP1aoeTql8OKCRzPJ6XOKnGiCG/SJoUCwf3HgLgtJ7shjUUE8s37ff/KTK7hP8TJi/v
	QFXxD+VK0h9iVAIzayVyx0t+7KqKG7JrB9hIVAe5deubl6ET892aFDoPvFZ/Iibsog4JiLgIqqt
	yXjiaQaxv9VCDlv6xl09aeZ10h3Xqg74HZEmAf2uevRnmazAJ6CrhA==
X-Received: by 2002:ac8:5e51:0:b0:560:4660:c40b with SMTP id d75a77b69052e-5608f4c39aemr470253171cf.31.1798672970430;
        Wed, 30 Dec 2026 15:22:50 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-560a48b5af2sm183150341cf.28.2026.12.30.15.22.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:22:49 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 17:48:52 -0500
Subject: [PATCH net] vxlan: do not write the remote checksum into a shared
 skb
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-vxlan_remcsum_nopartial_unclone_20261230-v1-1-f032189e224d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQqDQAwFryL5rlTXYrFXKbLENdYtGiVZRRDv3
 rWFfs4wvLeDknhSeCQ7CK1e/cQR8ksCrkd+UerbyGAyU+amyNJ1G5Ct0Oh0GS1PM0rwONiF3TA
 x2X+Yt13VVQXey1sLcW4W6vz2vXoCU4D6J3Vp3uTCeXJmDSqljSC7/lQxvI6ogQSO4wP1X6WNr
 gAAAA==
X-Change-ID: 20261230-vxlan_remcsum_nopartial_unclone_20261230-1df9f93a764d
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tom Herbert <therbert@google.com>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

With VXLAN_F_REMCSUM_NOPARTIAL set, vxlan_remcsum() stores the completed
inner checksum in the packet, at an offset taken from the vxlan header.
Before the store it only calls pskb_may_pull_reason(), which leaves
bytes that are already linear shared if the skb is a clone. A packet
socket on the underlay device or a second bridge port then sees the
changed bytes instead of the packet that was received.

Call skb_ensure_writable() before the store, as commit 563ac32611f0
("ila: copy skbs before input locator translation") does. Keep the pull
in front of it so that a short packet is still dropped with its own
reason, and do not copy without the nopartial flag, where nothing is
written.

Found with an AI coding assistant during a review of receive paths that
store into packet data without making the skb head private, the problem
fixed for fou in commit 89ca1693647d ("fou: unclone skb before changing
the outer header on receive"). Reproduced on an unmodified kernel.

Tested in KVM guests on x86_64 with a remcsumtx sender, a nopartial
receiver and a packet socket on the receiver's underlay device. The
socket no longer reads the completed checksum, the vxlan device still
gets it, and TCP transfers through the tunnel are intact. No net
selftest turns on remote checksum offload.

Claude Mythos 5.2 assisted with this patch.

Fixes: dfd8645ea1bd ("vxlan: Remote checksum offload")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with a reproducer follows to the maintainers only.
---
 drivers/net/vxlan/vxlan_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index cb8c8e1fcc06..b12b867a252c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -1567,6 +1567,14 @@ static enum skb_drop_reason vxlan_remcsum(struct sk_buff *skb, u32 vxflags)
 	if (reason)
 		return reason;
 
+	/* In nopartial mode the checksum is stored in the packet, at an
+	 * offset the sender picks. A clone may share those bytes, header
+	 * or payload, and must not see the store.
+	 */
+	if ((vxflags & VXLAN_F_REMCSUM_NOPARTIAL) &&
+	    skb_ensure_writable(skb, offset + sizeof(u16)))
+		return SKB_DROP_REASON_NOMEM;
+
 	skb_remcsum_process(skb, (void *)(vxlan_hdr(skb) + 1), start, offset,
 			    !!(vxflags & VXLAN_F_REMCSUM_NOPARTIAL));
 	return SKB_NOT_DROPPED_YET;

---
base-commit: 750d641b34bd02d1cf4d6c57919585f72db142d2
change-id: 20261230-vxlan_remcsum_nopartial_unclone_20261230-1df9f93a764d

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

