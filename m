Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899833;
	b=setwNpxALmTISEDyN+uWAAPIJozK3rO8Dku6X7kn7YbvQWdRUnpi4f2ROLuIEQK1JKmo
	 1IGi4fS5kGjUJ+1qa1QfB8owUMWDozfcOkaAEoquyTz9TIiEwNb9vAMqGW+xntVMa6cge
	 93uFBYrN3EmD8NmlLGiSbPKZtbhG5xp/ZIGjRAaYg9ehL10UFHr4IoEFOb/3knSbAXl0o
	 m/ZOAZ7NZ6Rjl47Yrj2x5vuoj2M3kZTa8n7+2HubCTaS2+sr9wtoOKveOBPAJv34rjsyJ
	 +V9EYMbckqkBVD76JD1O+vOAs9BkcB0vgHzoZr4sNlENiEH2RpXdOTGl2TpZkWnrp2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WenqXgiZYc44ENpomlQrxz9UHfZ9qiPHpc9pK0jjwE=;
	b=SGe+OoxrCoCheyb4dZfwNNMOtBQV1IesRL5dYinAATRbiRq9v4pdTJ9LCeSkzT92/1ij
	 rD0N2vWwP8Hzmzdvu2HEzRIKLoXof/iZ4syqwUTwk664a174aJq7ar2mq7KEbl/hDha2z
	 dcQwwxuBXnayDlcL5gak1n3EcAwBjayTzDVXWykRRJgP0hJ2OhKlwohYHKgAtxcnJ8/yl
	 n40cSVRvqZm0GdpPbVhp6rmlVfC8pXgEX5nxSxk1/tIXv3ptuVbtyi4Y3eLPNBe/Vp3K5
	 tmH3pG0/4K2vivUhcXIjnIM4VW9gK3cf3wOtMHJUltxBL/hAq/hCwPoV9pde9I4vAvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Oh/jY7+J";
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B560606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 14:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B560606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oh/jY7+J
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3bd297848cfso158136a91.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 06:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899832; x=1799504632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WenqXgiZYc44ENpomlQrxz9UHfZ9qiPHpc9pK0jjwE=;
        b=Oh/jY7+JBYSd3jVI7fdWgaPwu5AXiuW1YtCX3M6GtN2cNIQ/t+OGUkW+uK3bmHmZ+4
         piRnnNEiachGu8A+0MLIFIw9N3lPShzN+T4PayCWw6HjvqsctWfJIX57ITJVwuGgEv35
         6o5YTrA2+DXGKuE3RbSDosHZGfz/hEbXbOh1RLnP5qBLaEsC0pNyLnsAO0XQUiMSpudW
         4grxXkDjE7Gz+cmfR6Q9X80fN3ol/NE8ew0shp2mWhK6sNHLrwPb9sulBSGNdsUUSsxO
         1Prlia8uwLXg+AhDe8Zz04ZyqlAyr0NKJxpUz8rccn/zccjaLJjpYauoTTi8j5jgMr0d
         nD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899832; x=1799504632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WenqXgiZYc44ENpomlQrxz9UHfZ9qiPHpc9pK0jjwE=;
        b=S0J2Q7tAa5bGPXeG2j5zNWDP3jmsI2c16XWsstVUuX9i/vRGx6oyUVkE6dJxQON6Oz
         b0h+6JM27xs2WZ/Sr2wWA8QgfMWkWr8x6w070RyvuviozEvRuzoybFPqAlAnvnGNZFk4
         RfHmr0P2rrRxCubAxYuAspPlVBXvkBwiDKb7PNsXze9fTsv/qhd7b/UwBabM9ETo6TK9
         iNTaaYv8lH6+oBu917DzIc5Wo3RTJMzv4mr6RPIKeGlKXE1Sh0gOWb7gNqWxI2z+ahR9
         rl4sUMjr46WP0L8z8HHy4qiwxRpv3mlg3QaaAx9AnJ3wu+DIuNf1BXb3AtorERk+ErIg
         vcrw==
X-Forwarded-Encrypted: i=1; AL+hErHIaXhBl6sVAXnER1IUTNSkU7ZtFExiezJH+wyE2aA2iJnywLdLozQHI+7OjW2K8W2A6fDmKIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTgxpjmartsSmz8+RIPUexx7OVMFnCv8Gs5LTwY6zLmA1stcSc
	2kmZDWTvlwNklz9CHjvpp+gjJ40I22MmVBl+wvPkygL5RjYoNNhYT7CT
X-Gm-Gg: AZFdTZdGEuifYjx+hrySL4xgousrFuNPrMrB0cH0fQtfp8gLqwzh5d9UVdFAVHsDK8q
	TUvA2y6WpJnHrN7SLt3kg4US43inJfzersmZJfD4rX+yDSHhR8lQ2H/vmrj8zQiinNBAeMlnc3v
	NqKtJGwDPMD4mLD0DsDeQfJXjHgOeO3Ki4A0eDy7TwLI3TdsLqm2tMyu06rix1qOpmfke63GUAM
	xtqR07o/otzOLP4slT2qrTXdA7snzT6Qn0wRofMOa8D/2UYe74LA/fmvtu4vx4J8p8jM/srcA0e
	uZye/c87hREz+clpDNkaNlNOIZs/aRPKHaHJyQ6FeODKbtJLf1k1sxuDwPnFtJtyreSfgeLTnKC
	80Id/O4OKOT7UztH4b64VGZ61On6dNrR792IRDGvuI52MmUIbVMWyDHJFTcYpIkAFWu+GqSU+95
	Yf56qNPGsWzcNTRfzdlp6BPVDQrunh6opgeOlSDAPL8LGRzRyWRiRMQrlqF1aQ8YjZ7O8b9ij3U
	aUPrC4zHaoZ+2BNzbNKzDBd0GDsGweD9SxzkQ2a6woIhADYGKx4t4MayFmOO4iEBSmHWrtTRVOp
	UgmZ0mdW2kNeZsRYWTvC8gmjnvrW6tss8KT+igPATxmxtaFbRjWwmEcO6jIVHmvYkj+1GgGtAjy
	e7FJN
X-Received: by 2002:a17:90b:3e82:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3bbbb4ba86fmr17393373a91.25.1798899831557;
        Sat, 02 Jan 2027 06:23:51 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm65587905a91.3.2027.01.02.06.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:23:51 -0800 (PST)
From: l1za0.sec@gmail.com
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	kees@kernel.org,
	festevam@nabladev.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mwifiex: ignore responses with detached output buffers
Date: Sat,  2 Jan 2027 22:23:39 +0800
Message-Id: <20270102142339.14970-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Interrupted synchronous commands detach their caller-owned output
buffer while the firmware command is still outstanding. The remaining
response handlers must tolerate a NULL output when the reply arrives.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: ef06882c7d8a ("wifi: mwifiex: Detach sync cmd buffer on interrupted wait")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
Validated on Linux 7.4.0-rc7 at commit
9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU 10.0.3 TCG x86_64
guest (q35, 1 GiB RAM, two vCPUs, no disk, network device, or host
share). The kernel is an x86_64 defconfig-derived build with MWIFIEX=y,
CFG80211=y, MODULES=y, KPROBES=y and KALLSYMS_ALL=y; KASAN/KCSAN/KMSAN
and lockdep were not enabled. 

A test-only external module resolves the real compiled
mwifiex_wait_queue_complete() and mwifiex_process_sta_cmdresp() symbols
and calls them with initialized adapter, private, command-node and
response objects. A kthread enters the real interruptible
firmware-response wait; SIGUSR1 makes that function return -ERESTARTSYS.
The real wait path clears the wait flag and detaches cmd.data_buf, so
data_buf is NULL before the same kthread calls the real response
dispatcher with a successful response.

Three response paths were exercised separately. For GET channel info,
cmdresp_no=0x023f (HostCmd_CMD_STA_CONFIGURE) with an in-range zeroed
channel-band TLV; for robust coexistence, cmdresp_no=0x00e0 with action
GET and a timeshare TLV; for host-sleep wakeup reason, cmdresp_no=0x0116
with a nonzero reason. Every run confirmed that the real wait returned
-512 with data_buf NULL before invoking the actual dispatcher.

Baseline results: 15/15 fresh boots for each of the three paths
produced a native kernel NULL pointer dereference at address 0. Channel
info faulted with a supervisor write at
mwifiex_process_sta_cmdresp+0x115b (inlined channel-band copy); robust
coexistence at mwifiex_process_sta_cmdresp+0xb83 (inlined is_timeshare
write); wakeup reason at mwifiex_ret_wakeup_reason+0x8. Each showed
Oops 0002, CR2=0, and no response-dispatch return.

With the patch, 30/30 fresh boots for each of the three paths
completed the actual dispatcher with return 0 after the same interrupted
wait and NULL data_buf, with no BUG, oops, or dispatcher timeout. The
kernel rebuilt from this exact email was also run 30/30 times across
the same three paths with the same result. The third handler's guard
covers a NULL output at the dispatcher boundary.

 drivers/net/wireless/marvell/mwifiex/cmdevt.c    | 3 +++
 drivers/net/wireless/marvell/mwifiex/sta_cmdresp.c | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/sta_cmdresp.c b/drivers/net/wireless/marvell/mwifiex/sta_cmdresp.c
--- a/drivers/net/wireless/marvell/mwifiex/sta_cmdresp.c
+++ b/drivers/net/wireless/marvell/mwifiex/sta_cmdresp.c
@@ -1024,6 +1024,9 @@
 	u16 action = le16_to_cpu(coex->action);
 	u32 mode;
 
+	if (!is_timeshare)
+		return 0;
+
 	coex_tlv = (struct mwifiex_ie_types_robust_coex
 		    *)((u8 *)coex + sizeof(struct host_cmd_ds_robust_coex));
 	if (action == HostCmd_ACT_GEN_GET) {
@@ -1193,6 +1196,9 @@
 {
 	struct host_cmd_ds_sta_configure *sta_cfg_cmd = &resp->params.sta_cfg;
 	struct host_cmd_tlv_channel_band *tlv_band_channel;
+
+	if (!channel_band)
+		return 0;
 
 	tlv_band_channel =
 	(struct host_cmd_tlv_channel_band *)sta_cfg_cmd->tlv_buffer;
diff --git a/drivers/net/wireless/marvell/mwifiex/cmdevt.c b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
--- a/drivers/net/wireless/marvell/mwifiex/cmdevt.c
+++ b/drivers/net/wireless/marvell/mwifiex/cmdevt.c
@@ -1702,6 +1702,9 @@
 			      struct host_cmd_ds_command *resp,
 			      struct host_cmd_ds_wakeup_reason *wakeup_reason)
 {
+	if (!wakeup_reason)
+		return 0;
+
 	wakeup_reason->wakeup_reason =
 		resp->params.hs_wakeup_reason.wakeup_reason;
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0


===== mwifiex_null_probe.c =====

#define pr_fmt(fmt) "MWIFIEX_NULL_PROBE: " fmt

#include <linux/completion.h>
#include <linux/err.h>
#include <linux/kernel.h>
#include <linux/kprobes.h>
#include <linux/kthread.h>
#include <linux/module.h>
#include <linux/sched.h>
#include <linux/sched/signal.h>
#include <linux/slab.h>
#include <linux/string.h>
#include <linux/types.h>
#include <linux/wait.h>

#include "main.h"

static char *mode = "chan";
module_param(mode, charp, 0444);
MODULE_PARM_DESC(mode, "chan (default), coex, or wakeup");

struct probe_fixture {
	struct mwifiex_adapter *adapter;
	struct mwifiex_private priv;
	struct cmd_ctrl_node cmd;
	struct host_cmd_ds_command *resp;
	void *caller_buffer;
	struct task_struct *thread;
	struct completion ready;
	struct completion done;
	int wait_ret;
	int resp_ret;
	bool wait_enabled_seen;
	bool detached;
	u16 cmdresp_no;
};

typedef int (*wait_complete_fn)(struct mwifiex_adapter *, struct cmd_ctrl_node *);
typedef int (*sta_cmdresp_fn)(struct mwifiex_private *, u16, struct host_cmd_ds_command *);

static wait_complete_fn real_wait_complete;
static sta_cmdresp_fn real_process_sta_cmdresp;

static unsigned long resolve_symbol(const char *name)
{
	struct kprobe kp = { .symbol_name = name };
	unsigned long addr;

	if (register_kprobe(&kp))
		return 0;
	addr = (unsigned long)kp.addr;
	unregister_kprobe(&kp);
	return addr;
}

static int fixture_worker(void *opaque)
{
	struct probe_fixture *fx = opaque;

	allow_signal(SIGUSR1);
	pr_info("THREAD_ENTER pid=%d comm=%s mode=%s cmdresp_no=0x%x\n",
		current->pid, current->comm, mode, fx->cmdresp_no);
	WRITE_ONCE(fx->thread, current);
	complete(&fx->ready);

	fx->wait_ret = real_wait_complete(fx->adapter, &fx->cmd);
	fx->wait_enabled_seen = !READ_ONCE(fx->cmd.wait_q_enabled);
	fx->detached = !READ_ONCE(fx->cmd.data_buf);
	pr_info("WAIT_RETURN status=%d data_buf_is_null=%d wait_flag_cleared=%d condition=%u\n",
		fx->wait_ret, fx->detached, fx->wait_enabled_seen,
		READ_ONCE(fx->cmd.cmd_wait_q_woken));
	pr_info("BEFORE_ACTUAL_RESPONSE_DISPATCH cmdresp_no=0x%x data_buf=%px\n",
		fx->cmdresp_no, READ_ONCE(fx->cmd.data_buf));

	fx->resp_ret = real_process_sta_cmdresp(&fx->priv, fx->cmdresp_no,
						fx->resp);
	pr_info("ACTUAL_RESPONSE_DISPATCH_RETURNED ret=%d survived=1\n",
		fx->resp_ret);
	complete(&fx->done);
	return 0;
}

static int __init probe_init(void)
{
	struct probe_fixture *fx;
	unsigned long wait_addr, resp_addr;
	unsigned long left;
	bool enabled;
	int rc = -ENOMEM;

	wait_addr = resolve_symbol("mwifiex_wait_queue_complete");
	resp_addr = resolve_symbol("mwifiex_process_sta_cmdresp");
	pr_info("SYMBOLS wait_complete=%px process_sta_cmdresp=%px mode=%s\n",
		(void *)wait_addr, (void *)resp_addr, mode);
	if (!wait_addr || !resp_addr)
		return -ENOENT;
	real_wait_complete = (wait_complete_fn)wait_addr;
	real_process_sta_cmdresp = (sta_cmdresp_fn)resp_addr;

	fx = kzalloc(sizeof(*fx), GFP_KERNEL);
	if (!fx)
		return rc;
	fx->adapter = kzalloc(sizeof(*fx->adapter), GFP_KERNEL);
	fx->caller_buffer = kzalloc(4096, GFP_KERNEL);
	fx->resp = kzalloc(4096, GFP_KERNEL);
	if (!fx->adapter || !fx->caller_buffer || !fx->resp)
		goto out_free;

	/* Minimal initialized adapter state touched by the real wait path. */
	init_waitqueue_head(&fx->adapter->cmd_wait_q.wait);
	fx->adapter->cmd_wait_q.status = 0;
	spin_lock_init(&fx->adapter->mwifiex_cmd_lock);
	spin_lock_init(&fx->adapter->cmd_pending_q_lock);
	INIT_LIST_HEAD(&fx->adapter->cmd_pending_q);
	spin_lock_init(&fx->adapter->scan_pending_q_lock);
	INIT_LIST_HEAD(&fx->adapter->scan_pending_q);
	spin_lock_init(&fx->adapter->cmd_free_q_lock);
	INIT_LIST_HEAD(&fx->adapter->cmd_free_q);
	fx->adapter->scan_processing = 0;

	fx->resp->result = cpu_to_le16(HostCmd_RESULT_OK);
	if (!strcmp(mode, "coex")) {
		struct mwifiex_ie_types_robust_coex *tlv;

		fx->cmdresp_no = HostCmd_CMD_ROBUST_COEX;
		fx->resp->params.coex.action = cpu_to_le16(HostCmd_ACT_GEN_GET);
		tlv = (struct mwifiex_ie_types_robust_coex *)
			((u8 *)&fx->resp->params.coex +
			 sizeof(struct host_cmd_ds_robust_coex));
		tlv->mode = cpu_to_le32(MWIFIEX_COEX_MODE_TIMESHARE);
	} else if (!strcmp(mode, "wakeup")) {
		fx->cmdresp_no = HostCmd_CMD_HS_WAKEUP_REASON;
		fx->resp->params.hs_wakeup_reason.wakeup_reason =
			cpu_to_le16(0x1234);
	} else {
		fx->cmdresp_no = HostCmd_CMD_STA_CONFIGURE;
		/* Zeroed in-range TLV bytes make a valid channel-band response. */
	}
	enabled = true;
	fx->cmd.wait_q_enabled = enabled;
	fx->cmd.condition = &fx->cmd.cmd_wait_q_woken;
	fx->cmd.cmd_wait_q_woken = false;
	fx->cmd.data_buf = fx->caller_buffer;
	fx->cmd.cmd_no = fx->cmdresp_no;
	fx->adapter->curr_cmd = &fx->cmd;
	fx->priv.adapter = fx->adapter;
	init_completion(&fx->ready);
	init_completion(&fx->done);

	pr_info("FIXTURE mode=%s cmdresp_no=0x%x caller_buffer=%px initial_data_buf=%px\n",
		mode, fx->cmdresp_no, fx->caller_buffer, fx->cmd.data_buf);
	fx->thread = kthread_run(fixture_worker, fx, "mwifiex-null-probe");
	if (IS_ERR(fx->thread)) {
		rc = PTR_ERR(fx->thread);
		goto out_free;
	}
	wait_for_completion(&fx->ready);
	/* Let the interruptible kthread enter the real firmware-response wait. */
	msleep(100);
	rc = send_sig(SIGUSR1, fx->thread, 0);
	pr_info("INTERRUPT_REQUESTED signal=SIGUSR1 send_rc=%d target_pid=%d\n",
		rc, fx->thread->pid);
	left = wait_for_completion_timeout(&fx->done, 2 * HZ);
	if (!left) {
		pr_info("RESULT=RESPONSE_DISPATCH_DID_NOT_RETURN (expected for NULL dereference in baseline)\n");
		return 0;
	}
	pr_info("RESPONSE_COMPLETED wait_status=%d detached_by_wait=%d dispatch_ret=%d\n",
		fx->wait_ret, fx->detached, fx->resp_ret);
	kthread_stop(fx->thread);
	if (fx->wait_ret < 0 && fx->detached && fx->resp_ret == 0) {
		pr_info("RESULT=SURVIVED_INTERRUPTED_WAIT_AND_NULL_OUTPUT mode=%s\n", mode);
	} else {
		pr_info("RESULT=UNEXPECTED wait=%d detached=%d ret=%d\n",
			fx->wait_ret, fx->detached, fx->resp_ret);
	}
	/* Fixture storage intentionally remains allocated while the module is live. */
	return 0;

out_free:
	if (fx) {
		kfree(fx->resp);
		kfree(fx->caller_buffer);
		kfree(fx->adapter);
		kfree(fx);
	}
	return rc;
}

module_init(probe_init);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Test-only mwifiex interrupted-wait NULL output response fixture");
