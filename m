Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863898;
	b=mqiRFsm1yKME77PSWU98rvo23wP9e8CRHBDhDOjBT0B48Agr6Onpp7fTq0MEVp/lYA9+
	 9QLRZDOmkIIqLfM6Pej2iHRUHkVPCWlbbKhO9Y/TR8D9bsHherdu2kXWZrlQqbmhN1ve6
	 Wh6RAWPli6NHSAYkcA/SSGw8T9kbzKrQNsXaPWFFQ7GVBXBJUeBwKcG8XSnaX5dJGsJbY
	 4ToQVGkybCgqLos2ev0Q6vUU9UqU6BTYBNdeT3WzwK675ue05nzwvAPV+xpdcPCzfu1RE
	 H6cOR1mvq6/GQcZMk/NONbeAGFcYQ2jmL6K7yaV+3NOAzaPCx2Z7LEMuSxsd8YHmtwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863898;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZoKTQP79Gi4IUStY8ZkNtIIo4/o/g7x7Vqoye1dStlE=;
	b=t97UakGIbW9EAsIBc5/TaKEJjPG/WT/XxYmS7UOxod6wVpkyFoV/+4BcxcPNZQXP1NcF
	 Kz4rLs2Q59brhJQlVZUTH10WEAm1vWY57PT1ycLy1MYDrIJW8Zo9gB7TUNZi+pJwu4X4g
	 gJwaiUyX7p8wFa92iDVeGJnggHy9snvbjbtq4xEnTxLDmY3VMCfw2h/mow2ZA5mgoiiti
	 2wUwfK73KrdmeoxlmLUIFT2Ch8PKgjVL9kt2fVpSsh7v3BuxlrR3Olho6u/fmGLDXacPT
	 TsQn5ArDr4A5wnBZsyaEcmAfMLOV8fJZDyd3KrsL+sLhLDeVJUAqe/YCFdLy2si4m3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=sKFCus7W;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670C606A31A;
	Mon, 21 Dec 2026 14:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7670C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=sKFCus7W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797863892;
	bh=ZoKTQP79Gi4IUStY8ZkNtIIo4/o/g7x7Vqoye1dStlE=;
	h=From:To:Cc:Subject:Date;
	b=sKFCus7W8oVl2UrSyB2YF8TlVt2IHoZBFm+71rmLyZRmrbCbHxeTt1MO9sR3s6Ibu
	 FPfqLFxXsdPN4Tf43nv683UnKOp4oBB3y8Wz9VqDhRAPNJFufvRdx2GHvPcArL6IDR
	 elzQvuhp3FHcMHMFs3KsD+RqQq44T31GQoPXe1Oc=
Received: from localhost.localdomain ([240e:3bb:302a:80a1:1c72:9185:ece:73bb])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 989B0E3C; Mon, 21 Dec 2026 22:38:09 +0800
X-QQ-mid: xmsmtpt1797863889tb6f0lpzu
Message-ID: <tencent_758FD31C4A57EBA75B14CB050CA514794008@qq.com>
X-QQ-XMAILINFO: M4BaUEbNGxdpn+Oysb1cofO9rDHMORCAyJA+rqhIxJHWbboxaD3TLNL8C6BP3X
	 GFd3iwLLuzUogDljxle+LBXtZ+5ttalDGh/EATLAbFmRtKtnUFA3IkSJXYCtLjam2oc/BWKpKaV2
	 drJn9BCWy6MqGq/AYXTQ72oo5kBRBXy+N2gaBGb4dnTLRrfmJdIupeEqhyRzjR8eFKuRKopxGcmr
	 VwOAIz/O99ERgxX3AuvxU6LWA8Avcilpgl10CD5eucSSsAMI7Gsjg863q8wpTKJnuEi0/h3H7IS3
	 Yr8G8J1ZHb7ZO1pvbdJreg7eu9ja51YwqCgqVMl6J2/Kqz/jWlMLu4VJYGAseOcMiRkkcdOSMsf+
	 3Dw3AvmdUjyrugAmR/LaM948zQLiBfIMRtiysuooTuhERg8otQgW5Q4I0wmbBQB9nxkzkXSrk7d0
	 DuNeo/ELl4q+xggcxhekOTnlucTTIDSKNBj5TU7s56K4YxX9OLMXWHyjvHNPhbDgEtj6vZCqbjvW
	 PIG0lUso2855WWnPyjmZR9OxcwBbRMlO0pqTAvJie5YdOX7Eq6eA8NuVe9zVq2CJ9P2nqftoRhnG
	 af7N8CQLBGrEagxcjHjktP1Pelq0Umz1XQ5Qkc2Q9HFsOgBluRWrYqgMnSQzuAyk9PZMyo4eO+7f
	 0YBs2C08E/0Bd8dHSmFgrclCtjlG2MQxhG2Vbu3h7xa7+ExmdsfV7l+74yRoYEBcLtwLPHf/y7l6
	 syybysVTPzcLvvrP58aOpoimIljnhaG5jCFCg0LulioAg6/Fe4yKoLdvfEF+RS5Ucq6x3tqasqV9
	 hoQPZBKoWW5sHHn+w59ig/bvnlCE1MjXLSy0epW95AbMzWURPG82VtBRkBdqqnx7wHF3c8rlY7ak
	 OUKiycVvhE1zONVis8Sw1roKvKfPm/K5arDyg6zjpqKyvszNm8y2Irm2shbSnu3uoocrtHiDmgXe
	 DAt2jqs/2TGGmWJ+elg8imFXPyGlYM7eVI/0GU1RRTUxYGcIRK3gdL/WlaoVu0hKkn0LOgZ7FgRD
	 GRtm2OtNWCqVpRAswuDPRm3iWlKaCY/uwDsFxpQO2YZJ1T+xyBbo1cDMMGjNAOmLASnjSkEHFCVz
	 SJ6szpyatFO3XSW1BjwMhMgxh5tg==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	rdbabiera@google.com,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: tcpm: fix the SVID used to resume Discover Modes
Date: Mon, 21 Dec 2026 22:38:08 +0800
X-OQ-MSGID: <20261221143808.72759-1-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
 drivers/usb/typec/tcpm/tcpm.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index bf7fd63..0cca02c 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -7401,7 +7401,9 @@ static void tcpm_vdm_discovery_work(struct kthread_work *work)
 	case VDM_DISCOVERY_PARTNER_MODES:
 		/* Not all modes have been discovered yet */
 		if (modep->svid_index < modep->nsvids) {
-			msg[0] = VDO(modep_prime->svids[modep->svid_index], 1, svdm_version,
+			u16 svid = modep->svids[modep->svid_index];
+
+			msg[0] = VDO(svid, 1, svdm_version,
 				     CMD_DISCOVER_MODES);
 		} else if (tcpm_can_communicate_sop_prime(port) && tcpm_cable_vdm_supported(port)) {
 			tx_sop_type = TCPC_TX_SOP_PRIME;
@@ -7434,9 +7436,11 @@ static void tcpm_vdm_discovery_work(struct kthread_work *work)
 	 */
 	case VDM_DISCOVERY_CABLE_MODES:
 		if (modep_prime->svid_index < modep_prime->nsvids) {
+			u16 svid = modep_prime->svids[modep_prime->svid_index];
+
 			tx_sop_type = TCPC_TX_SOP_PRIME;
 			svdm_version = typec_get_cable_svdm_version(typec);
-			msg[0] = VDO(modep_prime->svids[modep->svid_index], 1, svdm_version,
+			msg[0] = VDO(svid, 1, svdm_version,
 				     CMD_DISCOVER_MODES);
 		} else {
 			goto unlock;
-- 
2.39.5 (Apple Git-154)

