Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449345;
	b=f2/jp6VJLsaJmjYbz960QpScZ1cgbHWXZ6vVfCXZ0FK4E0XujddQ8NCym/iO+ERHtGBK
	 klyK6CC0NS+5F4dZhxEmwCwAH64xGz8NF4iKtc0RDsPKuppYCyTdltV2uPCERSrTreHIw
	 bPGRNOijEaWITBnuEgGoOWxAAP5JlZRhmxGwqXuXks8bSZR0p/jY4+f3XlUMZW7SiciQ3
	 8bJOs3hwExME0WCSWXzItl5rB5KMwcCPeusI5d9NyDpCsa7nOXR1pxkf1AexVtbjnvYwl
	 pqrtWfJs3Gc0tcWYdsDSugmHw7x7etO0PZgoUPfP//TQmH7Gf+FkeVvkQ06K9+ZWwbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=frltKFUfQLNU1ZOEEIdOoWceOFNgWZlIsLS6V3jVG6c=;
	b=LDqmddROJpU/3cpFocGjAncf1d2MrgT6+McLkn7z4BDi0DfEoUWUwX0FoxZJNB71t4QL
	 5a5Ng4MS1/v+ROfAtAb4iwckX9vIjsFcvElZLI82b6HfZo2kaFh1HyL3L+prCtR2etHQc
	 yi+dyDhmePq2xhboVuPmwjyE7fGUdMTtGKSBb5gcp8dv/jYiTa7iSeBYKP2uGmfJvGF3t
	 TgtVQq3NlfgGLr60H+/nBWjt9Yyblw4/ANodnusKwgF7KZbex5nDnQ+5xT6vz+IQwaGdA
	 wICFLu6Gb2wQP56vOFO/SpVvYPkSGFrrovLso6BNn5FH4nfOVX46vzq6Sx2daL0Y4XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDpRDFoJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91649606A31F;
	Mon, 28 Dec 2026 09:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDpRDFoJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846671F000D9;
	Mon, 28 Dec 2026 09:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449345;
	bh=frltKFUfQLNU1ZOEEIdOoWceOFNgWZlIsLS6V3jVG6c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mDpRDFoJPYngdkdi/2EXFlBzQM8zP+RzVegpydiY3mNv42zx/TUJjuEprgmvVG9/U
	 dsCMRTZnKXgPravRkTmWpln34l+dnnHE6x6T+CP72tJleWjQXtjvCAseeySSr4zvdu
	 PPajRyFZwMwdENXLAM7aVZccTPX8oi+65pLywuhWWF4Pao4M6ujF2hoSU4BrzWlTtw
	 +gGd1cGQqrH9BEIr54yE0lSBK1TdnF1TUoTxCYfUmfGgaAE7D6oFkTpVZiBygFwh2b
	 MP8rnX6TxwI1ghzlECm5xCMyRLp9xfSiOg+67B5iIbFkHLzW0hYz8Er5/+xrNTw26C
	 g+gUwMtdiUKow==
Subject:
 Re: [PATCH net v2] libie: clear FW log state on init failure and deinit
From: netdev-bot+sashiko@kernel.org
To: junlin_0118@163.com
Cc: aleksander.lobakin@intel.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 09:15:44 +0000
Message-ID: <179844934408.179043.6308138078126940335@kernel.org>
In-Reply-To: <20261224090543.230473-1-junlin_0118@163.com>
References: <20261224090543.230473-1-junlin_0118@163.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 (4) · Medium: 1 · Low: 1 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete for the 'deinit -> failed re-init ->
  deinit' sequence that the commit message claims to close.
- [High] The new NULL/size check in libie_get_fwlog_data() does not make
  the event path safe against teardown.
- [Medium] The new guard in libie_get_fwlog_data() treats a non-NULL
  ring.rings and a non-zero ring.size as 'initialized', but…
- [Low] The struct comment and kernel-doc still describe fwlog->supported
  as a cached hardware/firmware capability.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but ixgbe_remove()
  calls ixgbe_fwlog_deinit() before ixgbe_dbg_adapter_exit() removes the…
- [High] This problem wasn't introduced by this patch, but
  libie_get_fwlog_data() clears a ring slot with memset(log->data, 0,…
- [High] This problem wasn't introduced by this patch, but
  libie_get_fwlog_data() copies 'len' bytes into a 4096-byte ring slot…
- [High] This problem wasn't introduced by this patch, but no lock
  serialises the fwlog ring between the debugfs handlers and the event…
- [Low] This problem wasn't introduced by this patch, but fwlog.h tells
  callers to set LIBIE_FWLOG_OPTION_REGISTER_ON_INIT before…
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  of libie_get_fwlog_data() describes 'len' as the length of the event…
- [Low] This problem wasn't introduced by this patch, but
  libie_get_fwlog_data() advances tail before calling…

--

libie: clear FW log state on init failure and deinit

This commit clears fwlog->supported when libie_aq_fwlog_get() fails in
libie_fwlog_init(), and clears the ring pointer and size when the ring
buffer allocation fails. It also resets the ring state and
fwlog->supported in libie_fwlog_deinit(), and makes libie_get_fwlog_data()
return early when the ring is not set up.

> diff --git a/drivers/net/ethernet/intel/libie/fwlog.c b/drivers/net/ethernet/intel/libie/fwlog.c
> index 96bba57c8a5b9..66c3a74a1ea20 100644
> --- a/drivers/net/ethernet/intel/libie/fwlog.c
> +++ b/drivers/net/ethernet/intel/libie/fwlog.c
> @@ -1032,8 +1032,10 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
>  
>  		/* read the current config from the FW and store it */
>  		status = libie_aq_fwlog_get(fwlog, &fwlog->cfg);

[Severity: Low]
This is a pre-existing issue, but is LIBIE_FWLOG_OPTION_REGISTER_ON_INIT
still meant to do anything? The comment in
include/linux/net/intel/libie/fwlog.h says:

	/* set before calling libie_fwlog_init() so the PF registers for
	 * firmware logging on initialization
	 */
#define LIBIE_FWLOG_OPTION_REGISTER_ON_INIT	BIT(2)

No code reads this flag, and libie_fwlog_init() never calls
libie_fwlog_register().

An option set beforehand would also be lost, since libie_aq_fwlog_get()
starts with memset(cfg, 0, sizeof(*cfg)).

Could the define and its comment be removed?

> -		if (status)
> +		if (status) {
> +			fwlog->supported = false;
>  			return status;
> +		}

[Severity: Low]
This isn't a runtime bug, but should the documentation of fwlog->supported
be updated to match its new meaning? In
include/linux/net/intel/libie/fwlog.h the field is described as:

	bool supported; /* does hardware support FW logging? */

and the kernel-doc of libie_fwlog_supported() says "Cached for whether FW
supports FW logging or not".

With this patch the field is also cleared on capable hardware, both at the
end of libie_fwlog_deinit() and here when libie_aq_fwlog_get() fails for any
reason, including a local -ENOMEM.

>  
>  		fwlog->ring.rings = kzalloc_objs(*fwlog->ring.rings,
>  						 LIBIE_FWLOG_RING_SIZE_DFLT);
> @@ -1050,6 +1052,8 @@ int libie_fwlog_init(struct libie_fwlog *fwlog, struct libie_fwlog_api *api)
>  			dev_warn(&fwlog->pdev->dev, "Unable to allocate memory for FW log ring data buffers\n");
>  			libie_fwlog_free_ring_buffs(&fwlog->ring);
>  			kfree(fwlog->ring.rings);
> +			fwlog->ring.rings = NULL;
> +			fwlog->ring.size = 0;
>  			return status;
>  		}

[Severity: Medium]
Can the new check in libie_get_fwlog_data() pass while the ring is only
partly built? libie_fwlog_init() sets ring.rings and ring.size before the
data buffers exist:

	fwlog->ring.size = LIBIE_FWLOG_RING_SIZE_DFLT;
	fwlog->ring.index = LIBIE_FWLOG_RING_SIZE_INDEX_DFLT;

	status = libie_fwlog_alloc_ring_buffs(&fwlog->ring);

In ixgbe_probe() the netdev is already registered when ixgbe_fwlog_init()
runs, so ixgbe_service_task() may be running if the interface was brought up.

If a FW log event is handled while libie_fwlog_alloc_ring_buffs() is in
vzalloc(), would the check pass and memset() write through a NULL log->data?

On the failure path above, the rings array is also freed before the pointer
is cleared, so could a concurrent event use the freed array?

This depends on firmware delivering log events during probe, for example if
the PF is still registered from an earlier driver instance. It was not
verified that the registration survives the reset done in probe.

Would it help to build the ring in a local variable and publish it only once
it is complete, under a lock or with proper ordering?

>  
> @@ -1097,7 +1101,13 @@ void libie_fwlog_deinit(struct libie_fwlog *fwlog)
>  	if (fwlog->ring.rings) {
>  		libie_fwlog_free_ring_buffs(&fwlog->ring);
>  		kfree(fwlog->ring.rings);
> +		fwlog->ring.rings = NULL;
> +		fwlog->ring.size = 0;
> +		fwlog->ring.head = 0;
> +		fwlog->ring.tail = 0;
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but can the debugfs files still
use this state while it is being torn down in ixgbe? In
drivers/net/ethernet/intel/ixgbe/ixgbe_main.c, ixgbe_remove() does:

	ixgbe_fwlog_deinit(&adapter->hw);
	ixgbe_dbg_adapter_exit(adapter);

libie_fwlog_deinit() does not remove the debugfs files, so they stay usable
until ixgbe_dbg_adapter_exit() runs. In that window:

  - An access under modules/ reaches libie_find_module_by_dentry(), which
    evaluates modules[i] on a freed or NULL fwlog->debugfs_modules.

  - A read of data in libie_debugfs_data_read() can call copy_to_user() on a
    freed log->data.

  - A write to log_size can free the old rings in libie_fwlog_realloc_rings()
    at the same time as the kfree() here.

  - A write to log_size after deinit sees ring.size == 0, so it installs a
    new ring that nothing frees.

The files are mode 0600, so this needs root access during device removal.

The ice driver uses the opposite order. __fwlog_deinit() calls
ice_debugfs_pf_deinit() before libie_fwlog_deinit().

Could the two calls in ixgbe_remove() be swapped?

> +
> +	fwlog->supported = false;
>  }

[Severity: High]
Is the "deinit -> failed re-init -> deinit" sequence from the commit message
fully closed by this? If __fwlog_init() succeeds during the re-init and a
later step fails, nothing clears supported again.

In drivers/net/ethernet/intel/ice/ice_common.c, the ice_init_hw() unwind only
destroys the control queues:

err_unroll_cqinit:
	ice_destroy_all_ctrlq(hw);
	return status;

A failure in ice_clear_pf_cfg(), ice_init_nvm(), ice_get_caps(),
ice_sched_init_port() or ice_wait_fw_load() would then lead to:

ice_cfg_tx_topo()
  ice_deinit_hw()             clears supported
  ice_init_hw()
    __fwlog_init()            sets supported back to true
    later step fails
    ice_destroy_all_ctrlq()   destroys sq_lock, sets sq.count to 0
  returns -ENODEV

later teardown
  ice_deinit_hw()
    libie_fwlog_deinit()      supported is still true
      libie_fwlog_set()
      libie_fwlog_unregister()
        ice_sq_send_cmd()     locks the destroyed sq_lock

ice_init_dev_hw() falls back to safe mode on that -ENODEV, so initialization
continues. A failed ice_init_hw() in ice_devlink_reinit_up() looks similar,
since the PF stays bound for a later teardown.

What happens when the first ice_init_hw() in ice_probe() fails this way?
Probe returns directly, so it looks like the rings, their 1 MB of buffers and
debugfs_modules leak. The debugfs files would also keep pointing at
hw->fwlog after devres frees the ice_pf.

Should the ice_init_hw() error path call __fwlog_deinit(hw) before
ice_destroy_all_ctrlq(hw)?

>  EXPORT_SYMBOL_GPL(libie_fwlog_deinit);
>  
> @@ -1111,6 +1121,9 @@ void libie_get_fwlog_data(struct libie_fwlog *fwlog, u8 *buf, u16 len)
>  {
>  	struct libie_fwlog_data *log;
>  
> +	if (!fwlog->ring.rings || !fwlog->ring.size)
> +		return;
> +

[Severity: High]
Is this unlocked check enough to protect the event path from teardown? Both
drivers free the rings before stopping the service task that calls
libie_get_fwlog_data().

In ixgbe_remove():

	ixgbe_fwlog_deinit(&adapter->hw);
	ixgbe_dbg_adapter_exit(adapter);

	set_bit(__IXGBE_REMOVING, &adapter->state);
	cancel_work_sync(&adapter->service_task);

In ice_remove() and ice_devlink_reinit_down(), ice_deinit_hw() runs before
ice_deinit_dev(), which is where ice_service_task_stop() is called.

Could this sequence happen while FW logging is enabled?

CPU1 (service task)
libie_get_fwlog_data()
  ring.rings and ring.size checks pass

CPU2 (remove or devlink reload)
libie_fwlog_deinit()
  libie_fwlog_free_ring_buffs()
  kfree(fwlog->ring.rings)
  fwlog->ring.rings = NULL

CPU1
  memset(log->data, 0, PAGE_SIZE)    log->data is freed or NULL

The check can also pass after the buffers are freed, because the pointer is
cleared last.

The teardown order predates this patch, but the new check does not close the
window. Should the service task be cancelled, or event delivery otherwise
stopped and drained, before the rings are freed?

>  	log = &fwlog->ring.rings[fwlog->ring.tail];

[Severity: High]
This is a pre-existing issue, but what serializes the ring between this event
path and the debugfs handlers at runtime? libie_fwlog_realloc_rings() swaps
the ring without a lock:

	libie_fwlog_free_ring_buffs(&fwlog->ring);
	kfree(fwlog->ring.rings);

	fwlog->ring.rings = ring.rings;
	fwlog->ring.size = ring.size;

If two processes write different valid sizes to log_size, can both reach the
kfree() before either stores the new pointer, freeing the same array twice?

Can a log_size write also free log->data while libie_debugfs_data_read() is
in copy_to_user() on it?

When the ring shrinks, the new pointer is stored before tail is reset, so an
event in between could index past the new array here.

The debugfs files are mode 0600, so the write side needs root. These paths
all run in process context, so would a mutex in struct libie_fwlog work?

>  
>  	memset(log->data, 0, PAGE_SIZE);

[Severity: High]
This isn't a bug introduced by this patch, but does this memset() overrun the
slot when PAGE_SIZE is larger than 4096? libie_fwlog_alloc_ring_buffs()
places the slots LIBIE_AQ_MAX_BUF_LEN (4096) bytes apart in one allocation:

	nr_bytes = rings->size * LIBIE_AQ_MAX_BUF_LEN;
	mem = vzalloc(nr_bytes);

With 16K or 64K pages, each FW log event would zero the slots that follow,
including unread data.

Near the end of the ring it would write past the vmalloc allocation. With the
default 256 entries this starts at tail 241 for 64K pages and at tail 253 for
16K pages.

Should the length be LIBIE_AQ_MAX_BUF_LEN instead?

[Severity: High]
This is a pre-existing issue, but can len exceed the 4096-byte slot in the
copy that follows this memset() in libie_get_fwlog_data()?

	log->data_size = len;

	memcpy(log->data, buf, log->data_size);

Both callers, __ice_clean_ctrlq() in ice_main.c and ixgbe_handle_fw_event()
in ixgbe_main.c, pass the raw descriptor length:

	libie_get_fwlog_data(&hw->fwlog, event.msg_buf,
			     le16_to_cpu(event.desc.datalen));

ice_clean_rq_elem() and ixgbe_aci_get_event() already compute a clamped
length in e->msg_len, but it is not used here.

If the device reports a datalen above 4096, the memcpy() would read past the
4096-byte event buffer and write past the slot. libie_debugfs_data_read()
would then use the same data_size as its copy_to_user() length.

No evidence was found that shipping firmware reports such a length.

Could the callers pass event.msg_len, or could len be clamped to
LIBIE_AQ_MAX_BUF_LEN?

[Severity: Low]
This is a pre-existing issue, but the kernel-doc of libie_get_fwlog_data() in
fwlog.c describes len as:

 * @len: len of event descriptor

The function uses len as the number of payload bytes to copy from buf, and
both callers pass event.desc.datalen. Could this say that it is the length of
the event data in bytes?

[Severity: Low]
This isn't a bug introduced by this patch, but does the end of
libie_get_fwlog_data() drop the oldest unread log one insertion early? It
advances tail before testing for a full ring:

	libie_fwlog_ring_increment(&fwlog->ring.tail, fwlog->ring.size);

	if (libie_fwlog_ring_full(&fwlog->ring)) {

libie_fwlog_ring_full() returns true when the next increment would reach
head:

	if (head < tail && (tail - head == (rings->size - 1)))
		return true;

With head at 0 and the default size of 256, the 255th insertion moves tail to
255 and head is then advanced to 1. That leaves 254 readable entries instead
of 255.

Should the full test happen before tail is advanced?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224090543.230473-1-junlin_0118%40163.com
