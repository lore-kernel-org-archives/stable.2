Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681950;
	b=ZdhlktT3LCYDXHEFRag/oQESJtmbwaCzpwcJ+cZXjqZoLDCTskhx1J7JSsZ813dSbWrZ
	 6WTDtLpYmszo8aWTVp1KkObNH2n6xRsPpSZqxbACpIhCZcelRQFnmPQfn2JujaTC984P2
	 hRCKfOQWo2XiUryCWaZmZJEj0IgHypPNieIk+GRQABOvLgD9iLKPywebPBmifBclgE3+2
	 /Tm4gNQRzqKZIj5cJH5hTzLKYa5KYarvI0O7gspDcEXfXobugZ2w329D/XKDnm9ewxCrS
	 DcNSwJqyoTov0wVI2J6H0WJjgp/G0gYqpfHWHvirGVQf6nkZV0eE+negS02BVhy6VOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681950;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=WIEfOWuO5WQp8FqrvURru/L+4hUxBYgoyq+xN4HDOf8=;
	b=F/S+lX7eRBtWGkZY+bIxGxvB7MiZTAluTWuU5Th4jzoJ4igZsURv+i8JTO8pdp5RvQRk
	 bhB0xuRbL/dlxNFfGu+aBkgEv5LxUllEWbAL/qio4ujH7ILF1JBzQYN/XkaF9vv5aDKTB
	 Dq6uCAoEZLcQNREHrKZ+YyPGdD486IQCaBxdhX1LC6GP5X+x/4uiQ66fvr9TO/L18rPmR
	 aEuMnxvV0y1+BUSMk0JNFayATmm84X3EOxVoslLnJU5B4MNG5WAMywRyUi7ajFVQpMBW7
	 N3o13hHnPCA2NkoflXjdc/wzQeVhyNwyjI30jMImj67zuUxGrFg8UFfthSUAacnS7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3DYFdSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6FC606A6A7;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3DYFdSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8C81F008B3;
	Sat, 19 Dec 2026 12:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681950;
	bh=WIEfOWuO5WQp8FqrvURru/L+4hUxBYgoyq+xN4HDOf8=;
	h=Date:From:To:Cc:Subject:References;
	b=I3DYFdSyJx1RrkvdGwbO1Z6ympMxpn/OBmJjtJGrOptED++CKJ2BnQuzUCWqGeu40
	 596udoJmumzGATB4pbkCuZp9yOGz0UCb9D822RjJafZxsF+btRFQ5BsTBHRwYO6Vjf
	 WPGyy1Ns6aikCyNt5cj/HPOhyR/96hUupD+CCFg+rhnfVPU4t9KYi4uhW7sUPKZDWy
	 KshkaAzNxCDhbm8XBevbsR8IVcGMOWsMmTn7ZgioSwZPBxRD1CqCFLNDT6ILyJMf4u
	 kV2E7zawZUQIn5SteAB5qBb8hgKVnObKN0KfDfFVLSoKDVsxBiadcEoJmbAjb1qkh3
	 WNdNQ6ECdkLyQ==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xetCA-00000006Mkf-0Bsc;
	Sat, 19 Dec 2026 07:05:50 -0500
Message-ID: <20261219120549.851601469@kernel.org>
User-Agent: quilt/0.69
Date: Sat, 19 Dec 2026 07:05:30 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>,
 stable@vger.kernel.org,
 Dominik Maier <dmnk@google.com>
Subject: [for-next][PATCH 06/16] tracing: Bound synthetic event dynamic string and stack stores to
 reserved size
References: <20261219120524.122461600@kernel.org>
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

From: Dominik Maier <dmnk@google.com>

Synthetic events measure dynamic string and stack fields before
reserving ring-buffer space, then copy from unlocked histogram variables
without re-checking the reserved size.

If another CPU stores a longer string or deeper stack trace before the
copy runs, trace_string() and trace_stack() write past the reserved
entry and corrupt adjacent kernel memory. Truncated or empty dynamic
fields can also cause out-of-bounds reads when formatting or keying
events.

Reserve at least one NUL byte per dynamic string, bound string and stack
copies to the remaining budget while NUL-terminating every string, and
guard empty fields and stack depth in readers.

Cc: stable@vger.kernel.org
Fixes: bd82631d7ccd ("tracing: Add support for dynamic strings to synthetic events")
Fixes: 00cf3d672a9d ("tracing: Allow synthetic events to pass around stacktraces")
Link: https://patch.msgid.link/20261209033827.942587-1-dmnk@google.com
Signed-off-by: Dominik Maier <dmnk@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_hist.c  |  12 ++-
 kernel/trace/trace_events_synth.c | 145 +++++++++++++++++++++---------
 kernel/trace/trace_synth.h        |   1 +
 3 files changed, 115 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 4ab3baa602ad..ac1467400eb9 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -249,8 +249,12 @@ static u64 hist_field_dynstring(struct hist_field *hist_field,
 {
 	u32 str_item = *(u32 *)(event + hist_field->field->offset);
 	int str_loc = str_item & 0xffff;
+	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
 
+	if (!str_len)
+		return (u64)(unsigned long)"";
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -4384,10 +4388,15 @@ static u64 hist_field_stack(struct hist_field *hist_field,
 			    struct ring_buffer_event *rbe,
 			    void *event)
 {
+	static const unsigned long empty_stack;
 	u32 str_item = *(u32 *)(event + hist_field->field->offset);
 	int str_loc = str_item & 0xffff;
+	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
 
+	if (str_len < sizeof(unsigned long))
+		return (u64)(unsigned long)&empty_stack;
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -5451,7 +5460,8 @@ static void event_hist_trigger(struct event_trigger_data *data,
 
 				field_contents = hist_fn_call(key_field, elt, buffer, rbe, rec);
 				stack = (unsigned long *)(long)field_contents;
-				n_entries = *stack;
+				n_entries = min_t(unsigned long, *stack,
+						  HIST_STACKTRACE_DEPTH);
 				memcpy(entries, ++stack, n_entries * sizeof(unsigned long));
 			} else {
 				stack_trace_save(entries, HIST_STACKTRACE_DEPTH,
diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..5c96d0e3360e 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -376,7 +376,8 @@ static enum print_line_t print_synth_event(struct trace_iterator *iter,
 				union trace_synth_field *data = &entry->fields[n_u64];
 
 				trace_seq_printf(s, print_fmt, se->fields[i]->name,
-						 (char *)entry + data->as_dynamic.offset,
+						 data->as_dynamic.len ?
+						 (char *)entry + data->as_dynamic.offset : "",
 						 i == se->n_fields - 1 ? "" : " ");
 				n_u64++;
 			} else {
@@ -424,11 +425,31 @@ static struct trace_event_functions synth_event_funcs = {
 	.trace		= print_synth_event
 };
 
+static __always_inline unsigned int synth_stack_size(const long *stack)
+{
+	unsigned long n_entries;
+
+	if (!stack)
+		return 0;
+
+	n_entries = min_t(unsigned long,
+			  READ_ONCE(*(const unsigned long *)stack),
+			  HIST_STACKTRACE_DEPTH);
+	return (n_entries + 1) * sizeof(unsigned long);
+}
+
+static __always_inline unsigned int synth_dyn_budget(unsigned int maxlen,
+						     unsigned int rem_strings)
+{
+	return maxlen > rem_strings ? maxlen - rem_strings : 0;
+}
+
 static unsigned int trace_string(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 char *str_val,
 				 bool is_dynamic,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	unsigned int len = 0;
@@ -437,12 +458,20 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 
 	if (is_dynamic) {
 		union trace_synth_field *data = &entry->fields[*n_u64];
-
-		len = fetch_store_strlen((unsigned long)str_val);
-		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
-		data->as_dynamic.len = len;
-
-		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
+		unsigned int offset;
+
+		offset = struct_size(entry, fields, event->n_u64) + data_size;
+		data->as_dynamic.offset = offset;
+		data->as_dynamic.len = min_t(unsigned int, maxlen, MAX_STRING_SIZE);
+
+		ret = fetch_store_string((unsigned long)str_val, data, entry);
+		if (ret > 0) {
+			len = ret;
+		} else if (maxlen) {
+			*((char *)entry + offset) = '\0';
+			data->as_dynamic.len = 1;
+			len = 1;
+		}
 
 		(*n_u64)++;
 	} else {
@@ -468,6 +497,7 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 long *stack,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	union trace_synth_field *data = &entry->fields[*n_u64];
@@ -478,16 +508,18 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
 	data_offset = struct_size(entry, fields, event->n_u64);
 	data_offset += data_size;
 
-	for (len = 0; len < HIST_STACKTRACE_DEPTH; len++) {
-		if (!stack[len])
-			break;
-	}
-
-	len *= sizeof(long);
+	len = min_t(unsigned int, synth_stack_size(stack),
+		    rounddown(maxlen, sizeof(long)));
 
 	/* Find the dynamic section to copy the stack into. */
 	data_loc = (void *)entry + data_offset;
-	memcpy(data_loc, stack, len);
+	if (len) {
+		unsigned long n_entries = len / sizeof(long) - 1;
+
+		memcpy(data_loc, &n_entries, sizeof(n_entries));
+		memcpy(data_loc + sizeof(n_entries), stack + 1,
+		       len - sizeof(n_entries));
+	}
 
 	/* Fill in the field that holds the offset/len combo */
 
@@ -516,13 +548,10 @@ static __always_inline int get_field_size(struct synth_event *event,
 		val_idx = var_ref_idx[field_pos];
 		str_val = (char *)(long)var_ref_vals[val_idx];
 
-		if (event->dynamic_fields[i]->is_stack) {
-			/* reserve one extra element for size */
-			len = *((unsigned long *)str_val) + 1;
-			len *= sizeof(unsigned long);
-		} else {
-			len = fetch_store_strlen((unsigned long)str_val);
-		}
+		if (event->dynamic_fields[i]->is_stack)
+			len = synth_stack_size((const long *)str_val);
+		else
+			len = max(fetch_store_strlen((unsigned long)str_val), 1);
 
 		fields_size += len;
 	}
@@ -532,28 +561,39 @@ static __always_inline int get_field_size(struct synth_event *event,
 static __always_inline void write_synth_entry(struct synth_event *event,
 					      struct synth_trace_event *entry,
 					      u64 *var_ref_vals,
-					      unsigned int *var_ref_idx)
+					      unsigned int *var_ref_idx,
+					      unsigned int fields_size)
 {
-	int data_size = 0;
+	unsigned int fixed_size = event->n_u64 * sizeof(u64);
+	unsigned int maxlen = fields_size > fixed_size ? fields_size - fixed_size : 0;
+	unsigned int rem_strings = event->n_dynamic_strings;
+	unsigned int data_size = 0;
+	unsigned int len;
 	int i, n_u64;
 	int val_idx;
-	int len;
 
 	for (i = 0, n_u64 = 0; i < event->n_fields; i++) {
 		val_idx = var_ref_idx[i];
 		if (event->fields[i]->is_string) {
 			char *str_val = (char *)(long)var_ref_vals[val_idx];
+			unsigned int str_max = 0;
+
+			if (event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(entry, event, str_val,
 					   event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else if (event->fields[i]->is_stack) {
 			long *stack = (long *)(long)var_ref_vals[val_idx];
 
-			len = trace_stack(entry, event, stack,
-					   data_size, &n_u64);
+			len = trace_stack(entry, event, stack, data_size,
+					  synth_dyn_budget(maxlen, rem_strings),
+					  &n_u64);
 			data_size += len;
+			maxlen -= len;
 		} else {
 			struct synth_field *field = event->fields[i];
 			u64 val = var_ref_vals[val_idx];
@@ -610,7 +650,7 @@ static void trace_event_raw_event_synth(void *__data,
 	if (!entry)
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	trace_event_buffer_commit(&fbuffer);
 }
@@ -645,7 +685,7 @@ static void perf_event_raw_event_synth(void *__data,
 	if (unlikely(!entry))
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	perf_fetch_caller_regs(regs);
 
@@ -1072,9 +1112,13 @@ static struct synth_event *alloc_synth_event(const char *name, int n_fields,
 		goto out;
 	}
 
-	for (i = 0; i < n_fields; i++)
-		if (fields[i]->is_dynamic)
+	for (i = 0; i < n_fields; i++) {
+		if (fields[i]->is_dynamic) {
 			n_dynamic_fields++;
+			if (fields[i]->is_string)
+				event->n_dynamic_strings++;
+		}
+	}
 
 	if (n_dynamic_fields) {
 		event->dynamic_fields = kzalloc_objs(*event->dynamic_fields,
@@ -1820,7 +1864,7 @@ __synth_event_trace_end(struct synth_event_trace_state *trace_state)
  */
 int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 {
-	unsigned int i, n_u64, len, data_size = 0;
+	unsigned int i, n_u64, len, maxlen, rem_strings, data_size = 0;
 	struct synth_event_trace_state state;
 	va_list args;
 	int ret;
@@ -1838,12 +1882,13 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 		for (i = 0; i < state.event->n_fields; i++) {
 			u64 val = va_arg(args, u64);
 
-			if (state.event->fields[i]->is_string &&
-			    state.event->fields[i]->is_dynamic) {
-				char *str_val = (char *)(long)val;
-
-				data_size += strlen(str_val) + 1;
+			if (state.event->fields[i]->is_stack) {
+				va_end(args);
+				return -ENOTSUPP;
 			}
+			if (state.event->fields[i]->is_string &&
+			    state.event->fields[i]->is_dynamic)
+				data_size += max(fetch_store_strlen((unsigned long)val), 1);
 		}
 
 		va_end(args);
@@ -1858,6 +1903,8 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 		goto out;
 	}
 
+	maxlen = data_size;
+	rem_strings = state.event->n_dynamic_strings;
 	data_size = 0;
 
 	va_start(args, n_vals);
@@ -1868,11 +1915,16 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 
 		if (state.event->fields[i]->is_string) {
 			char *str_val = (char *)(long)val;
+			unsigned int str_max = 0;
+
+			if (state.event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 
@@ -1925,7 +1977,7 @@ EXPORT_SYMBOL_GPL(synth_event_trace);
 int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 			    unsigned int n_vals)
 {
-	unsigned int i, n_u64, field_pos, len, data_size = 0;
+	unsigned int i, n_u64, field_pos, len, maxlen, rem_strings, data_size = 0;
 	struct synth_event_trace_state state;
 	char *str_val;
 	int ret;
@@ -1939,10 +1991,12 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 
 	if (state.event->n_dynamic_fields) {
 		for (i = 0; i < state.event->n_dynamic_fields; i++) {
+			if (state.event->dynamic_fields[i]->is_stack)
+				return -ENOTSUPP;
+
 			field_pos = state.event->dynamic_fields[i]->field_pos;
 			str_val = (char *)(long)vals[field_pos];
-			len = strlen(str_val) + 1;
-			data_size += len;
+			data_size += max(fetch_store_strlen((unsigned long)str_val), 1);
 		}
 	}
 
@@ -1955,16 +2009,23 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 		goto out;
 	}
 
+	maxlen = data_size;
+	rem_strings = state.event->n_dynamic_strings;
 	data_size = 0;
 
 	for (i = 0, n_u64 = 0; i < state.event->n_fields; i++) {
 		if (state.event->fields[i]->is_string) {
 			char *str_val = (char *)(long)vals[i];
+			unsigned int str_max = 0;
+
+			if (state.event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 			u64 val = vals[i];
diff --git a/kernel/trace/trace_synth.h b/kernel/trace/trace_synth.h
index d4ebf01b7049..bf40742f069a 100644
--- a/kernel/trace/trace_synth.h
+++ b/kernel/trace/trace_synth.h
@@ -29,6 +29,7 @@ struct synth_event {
 	unsigned int				n_fields;
 	struct synth_field			**dynamic_fields;
 	unsigned int				n_dynamic_fields;
+	unsigned int				n_dynamic_strings;
 	unsigned int				n_u64;
 	struct trace_event_class		class;
 	struct trace_event_call			call;
-- 
2.53.0
