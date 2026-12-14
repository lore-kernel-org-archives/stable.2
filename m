Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253509;
	b=ATV09q5ax8w3ncLUm2jBGXsI8jbL39pDvsxVBHNsateRLd7xb1qqtq3z7xCUaAmTPKkV
	 uz3atqo52pdgApE9zBZ/UzSwEvUp+OsMYivRMMNA7Ur0sput/TzyB+4vQGtcwAvoO/Bxt
	 Nb4l38ZmVnASGdPEGTT5UbPt81sUuEI0NmwZVutjfRMvF3CitOCGlSNCXEIVZg0dlQk0/
	 9mDDb+9+VKV9fRoNBgPJPgaZ/YoYMhQbWyzu0h+NEXSLjKbRs8P9vvzUMiATLgiAan9L4
	 kiF309+amlsHGW+iRDIJK8MhbUmb4TVYkSbWBPV6yhMVXESTNXKbFDqoCQuqdCdadPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253509;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=um4eO0AABTIQ7qw4uE+hFXgvvzYC8eCljCtdjGgfd0Q=;
	b=rqa0FIE/v/jnZ+Y/xDmpE2ZaZXJ4iRZDAe0LF+Hs2t6jrsExmSK7W+x3RNq+cdhqAoZ8
	 VJzj9IqtLTtOnT5a8AFnv3aGPQJIwsyvc6Wx4roPI6iLIm7TGdAZE5rUSCbyTSveZgN8M
	 H3ZM4C/GfW0MMCadwshZo4CISOh5UDwSe34TRtm9q8ynQVcn+EZr0y8Ba4Sjl4fXhuRHL
	 wMPdKwWZaxFfBX2ZOa/uFyADZUKn3TsF2coq9fRIgEc1VZW+TF2+5FNgxISLA8l405Dg1
	 CaZqsAjheKaZMsrISuSSxnUwHUnzRDcvAbUmP/6BkHAlzAsH/OL9aG+4GPPWug1qIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtdfRJUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A4D606A31D;
	Mon, 14 Dec 2026 13:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtdfRJUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566FD1F00936;
	Mon, 14 Dec 2026 13:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253509;
	bh=um4eO0AABTIQ7qw4uE+hFXgvvzYC8eCljCtdjGgfd0Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TtdfRJUz92sIte+6r1MMUL43wkjSQKYMdgb6TO2PIgXN3WaONhqjI4B6IwgMenCHE
	 pk9CYso3Gc/KROPvt1AoR/gz9r3LvYment4dMdD9Y03QefcOH0qGDCw3TWDIGhlsUY
	 2bcfObHI+uesZqbPA64pwfjyvdH4dxJ6OSdyvr5YLyzc3MqZ/okFCvlkrsQOipveLw
	 mwIp39wcnhKyXb08nFCwA+nrPh2powlk+NBgxADdjxHz5W4lgVjPbwUjSNRv9Q4/GA
	 kH1qdKBEbBVVFVc5tVW05pLeV+FLgclyhSuxDhCwC/blYWr9HSAuQ2vXE5UEaagqlg
	 zaxgqYZKGF8kg==
Subject: Re: [PATCH net] octeontx2-vf: init QoS state before register_netdev
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkelam@marvell.com, naveenm@marvell.com,
 stable@vger.kernel.org
Date: Mon, 14 Dec 2026 13:05:07 +0000
Message-ID: <179725350788.3136.8889139334995591718@kernel.org>
In-Reply-To: <20261210124849.969554-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210124849.969554-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  'netdev published before private state is ready' ordering remains in…

--

octeontx2-vf: init QoS state before register_netdev

This patch moves otx2_qos_init() ahead of register_netdev() in
otx2vf_probe(). The QoS list head, the mutex and tc_tx_queues are then set
up before the VF netdev becomes visible. It addresses a NULL list head
write in otx2_qos_alloc_root() that TC HTB offload can reach.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
> index abc1a3974930a..1c2f0d397883f 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_vf.c
> @@ -740,6 +740,8 @@ static int otx2vf_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  	if (err)
>  		goto err_ipsec_clean;
>  
> +	otx2_qos_init(vf, qos_txqs);
> +

[Severity: High]
Does otx2_probe() in otx2_pf.c need the same change? It has the same
ordering, which came in with the same Fixes: commit:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:otx2_probe() {
    ...
	err = register_netdev(netdev);
	...
	err = otx2_wq_init(pf);
	...
	err = otx2_init_tc(pf);
	...
	err = otx2_register_dl(pf);
	...
	err = otx2_sriov_vfcfg_init(pf);
	...
	otx2_cgx_config_linkevents(pf, true);
	...
#ifdef CONFIG_DCB
	err = otx2_dcbnl_set_ops(netdev);
	...
#endif

	otx2_qos_init(pf, qos_txqs);

	return 0;
    ...
}

Several of the steps in between sleep on AF mailbox round trips. That
makes the window on the PF wider than the VF window fixed here.

The PF uses the same .ndo_setup_tc = otx2_setup_tc. A TC_HTB_CREATE in
that window would go:

otx2_setup_tc()
  otx2_setup_tc_htb()
    otx2_qos_root_add()
      otx2_qos_alloc_root()
        list_add_tail(&node->list, &pfvf->qos.qos_tree);

Here qos_tree is still a zeroed head, so this is the same crash the commit
message describes.

The late call has other effects on the PF too. otx2_qos_init() runs
INIT_LIST_HEAD() and mutex_init() with no lock held. Could it wipe a
qos_tree that already holds nodes, or re-initialize qos_lock while an HTB
path is using it?

The PF could also be opened in that window, for example by udev or
NetworkManager. In that case otx2_alloc_queue_mem() sizes qset->sq from
otx2_get_total_tx_queues() while tc_tx_queues is still 0.
otx2_config_nix() programs the NIX LF SQ/CQ counts from the same value.

Later, otx2_qos_init() raises tc_tx_queues on the live device. After that,
the loops in otx2_q_intr_handler() and otx2_free_hw_resources() run to the
larger count:

otx2_free_hw_resources() {
    ...
	for (qidx = 0; qidx < otx2_get_total_tx_queues(pf); qidx++) {
		sq = &qset->sq[qidx];
		/* sq->sqe is not initialized for unused QoS queues */
		if (sq->sqe) {
			qmem_free(pf->dev, sq->sqe);
    ...
}

Would this read past the end of the qset->sq allocation and pass an
arbitrary pointer to qmem_free()?

The same applies to otx2_qos_get_qid(). It hands out qidx values bounded
by the new tc_tx_queues. otx2_qos_sq_aux_init() and
otx2_qos_sq_free_sqbs() then use them to index
qset->sq[non_qos_queues + qidx].

Since this is tagged for stable, should otx2_probe() also move
otx2_qos_init() ahead of register_netdev()?

>  	err = register_netdev(netdev);
>  	if (err) {
>  		dev_err(dev, "Failed to register netdevice\n");

[Severity: High]
This isn't a bug introduced by this patch, but the same ordering problem
remains for vf->flow_cfg in otx2vf_probe(). register_netdev() still runs
before otx2vf_mcam_flow_init() and otx2_init_tc(), and probe does not hold
RTNL at that point. Nothing else in otx2_vf.c sets vf->flow_cfg.

Inside otx2vf_mcam_flow_init(), the steps run in this order:

- pfvf->flow_cfg is assigned right after devm_kzalloc.
- A sleeping GFP_KERNEL devm_kcalloc() follows.
- Only then does INIT_LIST_HEAD(&flow_cfg->flow_list_tc) run.

So a concurrent tc caller could see either NULL or a flow_cfg whose list
heads are still zeroed.

otx2_tc_del_flow() uses flow_cfg without any check:

otx2_tc_del_flow() {
	struct otx2_flow_config *flow_cfg = nic->flow_cfg;
	...
	flow_node = otx2_tc_get_entry_by_cookie(flow_cfg, tc_flow_cmd->cookie);
    ...
}

otx2_tc_get_entry_by_cookie() then walks:

	list_for_each_entry(tmp, &flow_cfg->flow_list_tc, list) {

Unlike otx2_tc_add_flow(), otx2_tc_del_flow() does not test
OTX2_FLAG_TC_FLOWER_SUPPORT.

Assume hw-tc-offload is enabled and a clsact qdisc is bound. If a flower
filter is added with skip_sw, the add fails in otx2_tc_add_flow() and
fl_hw_replace_filter() calls fl_hw_destroy_filter() right away. Without
skip_sw, __fl_delete() calls fl_hw_destroy_filter() when the filter is
deleted. Either way, FLOW_CLS_DESTROY reaches otx2_tc_del_flow().

If that happens before otx2vf_mcam_flow_init() has finished, can it oops
in otx2_tc_get_entry_by_cookie() with RTNL held?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210124849.969554-1-yuanfuxie%40stu.pku.edu.cn
