Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137630;
	b=GHZ2Q//v2Yjc/ldRbWuPwTdZQJA4Gkj/xK3OLUlF4qXaev+9Mps5BQvZ431wgMLy2R9r
	 YbYIRe0D4c2bZEa8i31Svc3peNsLf6hWh/jUc6ZcZcXjk4wm9ymwnvmaoWo+zSB5/Za2Q
	 Rkv2k05/TmhqIgGAvUom/ZpTEIx6OXML5Lzx4oT5hswlj0aEwj0EbHDxg0sxshycxs1AU
	 VTEJW06qwEDFyJsFQwey1qgGgjH1aITZzyniDr5aVzoFh605AFQk87l9ib4ATsIAmjweQ
	 mw/AJKROeC6kmE08kg52fjtOtn0ry9dILBlTF/7xEGz5IwPB2VjeG2s1l+2vAscc7qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
	b=lYVQXSU5WzgFcTT2/qw96P9Gj0PKL8HNwgYnNt7oruRh72NrfoaLtyjfiP0Lmjbt6naw
	 ln41uzacdQLRSnHnAdQjXfB2xz6Gmf4lpmbH7UxUvl3i1Rk81utp9O/Pe+2cZSdquvSKj
	 9y4RbfSvCCrcJPn9dw6xk6/r1flyXJJO2igJ77LBHQzD2PVnztqJ6uY0rcNfxlUOKQHGu
	 PRDJmOwAIAePinS9DWnvIHmPboJ+vpBZ/8XDOkvB0gttxSYfiHjiQP4D6aO9M7bF60YPT
	 4P0RI0bpUxutsTUZTYD0mrJerFQS5onIGDBfV7L5KoRwg6o1efI/GQPcUQOBxoDJEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cOl9zLXz;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7347606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7347606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cOl9zLXz
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865e37abe77so2081792a34.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798137628; x=1798742428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
        b=cOl9zLXzdceLPUbKBbz44bpNtqJgeaLvRY3OGYmLTDRVzIV6Wu+S9W5c5PXgeOeGll
         L/GhW093T/3Jle4ZS/CyAKRTA7xorl2P2Q3y6JGI9G+YnqlpRQktMfzTpsmTwJH4yisi
         hhbT7CgrYOPEO4lXRVYL4vUC0vgeNqcglVznStYNMTLHaQh/9GRgT4VdZr6R/QGrPgwS
         FxyxqMz+/cFVXom8GyJv0A6bcwWEiHw22kwZl85sYna3T2EIdKyv07p8L+2QxcPh6E0F
         wiJYsq0fUqA2NnrVzIf4DmZgxJ3NVz+9ies9rszuzutkUXaiH2vfLIjFmUYKVxyBwcdB
         vxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137628; x=1798742428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
        b=NSxoYMFVZJBkP+lPFIQvNwfAy3dDsyR1s1P3+nsxgpzaJmq+6hmP9RZgk9R82PgHRK
         FWbBrrVmbs3HgjWZrFdY5/B9SrdEwwkcE8DkCH+52oMV3deUWf3FCHXnJnPpIOsWFGfk
         DOW6kE4igOTvi6P19t4APUGgkpSTucWKtIS1EOU/OUb/uHQfg5PiZ/wA4XhJG7MHHioA
         f4gQyCE7FNAk5MBOshB9qkmfBpfi+hxO8yRXatIluUK6icAcy/mz8Khwf5vZxLzl0/9s
         S2EkULdwFgVlIX+v/8CdSPVVrUGWqeRy8xwv3+tbFGYcYUdx7HNzu2K0Ut9oj4tFcEBN
         GdIg==
X-Forwarded-Encrypted: i=1; AL+hErFK/toKgWt3ZCWBYyz/4CIgzTntwXpQvym8nebXUH0RTVhuXoyNtNpTsQOLvwNbcSokacga1Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uF87/e1OPqxdQq7FWrt8N8m/Cb2MuhYxKJteen7QgUWW9oFybdp
	ZwySfRJyatoVHL4xUbLmpcXj/iUfp2Tcz6otJBfe/ZlKsjuKJlzeySnTXmfyEa0fxKuY
X-Gm-Gg: AZFdTZdDruHQFEhBw54B3ZLaQ7tgV3ZgysHXFcDChS5fTa2ACLgdlYUkBC8h+wgyR1b
	5gYtKkzYxdVmR4CkFOocOlMbIG7BwIV+Bsw7z5XPeyZb4Oylx0tVaVqb9SA+CTQxhmlDLWvDsJv
	mDBss/t96rhO57uyqiAUgjyZuEEFsmK0N0dYXJajtukIB0fUYFiUo0iklgeb8ikkzXt8GisL2Dt
	yFnsCXwviJ6CHZ1cLhayvzyiM06Vfm/sU6VoOQ+f8O1+/2fVT4WZy+cv+WvDAGiv/rP1SCoXf0T
	niKlUDJCKPtRAN/DC4ggincMGX7q4GGRPtVUxZqN/qd2BBz9S1u5QVJ+eQRHiUg9DPhUJ7VDiU0
	ONE3XEMhAURQlE3IlH/u6+H5cPH8VHYYlR/V+iIfq134LXStq2wZXBi9fp79aqNfn6ko8dsp8OP
	dK9xORB96voI86EwO+Q+olV3NPGgWtFue6W7B8W+ACbyeaSvAw+K5iplXFlaAmHXo6Tai073xkA
	eKVVH3X+hL//1x2MJp/A1Mz8rPuvcw1fS9gW0F0Veg242Uzepb2phe9mmVViDmvu4s6RrSZRf7a
	zoWEcN1Pbji3BwX6DCmRV8BX1oHp14rW7ooHkWRlQ9epuwy1wUuTktPiUylsTjJLuAwXNKzhuor
	Wn6sOi17RnQzyy6Y0
X-Received: by 2002:a05:6830:2b12:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866840406a3mr8655074a34.25.1798137628431;
        Thu, 24 Dec 2026 10:40:28 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm17982314a34.20.2026.12.24.10.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:40:26 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: pc@manguebit.org,
	linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	dhowells@redhat.com,
	samba-technical@lists.samba.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: check the length of RDMA read responses
Date: Thu, 24 Dec 2026 12:40:22 -0600
Message-ID: <20261224184022.251474-1-security@opensec.in>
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

On an SMB Direct mount, the client believes any length that the server
puts into a read response, even if it is larger than the request.

For a read done with an MR, cifs_readv_receive() takes the length from
the DataRemaining field. The bounds check that follows only covers data
inside the response itself, so the length is added to the subrequest
unchecked. netfs then marks folios as read that belong to later
requests, although those requests are still in flight.

These folios can be dropped from the page cache and reused while the
server can still write to them by RDMA. The false length can also crash
netfs_read_collection_worker() when it retries a read.

Fail the read if the server reports more data than was asked for.

Reproduced with an unmodified client on mainline, over software RDMA
(rxe), against a ksmbd server changed to send a false length. Data from
the server ended up in 512 private pages of another process on the
client. In a second test, with rsize=65536 and rasize=16777216, the
client hit a general protection fault in iov_iter_revert().

With this patch, both reads fail with an I/O error, no private page
changes and there is no crash. A normal file still reads correctly. It
was not tested on RDMA hardware.

Fixes: 74dcf418fe34 ("CIFS: SMBD: Read correct returned data length for RDMA write (SMB read) I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 fs/smb/client/transport.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42..c47a15292 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1347,6 +1347,13 @@ cifs_readv_receive(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	use_rdma_mr = rdata->mr;
 #endif
 	data_len = server->ops->read_data_length(buf, use_rdma_mr);
+	if (use_rdma_mr &&
+	    data_len > rdata->subreq.len - rdata->subreq.transferred) {
+		/* more than we asked the server to write */
+		rdata->result = smb_EIO2(smb_eio_trace_read_rsp_malformed,
+					 data_len, rdata->subreq.len);
+		return cifs_readv_discard(server, mid);
+	}
 	if (!use_rdma_mr) {
 		if (check_add_overflow(data_offset, data_len, &end_off) ||
 		    end_off > buflen) {

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.53.0

