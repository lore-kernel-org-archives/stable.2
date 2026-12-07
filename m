Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796626386;
	b=VrbxKa24qDAMQonzoYUVscDNONL1ei+lofyBeJuLJD7HE1PzgRlMGys/P22gNlau3mzR
	 yluZzAyPmsW3G0+jkr/vXEi7GBg7+xECD/Gui9XKR8BFqZboiQd6rBD80JcwaYdmZE3SQ
	 050fNZQbQfi0+xUIFUlenbIZUNOaPCH5jaZsVwNLh7gsnzqJqY9o7aSwNWLEdE85P9GFu
	 z8IwgjjGhfmlh64d2HaVWSMCc9C1rg4E0E0I4oxvNfcXaH+F5utJ6qox7ubD0ab1UkS5B
	 qWW0CHpGOfkEzAqWn89MS5ybqQ9GCOXh9LZ7jlemZS8rypCfrPms1JVzclsGKSzZN3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626386;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MT+Y8kKzsicO2Y/ePHKDj+F4Pc/xtn3nKZKBEei2860=;
	b=PxE8dFwhcIVXs4kWj/IyNJUKi8WB+zIJzmwGCJVFehVwrkmCPmVYnh9/XrTr8L36mDcG
	 veO3unFLgPVNPDIb9q28PmDK7ZxToUy88buNAwn9t3w9RZTKC9z1WDMZewEMaoUxbv2i4
	 s2Q7jM8U42KDrMKTOb6wgPEOZsdeg0XwZ1lViAD1Fkl0POjcKGpGPEuP84hnqDmuBONJn
	 f7H0YbQG4qGXB68HBRFq9hYWV//Xr9hKeScI089hGFlo+4EnxuRDpWAF2HQCfezufmyWY
	 QwbRJNkPPD+qtQAmIfwsoRBovXTqNfIV5bOgIusI0D1ZZzrr6DuB51EB92tMY0RYRJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E2D/gPBk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA52606A330;
	Mon,  7 Dec 2026 06:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2D/gPBk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796626386;
	b=etmRHRGnHNLhH7TvNQ0Uu4TpW5NPxMx3A/NTKCv8cvPBOeHU1BWWpNJGrDJ+H1+MZ3Ax
	 LOFNYPdE2mnhuY7y1p2mFYlvHuJrFt8U2J5uNT+YTnruHeWjqwm5NURCGXOJZXGREUOYY
	 jv/mAz5fRHTJ9+uA3RBWIEg8yOtIqUYB4e73TN0wwmO+Co4eVLxgttdc38q1oVFetOIVK
	 G6fNGARkwuOZHH5Ls7psy72LaWM1b4xjPTGFsDGGgSAZxkSa9ENovK8VZyaL7lxYdbv4a
	 A2QSjwQVmFmGrDn68TXiMyb76SRWrP3gkiKK/W/hqUK+Iwyh/aLjlwdL1VgEx4yw4Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796626386;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MT+Y8kKzsicO2Y/ePHKDj+F4Pc/xtn3nKZKBEei2860=;
	b=pjyjvGECP5a6+BNSjgW7WTBCidGjstAQfE8koIUf95VgkRSyfoQxN5PS5M2LgwRzGqcm
	 60+swEidfXt54fhCCOsEUrztKxNHd3V+0ILdkgasH/TK237ppcNAJy5MN799DsX5Uc7wO
	 /h5H4hPMpD7Mhu9dDoHFDnCoDTyZ2GbP7rC0kBkcVi0AanpDKQqvjrtd1goRGv7z+oQBq
	 PyyVZoup6rn+gMYXv6lY+FkexVbotw2yp1+uZNVmsYonWANZKEHjL86fW0hHpm5cvHQlP
	 HLBK1jQhFiio31Il9hkuTNZ7yIDPcpxMVmKzj6mUF3lEnccE953+nOgsCB9ip6N93iA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A80A51F00A24;
	Mon,  7 Dec 2026 06:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626386;
	bh=MT+Y8kKzsicO2Y/ePHKDj+F4Pc/xtn3nKZKBEei2860=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=E2D/gPBklGbhp9CCjURxt+aN6yzTlhF/WrnQTQ/oWJXDcT/2z2WVnFiONxs3cs55g
	 QQUwzPSsGWmBlePMRz204IzFQRwVkzcB0arWDGzTxpb8LCpIGDWgXt4Yx5bT+JFb1R
	 fp4ejknsAdI9RDcMHwD0FWXYpA708vPGE1SPgRnB+/WvgLfkXOFFmUp+VQK6dCWagG
	 tEAVLd5y6BiVBtoxWnKeYXAfnj6dk67tkiMv1IzdhIDy+iCbSIAvDlvRiCxq2XnYlW
	 mhkXuHpQegRwBfnR1xW4lP8FB/YZBxYHondNDAQ9Klcj4eCQyIhTMvRNOSoUe9FZP3
	 God8Lch0NuIyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30C9350B3A;
	Mon,  7 Dec 2026 06:53:05 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH net v4 3/3] nfc: digital: stop works and drain commands
 before nfc_remove_device()
Date: Mon, 07 Dec 2026 14:53:05 +0800
Message-ID: <20261207065302.474-4-luob87709@gmail.com>
In-Reply-To: <20261207065302.474-1-luob87709@gmail.com>
References: <20261207065302.474-1-luob87709@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796626382; l=3985;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=yhqonme7DIDQCfoteU4dUVJcFgSrd8UWQqAiSz/tqwc=;
 b=I563CmmlVP7jA5RHct1EusiqxV1M/2pEG+fYVuAFFYbhbO+mLvfm5ekX8xZZqQzgR5qjOQZa9
 0hRAPTlgvM8C/cTBdJoho8aVd/iU4H3fQdcXsmbCG01F2BdWFvhOR/R
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

nfc_digital_unregister_device() currently calls nfc_unregister_device()
before cancelling poll_work, cmd_work, and cmd_complete_work and before
draining ddev->cmd_queue.

nfc_unregister_device() calls nfc_llcp_unregister_device(), which
tears down and releases struct nfc_llcp_local (dropping its reference
and scheduling local_release_work() to kfree(local)).  Afterwards, a
still-running cmd_complete_work delivering a valid response invokes
cmd->cmd_cb(ddev, cmd->cb_context, cmd->resp) -> nfc_llcp_recv(local,
skb, 0) -> __nfc_llcp_recv(local, skb), dereferencing a struct
nfc_llcp_local pointer that has already been unregistered and may
already be freed.  In addition, digital_wq_cmd_complete() can
re-schedule cmd_work after cancel_work_sync(&ddev->cmd_work) returns.

Mirror nci_unregister_device(): call nfc_unregister_rfkill() first to
set dev->shutting_down and prevent new core operations, permanently
stop poll_work, cmd_work, and cmd_complete_work with
disable_delayed_work_sync()/disable_work_sync(), defensively drain
cmd_queue while LLCP is still registered, and finally call
nfc_remove_device().

While draining cmd_queue, also free cmd->req when !cmd->pending (the
command was never handed to the driver, e.g. chained from a final
cmd_complete_work after cmd_work was disabled) and free cmd->resp when
!IS_ERR_OR_NULL(cmd->resp) (a valid response was queued but
cmd_complete_work was cancelled and replaced with ERR_PTR(-ENODEV)),
avoiding sk_buff leaks on teardown.

Regression-tested in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across
200 nfcsim load/unload cycles and against
tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: 59ee2361c924 ("NFC Digital: Implement driver commands mechanism")
Fixes: 82e57952869f ("NFC: digital: Call pending command callbacks at device unregister")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v4:
- Resend with 8bit transfer encoding; v3 failed to apply because
  quoted-printable mangled '==' into '='. No code changes from v3.

Changes in v3:
- In the cmd_queue drain loop, free cmd->req when !cmd->pending and
  free cmd->resp when !IS_ERR_OR_NULL(cmd->resp) to avoid skb leaks.
- Clarify the commit message to distinguish the live cmd_complete_work
  UAF path from defensive drain reordering.
- Fix first Fixes tag to 59ee2361c924 ("NFC Digital: Implement driver
  commands mechanism").
- Normalize From:/Signed-off-by: author metadata.

Changes in v2:
- Resend cleanly via b4 web relay and include all three NFC teardown
  fixes as a threaded series.

 net/nfc/digital_core.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/nfc/digital_core.c b/net/nfc/digital_core.c
index 1823622..77e2fec 100644
--- a/net/nfc/digital_core.c
+++ b/net/nfc/digital_core.c
@@ -836,15 +836,15 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 {
 	struct digital_cmd *cmd, *n;
 
-	nfc_unregister_device(ddev->nfc_dev);
+	nfc_unregister_rfkill(ddev->nfc_dev);
 
 	mutex_lock(&ddev->poll_lock);
 	ddev->poll_tech_count = 0;
 	mutex_unlock(&ddev->poll_lock);
 
-	cancel_delayed_work_sync(&ddev->poll_work);
-	cancel_work_sync(&ddev->cmd_work);
-	cancel_work_sync(&ddev->cmd_complete_work);
+	disable_delayed_work_sync(&ddev->poll_work);
+	disable_work_sync(&ddev->cmd_work);
+	disable_work_sync(&ddev->cmd_complete_work);
 
 	list_for_each_entry_safe(cmd, n, &ddev->cmd_queue, queue) {
 		list_del(&cmd->queue);
@@ -856,9 +856,16 @@ void nfc_digital_unregister_device(struct nfc_digital_dev *ddev)
 		if (cmd->cmd_cb)
 			cmd->cmd_cb(ddev, cmd->cb_context, ERR_PTR(-ENODEV));
 
+		if (!cmd->pending)
+			kfree_skb(cmd->req);
+		if (!IS_ERR_OR_NULL(cmd->resp))
+			kfree_skb(cmd->resp);
+
 		kfree(cmd->mdaa_params);
 		kfree(cmd);
 	}
+
+	nfc_remove_device(ddev->nfc_dev);
 }
 EXPORT_SYMBOL(nfc_digital_unregister_device);
 
-- 
2.43.0



