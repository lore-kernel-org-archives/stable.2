Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544532;
	b=FIi2F3HPtNCqnePsnbcrgC/7rS8xIzzxRhnVGKuIzYgCdHARLKVJ3psvRPJbYX8SwFXm
	 tmfuuI2N9rTTCIX2Nx1AydJNLJCkrL4LEtpWoeBM8By/1jbaGq3qFwGPi3ibKOVvXue1z
	 +UCfjYk04nV+KZ/OuguFdco8ATGEBEYkPYo7o6bMrfq4J7hE3c0S0F4GjXucXsXBjSOWZ
	 TN/OyIe4nbg7wAodW8k/4T7cKFSQj3aZx/VUAC2Zx9U0Sij5gPiyOHApRmzMsKIQyF3x8
	 2Au78oO9zq/ikomIwtupkVgjFoQh/4/rZ2oZn7AcWzzMPsJm9x3gWGThwEwxQ3rSjCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544532;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=L+I2AS0tpiKo2fqVj/h7CdudPr3x3xlqporYuy6Ukds=;
	b=dskCYmOdwSf3AWgoQz2GR3x5zkLt/30F6Z4vy1h8gSGk5YLHG5ANTi5lr/pfxcsdsT1l
	 Am5T2A1dHi0EwK2viv15LPQdKE1QYtSGyIzX3oMwpgIUESTkXDNpJcF2R+zXyALd2y/XK
	 s4fgGN9zTp51+yE9Li9AMzyS6Plett9sw31ri94Zzl2cw67aiK0Q/d6hUIrHwOrRSdR+r
	 yv3aDRpx9ezd/7sLoRXug6TZgj3Eb4kiRJRBc6QGIRGSM4irKgLtxyAYkNq8gjGVdDStX
	 H/r3+VUDWsYBCmtLfbedYpcmi+bNaDTjT2+pjVwR6K1cF4kLVHFUBhbb0ZNJpbQD8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=PKYDfSgH;
	arc=none smtp.remote-ip=188.68.63.166
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E4F606A31F;
	Tue, 29 Dec 2026 11:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=PKYDfSgH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798544514; bh=LWNzfUX5Pl3gqp89+U7T6rsAq6TFcMNHeHJdMAGA1L0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PKYDfSgH2HaOd5cR+WfmvxILbJqeGX+bDiUzZW73gssCemXBluS1Iu/512pDtvfh/
	 xyZI6yPP9i4Tt2MVxXjbEggteBCAuHreF8o3/PgIURh/PV5dfMy9+rnLldpRPw3cih
	 wLC1iiwmnJ1ziTExvZDTdy5i+W6bR7uq0kzSi6sv5rcoIAZYXv4EPuGMMFvBu406Jf
	 0OTow84CeVUVon6bh7B4bXAcA7zCkUeKj4tWlBcVpOQY0zFTGybi099a8SKaQs8056
	 VR8otI+gEEeezo5lCynjkcvg0COvXAEZbyFFVwfcgftG8K1yttPTz7QgNQ8QN08HEm
	 Czo4cSg98sh2Q==
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzBBT6rNRz3spY;
	Tue, 29 Dec 2026 12:41:53 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jzBBS3w0kz4Dp6;
	Tue, 29 Dec 2026 12:41:52 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzBBQ0d8Sz8sfV;
	Tue, 29 Dec 2026 12:41:49 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 91ABA80AD6;
	Tue, 29 Dec 2026 12:17:14 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: don't flow control messages to the control
 port
Date: Tue, 29 Dec 2026 12:16:48 +0100
Message-ID: <20261229111650.320871-1-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179785880640.3147.8365705346873875690@kernel.org>
References: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
 <179785880640.3147.8365705346873875690@kernel.org>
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
X-PPP-Message-ID: 
 <179854303491.2478542.16566762665211498873@mxe95c.netcup.net>
X-Rspamd-Queue-Id: 91ABA80AD6
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: DZxO03r+9nSK5Tai9c6YT/jkTI0h1hWBwKGl1eox5A==

Hi Hyeonjun,

I have two unposted patches for the same bug, and my tests cover both points
of the review.

On Mon, 21 Dec 2026 13:13:26 +0000, netdev-bot+sashiko@kernel.org wrote:
> So before this patch, flow control for direct unicast to a neighbour's
> control port appears to have worked. Senders were throttled at
> QRTR_TX_FLOW_HIGH and woken by RESUME_TX.

This is right for 32-bit systems, but not for 64-bit systems. qrtr_tx_wait()
has dest_port as an int, so QRTR_PORT_CTRL (0xfffffffe) is sign-extended
here:

	unsigned long key = (u64)dest_node << 32 | dest_port;

The upper half of the key is always 0xffffffff then. qrtr_tx_resume() has
the port as a u32 and builds the key with the node, so it doesn't find the
flow. On an unpatched x86-64 kernel, the 11th packet to {7, QRTR_PORT_CTRL}
blocks, although the remote answers the confirm_rx with a RESUME_TX. Your
patch takes nothing away there. On 32-bit systems the key is only the port,
and the flow is found.

> Should QRTR_PORT_CTRL_LEGACY (0xffff) also be covered here?

I think so. With your patch, the 11th packet to {7, 0xffff} still blocks
when the remote answers like qrtr_send_resume_tx(). It only affects senders
to this port, since a unicast doesn't hold qrtr_node_lock while it waits.

My patches keep the flow control for the control port:

  1/2  qrtr_bcast_enqueue() drops qrtr_node_lock while it sends to a node.
  2/2  The key is calculated in one place, which uses node->nid and
       QRTR_PORT_CTRL for both control ports.

They are larger than yours (31 lines added, 4 removed). If the control port
doesn't need flow control, your patch with an additional check for 0xffff is
enough to fix the stall. Murali Krishna also asked if userspace still needs
to send to a remote control port at all [1]. I haven't seen an answer yet.

Jakub asked for a new version. If you want to send a v2, I'm happy to test
it. If you prefer, I can post my patches instead.

Mani, does the control port need flow control?

All of this was tested in QEMU with a remote node that is simulated on
/dev/qrtr-tun, not with a modem.

[1] https://lore.kernel.org/all/20261206130812.245186-1-muralikrishna2444b@gmail.com/

Thanks,
Philipp
