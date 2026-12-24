Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122473;
	b=vflZoOHDZe/f8ndFYRgzZpUEwwLFdLgKncPrZ83OjhVpiPbB4OOO0+yT4WAPiSCXWm6+
	 skZgfDT7RWROnjMj26smo9n/Urt9o8zGbtlVWK46E9jmHpIzosxLFZWiS+JZiKInMWlZ2
	 dV/fzWuo8Bc99HuWW21QLCMKZqWuGqeLlpzuPFtSbXg86+FLyCRtVdsWHVx25gBPxGU2e
	 QTKXBOBeW6rP6CGq6xV/XGdnJG9vENcDm6XQ53Hk0540HuvpVLlvSo5ZeYfeh0Sc0JOSQ
	 K4Zx/yLlsGrXdDi/uHGYI6UPx2qg/kYI3zz2ZS69UzwMi2a99ViuEsiavnXkODlzeQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122473;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AWxxJudk2yL/k0lz1wxuDkxcna8RrpLVoMnaAakTbWQ=;
	b=UFQ4TMPT7I7V9OIyn+BO9eSGxYS8/NQsuXwmAl3S8PToFxMat8Y+RnNH76KDlyVpQXtr
	 SQlZKMr56Swvs+SI3wsv/h124T0XgfMVZdlFQQaUPftDWhMDIVyfmowb4eXNqXgoViW7r
	 r1uMz/C81I6AYsxArUon7ghlRw+WF043d9GKtLBtLtTriX4wWZAO0WRRUL2v3eJmmgnaE
	 RANRK8wXwZkN7V1L1lkh6Mp72Zfdv7CKx4UyNY7HgT3JqCo7xSk3bK7r08sAFDSMvM4WP
	 1mFIedU0BOkOZx3CQUNcMICY6WUNk4t7F3mFOrvzKwvJjgxuhJ91JqqjNifCbEVu9bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TMEXn4hN;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A74606A31A;
	Thu, 24 Dec 2026 14:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TMEXn4hN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798122462;
	bh=AWxxJudk2yL/k0lz1wxuDkxcna8RrpLVoMnaAakTbWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TMEXn4hNmD9yDHQq33G+CZUibWaVv7EgkcA3GJ1nSCe1uxFKi1Z/ci6MFKq6HYefx
	 cc3ABY1eyINY1VHrOogUCEcxCLgLfXCTf7dvgzfOVMOWIf3NzDQI8vWeeP50CGZfOS
	 kEscdM69yFA6zAa4cLNnHg+E4wnSur2XFESzqDog=
Received: from localhost.localdomain ([240e:3bb:302a:3b81:cd29:7c1d:dcd2:e213])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 6E78BA76; Thu, 24 Dec 2026 22:27:39 +0800
X-QQ-mid: xmsmtpt1798122459t3fjeez8w
Message-ID: <tencent_77B3291DAE3F6DA12F73315C53EC01514E0A@qq.com>
X-QQ-XMAILINFO: N84LmEYa7WqoPdQFSbaL/oVW8FZwPieWdClRlHH0HJA7zgZIwkB5v2bC+0oIpu
	 cdMx2XKN3/9JZH4WudHsIHGY4HC8KzDh5rHMvwG4o5Uo9F2gIdScC5Q/+4ZxQmxnZnASAae9yDUR
	 bTcBGjuCvHrSPbJDG8q9dxLh95u9Pp+H7TmBbznACAyzziUAorZt24Nz5YIStGQTgddzdGal36DV
	 msTX593WhTfiBmXOeVoRW8L8qNb5gTFN+8MQ4FWEopoMKEN7VU7Ycc+9q51TV4CFD0KH4D7Ge3v3
	 wVy6O2A87ntLMgZRaQl9oIpjh7qssSKQhwc1N4fGtiBsunfktes7XxjDfjcnTrd5FU9SYNalmWU7
	 td8KDtOqiabHkdZ/tjpWtO5GudKHsxDZTDroZCpGNKGPxDK9e6DaN+0puyhD9+2uSFvh/JvEYHOi
	 z8JIDIRs5tJ4ZH3atiK2xcTBFrTQFzWiHtP75ms6c+56qv4mVwfE081CVrWMZhNUh+IqzO8CGcYh
	 4N3DgMDzcfkCu1UfdNusnyZCKtNXBrK8uX8kbvP9T+ldbYKTUOq5RyJHgFDH13UIrZB2t/jypSRq
	 vWekRHuFBam3toOs+MndlJdxYrJKdnifIYktF3ilywCQ+n8S05oM4csgsZUchbm70TZxILs+BCWc
	 WNpwXzUMTeKVxEIAZ2zlk3ZNRv3/ziTKIkjbwlU8SFlLKO1xlT5hZ/PIJN3G3UEq9pnP2mjBWmC/
	 OnBsTmfMoq1RHRUFevkKiy6xAbZtsCCFPk2DHh7fmUdxE3cjcfOQ0ZC43HnlSr0ZyqiaGCijAayY
	 3fwASZD0d6si5SVeAbG1QX6MbWHRI5sV+RMwNL7TNKOjT3U0OexGxU72QfA/fcRLHCUj5l1j5DIG
	 LAYIqyZQlHfP5twReBC+k8sXiBnFcLheigFCaVQIROIIuYga91XpICj0OUDVB/9V3zAHlcpBDi4M
	 e86rWAwsa1hxgnpanSVsn7kRH4phxLhCUKpmawVmqmXsPouNLnb0ed9OXy89fOhICwM5hUlKQmb0
	 yhHiY1P28crOkO/3X3160cgYc13GOAekXL/YpecjV9+pXcPDv4x9EIgKWrUnRs6gQw8wyz872Nv0
	 tLqYxI
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	rdbabiera@google.com,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: typec: tcpm: fix the SVID used to resume Discover Modes
Date: Thu, 24 Dec 2026 22:27:39 +0800
X-OQ-MSGID: <20261224142739.36927-1-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
References: <CALzBnUGvtb=xTSPQAvQzaNgct0YnTxuU60w2ETpgVq_TbrSY1w@mail.gmail.com>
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

tcpm_vdm_discovery_work() repeats the step of the Alt Mode discovery
which was interrupted when the port enters a ready state again. Two of
its steps build the Discover Modes Message with the SVID list of one
entity and the index into the list of the other:

- In VDM_DISCOVERY_PARTNER_MODES the Message goes to the port partner
  over SOP, but the SVID is taken from modep_prime->svids[] (the list
  reported by the cable plug) with the partner's svid_index.
- In VDM_DISCOVERY_CABLE_MODES the Message goes to the cable plug over
  SOP', but the index into the plug's list is the partner's svid_index.

The SVIDs of the cable plug are only discovered once all modes of the
partner have been enumerated, so the plug's list is still empty when
the first case runs: the partner is asked for the modes of SVID 0x0000,
which it did not report. The partner answers with NAK, and the NAK
handler moves on to the next SVID, so the modes of the partner SVID
whose discovery was interrupted are lost. In the second case, unless
the two indexes happen to be equal, the plug is asked for a SVID other
than the one whose discovery was interrupted. If that SVID is in the
plug's list, the modes it returns are stored under the interrupted
SVID, as svdm_consume_modes() takes the SVID from the local list;
otherwise the SVID sent is one the plug did not report, and the modes
of the interrupted SVID are lost. If the partner reported the maximum
number of SVIDs, the index also points past the end of the svids[]
array.

Both cases are reached when the port returns to a ready state with
mode discovery in progress at that step, for example after a Soft
Reset from the partner or from the plug, or after tcpm_ams_start()
refused to start the DISCOVER_MODES AMS because a non-interruptible
AMS was in progress and the Message was dropped, which is the
situation the discovery work was added for. The first attempt of each
step is built by tcpm_pd_svdm() and tcpm_handle_discover_mode(), which
use the list and the index of the same entity. Do the same here.

Found by code inspection.

Fixes: 205dc9cb39f5 ("usb: typec: tcpm: implement retry mechanism for Discover Identity VDMs")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>
---
Changes in v2:
- Keep the assignment to msg[0] on one line in both cases, as
  suggested by RD Babiera.
 drivers/usb/typec/tcpm/tcpm.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index bf7fd63..a7703e4 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -7401,8 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_work *work)
 	case VDM_DISCOVERY_PARTNER_MODES:
 		/* Not all modes have been discovered yet */
 		if (modep->svid_index < modep->nsvids) {
-			msg[0] = VDO(modep_prime->svids[modep->svid_index], 1, svdm_version,
-				     CMD_DISCOVER_MODES);
+			u16 svid = modep->svids[modep->svid_index];
+
+			msg[0] = VDO(svid, 1, svdm_version, CMD_DISCOVER_MODES);
 		} else if (tcpm_can_communicate_sop_prime(port) && tcpm_cable_vdm_supported(port)) {
 			tx_sop_type = TCPC_TX_SOP_PRIME;
 			svdm_version = typec_get_cable_svdm_version(typec);
@@ -7434,10 +7435,11 @@ static void tcpm_vdm_discovery_work(struct kthread_work *work)
 	 */
 	case VDM_DISCOVERY_CABLE_MODES:
 		if (modep_prime->svid_index < modep_prime->nsvids) {
+			u16 svid = modep_prime->svids[modep_prime->svid_index];
+
 			tx_sop_type = TCPC_TX_SOP_PRIME;
 			svdm_version = typec_get_cable_svdm_version(typec);
-			msg[0] = VDO(modep_prime->svids[modep->svid_index], 1, svdm_version,
-				     CMD_DISCOVER_MODES);
+			msg[0] = VDO(svid, 1, svdm_version, CMD_DISCOVER_MODES);
 		} else {
 			goto unlock;
 		}
-- 
2.39.5 (Apple Git-154)

