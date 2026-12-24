Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091656;
	b=Qm9NMqa1prFpUAbwWDXK3RGxGOGsM1kHh+ETGoWynmL8a1FfxUTjksd4/QWnB7LenxPg
	 59B0SB5C2dy6SBrTbQobgr6rrJ6i872yyzFoIx/RZ/huCyXpkxUkaojU/7KTKGjg0f9BR
	 /GQrO6CXB3bL1vbfnBi7yvbDRVMK6rpvHDX0OwcKK4MeBUyUklHzht081ewDe4skE9WBF
	 n/UIIkLSGOuqSvRwviB7hFzjYRc+CX3XcfQ5P3HaEjTaav4/CyO2Q0pRwUgDDADDeSITE
	 qNl18r8tqVWPaGuTFEmDlDKc2U8RmZWf+bX5MR85kDhzfog9nQaGgBUqLL25Z1Ggt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091656;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xSkZw0cKlQ1FQn/awri7+nlSUeK78Dc4hXpPEjdZWzE=;
	b=YCr7Wa1nf++gP2l26ioYWy5/yupImaDR2wnsvfIxBiYGsw+z8Ug5Z1+gU6YMi2lGeO4O
	 mCe/hmwQPjXj2oQp8qKPWz6PoAbivYk5GqZu3KJP6Wbx2ao9yf2v66yZ0k5EL1UkBULEn
	 e+HB/87uj46Ztfall86D3NbCGT5RKOTvLalREk2I9QVhLLTUjX8bIIO/5QBY1ltDQr8jU
	 KUwvblCXsrgQTTNeGlS112go6ecnscfgXbsUubTHFTFnfe41pF7r/qST6UGxYFzb/92sn
	 MaQOXKqTuW3ntNB+8T0tw4hYqE4sSsUNZODovJ9c3tQbOEs8/j5yToLHfHfPYes1fvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DekaV05i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088EE606A31A;
	Thu, 24 Dec 2026 05:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DekaV05i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E94EF1F000D9;
	Thu, 24 Dec 2026 05:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798091655;
	bh=xSkZw0cKlQ1FQn/awri7+nlSUeK78Dc4hXpPEjdZWzE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DekaV05ioRr/MjEeEiL/xmv/v7iBfHtxLfb3AUpex2gkIlvCefyyct6Tm90O7g8Ul
	 TubfpO/KgtLo+/h/JfacHYZXnhfrsuoYYEo/sctspByKJEb1pguFy+z3YAEWzakQPS
	 bOzcNRcxxvRPeJ34S6HKiu62VWNCfCj6cI/D9BOoiFBwutzp18uQe36VrI+UyJ8r/+
	 AJ4gV1BAabMepq+H4tcwy8HFf8szfcQ6trtK44DUC29ZW3Tl7FOgxWJh5UTNr9AC2Y
	 Cmw/54/CzkPCJpgWaUJvd6m2fx8T6AoU4amnLBLh9LaOMIKBm1OWMMh9excbKjSHpT
	 4lXfoeEO1WH/A==
Subject: Re: [PATCH net] nfc: nci: avoid flushing rx_wq under device_lock() in
 nci_dev_down()
From: netdev-bot+sashiko@kernel.org
To: xyangxi5@gmail.com
Cc: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ilane@ti.com,
 oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 24 Dec 2026 05:54:14 +0000
Message-ID: <179809165445.179043.3107073366192024501@kernel.org>
In-Reply-To: <20261221055109.1866352-1-xyangxi5@gmail.com>
References: <20261221055109.1866352-1-xyangxi5@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch removes flush_workqueue(ndev->rx_wq) from
  nci_close_device() and adds no replacement on the nfc_dev_down() ->…
- [Medium] The patch fixes the unbounded hang, but the same circular wait
  remains in nci_close_device(), now bounded only by a timeout.
- [Medium] nfc: hci: nfc_tm_activated() -ENODEV triggers
  nfc_hci_driver_failure()
- [Low] After this patch, two comments in nci_close_device() no longer
  match the code.
- [Low] The commit message says the new skb_queue_purge(&ndev->rx_q)
  after clear_bit(NCI_INIT) means frames received during the reset phase…
- [Low] nfc: Fixes tag cites 6a2968aaf50c instead of d4ccb132801a

--

nfc: nci: avoid flushing rx_wq under device_lock() in nci_dev_down()

This patch moves flush_workqueue(ndev->rx_wq) out of nci_close_device()
and into nci_unregister_device(). The goal is to avoid a deadlock between
nfc_dev_down() holding device_lock() and rx_work blocking on device_lock()
in nfc_targets_found() or nfc_tm_activated(). It also purges rx_q after
clearing NCI_INIT and adds a dev_up/shutting_down check to
nfc_tm_activated().

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..08eed90dbf07d 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c
> @@ -596,6 +596,7 @@ static int nci_close_device(struct nci_dev *ndev)
>  	ndev->ops->close(ndev);
>  
>  	clear_bit(NCI_INIT, &ndev->flags);
> +	skb_queue_purge(&ndev->rx_q);

[Severity: Low]

The commit message says this purge means frames received during the reset
phase "are dropped instead of being processed after nci_close_device()
returns". Is that guaranteed?

nci_recv_frame() tests the flags and then enqueues, without taking a lock:

net/nfc/nci/core.c:nci_recv_frame() {
    ...
	if (!ndev || (!test_bit(NCI_UP, &ndev->flags) &&
	    !test_bit(NCI_INIT, &ndev->flags))) {
		kfree_skb(skb);
		return -ENXIO;
	}

	/* Queue frame for rx worker thread */
	skb_queue_tail(&ndev->rx_q, skb);
	queue_work(ndev->rx_wq, &ndev->rx_work);
    ...
}

A driver receive call can pass the NCI_INIT test just before
clear_bit(NCI_INIT) and then enqueue its skb after this purge.

ops->close() does not always synchronize with the driver's receive path
either. virtual_nci_close() only sets vdev->running = false under
vdev->mtx. virtual_ncidev_write() calls nci_recv_frame() without taking
mtx or checking running. nxp_nci_close() only switches the PHY to cold
mode under info_lock.

With the rx_wq flush gone, could rx_work process such a frame after
nci_close_device() returns, possibly during the next nci_open_device()?

The window is narrow. A similar but slightly smaller window existed
before, because the old flush only waited for work queued before it.

[Severity: Medium]

Does the same circular wait still exist here, now bounded only by
NCI_RESET_TIMEOUT?

Take the scenario from the commit message. rx_work has dequeued an
RF_DISCOVER_NTF or RF_INTF_ACTIVATED_NTF and is blocked on device_lock()
in nfc_targets_found() or nfc_tm_activated(). Meanwhile nfc_dev_down()
holds device_lock(). Earlier in nci_close_device():

	set_bit(NCI_INIT, &ndev->flags);
	__nci_request(ndev, nci_reset_req, (void *)0,
		      msecs_to_jiffies(NCI_RESET_TIMEOUT));

cmd_work sends CORE_RESET_CMD. nci_recv_frame() then queues the
CORE_RESET_RSP (and the CORE_RESET_NTF on NCI 2.x) to rx_q. However,
nci_register_device() creates rx_wq with create_singlethread_workqueue().
Its only worker is still blocked on device_lock(), so nothing processes
the response.

Wouldn't wait_for_completion_interruptible_timeout() then always run the
full 5 seconds and return -ETIMEDOUT? nci_close_device() ignores that
return value.

After that, the new skb_queue_purge() drops the unprocessed reset
response. ops->close() then shuts down the transport without the reset
ever being confirmed. Both device_lock and req_lock are held for those 5
seconds, so every other nfc operation on the device blocks.

The 5 second reset wait under device_lock was already there before this
patch. The underlying dependency is unchanged, though: NTF upcalls in
rx_work take device_lock while a device_lock holder waits for rx_work.

Would it make sense to let rx_work make progress during close? One option
is to mark the device as shutting down before the reset so the blocked
upcall bails out. Another is to keep device_lock out of the NTF upcalls.

>  
>  	/* Flush cmd and tx wq */
>  	flush_workqueue(ndev->cmd_wq);
> @@ -612,9 +613,6 @@ static int nci_close_device(struct nci_dev *ndev)
>  
>  	mutex_unlock(&ndev->req_lock);
>  
> -	/* rx_work may take req_lock via nci_deactivate_target */
> -	flush_workqueue(ndev->rx_wq);
> -

[Severity: Low]
The Fixes tag points at 6a2968aaf50c ("NFC: basic NCI protocol
implementation"). That commit added the rx_wq flush in
nci_close_device(), but was the deadlock possible at that point?

In 6a2968aaf50c, nfc_targets_found() took spin_lock_bh() on
dev->targets_lock rather than device_lock(&dev->dev).
nfc_tm_activated() did not exist yet. It was added by fc40a8c1a06a
and wired into NCI by a99903ec4566. So nci_rx_work() could not block
on device_lock() while nfc_dev_down() flushed rx_wq.

The device_lock() dependency in rx_work came with d4ccb132801a
("NFC: Specify usage for targets found and target lost events").
That commit switched nfc_targets_found() over to device_lock().
Should the Fixes tag point at d4ccb132801a instead?

Both commits predate every maintained stable branch, so in practice
this only affects the accuracy of the metadata.

[Severity: Medium]

With this flush removed, does anything on the nfc_dev_down() ->
nci_dev_down() -> nci_close_device() path still wait for rx_work?

Before this patch, no rx_work was running when nfc_dev_down() returned.
Now nci_rx_work() can still be handling a frame it dequeued before the
purge. skb_queue_purge() cannot reclaim that skb, and nci_rx_work() never
tests NCI_UP. That stale processing can overlap the next nfc_dev_up() ->
nci_open_device().

The commit message says the new check in nfc_tm_activated() means "any
already-dequeued notification completing after nfc_dev_down() releases
device_lock() is ignored". Does that hold for the other paths?

1) nci_rf_intf_activated_ntf_packet() makes its NCI-level changes before
it calls nfc_tm_activated():

		atomic_set(&ndev->state, NCI_LISTEN_ACTIVE);
		if (err == NCI_STATUS_OK &&
		    ntf.rf_protocol == NCI_RF_PROTOCOL_NFC_DEP) {
			err = nfc_tm_activated(ndev->nfc_dev,

None of these changes is undone:

  - the ndev->state writes (NCI_LISTEN_ACTIVE / NCI_POLL_ACTIVE)
  - the conn_info credit resets
  - the remote_gb/ATS stores
  - nci_req_complete() in the W4_HOST_SELECT branch

nci_rf_discover_ntf_packet() also runs nci_add_new_target() and sets the
state to NCI_W4_HOST_SELECT.

2) Other upcalls from rx_work that take device_lock have no such check.
The st-nci and st21nfca SE event handlers call nfc_se_transaction() and
nfc_se_connectivity(). Both still send genl SE events after the device is
down:

net/nfc/core.c:nfc_se_connectivity() {
    ...
	device_lock(&dev->dev);
	rc = nfc_genl_se_connectivity(dev, se_idx);
	device_unlock(&dev->dev);
    ...
}

nfc_targets_found() is only ignored incidentally, because dev->polling is
false.

3) Handlers that don't take device_lock have no session check at all.
nci_core_reset_rsp_packet() and nci_core_reset_ntf_packet() call
nci_req_complete(). nci_rsp_packet() sets cmd_cnt to 1 and queues
cmd_work.

Suppose such a frame was dequeued just before the purge and is still
being processed when a new nci_open_device() sets req_status to
NCI_REQ_PEND. Can it complete the new session's reset or init request
with a stale status and stale nci_ver/manufact data?

4) In the commit message's scenario, rx_work is blocked on device_lock in
nfc_targets_found() or nfc_tm_activated(). After nfc_dev_down() releases
device_lock, nfc_dev_up() may take it first. nci_open_device() then
calls:

		rc = __nci_request(ndev, nci_reset_req, (void *)0,
				   msecs_to_jiffies(NCI_RESET_TIMEOUT));

rx_wq's only worker is stuck on that lock. Won't this fail with
-ETIMEDOUT after 5 seconds?

The same lock ordering seems to stop a stale TM activation from being
delivered after a successful down/up cycle, since the open times out
instead. The other effects above still look possible.

[Severity: Low]

This isn't a bug, but two comments earlier in nci_close_device() no
longer match the code after this change.

The first one refers to the RX wq flush removed here:

	/* Flush TX wq, RX wq flush can't be under the lock */
	flush_workqueue(ndev->tx_wq);

The second one says rx_work checks NCI_UP:

	/* After this point our queues are empty
	 * rx work may be running but will see that NCI_UP was cleared
	 */

nci_rx_work() dispatches to nci_rsp_packet(), nci_ntf_packet() and
nci_rx_data_packet() without testing NCI_UP. On the RX side, NCI_UP is
only checked in nci_recv_frame() before a frame is queued.

Since rx_work can now really run after close returns, should these
comments be updated?

>  	return 0;
>  }

[ ... ]

> diff --git a/net/nfc/core.c b/net/nfc/core.c
> --- a/net/nfc/core.c
> +++ b/net/nfc/core.c
> @@ -670,6 +670,11 @@ int nfc_tm_activated(struct nfc_dev *dev, u32 protocol, u8 comm_mode,
>  
>  	device_lock(&dev->dev);
>  
> +	if (!dev->dev_up || dev->shutting_down) {
> +		rc = -ENODEV;
> +		goto out;
> +	}
> +
>  	dev->polling = false;
>  
>  	if (gb != NULL) {

[Severity: Medium]
Does the new -ENODEV return change behaviour for the HCI drivers?

microread_event_received(), pn544_hci_event_received() and
st21nfca_tm_recv_atr_req() pass the nfc_tm_activated() result
straight out of hdev->ops->event_received(). For st21nfca it goes
through st21nfca_tm_event_send_data() and
st21nfca_dep_event_received(). nfc_hci_event_received() treats any
non-zero value as a driver failure:

net/nfc/hci/core.c:nfc_hci_event_received() {
    ...
exit_noskb:
	if (r)
		nfc_hci_driver_failure(hdev, r);
}

Before this patch, nfc_tm_activated() went ahead when it raced with
nfc_dev_down() and normally returned 0.

hci_dev_down() does not cancel hdev->msg_rx_work or purge
hdev->msg_rx_queue. nfc_hci_msg_rx_work() can therefore still be
handling a P2P target activation event after nfc_dev_down() clears
dev_up.

nfc_tm_activated() drops device_lock() before it returns, so an
immediate nfc_dev_up() can run before nfc_hci_failure().
nfc_hci_failure() takes hdev->msg_tx_mutex, and then one of these
happens:

  - If hdev->cmd_pending_msg is set, it is completed with -ENODEV
    via __nfc_hci_cmd_completion(). If that command was sent by the
    new hci_dev_up(), won't nfc_dev_up() fail?
  - If no command is pending, nfc_driver_failure() calls
    nfc_targets_found(), which takes device_lock() while
    msg_tx_mutex is held. nfc_dev_up() takes the locks in the
    other order: it holds device_lock() and takes msg_tx_mutex in
    hci_dev_up() -> nfc_hci_send_cmd() ->
    nfc_hci_hcp_message_tx(). Isn't that an ABBA deadlock?
  - If a new poll was started in between,
    nfc_targets_found(dev, NULL, 0) cancels it.

Triggering this needs CAP_NET_ADMIN for the down/up cycle and a peer
activation racing with it, so the window is narrow.

Would it be safer to keep returning 0 when the device is down? Or
should the HCI callers stop treating -ENODEV from nfc_tm_activated()
as a driver failure?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221055109.1866352-1-xyangxi5%40gmail.com
