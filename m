Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386999;
	b=fEyaSklYPuHjGYpHxJ5DVCnzGv0tzrLdB/STZBLnywSZR5BwQgKqRG7cBOSI8tn4ZbsF
	 WcPZ8rk9yMic0QJoYGF5GFGjXa5O3z+ELYQih7gnzk/Rg2nkEWM1RWgCuU5SUuvL4pxgV
	 1/Bv0I9moFPw8gp0vBSO+ektNjJdC5dhlRvhDASuEwZnGU1EqjGWHOS+HgR1/N4tv1ZkG
	 byFwh7FXrwg/m9XguVKu8lvRBS1oNkHgEEOzmYC/fr1k3WLGs9pqnTNPzAgUdUvZaaOXP
	 /e36QTf0aoylZ2D3nw35F31g0Db38EUiM/RbTKpvZKcg5ChahFo3KoVacg1P1l+t1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=exAORw9LtgPJqcv1E5orSmotuxvGUhSJEfxiq6tXmP8=;
	b=EU3ecXbi1naUW+wp0jcxLkzRJoyxeX2OR0eo8OXYJn1ovrkgFc1YpU36qvtUbbisDVi+
	 Ai10UhSsHyYNwvuqlqyMAnqxRXs4h7BROhwJ2tmSRyh8000mIOAMCW8YXC6MvXcCSOA6/
	 CwHZGgInVfkA+J673E/6RG43Z9qKKkvBXfN+EPDraLIy7uhhprTDYaRDAh22gTag8+8Am
	 YUH7Kef4X5nMvv1424MPDmb7Fd0lU8a6Qq7lq4WJk+ZWOKcSUluxxwG/o76YS4e3P4YPK
	 oPGABzhc0PVUzU7YZOJXb4TIxPuRndftPnQqaGO4fv/EGF79RKN+Hcqzkd70yyMAqAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gYv0d/Hs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D09606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gYv0d/Hs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA861F000C2;
	Fri,  4 Dec 2026 12:23:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386999;
	bh=exAORw9LtgPJqcv1E5orSmotuxvGUhSJEfxiq6tXmP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gYv0d/HswPrvLtA9owfyzrF9APmY8L6/RwCo3QSrnqVaeI8q8QjO0YEkFQXvo4bjI
	 Xcwoyp9SWULsZmYygHngG8ytQC2wucTi+M1AtOmQ50pkHHpbj0aAq9KmZWX/xpvkQK
	 kwvRXQmHKMrqWWuE/6zWK3Ub0E5IHqznYrHHFiCijWLrv5tpQvo88+vzPsRCE/TSq1
	 6ZlSzfbrQ9ChJwkbKW4X6u0nue9yWWuzKDuCYZ+B0y7Q3bZNmPHbfvRclSLuXSIpZN
	 pOQQGdeQRExgFKyXUkCGx/Ht+xIPl2X69Wdtb6WGxuDfQhtS/0/x18bNTVzLnCD56T
	 OHJ3bbKJKiNWA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nick Spooner <nicholas.spooner@seagate.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] ata: libata-scsi: fix REQUESTED MAX LBA field for REMOVE ELEMENT AND TRUNCATE
Date: Fri,  4 Dec 2026 07:23:17 -0500
Message-ID: <20261204122311.3019689-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120244-gooey-bunkmate-07d7@gregkh>
References: <2026120244-gooey-bunkmate-07d7@gregkh>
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

From: Nick Spooner <nicholas.spooner@seagate.com>

[ Upstream commit 9016b8b9e80d3d340b4ad83d457501e944834538 ]

ata_scsi_remove_element_and_truncate_xlat() copies the REQUESTED CAPACITY
field, req_capacity, to REQUESTED MAX LBA for every block count except 1.

However, SAT-6 specifies that if REQUESTED CAPACITY is greater than one,
the REQUESTED MAX LBA shall be set to REQUESTED CAPACITY minus one, since
the max LBA = count - 1 (see SAT-6 rev2, 9.16.1, Table 74). For example, if
a capacity C > 1 is requested, the capacity ends up one block larger if the
drive can provide C + 1. If the drive can provide C but not C + 1, a
request that should be valid is instead rejected with INVALID FIELD IN CDB
(see ACS-5 rev10, 7.33.3.3).

Modify ata_scsi_remove_element_and_truncate_xlat() to decrement
req_capacity, except when equal to 1 or 0 (rejected if 1, let the device
choose if 0).

Tested by issuing sg_rem_rest_elem on a Seagate drive ST32000NM001F,
firmware db02 and checking the taskfile.

Fixes: db496721cb0d ("ata: libata-scsi: add support for the REMOVE ELEMENT AND TRUNCATE command")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>
Link: https://lore.kernel.org/r/20261113151929.9586-1-nicholas.spooner@seagate.com
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-scsi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index 449dd5f1c9ccd..041ed76094cd9 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -4920,6 +4920,9 @@ ata_scsi_remove_element_and_truncate_xlat(struct ata_queued_cmd *qc)
 		return 1;
 	}
 
+	if (req_capacity > 1)
+		req_capacity--;
+
 	id = get_unaligned_be32(&cdb[10]);
 
 	tf->protocol = ATA_PROT_NODATA;
-- 
2.53.0

