Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798842137;
	b=onK2NUwjjGyd8tKiBAJf9ogSgQSSk4oO9T34Poxm5KTXvJFbanqecjYuLEUuX3cLMeVJ
	 4RC7vmYv3mgVoetokjMsR3XrpxRb5oGZKoOayut297g0q6igRD2BEo5FmLrEwIXRUnbbr
	 jYAWAvgBRxgSPhFIy2acj/qOMxdNceTdOvxKGzajDqQuH++CxAj+6+lsmWrNphSEf+HRy
	 7U2huQjfzEyPIn7F2WetQQlhAKKO3TdkpFU7qFWFvwu21yWJdu2eytgenrm4B7BeUiXwX
	 PL0/pVitrW7Z+Q3ZWxlguJq3asfRX70jvd2XMaXoppIWEPWBmqGcfiSRl6BWTIhpQZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842137;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D35MgmA0vZjCz7y2YWOgEjw4lplo0Ho6ro1vatS9rdE=;
	b=eXQS/ZDnx461sJEUqgjV03FcCsfiVNPFvdEfon/TYx9WwB/AQKrQCB03cby0fGAdrcVv
	 9GzQgPWABgNXKfU7kENnoPBxqKesh8ftEdcLHKBQ0YUOHmq/oOWgHtBQ84sUqJthwc2HD
	 wUrEBxjbwzoyIuAZIad3EWgOJidJLhxOpAw4HR/VhHN38lUJMBOtspDr4OzATj1wAUKqC
	 Xsg5l8JilUgx9SxYCZQDgK7rdF5c2jgMjOLlijkHW6447GUCRFoAvyUMQCxfqB0mHjfvK
	 WpI2OwwS0XS0QS2ShN3eJ39pEisaGGKQfyXCeONdtyIcpDomhdGLedtIWk7YMRR/yPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z56RTZkp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D463606A31F;
	Fri,  1 Jan 2027 22:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z56RTZkp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798842136;
	b=HuZdea/W3VXdV2Zm5DiBR1QfR+ZHTGNgi03WTMvh1tbNPv63e6Ap5R/XKm9bSn1NVt5N
	 Ibh059ge+ZretdNwxqPamvP8M4o1A7P0CbgdtmwydJZYnrYOvD3EOF5EfY0zCWj53iD+2
	 FVclPZhg3PhVvCL6xWza//PFXne0EppVGaeW1DxvZRV5TSwGD5EESaZSLMjksYMSzH4iE
	 UFNHiGAF/M3VzpYyC2XlPc8g4T+9Pebd4aWVWJ04u1UDDg8KD5CiDjBQ4/KyjkkuwenaJ
	 sTcJMKoHSk/izOP9QwJjKW/qwt5TV+qZwvcc79ZLVECM7i0U//sJvBNkQB2eeTHbLdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798842136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D35MgmA0vZjCz7y2YWOgEjw4lplo0Ho6ro1vatS9rdE=;
	b=bmqnwDQhgV/3ToOMQytHn4vBhThdy/cPvoD8sC9BQ7eXOiJXx11kg+EytoJa2Iz0crAB
	 TPylXrYvWB5g8SfgaemmfntG/0ahTpOS9yWrkh+pej1Dd5+Gn/dzzKhXM8UrwuhRzjG4s
	 miwQwrxZltyQxoxUpv4jj6cm3NsvwsvM/xrPe/UlsMQFPdPGtIULs0j8+S/xa8Px+Za+h
	 ylGxjaPczNS8y8TPcGObNgGQnBhCn+ApvdxC84yG1uMvLIoswAk7xMCmUfdUd0hrvlS/U
	 nK7co19ky54MTd9ZsgIkEmFsYWJjMW2a8WzQ7/aaltKKBFOVyo1fhlNJYfBwLQd4NdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 548A51F000C4;
	Fri,  1 Jan 2027 22:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842136;
	bh=D35MgmA0vZjCz7y2YWOgEjw4lplo0Ho6ro1vatS9rdE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z56RTZkpOPZg7IObIWaQCFRGEFFv7wMSjLM80pEXFFE3Cm3ToNhbHu6AjoPe5GQ5b
	 CYlqCrcJfpkHfsfGlc4ds6FFHW/hVbSQ7SiAdaDIv2l/dXHQ0Vg435351L7xrqoUxG
	 v85yvxKvxdvrBzSPercIVgL3mZzf+T/UfjfljOXcmioZQMZuhJdNtXupsRntSS1nn1
	 E/G0E/y5ifWwVieLOUV7z3oXG9h1qKk2YaFmmbq0dg/ul7Sb42Y2EJ1ZQ9Z1c6LRnJ
	 YcqGbtIkm0iTZkcanD66kf31udiRLJsYe1swPHFj40C8jgsHX9vIhVfGlJ4O7Ya3C1
	 XOndVNBNVvADQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE35058F20;
	Fri,  1 Jan 2027 22:22:15 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 22:22:11 +0000
Subject: [PATCH net] afs: fix NULL dereference on a challenge with a
 fileserver service ID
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
Message-Id: <20270101-afs-challenge-v1-1-c056c7909b8c@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBREryKzNpAoKPQqpQuNE/1F0pKvUhDv3
 qjLN495O5RJqHgUOxI3UfnEDK4s4KcujjQyZEZlq9Y660wX1GQzzzwlXWBrm6Fm7ZE/38Qgv6v
 3ROSC1z3q2r/pl7OE4/gDOyqXq3YAAAA=
X-Change-ID: 20270101-afs-challenge-e1fe706d3e3c
To: David Howells <dhowells@redhat.com>, 
 Marc Dionne <marc.dionne@auristor.com>
Cc: linux-afs@lists.infradead.org, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798842135; l=3441;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=qVfRrj5N8nK/qUwKjOLD+VA6IEFY0fzkRfPTj6HyLGo=;
 b=tqvo+RkLH+fMWQwViVIwqIdiTrIONSYrM7eCPiGLuWYmamqb7Dd0U+BHWu2ZPjoQb21eX0ZxH
 MopF68p+BHgAvklI0dU9z/rSsaU2B/r/uEww/MZ47D8YHzTkHIWgUun
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

afs_respond_to_challenge() picks the server record by the service ID in the
CHALLENGE packet. For a fileserver ID it takes the peer's app data as an
afs_server and reads server->cm_rxgk_appdata. But the service ID comes from
the packet, and the peer need not be a fileserver. A volume location server
has no afs_server record, so its app data is NULL.

The first call to a volume location server is a service upgrade probe, and
rxrpc_input_packet_on_conn() accepts a different service ID in the reply to
it. One CHALLENGE for yfs-rxgk with service ID 1 is then enough:

  KASAN: null-ptr-deref in range [0x00000000000000d8-0x00000000000000df]
  Workqueue: afs afs_process_oob_queue
  pc : afs_process_oob_queue+0x1ac/0xf64
  Call trace:
   afs_process_oob_queue+0x1ac/0xf64 (P)
   process_one_work+0x5ec/0xcac
   worker_thread+0x3ac/0xaa0

The worker dies without finishing its work item, so no later challenge is
answered, for any cell or user, until the machine is rebooted.

The packet can come from the volume location server of a cell that the
client uses with a yfs-rxgk key, or from somebody who can see the client's
packet and forge the reply. With a dynamic root mount, an unprivileged user
can add such a key and look up a cell of their own.

If there is no server record, answer the challenge without the callback
token, as is done for a volume location service ID.

Fixes: d98c317fd9aa ("afs: Use rxgk RESPONSE to pass token for callback channel")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested on mainline 4282ca8931bb (arm64, KASAN) with fake servers; net has
the same code. Without the patch the worker crashed in 5 of 5 runs, three
with the packet from the volume location server and two with a forged one.
Afterwards a correct challenge from another cell, for another user, was not
answered. The same packets with the service ID that the client asked for
did no harm. The crash also happens on Ubuntu's 7.0.0-56.

With the patch there was no crash in 4 attack runs, two of each kind, and
the challenge from the other cell was answered.

Not tested: a real server, or a real fileserver that uses the callback
token.

David's series of August ("rxrpc: Remove OOB challenge/response code")
deletes this function. I found no sign that it was merged, so this is a
small fix for the code as it is now.

I found this bug and wrote the patch and this text with an AI assistant
(Claude), which also ran the tests. I have a reproducer and can send it to
the maintainers off-list.
---
 fs/afs/cm_security.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/afs/cm_security.c b/fs/afs/cm_security.c
index 103168c70dd4d..3542672800f4e 100644
--- a/fs/afs/cm_security.c
+++ b/fs/afs/cm_security.c
@@ -73,6 +73,11 @@ static int afs_respond_to_challenge(struct sk_buff *challenge)
 		case FS_SERVICE:
 		case YFS_FS_SERVICE:
 			server = (struct afs_server *)peer_data;
+			/* The service ID comes from the packet, so the peer
+			 * might not be a fileserver that we know about.
+			 */
+			if (!server)
+				break;
 			if (!server->cm_rxgk_appdata.data) {
 				mutex_lock(&server->cm_token_lock);
 				if (!server->cm_rxgk_appdata.data)

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-afs-challenge-e1fe706d3e3c

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


