Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457518;
	b=O++cqUMNjHF1DbrYMi/GLL1y2raNsstY+TQeHUZ/lvQObDd3R+pj+4rLJ1I/t56Om3zN
	 e0Qae19QLZskZFrXIog+VxfSUoB6EvfrgA+XzDofJIqo34vkVmMmRt7WxxHYc8XrsbNMk
	 R94lxmTmSAJFGKtU+jzVZMeGIIL07ku7uhYIZRMZYHy1odBiGa4HH5Yq44K1m4FmUo1OO
	 jQ/1WKEoYUcoRRuZpznxOlFq3d43MtbuF0+UygnrNLkLSziqAfWCzSkRGF3WZ9UvtaH47
	 5YBmdkYZFEGyNr4uGJHctKqZuCMP+oq7o5JwKBWWldoyTrKsKelZkOfTFqAX7aZ0K8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457518;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
	b=r3BnfHI6w0Is21H4/pVpoTA9mh/kCpnYj+heKQsPYpK11zxjZVB1KLbbkYtYrQZP/rY3
	 VLszUKYRO1d2XMHEMzY9M2XeoPZ+PrAl8Jq6YE5sODqQHQ3dxIZt6Rt6UDYxPV0tapipj
	 QXr63diQ2CbAJ4ycuNL4d+5gr8ILyM7fIPaqWdKb8IxUd/GZt0OL847XlqAtVeasss4c/
	 hJ5c+ykrX6K8CcFKcuN/gSIDxFdQvL5fMUnBO0p51YJnm9q+6PeI40FJ15TmOm8ulWRTv
	 5ecGIcFXcuH3SM6vloRFUbD7ugO4FzWfVywrX5hS/Abihv/4XRyNB6IuJzByiMXMu7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZysSMMZd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFF7606A326;
	Wed, 16 Dec 2026 21:45:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZysSMMZd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797457518;
	b=ZQvgyuIJAPt2fTygcMAI68DImUGZUYUq2w4jUWL7O3AI9pkN8gZbQxqzZyROD2jWJVSd
	 cB2h+MUG+if3YMgQ11uBqTdPGEeesX2256O9udNDnCfX0WspMaKU1h5eOWtwO4vZaCSxq
	 7wnY/LAAtYyhMVllSRsdmUodCt+ljfE2zapVnygH2IOyBZYwT9uZnnRD18gIinPEOfst1
	 Eqj3LHWW0iQT/vRyg3f+5DVp+N28rlHkaIkmpCRWcjTbMfzJvzMr61D1dplIv1judMTvR
	 9bMhrmgIEuXnGnTKnmTwyi7arjaSTQLbrZh6wfNGYJb+ektg/EbI3/CVU6NFeB9LNgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457518;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
	b=e13vSL4XfMTtwURHH8XdWn1Qe+dDhxwQIQy7pVXz5n2Y2maMUvkp569FThdBaUHYBmtq
	 ZP874YnzH3zJ1KyOPQILNgIkXdb0qTlpu62kcENZ69/qxNZ7+MUYhcLdA72npRJriTcfU
	 n55HkB1HSsu3j0atTxY0FZ2Eai3trY66sxZUhM9CWARHAYC94OJ0TXrHzV3Dig14FBtI2
	 pyzdyKtoAlWLDWBKrSPVTGn1bPUvxUN9dEAHnYrbao7HitEIsSv7+QqNzO4o40d8s4rfH
	 Z/4aG6mVFNfc2MZlb4s/WIxlR/CceD8hGFhF0w36pLeecMc3ZSPO28+zeymSvbOA8VQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BAFE81F00936;
	Wed, 16 Dec 2026 21:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457518;
	bh=9Di3HzeZMOs8cW23QIQgIwZxCHmxUcssj3f/WjfACYI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZysSMMZdJg7DE0M7pfJhLHayns2GyTdw4h18564cGSSA5MfllGrLHidKJWMKRoGQD
	 jhPpgesfXF6KFY8xXBke7G2MDBxjxusT7eT5Pb85cmkmwLBFZ7Hi2EmSPORmhjIZp3
	 AeFx1k4JMjg1YQbL5g1mIK2XOaiyT6Dyhin7QQXERaf+DpGeihiSSBeTvIMWXZqY7E
	 dNXVgKWIjDcjhWdVuH5K+m95JF3nCwAGg7rOXaWCXofREC5sBe3Wa2w8bpviEgez/9
	 Bb1JHqiR+8oZJ3C5uCN9cLngc1LBYCAYXh4aB1ek3+ewsUpAwT1I1ChycBqMU2zi4a
	 nXTwGB5WtWfVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1619F54938;
	Wed, 16 Dec 2026 21:45:17 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Thu, 17 Dec 2026 05:45:11 +0800
Subject: [PATCH iwl-net] ixgbe: don't check FWSM.FW_VAL on X520-T2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-ixgbe-fwsm-v1-1-b73c4a5096c9@iscas.ac.cn>
X-B4-Tracking: v=1; b=H4sIAGYGI2sC/x3MQQ5AMBBA0avIrE2iowhXEQt0yiSUtIJE3F1j+
 Rb/PxDYCwdokgc8nxJkcxEqTWCcezcxiokGyqhUpCocNMo9DYz2CivWRhvqiyyvK4LY7J6t3P+
 vBbkWdHxA974fFpmNx2gAAAA=
X-Change-ID: 20261217-b4-ixgbe-fwsm-9d4d2a503972
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Sebastian Basierski <sebastianx.basierski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797457516; l=2102;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=n/pkV9TPQEp7rSGdEl2oAewwvcYjwxje7e6iaaqcJsA=;
 b=H3HPIJrivQMekCAYqykI4Za4bOUV7/SjpkJV+qyGzpgQcDiWAsp8GuToDQVx+FZWpu3E6auPz
 ASgIy3yt/Z9A61FYV4uSgVI+WqtTRCPF6wjCREAPvJC4iA9sQctVtDb
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The X520-T2 (device ID 0x151c) has no manageability firmware. FWSM
reads 0x00000000, so ixgbe_check_fw_error() warns from the service task
about every two seconds per port:

  ixgbe 0000:03:00.0: Warning firmware error detected FWSM: 0x00000000

Skip the FW_VAL check for this device ID, as already done for E610.

Tested on X520-T2 E10G42BT, PBA E95990-004, subsystem 8086:a02c.

Fixes: 59dd45d550c5 ("ixgbe: firmware recovery mode")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=207555
Cc: stable@vger.kernel.org
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index b9496f0bee1312499f28c2f3c24fcff9a1e66e0d..d4c8cbde2257242ec75aee431666e7038d9deccc 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -8610,15 +8610,21 @@ static int ixgbe_check_fw_api_mismatch(struct ixgbe_adapter *adapter)
 static bool ixgbe_check_fw_error(struct ixgbe_adapter *adapter)
 {
 	struct ixgbe_hw *hw = &adapter->hw;
+	bool check_fw_val;
 	u32 fwsm;
 	int err;
 
 	/* read fwsm.ext_err_ind register and log errors */
 	fwsm = IXGBE_READ_REG(hw, IXGBE_FWSM(hw));
 
-	/* skip if E610's FW is reloading, warning in that case may be misleading */
+	/* E610 FW clears FW_VAL while it reloads. The X520-T2 has no
+	 * manageability firmware to set FW_VAL.
+	 */
+	check_fw_val = hw->mac.type != ixgbe_mac_e610 &&
+		       hw->device_id != IXGBE_DEV_ID_82599_T3_LOM;
+
 	if (fwsm & IXGBE_FWSM_EXT_ERR_IND_MASK ||
-	    (!(fwsm & IXGBE_FWSM_FW_VAL_BIT) && !(hw->mac.type == ixgbe_mac_e610)))
+	    (check_fw_val && !(fwsm & IXGBE_FWSM_FW_VAL_BIT)))
 		e_dev_warn("Warning firmware error detected FWSM: 0x%08X\n",
 			   fwsm);
 

---
base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
change-id: 20261217-b4-ixgbe-fwsm-9d4d2a503972

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


