Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307478;
	b=gmIwnkDERKTsL4m2LxSwZlMGxnwGw8eHoZHqvj04bPOY9fkWXsreca/vr7yY1baAkXE9
	 NQFVF0NpGHLyjMSZTrk1XkSFv4j71GypVqX6JdAfKnvb52DPa7dpRDzAkjVk+PIpqepBs
	 JwiQSQ+JoeqeWjsNaPGG18of1yPDpGvrPfszoH3sKcj3s4VuMLxCD2xEmb5xDDLxykt+n
	 vVF1VMYzv5jObmoZpBr9G9tTRgpgqMxBGXOj9ntIoL2vC1+Ia//TKLRdhyZ8v0W1nDSrz
	 i5h+WT7X9S/u7BCdWIIH9DXGRq1x4RgWXFXsQffK6Rhwb1vdA8W8jMfzR1yBynFzGgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307478;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=0lO6YruBN3v2qzFg4YncWz7nb1QNcHjG/Dxh1vbieYw=;
	b=oSinp3x0PT86XXeUV1QWgD3nYaehrSOrq6tp12CzpkUuwb82nSNplMXjBROn8W5fb4Kj
	 ddRqC5UPCQO99HNtlI56YVliPUuC0kfthyAMAuDcHcXlbAcU97C1Y8XCoySsmqO04QvyG
	 kOa0/6CjUb+ZnGv9lqlRNN/8pyXo9AUtvOir+Dqxv7AW8YW2x4chM2hdaqLDnh/hHFDf6
	 /PxoZrJp+Tqjww7dBZisJXRpk58Yt+/Ll85ikHcW3XkvclXhWcd6GTu+nTwQ7Kl0B+FpZ
	 9u45DL2Rx5XvH6hhaA5PUrE2cEuIrOjh7vzy3rMq/IkbeBhmeyaOfLP7vEQ/0Np2W0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1HN+4Kd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F74D606A68C;
	Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1HN+4Kd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23061F0089C;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307477;
	bh=0lO6YruBN3v2qzFg4YncWz7nb1QNcHjG/Dxh1vbieYw=;
	h=Date:From:To:Cc:Subject:References;
	b=X1HN+4Kd11fdEsv/2SyllGd0L3zchaC1yGxXfkLWh8gCDLMotBckulmWQjnupabrd
	 HPg9clI3XIeN2hbgXGdBMnNcJRROjApO/vrJUnpCqdZFEu8c3HBlWb9GEdwDN2E1eV
	 Ci9LspkRY0eMAg8fscT1W8HMRK6LK2Kdru9jd8VEs8YIC2OZThjnv5NJVmVb/bMjQn
	 orKhVy1VletyFNAmQya/+gUtPqdGoIRB/c7jMruqOtgFUZf/b1L/FSFS5kbBvzVHo6
	 WpxFP7G2SZXqVJm+P9P4Ijfzf9ffzZyAWY/Krdh956jVqQu4qxR/lTq/IC3mkklawP
	 o9CSy9gdzrtBA==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dF-0000000C247-0ijk;
	Thu, 03 Dec 2026 09:17:57 -0500
Message-ID: <20261203141756.990099293@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:30 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Lee Jones <lee@kernel.org>
Subject: [for-linus][PATCH 5/8] tracing/histograms: Reject non-string fields for synthetic string
 fields
References: <20261203141725.845506016@kernel.org>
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

From: Lee Jones <lee@kernel.org>

In check_synth_field(), when a synthetic event field is a string
(field->is_string) and the histogram field does not match the "char["
dynamic string shortcut, validation falls through to the generic size
comparison (which also skips signedness checks for string fields).

Because a dynamic string synthetic field ("__data_loc char[]") has a
size of sizeof(u64), any 8-byte scalar histogram field, constant, or
pointer field (including FILTER_PTR_STRING fields that
create_hist_field() intentionally excludes from HIST_FIELD_FL_STRING)
passes the fallback check.  Its scalar value is then dereferenced as a
string pointer in get_field_size() and trace_string().  Likewise, an
8-byte scalar can match a char[8] static string synthetic field, or a
char[8] static string field can match an 8-byte scalar synthetic field
and leak a kernel pointer address.

Propagate HIST_FIELD_FL_STRING to variable references and field
variables (matching HIST_FIELD_FL_STACKTRACE, with variable aliases
already excluded from per-element string capture), and reject any
mismatch between HIST_FIELD_FL_STRING and field->is_string in
check_synth_field().

Cc: stable@vger.kernel.org
Fixes: b05e89ae7cf3 ("tracing: Accept different type for synthetic event fields")
Link: https://patch.msgid.link/20261201142918.1849179-2-lee@kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_hist.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..7f5ec9ff19e5 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -2138,7 +2138,7 @@ static int init_var_ref(struct hist_field *ref_field,
 	ref_field->is_signed = var_field->is_signed;
 	ref_field->flags |= var_field->flags &
 		(HIST_FIELD_FL_TIMESTAMP | HIST_FIELD_FL_TIMESTAMP_USECS |
-		 HIST_FIELD_FL_STACKTRACE);
+		 HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	if (system) {
 		ref_field->system = kstrdup(system, GFP_KERNEL);
@@ -3331,7 +3331,8 @@ static struct field_var *create_field_var(struct hist_trigger_data *hist_data,
 		ret = PTR_ERR(var);
 		goto err;
 	}
-	var->flags |= val->flags & HIST_FIELD_FL_STACKTRACE;
+	var->flags |= val->flags &
+		(HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	field_var = kzalloc_obj(struct field_var);
 	if (!field_var) {
@@ -3951,13 +3952,15 @@ static int check_synth_field(struct synth_event *event,
 
 	field = event->fields[field_pos];
 
+	if (!!(hist_field->flags & HIST_FIELD_FL_STRING) != field->is_string)
+		return -EINVAL;
+
 	/*
 	 * A dynamic string synth field can accept static or
 	 * dynamic. A static string synth field can only accept a
 	 * same-sized static string, which is checked for later.
 	 */
-	if (strstr(hist_field->type, "char[") && field->is_string
-	    && field->is_dynamic)
+	if (field->is_string && field->is_dynamic)
 		return 0;
 
 	if (!!(hist_field->flags & HIST_FIELD_FL_STACKTRACE) != field->is_stack)
-- 
2.53.0
