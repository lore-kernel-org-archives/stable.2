Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739136;
	b=seSl2/5FIfl9EfzFYN5iAE3kdOKxLsd3gE0GUutnGJ3/WrrkcC6y5Qt/jOmxFRIj2CR0
	 Ok5Dl8SCPj44o/U+/byRmhTcTFuo2eE2qozkDz9fHhvtc2JsQDlrBTj5RPaDOoZ40Z+ot
	 ET36B5+YyjMwaDEezUuAWCMok6dabR3kOhe+GA8bRutOYNjjRRNdLpwp1DaTTaa0/bLgP
	 J7AnCb4JHn3Ra1GueHkQauTOrd4f1hWWjgX+UShq2Hr3+rx+CVT35NvCFWLS2P5h38wT1
	 6qA8zAD5hw1jbLjpVUr0+GOBuUIjeDZzCgh7TJqIlJekhsLt5NAzQnyKmnb/7JC5H7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f3vbfki8Qb0EIdvMgx9mIllypwiKrWPLEegofLu344A=;
	b=NQ0FtnOKvcOm8rd4p7oFM9ro27pKjHckkr0ZqXiok5Fm9I5uV2uiam588ZSLPKeU6uTI
	 rl9ggWvu/Fxh9++2zTNAJMxBHSVbdAFsFtmxqz6TlwUih0BBegJWW22CDc+M7ObQumPsf
	 IaU1WJ2HUSicVNCkidLC4w3VpAg71ESM4xq+nGGOiNk/tjDR6ScogG38loB7VypWshBCd
	 meNh6W6CR5yPsQXYnpbvuPDUqX1ClzwcbltvstG5ICTYv/m84ajwLoJY2dSoY+2H5ilMc
	 8iWy1gLM2Q7sU71yoySgKahK/pcfHX/x0359avLkr2dt9xSVerUjbiOT6riQh4JC1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4ETT0ZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E844606A31F;
	Thu, 31 Dec 2026 17:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4ETT0ZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056E31F000C4;
	Thu, 31 Dec 2026 17:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798739135;
	bh=f3vbfki8Qb0EIdvMgx9mIllypwiKrWPLEegofLu344A=;
	h=From:To:Cc:Subject:Date;
	b=Q4ETT0ZVYiS7vYbdbijYCv+LY9jt05jb1Yw52km8TpO/+ZkO5joai+zIK1TjFisuO
	 uQEkf0zKpgSL5MKDHW+Jli3pb0BfhHkiD2kCzQ9GVRYqiMsdF/YOpxA0t+g+zdz66I
	 ZEM0fg8tVrj4MaveRbjqEQ+akDK/T/ZGivGpmFMKo2x1TReK5qkjUCPzxjUlaywCwU
	 HIg2jLLQxv++RLokrqWrplJLwj+G6OLanxjBvzyiwAGW/ofWt83Bs/mZk7jrOzEQq1
	 gGIe9XSBmAIUaNK/2eP2R1Gr7c9eClFCBj1xL0GDT5+D0Kkhr4uciRLi5w8MBi7D+w
	 xVf5QJlQl2XIQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
	Dominik Brodowski <linux@dominikbrodowski.net>,
	Manuel Lauss <manuel.lauss@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Linus Walleij <linusw@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
Date: Thu, 31 Dec 2026 18:45:31 +0100
Message-ID: <20261231174531.31814-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Commit e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
made the boards pass their card detect GPIO instead of its interrupt,
but the driver takes it as a GPIO only on BOARD_TYPE_DEFAULT. Pb1100
and Pb1500 are BOARD_TYPE_PB1100, so the GPIO number is requested as
an interrupt and GPIO 0 is read, and Pb1500's GPIO 201 became 1.
Pb1550 still passes interrupt numbers, so gpio_to_irq() fails and it
does not probe.

Pass Pb1500 GPIO 201 and Pb1550 GPIO 0 and 1, and take the GPIO branch
on BOARD_TYPE_PB1100 too.

Fixes: e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/alchemy/devboards/db1000.c | 2 +-
 arch/mips/alchemy/devboards/db1550.c | 4 ++--
 drivers/pcmcia/db1xxx_ss.c           | 6 ++++--
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/mips/alchemy/devboards/db1000.c b/arch/mips/alchemy/devboards/db1000.c
index 5eff34a8683b..1d0aa83d59d8 100644
--- a/arch/mips/alchemy/devboards/db1000.c
+++ b/arch/mips/alchemy/devboards/db1000.c
@@ -502,7 +502,7 @@ int __init db1000_dev_setup(void)
 	} else if ((board == BCSR_WHOAMI_PB1500) ||
 		   (board == BCSR_WHOAMI_PB1500R2)) {
 		c0 = AU1500_GPIO203_INT;
-		d0 = 1; /* GPIO number, NOT irq! */
+		d0 = 201; /* GPIO number, NOT irq! */
 		s0 = AU1500_GPIO202_INT;
 		twosocks = 0;
 		flashsize = 64;
diff --git a/arch/mips/alchemy/devboards/db1550.c b/arch/mips/alchemy/devboards/db1550.c
index 579fc8f1eaed..042a03ab4cd8 100644
--- a/arch/mips/alchemy/devboards/db1550.c
+++ b/arch/mips/alchemy/devboards/db1550.c
@@ -567,7 +567,7 @@ static void __init pb1550_devices(void)
 		AU1000_PCMCIA_MEM_PHYS_ADDR  + 0x000400000 - 1,
 		AU1000_PCMCIA_IO_PHYS_ADDR,
 		AU1000_PCMCIA_IO_PHYS_ADDR   + 0x000010000 - 1,
-		AU1550_GPIO201_205_INT, AU1550_GPIO0_INT, 0, 0, 0);
+		AU1550_GPIO201_205_INT, 0, 0, 0, 0);
 
 	db1x_register_pcmcia_socket(
 		AU1000_PCMCIA_ATTR_PHYS_ADDR + 0x008000000,
@@ -576,7 +576,7 @@ static void __init pb1550_devices(void)
 		AU1000_PCMCIA_MEM_PHYS_ADDR  + 0x008400000 - 1,
 		AU1000_PCMCIA_IO_PHYS_ADDR   + 0x008000000,
 		AU1000_PCMCIA_IO_PHYS_ADDR   + 0x008010000 - 1,
-		AU1550_GPIO201_205_INT, AU1550_GPIO1_INT, 0, 0, 1);
+		AU1550_GPIO201_205_INT, 1, 0, 0, 1);
 
 	pb1550_nand_setup();
 }
diff --git a/drivers/pcmcia/db1xxx_ss.c b/drivers/pcmcia/db1xxx_ss.c
index 410d24762f13..e57b13f62871 100644
--- a/drivers/pcmcia/db1xxx_ss.c
+++ b/drivers/pcmcia/db1xxx_ss.c
@@ -470,11 +470,13 @@ static int db1x_pcmcia_socket_probe(struct platform_device *pdev)
 	sock->card_irq = r ? r->start : 0;
 
 	/* insert: irq which triggers on card insertion/ejection
-	 * BIG FAT NOTE: on DB1000/1100/1500/1550 we pass a GPIO here!
+	 * BIG FAT NOTE: on DB1000/1100/1500/1550 and PB1100/1500/1550 we
+	 * pass a GPIO here!
 	 */
 	r = platform_get_resource_byname(pdev, IORESOURCE_IRQ, "insert");
 	sock->insert_irq = r ? r->start : -1;
-	if (sock->board_type == BOARD_TYPE_DEFAULT) {
+	if (sock->board_type == BOARD_TYPE_DEFAULT ||
+	    sock->board_type == BOARD_TYPE_PB1100) {
 		sock->insert_gpio = r ? r->start : -1;
 		sock->insert_irq = r ? gpio_to_irq(r->start) : -1;
 	}

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

