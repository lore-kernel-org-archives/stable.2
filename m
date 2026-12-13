Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196300;
	b=4Uy6KCx/dvIIwpY5pmGJgW8OoV3hgq6OUskEpEDFeusp+WfMma084AJMknkq05AXkyE/
	 WfEe5iB7O8vtUCDlqETllcJ1NnIF538l1TQE8XLi0cJW3nDnwxsoIEGsKBygaiybB6UfU
	 LMFYRb9TUKD2UEhBg/uqsyvXun+oEgdUWStGOuwn8uGwz6WCcVhbQxIFIQwPNobFqtjcq
	 ceXhaG1bJUzRldlZu0Q302Onfkr2nbstL/Pr+5PzC3ncdjbRu8DbWYBIwVjNOr7gDqFNQ
	 Q9a77ztP9pNROROEzMZDI/KbIiEqBSZ5xmak8xZ6DXwW/nzGgAVZNBhdBrhjSxgc71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O4fh0cvYd+XpcpLJIGkwQH2raWhJensvrdOzUbrUy8s=;
	b=0CGHRjvv/CJsXc1t0wmN8YgxUjA40RN35okm574MKYePE/x243XM5U1bJD+oCz6qHuSy
	 TNdVfV4hG+7pAGCBmqtZxvaASO4KtNGz6e+FfF/VsvpGMbvjMqYCS5qg1mdcrooAs47EP
	 IhZIu9oZ+aCgyVj1OtwhAabLxtUvg5/8NxbwwEML3mzeP+z1FnaxX5EZSUnmrsWZtJ6qc
	 3co1TNlD35D0cG0Joplpf94BI0Cs7dgoukaJkJumPmTr22nIAnm0dFDqhum+SDOSokSzS
	 eVAlHyIbJ9Xc4HH+GqNqKlB9XiwwTqwrQWGqshtF09qzrpfznmAUhvTbv3WkN00Iykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQhNLGJR;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E38606A33F
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60E38606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQhNLGJR
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso2905668eec.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196299; x=1797801099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4fh0cvYd+XpcpLJIGkwQH2raWhJensvrdOzUbrUy8s=;
        b=IQhNLGJRgyLDRUpBbBgoRKQS6c2YOSo22wgb4to3A7ZDFIdl24r08DzwxhglmYrOUT
         5Q8fNbwutcHjFFrrt/sImduHshyuyIfbQf02SGhO4VSK8H0J+4AKZo6En5hSkhM9zm4D
         1vCyONeu204ow5sz4ATG0TP4jzvEbVehWJkeaI8EdRQknVe6qb7Utk4dOXIGva1a5ZnX
         bniBm0hH4Yjso0LSe46gwphtSrIyGt3e107Qc0s+WF+aUZv/s9pUUERunFbhctpkvJ61
         3GpaGr1lM0p8KhnQT0PtzvSJZWMU9ZeEdRkNIzV7p5CwIYbtUipRQCD1Wt2lp3fxlWiT
         oQOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196299; x=1797801099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O4fh0cvYd+XpcpLJIGkwQH2raWhJensvrdOzUbrUy8s=;
        b=ivH8rhYcFXSbFG5+CS0AawdgizKjwqtpELp/330O08Ple0VxSKYU9tvIDAmiX2ST82
         NThjs/jEIRNJ4Ych84vLx51vLN1mhd1KqoeknZ2mwJDvim46GCAeX/rNODb8sX2oSe7r
         T5NBVNOREbaPuz2T6BEolIDRoWWO7PwCNW9MQy3GXrwizSoa3p9fb4QqCkItJE5br/qi
         jFrzyOwg0Rurt9Vsfcj6nuQResU58ARM6ZB6h111W0JxU37ABc4kUn0QzAC3o/cDU3Ej
         qdcosPFpHD87trtXcbfKov/uLXTCnbQy4mlE6UbpFX2zLZTCjLsSq9PIHxLJHf61y+sc
         YQZA==
X-Forwarded-Encrypted: i=1; AL+hErFk+QN/LigE88jQwDJMFH5NBvhtGWNDeialfG7gXokqVGf+j/Po1X3aBvK79nO505NrfO5xrGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6rHYCkc0miRRym9xPRuyE5i+z3cd1vR0hkbUWIjA60IrQUoPJ
	ZqZ5AgYUltNL6Q9MjeXf9ZS++6gsionR1Op3A5NfQUzFmrQ42N9jKS6c
X-Gm-Gg: AZFdTZc6SaleWP9bWwfrodJBrBYera/Z/QheymS4qbzAU1u933cqUwpebPF2tPOa6YY
	bP6amhSca5G81ruGAAJ0tqSO4tjbEz7jMwUr+z+wi0p9kfU9i+j+bzzmrGC33ZzImJ3zr73ErSB
	y8DetuYopPcAvJgj3JMnlXFTDMZjuBjOJCEoC9c/uyiACZrFbAx94n54+v6EJ55Ao3sKSvF62nw
	Nq7big9MdBPuBRhLC77E/U3mXOa7Wj3S4+nazCaBt6lFcPxvmJJs+G2uOCJXa4HmO10FJphxvgb
	Z0/bMojtDUVaXJWJHdPJ2HeZ7Jd23pNuAtlUz8K0VD6xrzKlfWF1IUi792F8bp5CLi2oPf7xl+Z
	/z/uy7iSjlMPxnlXtcy4Q0rgoUKA7g2MoAkgroIbWr3xopW+tB/Jgv3IA8xSsdqMnGkn2tntx8t
	O+l3S9QveljzsRmJYUrETdaNt+Phc71ymklP/QhriX0b6kO3rAZ/o/6fPSe4UOVXcXdY8RrSEfV
	a+bbEI26zMwZmz2dMxLHAxPdBoAT5IjEvGPwwACtY27wsJVXcQ0SHeNntFOGo1qi9viPpENeXK4
	3q5R5Vf5+qf+JeMFzg2GlQ5RTS1toQ2lY7K7Rb3BKbpGJctERU9dxy9iAKhSqkTnl6ZAIrcGApj
	uRXy6w6iG25l6JBz53jK/y7u790sNeCOzHYWeorOIcGw5w2kpJC02pV/i
X-Received: by 2002:a05:7301:5f04:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389fc960de6mr5328538eec.23.1797196299358;
        Sun, 13 Dec 2026 13:11:39 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d2bsm23146750eec.3.2026.12.13.13.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:11:38 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>,
	Tim Budding <tim.budding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 3/9] sctp: drop late fragments of skipped messages
Date: Sun, 13 Dec 2026 13:11:15 -0800
Message-ID: <20261213211121.1036527-4-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211121.1036527-1-austin.linux@gmail.com>
References: <20261213211121.1036527-1-austin.linux@gmail.com>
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

A fragment of a message the peer skipped can arrive after the FORWARD TSN
if the network reorders them.  Its TSN is above the new cumulative TSN, so
it isn't a duplicate.

For an ordered message, its stream sequence is now below the next expected
one, and the association is aborted with a protocol violation.  For an
unordered I-DATA message, nothing checks at all.  The fragment sits in the
reassembly queue holding receive window, or if it is the first one, starts
a partial delivery which the next message on that stream gets merged into.

Remember the last message each FORWARD TSN skipped per stream, and report
the TSN but drop fragments of it.  A sender transmits the messages of a
stream in order, so only the last one can have fragments above the
cumulative TSN.  Anything else below the next expected sequence is still a
protocol violation.  An unordered message has no next expected sequence
to compare with, so forget its skip once the stream is 2^30 messages
past it, long before its MID can be used again.  This adds 8 bytes to
struct sctp_stream_in, of which there is one per inbound stream.

Tim Budding reported both cases while fixing I-FORWARD-TSN: the ordered
abort, and, answering an AI review, that a late unordered fragment holds
receive window.  Xin Long asked for the drop to be a follow-up.  Our own
review found that such a fragment can also start a partial delivery
which the next message joins.

We then hit the ordered case with our userspace SCTP message bridge
application between two ARM64 boards: 1 MB ordered messages at 30 Hz
with 10 or 50 ms PR-SCTP lifetimes, and netem delay 3 ms +/- 3 ms and 1%
loss on the sender.  The receiver, on a 6.12.121 vendor kernel whose
SCTP code carries one other change of ours, to reassembly, aborted the
association with a protocol violation a few seconds into all 12
one-minute runs with I-DATA, and 2 of 5 with DATA.  Each ABORT named a
fragment of a message the FORWARD TSN before it had skipped.  With this
patch added, none of 4 I-DATA runs did.

sctp_inject.sh, added later in this series, reproduces this without
hardware.  A scripted peer sends a FORWARD TSN, then a late fragment of
the message it skipped.  Without this patch, its late_ordered_data,
late_ordered_idata and late_unordered_idata cases fail on net/main: the
receiver either aborts the association or adds the late fragment to the
next message.  The same sequences also fail on an unmodified
distribution 7.1.3 kernel.  With this patch, all three cases pass.  Its
unordered_skip_expires case checks that the skip is forgotten.

Reported-by: Tim Budding <tim.budding@gmail.com>
Closes: https://lore.kernel.org/all/20261026052706.187296-1-tim.budding@gmail.com/
Fixes: f1751c57f7bb ("sctp: Catch bogus stream sequence numbers")
Fixes: 9d4ceaf154a9 ("sctp: implement validate_data for sctp_stream_interleave")
Cc: stable@vger.kernel.org
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
 include/net/sctp/stream_interleave.h |  1 +
 include/net/sctp/structs.h           |  5 +++
 net/sctp/sm_statefuns.c              |  6 +++
 net/sctp/stream.c                    | 17 +++++---
 net/sctp/stream_interleave.c         | 63 ++++++++++++++++++++++++++++
 net/sctp/ulpqueue.c                  |  2 +
 6 files changed, 89 insertions(+), 5 deletions(-)

diff --git a/include/net/sctp/stream_interleave.h b/include/net/sctp/stream_interleave.h
index 5263585552e1..264c47b5655c 100644
--- a/include/net/sctp/stream_interleave.h
+++ b/include/net/sctp/stream_interleave.h
@@ -25,6 +25,7 @@ struct sctp_stream_interleave {
 					    int len, __u8 flags, gfp_t gfp);
 	void	(*assign_number)(struct sctp_chunk *chunk);
 	bool	(*validate_data)(struct sctp_chunk *chunk);
+	bool	(*skipped_data)(struct sctp_chunk *chunk);
 	int	(*ulpevent_data)(struct sctp_ulpq *ulpq,
 				 struct sctp_chunk *chunk, gfp_t gfp);
 	int	(*enqueue_event)(struct sctp_ulpq *ulpq,
diff --git a/include/net/sctp/structs.h b/include/net/sctp/structs.h
index b21f23b736fd..fd00a92d5fc2 100644
--- a/include/net/sctp/structs.h
+++ b/include/net/sctp/structs.h
@@ -1426,6 +1426,11 @@ struct sctp_stream_in {
 	__u32 fsn_uo;
 	char pd_mode;
 	char pd_mode_uo;
+	/* The last messages a FORWARD TSN skipped, if skip_valid says so. */
+	char skip_valid;
+	char skip_valid_uo;
+	__u32 skip_mid;
+	__u32 skip_mid_uo;
 };
 
 struct sctp_stream {
diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 6a4205de0aa6..163b639265f6 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -6724,6 +6724,12 @@ static int sctp_eat_data(const struct sctp_association *asoc,
 		return SCTP_IERROR_BAD_STREAM;
 	}
 
+	/* A late fragment of a message the peer skipped: ack it, drop it. */
+	if (asoc->stream.si->skipped_data(chunk)) {
+		sctp_add_cmd_sf(commands, SCTP_CMD_REPORT_TSN, SCTP_U32(tsn));
+		return SCTP_IERROR_BAD_STREAM;
+	}
+
 	/* Check to see if the SSN is possible for this TSN.
 	 * The biggest gap we can record is 4K wide.  Since SSNs wrap
 	 * at an unsigned short, there is no way that an SSN can
diff --git a/net/sctp/stream.c b/net/sctp/stream.c
index 30037d0ca160..2442ec57a02f 100644
--- a/net/sctp/stream.c
+++ b/net/sctp/stream.c
@@ -201,6 +201,13 @@ void sctp_stream_free(struct sctp_stream *stream)
 	genradix_free(&stream->in);
 }
 
+static void sctp_stream_in_reset(struct sctp_stream_in *sin)
+{
+	sin->mid = 0;
+	sin->skip_valid = 0;
+	sin->skip_valid_uo = 0;
+}
+
 void sctp_stream_clear(struct sctp_stream *stream)
 {
 	int i;
@@ -211,7 +218,7 @@ void sctp_stream_clear(struct sctp_stream *stream)
 	}
 
 	for (i = 0; i < stream->incnt; i++)
-		SCTP_SI(stream, i)->mid = 0;
+		sctp_stream_in_reset(SCTP_SI(stream, i));
 }
 
 void sctp_stream_update(struct sctp_stream *stream, struct sctp_stream *new)
@@ -603,10 +610,10 @@ struct sctp_chunk *sctp_process_strreset_outreq(
 
 	if (nums)
 		for (i = 0; i < nums; i++)
-			SCTP_SI(stream, ntohs(str_p[i]))->mid = 0;
+			sctp_stream_in_reset(SCTP_SI(stream, ntohs(str_p[i])));
 	else
 		for (i = 0; i < stream->incnt; i++)
-			SCTP_SI(stream, i)->mid = 0;
+			sctp_stream_in_reset(SCTP_SI(stream, i));
 
 	result = SCTP_STRRESET_PERFORMED;
 
@@ -783,7 +790,7 @@ struct sctp_chunk *sctp_process_strreset_tsnreq(
 		SCTP_SO(stream, i)->mid_uo = 0;
 	}
 	for (i = 0; i < stream->incnt; i++)
-		SCTP_SI(stream, i)->mid = 0;
+		sctp_stream_in_reset(SCTP_SI(stream, i));
 
 	result = SCTP_STRRESET_PERFORMED;
 
@@ -1052,7 +1059,7 @@ struct sctp_chunk *sctp_process_strreset_resp(
 				SCTP_SO(stream, i)->mid_uo = 0;
 			}
 			for (i = 0; i < stream->incnt; i++)
-				SCTP_SI(stream, i)->mid = 0;
+				sctp_stream_in_reset(SCTP_SI(stream, i));
 		}
 
 		for (i = 0; i < stream->outcnt; i++)
diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
index b0e3baa80369..190615f76674 100644
--- a/net/sctp/stream_interleave.c
+++ b/net/sctp/stream_interleave.c
@@ -102,6 +102,29 @@ static bool sctp_validate_data(struct sctp_chunk *chunk)
 	return !SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
 }
 
+/* Is this a fragment of a message a FORWARD TSN skipped, reordered behind
+ * it?  Only the last skipped message per stream can still have fragments
+ * above the cumulative TSN, as messages on a stream are sent in order.
+ */
+static bool sctp_skipped_data(struct sctp_chunk *chunk)
+{
+	struct sctp_stream *stream = &chunk->asoc->stream;
+	struct sctp_stream_in *sin;
+	__u16 sid, ssn;
+
+	if (chunk->chunk_hdr->type != SCTP_CID_DATA ||
+	    chunk->chunk_hdr->flags & SCTP_DATA_UNORDERED)
+		return false;
+
+	sid = sctp_chunk_stream_no(chunk);
+	ssn = ntohs(chunk->subh.data_hdr->ssn);
+	sin = sctp_stream_in(stream, sid);
+
+	/* SSNs wrap, so also make sure we're past it. */
+	return sin->skip_valid && (__u16)sin->skip_mid == ssn &&
+	       SSN_lt(ssn, sctp_ssn_peek(stream, in, sid));
+}
+
 static bool sctp_validate_idata(struct sctp_chunk *chunk)
 {
 	struct sctp_stream *stream;
@@ -121,6 +144,38 @@ static bool sctp_validate_idata(struct sctp_chunk *chunk)
 	return !MID_lt(mid, sctp_mid_peek(stream, in, sid));
 }
 
+/* See sctp_skipped_data(). */
+static bool sctp_skipped_idata(struct sctp_chunk *chunk)
+{
+	struct sctp_stream *stream = &chunk->asoc->stream;
+	struct sctp_stream_in *sin;
+	__u32 mid;
+	__u16 sid;
+
+	if (chunk->chunk_hdr->type != SCTP_CID_I_DATA)
+		return false;
+
+	sid = sctp_chunk_stream_no(chunk);
+	mid = ntohl(chunk->subh.idata_hdr->mid);
+	sin = sctp_stream_in(stream, sid);
+
+	if (chunk->chunk_hdr->flags & SCTP_DATA_UNORDERED) {
+		if (!sin->skip_valid_uo)
+			return false;
+		/* Forget the skip once the stream is 2^30 to 2^31 messages
+		 * past it, long before its MID can come round again.
+		 */
+		if (mid - sin->skip_mid_uo - (1U << 30) < (1U << 30)) {
+			sin->skip_valid_uo = 0;
+			return false;
+		}
+		return sin->skip_mid_uo == mid;
+	}
+
+	return sin->skip_valid && sin->skip_mid == mid &&
+	       MID_lt(mid, sctp_mid_peek(stream, in, sid));
+}
+
 static void sctp_intl_store_reasm(struct sctp_ulpq *ulpq,
 				  struct sctp_ulpevent *event)
 {
@@ -1246,6 +1301,10 @@ static void sctp_intl_skip(struct sctp_ulpq *ulpq, __u16 sid, __u32 mid,
 	struct sctp_stream *stream  = &ulpq->asoc->stream;
 
 	if (flags & SCTP_FTSN_U_BIT) {
+		if (!sin->skip_valid_uo || MID_lt(sin->skip_mid_uo, mid)) {
+			sin->skip_mid_uo = mid;
+			sin->skip_valid_uo = 1;
+		}
 		if (sin->pd_mode_uo && !MID_lt(mid, sin->mid_uo)) {
 			sin->pd_mode_uo = 0;
 			sctp_intl_stream_abort_pd(ulpq, sid, sin->mid_uo, 0x1,
@@ -1265,6 +1324,8 @@ static void sctp_intl_skip(struct sctp_ulpq *ulpq, __u16 sid, __u32 mid,
 
 	sctp_intl_reasm_flush_mid(&ulpq->reasm, sid, mid);
 	sctp_mid_skip(stream, in, sid, mid);
+	sin->skip_mid = mid;
+	sin->skip_valid = 1;
 
 	sctp_intl_reap_ordered(ulpq, sid);
 }
@@ -1295,6 +1356,7 @@ static struct sctp_stream_interleave sctp_stream_interleave_0 = {
 	.make_datafrag		= sctp_make_datafrag_empty,
 	.assign_number		= sctp_chunk_assign_ssn,
 	.validate_data		= sctp_validate_data,
+	.skipped_data		= sctp_skipped_data,
 	.ulpevent_data		= sctp_ulpq_tail_data,
 	.enqueue_event		= do_ulpq_tail_event,
 	.renege_events		= sctp_ulpq_renege,
@@ -1324,6 +1386,7 @@ static struct sctp_stream_interleave sctp_stream_interleave_1 = {
 	.make_datafrag		= sctp_make_idatafrag_empty,
 	.assign_number		= sctp_chunk_assign_mid,
 	.validate_data		= sctp_validate_idata,
+	.skipped_data		= sctp_skipped_idata,
 	.ulpevent_data		= sctp_ulpevent_idata,
 	.enqueue_event		= do_sctp_enqueue_event,
 	.renege_events		= sctp_renege_events,
diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
index 93823eebd727..b3f9bf3d4c02 100644
--- a/net/sctp/ulpqueue.c
+++ b/net/sctp/ulpqueue.c
@@ -948,6 +948,8 @@ void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
 
 	/* Mark that we are no longer expecting this SSN or lower. */
 	sctp_ssn_skip(stream, in, sid, ssn);
+	sctp_stream_in(stream, sid)->skip_mid = ssn;
+	sctp_stream_in(stream, sid)->skip_valid = 1;
 
 	/* Go find any other chunks that were waiting for
 	 * ordering and deliver them if needed.
-- 
2.47.3

