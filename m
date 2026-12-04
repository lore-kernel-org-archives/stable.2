Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361833;
	b=GGbMJYbzxZ7kzXVay2hF/6+PSTAcBV0sLCkjTrhGoVM7b4RuH4ncevxLj8PKv5IsbHVa
	 pvZmUkpB2MdCmWaRtJ21UmAPyHI6Eaxt4SxKUsTS9tfTl22i74aFp4/KsO5FVdV3loE0r
	 jlvtCHFL4Y/99ppWhRjqCKOyMU+riPc2M381HiFHO4yR98+uXNZEGakf/+Z74fUe5/ODJ
	 yg52iH42Z8eV3iwf0tSLYeL8NNzfukpw60x3QZr3UPVSwiI54SPGNqn+mvASbMiu9vmkr
	 fgWZKADknQpcwznIUuZ4ERZYApGohwArVeHCIAk0iGV+gAxm7IhT9cwsg7EWpdIt/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fBfsm1oCHsz1DiSN3kQs6/9m/2CmFUAPOwx9cCTemtE=;
	b=w1TWdL+1d4dmpvM0I5m9FibIQPtuyGZuo+jvAE9Nzn+9DRabkcb8hVkzn+h5sCsy1eHJ
	 C7rm0ADFBhQt1f+Xyg8ffhmTEDkZxUBVERCDL8oZ7Fmz8swnJpVnaqICdE4HRyI8SK4DE
	 DYUcTs4ot6V3Ex8Tw0tCuM3TJ4wuJJhgawq/DkD5pO0Vu/NSiti6gwwRFxrwAE6dvaihR
	 sjkX6DYTE5qcur8Yi/nRrWqS9WWCq5PU6N2TcyGWcJgfJ+wZfkCqmoz10/TR9dZDLo935
	 NWHFVnFwFMLhwsk3ms/iNj344uW3W+mHsWOch9YQUUGYQ04opy0BhE9lHkHcu/lKjiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOv8niiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD414606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOv8niiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDFD1F000CE;
	Fri,  4 Dec 2026 05:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796361833;
	bh=fBfsm1oCHsz1DiSN3kQs6/9m/2CmFUAPOwx9cCTemtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QOv8niiJ21xJWU5qmuXvo/oTU/UY57Wr4+Da0ZCsbTtjTs4zmaKXWa/gCVZCDTlRK
	 kgw7AjI8+XAonhJLSPJAhBNPGoFMBX3sXwhhVtf6bt11qmpq/Y80mHq5VaWgOYWSU/
	 lAD/e+6TcsmgU8tMa65PgOw5NW2lC2li8/afs5pri2CNf1FEXLNkqNxLZqhH3yunCk
	 RjkMl8h5laDXqmy8ZVzm511T0MmZ0W+qPg+C5ediwPF51FFy2xaNkGMOm4f+DIwp5o
	 SSPZXy6iaNRmKUAvT++5GNy7qzrbMO2bqfv/7H0ftK9S/NaSS1vagEMb72gHmfTY/r
	 V7JrI2itScVhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: ozgun kultekin <ozgunkultekin@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] smb: client: do not let the server grow a write subrequest
Date: Fri,  4 Dec 2026 00:23:50 -0500
Message-ID: <20261204052328.2761609-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204052328.2761609-1-sashal@kernel.org>
References: <2026120211-barge-cope-7560@gregkh>
 <20261204052328.2761609-1-sashal@kernel.org>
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

From: ozgun kultekin <ozgunkultekin@gmail.com>

[ Upstream commit f834c81f108f8bdb0e3aa8375a536fb6dda56c70 ]

smb2_writev_callback() takes the byte count from the SMB2 WRITE
response, masks it with 0xFFFF if it is larger than the request (for
old OS/2 servers), and then copies it into wdata->subreq.len.  A server
can return a count that is still larger than the request after the
mask, for example 0x8002 for a 5-byte write or 0xFFFF for a 4 KiB
write, and the subrequest then covers data that was never sent.

netfs uses the subrequest length to decide how far the write collector
may advance.  With a grown subrequest the collector moves collected_to
past the data that was issued: netfs_writeback_unlock_folios() walks
folio_queue slots that were never filled, and
rolling_buffer_delete_spent() frees folio_queue segments that later
in-flight subrequests still use.  This is a use-after-free that a
malicious or broken server triggers from an ordinary write:

  BUG: KASAN: slab-use-after-free in netfs_limit_iter+0xed4/0x1040
  Read of size 1 at addr ff11000010561511 by task kworker/u8:4/63
  Workqueue: events_unbound netfs_write_collection_worker
   netfs_limit_iter+0xed4/0x1040
   netfs_retry_writes+0x1410/0x1e90
   netfs_write_collection+0x2647/0x3880
   netfs_write_collection_worker+0x1cd/0x3e0
  Allocated by task 141:
   netfs_folioq_alloc+0x39a/0x470
   rolling_buffer_init+0x29/0xc0
   netfs_create_write_req+0x12f/0x840
  Freed by task 42:
   rolling_buffer_delete_spent+0xb1/0x220
   netfs_write_collection+0x1f62/0x3880

Never change the subrequest length from the response.  If the count is
still larger than the request after the mask, fail the write with -EIO
and record it with a new write_overlarge trace point, like the read
path does with read_overlarge.  A short count still returns -ENOSPC as
before.

The folio_queue form of the use-after-free exists since
commit cd0277ed0c18 ("netfs: Use new folio_queue data type and
iterator instead of xarray iter").

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Cc: stable@vger.kernel.org
Signed-off-by: ozgun kultekin <ozgunkultekin@gmail.com>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smb2pdu.c | 17 +++++++++++++----
 fs/smb/client/trace.h   |  1 +
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index b858eab40732f..5b6813885f3e5 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5056,14 +5056,23 @@ smb2_writev_callback(struct mid_q_entry *mid)
 		if (written > wdata->subreq.len)
 			written &= 0xFFFF;
 
+		/*
+		 * The server must not report more bytes than were sent.  netfs
+		 * uses the subrequest length to work out which folios this
+		 * write has finished with, so it must not be changed here.
+		 */
+		if (written > wdata->subreq.len) {
+			result = smb_EIO2(smb_eio_trace_write_overlarge,
+					  written, wdata->subreq.len);
+			break;
+		}
+
 		cifs_stats_bytes_written(tcon, written);
 
-		if (written < wdata->subreq.len) {
+		if (written < wdata->subreq.len)
 			result = -ENOSPC;
-		} else if (written > 0) {
-			wdata->subreq.len = written;
+		else if (written > 0)
 			__set_bit(NETFS_SREQ_MADE_PROGRESS, &wdata->subreq.flags);
-		}
 		break;
 	case MID_REQUEST_SUBMITTED:
 		trace_netfs_sreq(&wdata->subreq, netfs_sreq_trace_io_req_submitted);
diff --git a/fs/smb/client/trace.h b/fs/smb/client/trace.h
index 670612d1a4497..39b5ffe902510 100644
--- a/fs/smb/client/trace.h
+++ b/fs/smb/client/trace.h
@@ -150,6 +150,7 @@
 	EM(smb_eio_trace_user_iter,			"user_iter") \
 	EM(smb_eio_trace_write_bad_buf_type,		"write_bad_buf_type") \
 	EM(smb_eio_trace_write_mid_state_unknown,	"write_mid_state_unknown") \
+	EM(smb_eio_trace_write_overlarge,		"write_overlarge") \
 	EM(smb_eio_trace_write_rsp_malformed,		"write_rsp_malformed") \
 	E_(smb_eio_trace_write_too_far,			"write_too_far")
 
-- 
2.53.0

