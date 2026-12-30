Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.234.15.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654564;
	b=0HcQVlvrZGIJX2K9im1n4n5n0cTQ5JaHVEANSOWNr8O1T2BS/NvFCaOn/gVTwX7qudn5
	 oJpflnWdVicJ/FBbilr1Gyya/kmyyRyB3TxQx46rdWeQHaXKBFkIpnyMDNJUATs8kQ5lh
	 uvuMduQikMiqoyFnhHAGP1x5t8owc8z86DAfhJbnltkAT/eZwV8nJ83ouBOveZeUKWM1/
	 JRdt2adv2EG9ZSD6wvMUbhnqTatqJxK90oE00PD+tbQuYVvCXumgdTt9Pb5xRpXuodM5p
	 FaIxXKQBVOp4IebUcS6N2TqP6u7zorYbU8YZ59FVjzHlkXvS93T3KkSpERFFb7qtEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DcbMYY1lT/YCCs1xE17E+7gzcICOG4j6GlYydQVsgLc=;
	b=D46m8f8kqUx54cJJSHk6qBy0WbdRyCD85Q0s/OPLQHujHsB97VZ34q8NXNi936R/u1Oc
	 Es6xXWOwGy90iYxlOj/xrD6WV6KAZ6LyQARF07Q225juQFRwRe6tOWO9Wpc0c8wRSM0f9
	 0nCjtVVf4oMYuqNRD9ea+5hb7t1xFSNd2rddT8wjdzwkALn3MHeOXOPuC8OxucvRbn+V9
	 gjFWxKe6nIj8H9LwfM8qYHM43IfFLZ7+E9uBtiBZqPuvpTPWrZCD5jd9werY4ip30MnGz
	 ij4C2bRGz56kJZS0+ZxnhmVDCRzXBjB5OP/j1yCtslkUiV2SZiDS/0rHYrkLsMsQ2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lindstrom-aberg.se;
	spf=pass smtp.mailfrom=lindstrom-aberg.se;
	dkim=pass header.d=lindstrom-aberg.se header.i=@lindstrom-aberg.se header.a=rsa-sha256 header.s=95fea5b461191e0f6eb1a29b803c64b2 header.b=iFaFzpbX;
	arc=none smtp.remote-ip=193.234.15.44
Received: from outgoing.fripost.org (giraff.fripost.org [193.234.15.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12850606A31F;
	Wed, 30 Dec 2026 18:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12850606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lindstrom-aberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lindstrom-aberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lindstrom-aberg.se header.i=@lindstrom-aberg.se header.a=rsa-sha256 header.s=95fea5b461191e0f6eb1a29b803c64b2 header.b=iFaFzpbX
Received: from localhost (localhost [127.0.0.1])
	by outgoing.fripost.org (Postfix) with ESMTP id 9D56A3C8F1F2;
	Wed, 30 Dec 2026 19:15:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=
	lindstrom-aberg.se; h=content-transfer-encoding:content-type
	:content-type:mime-version:x-mailer:message-id:date:date:subject
	:subject:from:from; s=95fea5b461191e0f6eb1a29b803c64b2; t=
	1798654554; x=1800468955; bh=udboDp7O1LBwE/yKyhXYrr6qvGSrPHSaRsD
	4a91/4hQ=; b=iFaFzpbX8t2rtcXW6bdX7BajrUomTw+NuOsvZnpTDqoZX3BrKgc
	Matmu/PY/+hBtgHGUnvGJwZ4QyuHMQtWu3o+4DEvzvCcFOdOy44792CJlbFxYub3
	bGQtzSa2FORdIKUhzFIEy/0qsOUcwG8269UJY+Y24hAVRt+aAOFwnw2WM6nDuOCl
	3EWvWQU6omGDTUv7iCiMKjx7FkYta7QnXOBXhR/5QTjcyjO2Sd+viCFAeXp8Y6xF
	dBpmNgUlGb6ywbeA5p/pw7yxmgJA3Cb4fynE2F+/qM8rqdfDBicf4Mohc7oM553j
	ylhHSe1FYOWdKs7fSRWJXqr0iDijNU4/3YA==
X-Virus-Scanned: Debian amavis at fripost.org
Received: from outgoing.fripost.org ([127.0.0.1])
 by localhost (giraff.fripost.org [127.0.0.1]) (amavis, port 10040) with LMTP
 id CYDzOftRY_jK; Wed, 30 Dec 2026 19:15:54 +0100 (CET)
Received: from smtp.fripost.org (unknown [172.16.0.6])
	by outgoing.fripost.org (Postfix) with ESMTP id 5FF1C3C8F1ED;
	Wed, 30 Dec 2026 19:15:54 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	by smtp.fripost.org (Postfix) with ESMTPSA id 2216F10DCD818;
	Wed, 30 Dec 2026 19:15:38 +0100 (CET)
From: =?UTF-8?q?Andreas=20Lindstr=C3=B6m-=C3=85berg?= <andreas@lindstrom-aberg.se>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Martin Willi <martin@strongswan.org>,
	=?UTF-8?q?Andreas=20Lindstr=C3=B6m-=C3=85berg?= <andreas@lindstrom-aberg.se>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: nl80211: check the netns in the netlink release notifier
Date: Wed, 30 Dec 2026 19:15:21 +0100
Message-ID: <20261230181521.1849805-1-andreas@lindstrom-aberg.se>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nl80211_netlink_notify() cleans up what was tied to a released socket
by comparing portids only: socket-owned interfaces and connections,
scheduled scans, frame and beacon registrations, peer measurements.
Netlink portids are only unique within a network namespace, and autobind
takes them from the PID as seen in the caller's PID namespace, so a
process in a container routinely gets the portid of an unrelated
process on the host. When it closes its socket, everything the host
process owns is torn down.

This took down iwd's interfaces when a container health check ran
"wg show" with a PID equal to iwd's portid. No privilege is needed.

Commands only reach a wiphy from the namespace it is in, so whatever
is tied to a socket was set up from the wiphy's namespace. Skip the
wiphys that are not in the namespace of the released socket.

Not covered: a wiphy moved with NL80211_CMD_SET_WIPHY_NETNS keeps its
recorded portids, and the indoor regulatory setting is not per wiphy.

The same was fixed for hwsim radios in commit c74619e7602e ("wifi:
mac80211_hwsim: Limit destroy_on_close radio removal to netgroup"),
where this case came up in review.

Link: https://lore.kernel.org/linux-wireless/20251103082436.30483-1-martin@strongswan.org/
Fixes: 026331c4d9b5 ("cfg80211/mac80211: allow registering for and sending action frames")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Andreas Lindström-Åberg <andreas@lindstrom-aberg.se>
---

Notes:
    Tested with mac80211_hwsim in a VM (KASAN, lockdep, PROVE_RCU; built in
    and as modules), with a test client and with iwd 3.12: a release in
    another netns no longer destroys owned interfaces, drops frame or beacon
    registrations, leaves an owned IBSS or aborts a peer measurement, and
    the owner's own release still cleans up. Not exercised: scheduled scans
    and the critical protocol window (no hwsim support), real hardware.
    
    For stable: applies as is to 7.4. 7.3 down to 5.10 need one context
    line changed; I can send the backport.
    
    A reproducer exists and goes to the maintainers privately.
    
    The patch, this changelog and the tests were written with the assistant
    in a session that I directed. I have gone through the code paths myself
    and am responsible for the change.

 net/wireless/nl80211.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index deb0ae2ca5c4..f4aad975474c 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -24242,6 +24242,15 @@ static int nl80211_netlink_notify(struct notifier_block * nb,
 	for_each_rdev(rdev) {
 		struct cfg80211_sched_scan_request *sched_scan_req;
 
+		/*
+		 * Netlink portids are only unique within a network namespace,
+		 * so a socket in a different namespace can share the portid of
+		 * an object's owner here. Only releases from the wiphy's own
+		 * namespace can refer to its owners; skip all others.
+		 */
+		if (!net_eq(wiphy_net(&rdev->wiphy), notify->net))
+			continue;
+
 		list_for_each_entry_rcu(sched_scan_req,
 					&rdev->sched_scan_req_list,
 					list) {

base-commit: 8a4df7805a923c5064cfbd342a3a37816f262368
-- 
2.98.0

