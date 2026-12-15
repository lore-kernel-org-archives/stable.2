Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365229;
	b=JepahZTwfszpZF8mMryeyH8Tr7BsagqM71+5vOMbz7gDA0vdsVTbDtqmz+posjFPVuuw
	 EkrED4jz5ZCbzndAm23Ne8/xNsuGRdIfzwRCnWR/mu+FFMIDSVAJvmhGLbXlJjvNGXP4M
	 vei1HpcxSp29RoQrK+mX2kMDzJ+FL8EqQVc9K25jXLJIHWyn/4858yIwZaIDyfS8TGOvq
	 4mkeUwzshl7VERGXOEg1OuSmE+ysLjqZX9U/r5UMZ1/5ooJtEzbDHydgCRGjQTA4rtYRb
	 NbIA/qK0Ezw4n3cxHVFLmbcADeQgvaFsB5ILvJrqCenn1FV8KBRvsGiBLtlc38fc1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wxxWDiA0wyc+XiBo4UAnsSRKD5wxkdLrQ4EHGPfuxoU=;
	b=GyxKxh2bLwkY3OSfHAKHmqMZ6AfvDIQxwBCeqU81ATc1+0eq2ljiiwyAKWvDhQlb/Bfv
	 x5CVuzoIRBiUPmQP/tzxaBF5c0VGpCredF55g4S/eR6DqLKG59EZEEHMnRGCksjs/bI5r
	 3Wvd5Fv7SvsA6kSyUa0VTvPz35erhCRRm9QGrdleyIoz72XBf9y4AecivrIn6hTnCNRw8
	 ExQ77VobIr+/+ekptTQGal5xzrBg7dFBrqksq5ZC4Wf7iNNrCDPN1apn4gTlittJTIkUE
	 7mqriQhEKNEi4IPoa3LSVNQaL1hLNz1Q9j2Rxb5ujuCvc8jWUdUT4nr7ZgcLhoRH8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njQDBJJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33760606A31D;
	Tue, 15 Dec 2026 20:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njQDBJJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089C71F00936;
	Tue, 15 Dec 2026 20:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365229;
	bh=wxxWDiA0wyc+XiBo4UAnsSRKD5wxkdLrQ4EHGPfuxoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=njQDBJJfY9iAyccVoJCF4tG2n9sK9J+OZSdYgjTpaM0Snp2fBVUtIRAxIgryPZRzg
	 WGbfN4FJ4iRpW1Px2oxkis/22M1TNc6BnLtgFTj2uzlrKmg2eyPWTsvv10snw99Uo+
	 bdxVJt3CFMpDK5YVxXGSeoHiGWtPmgHuSUVx0bX4EA0/yeW4K3Y0qr3TBnplk7uojm
	 6xr9EG/0daUeRViAGM71vTSPkJtVzVrdS7gwhP5++EAHEWVHlJSuUSCYVU7QTTfftn
	 ewgEgLZFoOQKOQt1vICQZkf8wRib5oJd0jtdKGD8ejVh7yNXWfOCVKVF3uZABrxFf8
	 9FQMzvYwwzUYw==
Date: Tue, 15 Dec 2026 20:07:04 +0000
From: Simon Horman <horms@kernel.org>
To: Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v4 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
Message-ID: <20261215200704.GY192805@horms.kernel.org>
References: <20261207065302.474-1-luob87709@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207065302.474-1-luob87709@gmail.com>

On Mon, Dec 07, 2026 at 02:53:02PM +0800, Bin Luo wrote:
> This 3-patch series fixes teardown ordering use-after-free and
> work/timer re-arming bugs across NFC LLCP, nfcsim, and the NFC Digital
> core:
> 
> 1. Patch 1 reorders local_cleanup() in net/nfc/llcp_core.c using
>    disable_work_sync() and timer_shutdown_sync() in producer-to-consumer
>    order and purges tx_queue after tx_work is disabled.
> 2. Patch 2 stops link_in and permanently disables send_work/recv_work in
>    nfcsim_device_free() before nfc_digital_unregister_device() drains
>    ddev->cmd_queue, keeps dev->up = false after unregister so in-flight
>    commands are not silently dropped without cmd_cb(), and wakes
>    nfcsim_link_recv_skb() on link->shutdown to prevent teardown stalls.
> 3. Patch 3 reorders nfc_digital_unregister_device() to stop works and
>    drain cmd_queue (freeing orphaned cmd->req/cmd->resp skbs) before
>    nfc_remove_device() tears down LLCP.
> 
> Changes in v4:
> - Resend with 8bit transfer encoding; v3 was mangled by quoted-printable
>   encoding ('==' turned into '=') causing NIPA apply failure. No code
>   changes from v3.
> - Discovery & testing note: found by static audit of teardown ordering;
>   Patch 2 reproduced KASAN slab-use-after-free in
>   digital_send_cmd_complete() live on unmodified v7.4-rc4 in QEMU KVM
>   (nfcsim), and all 3 patches passed 200 active LLCP unload cycles plus
>   nci_dev 8/8 with KASAN, LOCKDEP, and DEBUG_OBJECTS enabled.
> 
> Changes in v3:
> - Address all Sashiko AI review comments: keep dev->up = false after
>   nfc_digital_unregister_device() and wake nfcsim_link_recv_skb() on
>   link->shutdown (Patch 2 Medium x2), free orphaned cmd->req and
>   cmd->resp skbs in the digital drain loop (Patch 3 Medium), fix Fixes
>   tags and commit descriptions (Low), and normalize From:/Signed-off-by:
>   author metadata (Low).
> 
> Bin Luo (3):
>   nfc: llcp: fix work and timer teardown order in local_cleanup()
>   nfc: nfcsim: stop link and works before unregistering digital device
>   nfc: digital: stop works and drain commands before nfc_remove_device()

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>

