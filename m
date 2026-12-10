Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906358;
	b=3BKKzOEwz4CpcIpzu3UehREVyAwkI8rDpSmWjUVDGTXlssWZdAYTO4PR2qjB9cgmaaCa
	 VtoOYVfk6ffTuTe6GCOpmClrCxCCJLW/xkwYpTmV/5LdxmhPj104BNTw16okRMz9g96X6
	 vzItCFPNOyDn58YhzN0wGXZ5VZkuogR8ZFrHP1zHatdS3bs2zUeAnBttVm/9bZxuG7MD6
	 fBM8lT6UwhH7s21pHBUh/9es+qoHrbYwDX6LArfHDyrUcMPhXZlM+Pz9YXtjsJG4iEv6l
	 8dqyBe8JR1g5I01fPkelEr/2IGIrtlPpUtxA/7OuSBDLP5k4nm9S+VRbiOAHE3BZduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JSa84yIHlDC+TQHCs4J5iXeslhrkqw4hkqVa9UICGDg=;
	b=K6kLusHhGuLh0GeBxdPaMxZi5peZ8UdOpyM9Zx8lKNCugc79gdfD7eZawQLc/KhJhJSd
	 1z0SVNaQQwOxEoDST7HLq9RjpXwD/McrtOSySfUusXGs2GcscQ2RMlCPwPP+YO3uPDup7
	 EY+KsVXOyiZnYzXvnTdI1Ou/+EPDLCMP8PWB+NQzZ25tNjjUCeaWVtc72xHZscOgqhDdn
	 HXgyMCJr0dss6WZGWPfKG1w2FFbfDdq1JXYdmtCYvfwMTlWBIspSFIOfCb+S5SfWW9w0I
	 RMTNzTKgGoS003qfzj5LoOpIXZfTdpB0La42ucbzBvZYIGrTJxvyQsQXrX2NDTKexvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7G4Wx8U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF31C606A327;
	Thu, 10 Dec 2026 12:39:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7G4Wx8U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6338E1F00A04;
	Thu, 10 Dec 2026 12:39:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906358;
	bh=JSa84yIHlDC+TQHCs4J5iXeslhrkqw4hkqVa9UICGDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J7G4Wx8UCPswBykaTjCFo6BtqvbCXN1UOoPoxhVUiGjpN67MMkpIS+IEyIRrNe2Vv
	 VORMDncZ5bsaBCFWpTE8OGlZ8RQJLrAlF4Hkt09kAABgZ8WA8y5uBjwLlkk+v5uc/c
	 rNbv1iOIlT/rHHfWLmtT7zZyfcWDqvlDfxv1QoCisGFygUEiWvUb1jlj22b/Hb2cvt
	 2CT6TCBH0HlZDxkAuasGWVU3ZqSSvIl8j8QZVbCUKClV7Qagd6f88DVEsNveX6/agr
	 QDlMazoZe5801dhdqsDGRqOJ7Xy4kZtpyOYR1qwx8Zz9q8HZ3mVVzi3kbfSzJUzfx9
	 n91BzIQPtu8MA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 5/5] EDAC/amd64: Restore ECC state if enable_ecc_error_reporting() fails
Date: Thu, 10 Dec 2026 12:37:50 +0000
Message-ID: <20261210123827.2271330-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210123827.2271330-1-lee@kernel.org>
References: <20261210123827.2271330-1-lee@kernel.org>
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

enable_ecc_error_reporting() enables Northbridge MCE reporting in
MSR_IA32_MCG_CTL and UECC/CECC reporting in NBCTL (recording the prior
NBCTL state with s->nbctl_valid = true) before attempting to enable
NBCFG_ECC_ENABLE.  When hardware rejects NBCFG_ECC_ENABLE and
enable_ecc_error_reporting() returns false, probe_one_instance() jumps
straight to err_enable without calling restore_ecc_error_reporting(),
leaving modified register state behind.

Call restore_ecc_error_reporting() before jumping to err_enable when
enable_ecc_error_reporting() fails.

Fixes: 2299ef711400 ("amd64_edac: Check ECC capabilities initially")
Closes: https://sashiko.dev/#/bug/linux-bd8f46c3-cd80-49e0-9cc7-afaef261dd21
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/amd64_edac.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index a8e76a79833b..bb1e49b311c7 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -4032,8 +4032,10 @@ static int probe_one_instance(unsigned int nid)
 		} else
 			amd64_warn("Forcing ECC on!\n");
 
-		if (!enable_ecc_error_reporting(&pvt->ecc, nid, F3))
+		if (!enable_ecc_error_reporting(&pvt->ecc, nid, F3)) {
+			restore_ecc_error_reporting(&pvt->ecc, nid, F3);
 			goto err_enable;
+		}
 	}
 
 	ret = init_one_instance(pvt);
-- 
2.56.1.987.g2ec0ab4260-goog

