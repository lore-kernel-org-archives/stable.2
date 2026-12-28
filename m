Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475520;
	b=4gBrsinR4JEpANQb1L9fnSqNBEhWJWwLRDLBK3sVkAv1e9BCWtEaQjhleTZXWff0CIX5
	 vot4/E9a6rQ6/xATQUtPVl0AN2Dmd/7zsFxwIN6JV5BWx+4cXH3+9VeSxMOye435YKgbl
	 YxR4oi8xunir5RIftPD4ixl0uw+TpeqBeB5Vo2kEwJzjyDjsSqQxW3F7Nshfs07h5V3is
	 mKagIJl1C4aI6F8napmHb0t68r9RfU/rMNvcg6zOTNFGOj2qKrJnRihz4hCVOgPPteNwq
	 KfJXtE4CA5nuJ2zxf9+FPeSKx4JF70ZqTa6dXFABd8UUANCpjURbEGSeWhoTeW201+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475520;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=ERMQrt2YgHeZ3xyfG7aSw8rctO3WRUuFEoC54otMydI=;
	b=XO1CzP6ndZ/1h5QxDz5ovxnq2JDf3oGxuWuPYKofnJjQyj827w/T+DBVvkslYFjmOVfL
	 p2WGC/z7MZgzWYKDu6bHOeaxwZPht2wsFZWoiVwu3WmN3AnvH76kuVl/qVIbzLTfhmhz3
	 5fiogQv5Tg6Xh0iuFIxWCaUxdRj/ekTG15/2SW3j1ff6TccSHlhB4iBQxTCun6FB66YZJ
	 6X802oHABSYJiBv+ak67t6eWtF12ypO2VkPO9+0m0HGYmdFSqxyaiAjqulpj+6Win9Vk+
	 PN8VHcTAfNi9UG0qXjY0Nri5xsAisGoNSRgflZ0zTUb/UfFdhKNKH5SlKARHINg7VTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=PgVTFye0;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17526606A31F;
	Mon, 28 Dec 2026 16:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=PgVTFye0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=ERMQrt2YgHeZ3xyfG7aSw8rctO3WRUuFEoC54otMydI=;
	t=1798475519; x=1799685119; b=PgVTFye0a/OvnKVnL5f/6RoRHdTnRxnh46iPrqoaUqm/UQJ
	4XeOh9d/BEEbW1EhTz3ol6yL4+eKdJXZnRS46DONI+svnIgrYt4tfsjJrtvFqGQnOY6F270P9MBgw
	C6kCWQis+15VY4XQB+Ew09acPZyoERClMeIl+HkouD4j2pZfTTpMU8E1vbLsr1lCU8b4JWFDP75Oh
	2BdBkYLntnjnbG0SvF1XU2EepFkcjOj/JD0zrWHFcWEjCuUIBlQIpE6UXMmVb2DqlwxmVbSqJcvEE
	R1LLkcUSCzIFLvgfgQ4Rd0JZlTth2F7kGDPSPCuyDOuPAD7YE+LJnXRiFHl2x9rw==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiDdd-0000000DO56-2lls;
	Mon, 28 Dec 2026 17:31:57 +0100
Message-ID: <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on
 slow-path frames
From: Johannes Berg <johannes@sipsolutions.net>
To: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 28 Dec 2026 17:31:56 +0100
In-Reply-To: <20261225082144.553604-1-kenny.kuo.fs@gmail.com> (sfid-20261225_092218_390939_85947E4F)
References: <20261225082144.553604-1-kenny.kuo.fs@gmail.com>
	 (sfid-20261225_092218_390939_85947E4F)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Fri, 2026-12-25 at 16:21 +0800, Jhong-Ken Chen wrote:
> ieee80211_amsdu_aggregate() appends to the last queued frame of a flow
> and assumes that the header of that frame has the length given by
> fast_tx->hdr_len. This isn't true if the frame was queued by the slow
> path: fast_tx->hdr_len includes the space for the IV, but on the slow
> path the IV is only inserted by the encrypt handler after dequeue.
>=20
> Both kinds of frames can meet in one flow queue when a station leaves
> powersave. fast_tx is cleared while it sleeps, so its frames are queued
> by the slow path, and further data can arrive on the fast path after it
> wakes up, but before the driver has emptied the queue.
>=20
> ieee80211_amsdu_prepare_head() then puts the first subframe header 8
> bytes too far (with CCMP), behind the LLC/SNAP header. The receiver
> takes the SNAP header for the DA, and the last two bytes of the real DA
> for the subframe length.
>=20
> This was seen with rtw88 (RTL8822BE) in AP mode. A Pixel 6a acknowledges
> such frames and drops them, so their data is lost. A Pixel 10 that gets a
> large one (2296 bytes; 1504 bytes did no harm) stops receiving anything,
> including beacons, although it still acknowledges frames. It typically
> loses its connection about 50 seconds later.
>=20
> Only aggregate onto frames that were queued by the fast path.
>=20
> The cause was found and the patch and this description were written with
> Claude Opus 5.6, from a capture of the transmitted frames taken during a
> stall.
>=20
> Fixes: bb42f2d13ffc ("mac80211: Move reorder-sensitive TX handlers to aft=
er TXQ dequeue")
> Cc: stable@vger.kernel.org

My whole TXQ rework fixes this bug and I'm not going to take such a
long-standing issue through the wireless/stable channels myself. If you
want it in stable eventually, you'll have to organise that yourself.

pw-bot: rejected
