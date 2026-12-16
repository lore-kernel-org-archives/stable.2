Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427599;
	b=hnZxRt7tJZisBMHLthIbeowK2LuIbabc3kcjLvluagTtXfYLYxLGtKYjSixx5Qy5nQgG
	 sFZKf3kMtbDuEMX7kT3mF0YnPNHBIB/LdYBOOEuLUbIdB5WhGL+bzHNO9UPuLmDWTFfwi
	 I6N8vsnUD0yZPch8Pql7SEoFfw2n2SYdsnqIvhtkEJySno69LDAVUzWxdZa7S/7OpZ896
	 rYOPCsWRwy7aaFFoC8bKnDRjVmMd+PPYF82R3N6tILWhwvkyyaiY8W8b5s/U8KTt/rCc2
	 NHU7N6aIygrJ+5h85thEqZo+KBEtLhJrJY1M4axG/c8PhspV5Ft42ZSGVt9jJ8nQlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427599;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wAuWcO0d40S7Xl1XoCJ/jJSIMXwZYyHXcnDwc2lP+nw=;
	b=QBVcDsFXrz46zDyDuw6cAWHL2uA8Y3jFUKjyJ63Ue8phwmMGxmCKqATw2EaCBBa2I1RH
	 EdvolS2vGQNRbjvwwA/BVXG/wgK2ShTCdsWlPJOetVX8+b9NVOqYc6n3o2pPrLbJ/hTgI
	 7ta2DlpaQLG3W0t/HOPYOVvU+11LOPV3NujYLAuRle10A7q7bVgf5kPU68ZkNPaq0HJWw
	 t4TNOCs6HxAueU64q9GtNW4esygxGqKSAjiF+tQH8b7p/c4kMYSCl0INzF7k5Od1fGVAc
	 rX+qZS7mkFlrM5EesRxm3rNV2SlXzx17aaaI0g2cF2mt+a/DCUantlr3bqYKbgIylcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdgXWEOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DB9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AdgXWEOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22F991F01562;
	Wed, 16 Dec 2026 13:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797427599;
	bh=wAuWcO0d40S7Xl1XoCJ/jJSIMXwZYyHXcnDwc2lP+nw=;
	h=Subject:To:Cc:From:Date;
	b=AdgXWEOtyCQLrRigOC11gfBbW05IDbMOtO17l51MOfZ1iY6tUcp/dP+uCzQifzlSt
	 mm663i/daL7ka42uyqKhW3JYtIIOEPNZM6a3As3cc9Xfznl4sJp8Fds+wT/UkPs/f2
	 GK53bV+d3/iFPvKZW2/8LtOeXMVEBnXYSTd3t+4U=
Subject: FAILED: patch "[PATCH] mmc: add ISSI IS22TF128G to fixed secure erase time quirk" failed to apply to 6.1-stable tree
To: michael.haener@siemens.com,alexander.sverdlin@siemens.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 14:24:09 +0100
Message-ID: <2026121609-enlighten-derby-50c6@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ae0bb9b29ecb51f1524f2ad64a596b97362a610a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121609-enlighten-derby-50c6@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ae0bb9b29ecb51f1524f2ad64a596b97362a610a Mon Sep 17 00:00:00 2001
From: Michael Haener <michael.haener@siemens.com>
Date: Wed, 11 Nov 2026 13:07:58 +0100
Subject: [PATCH] mmc: add ISSI IS22TF128G to fixed secure erase time quirk

The ISSI IS22TF128G eMMC (CID manfid 0x9d, oemid 0x0101, name "IS128G")
reports SECURE_REMOVAL_TYPE 0x01 (overwrite, then erase) and has a large
per-command overhead for secure erase. Secure erasing a 33.5GiB
partition with blkdiscard -s on an NXP i.MX8 (sdhci-esdhc-imx, HS400ES)
is split into max_discard sized requests of about 3.5MiB, i.e. roughly
10000 secure erase commands, which takes 5-7 hours once ~27GiB of the
partition have been written.

Since the per-command overhead dominates, apply
MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME so secure erase requests are no
longer limited by max_discard. With the quirk, secure erasing the same
partition with ~27GiB written takes about 6 minutes.

Card parameters: ERASE_GROUP_DEF 0x01, HC_ERASE_GRP_SIZE 0x01 (512KiB),
ERASE_TIMEOUT_MULT 0x12, SEC_ERASE_MULT 0x64, SEC_TRIM_MULT 0x64.

Cc: stable@vger.kernel.org
Signed-off-by: Michael Haener <michael.haener@siemens.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/mmc/core/card.h b/drivers/mmc/core/card.h
index a7c364d0030a..dc99242a0af2 100644
--- a/drivers/mmc/core/card.h
+++ b/drivers/mmc/core/card.h
@@ -93,6 +93,7 @@ struct mmc_fixup {
 #define CID_MANFID_SWISSBIT     0x5D
 #define CID_MANFID_KINGSTON     0x70
 #define CID_MANFID_HYNIX	0x90
+#define CID_MANFID_ISSI		0x9D
 #define CID_MANFID_KINGSTON_SD	0x9F
 #define CID_MANFID_NUMONYX	0xFE
 
diff --git a/drivers/mmc/core/quirks.h b/drivers/mmc/core/quirks.h
index 98cb680e3ace..be29be8ec413 100644
--- a/drivers/mmc/core/quirks.h
+++ b/drivers/mmc/core/quirks.h
@@ -162,6 +162,15 @@ static const struct mmc_fixup __maybe_unused mmc_blk_fixups[] = {
 	MMC_FIXUP("IB2932", CID_MANFID_KINGSTON, 0x0100, add_quirk_mmc,
 		  MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
 
+	/*
+	 * ISSI IS22TF128G has a large per-command overhead for secure erase
+	 * once data has been written: splitting a 33GB secure erase into
+	 * max_discard sized chunks takes hours, while a single command over
+	 * the same range finishes in about 10 seconds.
+	 */
+	MMC_FIXUP("IS128G", CID_MANFID_ISSI, CID_OEMID_ANY, add_quirk_mmc,
+		  MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME),
+
 	END_FIXUP
 };
 

