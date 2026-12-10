Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929002;
	b=zHgPcqOBy1f5fRzgl4IzYwHcejg3hKgKJxFjaCWrIi3v2Wi0oZKAmnfrMxespAfsejpl
	 HgZtYqGxVw7QT5JqzqQPv3wGPResLt/gbBbJKFmgbmpAwYuX7qVFZF6sWfVMjR4dFrrJc
	 Jbq1CerLx7qLDNdrxylH3xVosIzl/SvS8ppFzFL8W4qhAlPil6FxBzHXxf9HC+IkwrzDL
	 JIg6l0OuNdiAfUGLBcPeZZoY7hkilkoCSN6Zyonh/NTAak84jhGLVlFdg0mgS/JQuIxWH
	 5ZGpdA3C13iie+Djt/DFePJ0K2ZRksacBjPtGyyeSuku80a5dMQAsNSsWDZzWZ9CSgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929002;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=QITSxsKzpd+fXZvMUHWm0ayTn8X2/D+ce3K9mgxBwDM=;
	b=a2pDNm507u2XikCW4WR7z6IMZoF4nqERNGyWojWWJFpXJj39sXY7FDGmP1ocst7r59Lj
	 y4feYrYPJWPeNVQvgBNmnrx4NTnHnTz0C1SxVMDuQvVh6/tGmu6kNf20sS30Df1lxQ8EZ
	 pdAknjaOrGjO35eEpZRodfFxqxOYXDcWLfuYhKvnn+oD6LP11riNw3b72rqryewNKgLK3
	 +dKl17nAXYG13Dg0iMAdpZYcQYWjH6o4qBvw4RinQaxNm0uqULCIuVtY9+uLFrM6Bv2B/
	 MUb83uw18pft3qH/629lNHfSi9V4fVirwkx2Rb78sh6CnxBb+UK7Ec3zjOrAkba3A+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="tj8JdHR/";
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="vOr/XDtF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.218
Received: from mo4-p00-ob.smtp.rzone.de (mo4-p00-ob.smtp.rzone.de [81.169.146.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D43606A31A;
	Thu, 10 Dec 2026 18:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=tj8JdHR/;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=vOr/XDtF
ARC-Seal: i=1; a=rsa-sha256; t=1796928990; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=eLtxoA9R+PM6OUKEZL//H1fXjSZNDOgDAqQcm9JakbJe01twYrpPUxFBpOPq5DnQm8
    mGRdSdxIHE+z1WUwy7nkEo/7wJO6Uhv/GcMkwr6D8Rx3ZfRbSRDkNPDbcvOogTn4+OkX
    Xv+vYvKEeyeO33XrC2MrJl/I6PAAQF6k+EPVlgiNitjaL+RYC/99DUTGvuc+khor1iny
    qlNagle2w3uRg9JCyHPFBZoZNzGyNkYM7BIIDx6jPPvqfW5sokTPYUMvY3bZCaQTRmQ3
    6ZkhOu3VjqaS8SsPX5kNDV+jj7HPi0XRYrIdEvl73pKBWGPly59gD+QmY1FYo35CnakM
    pKqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796928990;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QITSxsKzpd+fXZvMUHWm0ayTn8X2/D+ce3K9mgxBwDM=;
    b=ncbARUqKRTBMn2bshjAxjZgtlN2oDn+5GA+ds7Jvu/PnhKoxZTI3PC1bHfF5MgxYir
    r7ucl2YDKMcn5HViV6mg2k4xmlDRAs9IwxFREjyUq0MuGPYKh7Usf7YDrfTZTOyxlk+G
    2l5Qc+0UA8fao6ZVJfd8JsUeA2CoiLnvnChr7WLr7cSKle4aVmXiNWSQBepItP0tmFrG
    49q5XMVIFIWspL7smdvmr9CkACoVpTicI7YcBFXv0ftzefG9dPxbXwjuBKqVxVWjgV7Q
    HFqIVpZ7I0JRPFqysgHcGcZTxmqgA5n2lxrlDuDySGYqDStOgxUQOiUIKqw19UhuzXpF
    2xdg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796928990;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QITSxsKzpd+fXZvMUHWm0ayTn8X2/D+ce3K9mgxBwDM=;
    b=tj8JdHR/TS1KWYuX6ce80l6Mj4MZJ6keD4uaAW8XT00SlQOIySOmptd/aViO+yJg0t
    9qhmDX8s3DIIPDJse/4AkIu/lN9Egum1rp4nns3XdTa9+XTJ917gFN1C9kpcr/tTmZj2
    PKxtxbJK43xGLWIGAF7EweNmzZiCCgUqhnNFOOXi1lXpJZpRbZQFVdZi0zeVJpw/kwLI
    bRs2o/79GV3iuDX/w3OjlmQgsQtm89rZ/mhjBDaJLFMMkHIRTVZ3g79fIAZ7oK8993v6
    GgHpPkTitlPm/mSrME9gWYzvIjBYtXq8YnIfEiM5nZ5pBL350s2kIxVGtfp2jPbsrmNo
    uAsQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796928990;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QITSxsKzpd+fXZvMUHWm0ayTn8X2/D+ce3K9mgxBwDM=;
    b=vOr/XDtFJU+8YtFhxhfimikqud6pivJcXSCkoiJLNEKdfnoaADqG66GJ3cGz6VVGMg
    Y2AJTyJldVAP46BWBZAw==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrQj5pZn8iNhl/NHsjO9Re0/20l/7JnG3uOSY9y"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BAIuTEOm
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 10 Dec 2026 19:56:29 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
Date: Thu, 10 Dec 2026 19:56:28 +0100
Message-ID: <663677670b3423e5d0d99c2607bbd429a1aa3af7.1796928987.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset="us-ascii"

PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
Correct the pin assignment according to the X2000 programming manual.

Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
Cc: stable@vger.kernel.org
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---

Notes:
    Changes V2:
    * added Reviewed-by: Paul Cercueil <paul@crapouillou.net>
    * added missing Cc: stable@vger.kernel.org
      (see: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=943e0da15370341a6e5d9baa5b6a7649c020e105)

 drivers/pinctrl/pinctrl-ingenic.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index f4ad9bda92f2d..37d2443f5625f 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -2886,7 +2886,7 @@ static int x2000_ssi1_ce_c_pins[] = { 0x49, };
 static int x2000_ssi1_ce_d_pins[] = { 0x76, };
 static int x2000_ssi1_ce_e_pins[] = { 0x95, };
 static int x2000_mmc0_1bit_pins[] = { 0x71, 0x72, 0x73, };
-static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x75, };
+static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x76, };
 static int x2000_mmc0_8bit_pins[] = { 0x77, 0x78, 0x79, 0x7a, };
 static int x2000_mmc1_1bit_pins[] = { 0x68, 0x69, 0x6a, };
 static int x2000_mmc1_4bit_pins[] = { 0x6b, 0x6c, 0x6d, };
-- 
2.56.0

