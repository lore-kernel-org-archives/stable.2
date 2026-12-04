Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365795;
	b=Mx5M8F43DcCfP7aa7U9TdNKSRWR3sLsf15YNiG62ukQQyjBedobaEnWuRzFc6GoK4wuw
	 sSDF8shsZzm3B9DRhhM6DgfIXX7flwQ+qWxZK96sx4QytbgNfcbjibsCKFwNFRMf5O7xh
	 QYxrpZ8geHCWIol/OF1YGRXIAZdxNgKnbpZqB25s4PI1BONNxGTr1CUr2j8dFkw02Yq8Q
	 axyBbgZgTqB4HHgY/Tu9Cq7b9XfGNSl3ku15MiYMo3DCD9Ic18NYsVs4o8kCG1QrKyrNl
	 4xJJZu6hpJHL25JgKf1f9TgaGOpAQfwD+D5Uq+1l3GWmYnUk+2Dx1KdnmcHgSWzJxDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5FuxEdJSPY65rdG7/svQSZpnOKb90xXYqVtgxlok9I8=;
	b=oM54xITvRVBqwEdnS3B4C44lqOwqC/hMI3AeLbTylNR8wINdox2X46EPnFX4AWUAkqOI
	 b1/Hpa6+97V7J9rnvjE7xdJmasdiBdjscjJQo63w+1ajcvot4RAWmw8OfVYtOQp++SAWH
	 RGRPRTFUJLfBr15BKNXDAA72xpi+ah1iJ0saOmko3ToqFybSmnbsAwctxi/nRxEI4xX3C
	 /raEkky/Q9G+6N4EOt+0Mnrl5FPT7h2vlQDysfHK4qMYVhJ7P/CDuIkNh6zWsjgDrp17t
	 NPLWjnRVkvfSdMZFhydDTt7y8yvxm4/7n4Bxi07LpVT72UG7o7TrGQlAEY7P27wlXdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8tPFUAN;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0B8606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 06:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA0B8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8tPFUAN
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so2225011eec.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 22:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365794; x=1796970594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5FuxEdJSPY65rdG7/svQSZpnOKb90xXYqVtgxlok9I8=;
        b=U8tPFUANM3GfM3GhBWfHTy7hgOA++cYC9FLsjM/ivxNN9RgH2vEh+On/U4VBsK52jG
         ilYwR8hkRc0S4xR1v7FJCVXF58HT+4oXMw5ooSgoIZdHVFprwG+lpQ8HcnelzPo9s1Sc
         Z8WGCWJFXHezRReNp9f1cqrdxLZZEl5BDbH7r5UFhhemdLsbar23xi2AfGeAiQFrwR2T
         EIxOve0/yzqLUK1GdZ5ISsbE6nCaH7KpSUhCAUWKRJJcqcpNMrmV6GhocDmAZq7qyHiN
         cYe3ep2FUrVdGciBkK0mRIv7NJYbDXCu7eczxtyxlXxie0p6YwYtEhVXigHYGLKeNeok
         MQHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365794; x=1796970594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FuxEdJSPY65rdG7/svQSZpnOKb90xXYqVtgxlok9I8=;
        b=Qp/s0AD6WYIw9fVesYgPs6eM5YYgwcp4ocgMwqtpC/Vn5Fs6t6TwYTZAnZtdkI049M
         bTFR8CYjNDzTfUpSBYJgWwphI6gi91MlivX7YCJ7l/ovipnAMIKEkVL2A/S8mpbID9/m
         bvj5s57MqBNkngaaJn9rAAY8/3UHaXvOzWp+JfA91m/HDFnVQKgGZCJWc9W52CDCwOZ2
         5ia4j5mkwYeu+GkKLTpRjGYnUrvaAc/laPkXnjObYBoV1EjwFfROHDk2sdOk7vNj+xf9
         pHc/xqj439oxSkynZC/+0z9uemcAQoRsRd35b/b54oO5/CEqll1k7MUaoRWfUy9RLqb/
         qZxA==
X-Forwarded-Encrypted: i=1; AL+hErHkNkTBcPq8aZJWrpMCSW1+IW7u8cVRUgdAQnv+PBieud/dZIQuw+tcsHm3ut2MvSy838P1wbg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bzJBMS5M7oMSWe9fZp8/Qm/UVZnTjQ+p56lvRtGfSMew+Z75M
	PtVpTWSH47wMMCA/oghTdqxaS68br+cL8f+kpxppmpWrYhzLn/uaG9oQ
X-Gm-Gg: AZFdTZedFclBUUQadV+QTWPQzfxqwooCApXgGE0c+tm2natJQj+0d5uDPPn6CxnhaI/
	fb7rPQpoisaeVE3hVvpfmF5YlEoJ+8SDUNL0b0vbZodQ7iOe31dgNF19aPQxMC8wln25ydWPy14
	CmcGtxUZ6mToLD4O1TGqoKLf8uMs6W/vSbRfOkbNSh2V1MFMXGo7CuqKJMn+7+9BEzrQPpvO4sq
	8nVmH3cK3DebRLSkgUqU6ugV3P4A5IOgnn6i0FFCfePbyk1AnisSbqbMzdSUZYq9Q58/HrpFXaY
	oTLpkrgBxOxTX65GPNxQ+OruUOY/xvAzIBH9uI5E4N4KWNDQ2VWuEBnVFWLffuaI/H7IOlTBJ6P
	aTAUP837Ey/X6B0u6Ndsi5PRTsHuXxNipXT3ZBGIUlsAEbrN0oSXHSmlKYYqcGNKJCCNHVEFTtV
	vJm6XX90BVqZGtE5zX92h7bjql/0hSHoNNtSwTk/A3gS2HZnCHsaOpHxAdJATQ8B1K12MCCfCyV
	1hn7L3Y9HsPFpYc313Fc7G4TgyEAWLz84C+ZpQh5pN8wWNvD9XnMOjaMxXcQg+KPYLqO0N8brEw
	KY9mF7etRP4Oh9V5/HkX4x0q78YiWviw4XB1EbiY5ViR
X-Received: by 2002:a05:7022:b150:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1b5d6fd2b96mr1080875c88.0.1796365793933;
        Thu, 03 Dec 2026 22:29:53 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm4447866c88.1.2026.12.03.22.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:29:53 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: netdev@vger.kernel.org
Cc: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	willemb@google.com,
	jeroendb@google.com,
	pkaligineedi@google.com,
	nktgrg@google.com,
	jordanrhee@google.com,
	przemyslaw.kitszel@intel.com,
	debarghyak@google.com,
	treapking@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	horms@kernel.org,
	michal.kubiak@intel.com,
	anthony.l.nguyen@intel.com,
	aleksander.lobakin@intel.com,
	Amaan Cheval <amaan.cheval@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/2] gve: do not verify the XDP configuration on program or pool removal
Date: Fri,  4 Dec 2026 11:58:56 +0530
Message-ID: <20261204062857.730993-2-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261204062857.730993-1-amaan.cheval@gmail.com>
References: <20261204062857.730993-1-amaan.cheval@gmail.com>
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

gve_xdp() runs gve_verify_xdp_configuration() before it looks at the
command, so the check also applies when a program is removed or an
AF_XDP zero-copy pool is disabled. gve has no ndo_change_mtu, so the
MTU can be raised past the XDP limit while a program is attached. From
then on every removal fails with -EOPNOTSUPP.

The core does not expect a removal to fail. With a netlink attach the
program cannot be removed until the MTU is lowered again:

  # ethtool -L eth0 rx 1 tx 1
  # ip link set dev eth0 mtu 1460
  # ip link set dev eth0 xdp obj xdp_pass.o sec xdp
  # ip link set dev eth0 mtu 4000
  # ip link set dev eth0 xdp off
  Error: gve: XDP is not supported for mtu 4000.

With a bpf_link the release path ignores the error. The core warns and
drops its reference while the driver keeps running the program:

  WARNING: net/core/dev.c:10824 at bpf_xdp_link_release+0x194/0x1a0, CPU#0: xdp-hold/1293

After that no program is listed on the device, but the driver still
runs it on received packets and it stays loaded.

Only run the check when a program is installed or a pool is enabled.
Installing at an unsupported MTU is still refused.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net at
commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4
segments on IPv6 listeners") with reproduce.sh at the Link below, on an
unmodified kernel and without error injection; the output above is from
that kernel. The script runs the equivalent of the commands above with
its own XDP program, and the bpf_link case with a small loader. On the
patched kernel both removals succeed, there is no warning, the program
stops processing packets, and a new attach at MTU 4000 is still refused.
gve_xdp() and the check are shared by the two queue formats that support
XDP. On DQO-RDA (c3-standard-4, HW-GRO off, 2K RX buffers) the
unmodified kernel fails in the same way and the patched kernel does not.
Unloading gve there with the program attached at MTU 4000 hits the
WARN_ON() in dev_xdp_uninstall() on the unmodified kernel and gives no
warning on the patched kernel.

drivers/net/queues.py passes on the patched kernel; drivers/net/xdp.py
was not run, it needs a second host.

The AF_XDP pool disable path was tested on a second n2-standard-4 VM
(GQI-QPL, network MTU 3000), because gve only enables a zero-copy
pool when one UMEM frame holds the device's maximum MTU. A zero-copy
socket was bound at MTU 1460 with no program attached, the MTU raised
to 3000 and the socket closed. The unmodified kernel logs:

  Failed to disable zero-copy!
  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0xa7/0xd0, CPU#3: kworker/3:1/64

After the warning the core frees the pool anyway, while gve still has
it DMA-mapped and, if a program is attached, its queues still point at
it. That last case was found by reading the code and not reproduced.

On the patched kernel the pool is disabled and there is no warning.
The same warning appears at an unchanged MTU when the queue counts are
raised while the pool is bound, which gve allows when no program is
attached; on the patched kernel it does not.

This bug was found and fixed with the help of an AI coding assistant
over an interactive session; it read the driver and the XDP core, and
ran the tests above.

Link: https://github.com/AmaanC/sticky-xdp
Fixes: 75eaae158b1b ("gve: Add XDP DROP and TX support for GQI-QPL format")
Fixes: fd8e40321a12 ("gve: Add AF_XDP zero-copy support for GQI-QPL format")
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
v2: no changes.

 drivers/net/ethernet/google/gve/gve_main.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 35cf0f06a0f2..5156259232b2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1852,17 +1852,27 @@ static int gve_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 	struct gve_priv *priv = netdev_priv(dev);
 	int err;
 
-	err = gve_verify_xdp_configuration(dev, xdp->extack);
-	if (err)
-		return err;
 	switch (xdp->command) {
 	case XDP_SETUP_PROG:
+		/* Removing a program must not depend on the configuration
+		 * still being valid for XDP: the core does not expect an
+		 * uninstall to fail.
+		 */
+		if (xdp->prog) {
+			err = gve_verify_xdp_configuration(dev, xdp->extack);
+			if (err)
+				return err;
+		}
 		return gve_set_xdp(priv, xdp->prog, xdp->extack);
 	case XDP_SETUP_XSK_POOL:
-		if (xdp->xsk.pool)
-			return gve_xsk_pool_enable(dev, xdp->xsk.pool, xdp->xsk.queue_id);
-		else
+		if (!xdp->xsk.pool)
 			return gve_xsk_pool_disable(dev, xdp->xsk.queue_id);
+
+		err = gve_verify_xdp_configuration(dev, xdp->extack);
+		if (err)
+			return err;
+		return gve_xsk_pool_enable(dev, xdp->xsk.pool,
+					   xdp->xsk.queue_id);
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

