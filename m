Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219051;
	b=OBzrqq1e1l9MiRiCrkR7plcihR/iwYXR+MPPL7NsEEyO7olfZXA2Vs8cm2o6QYqdYIvW
	 ozDAuUvBMdyYq4gyO80gmcY9PxwLQlXnveS6V8vFY5cYw69TV+yLrqOcm9Odr+DDtxCm5
	 J+dI01i9URMdshhKsis9Q8gzA5XGFe3O1vwxq/x3+OrLouTRIbhYGXJDXPBDNLGPBq1Y/
	 poTmLk9GW8QKRZiSJxHriYlKWkA6mpxdpQboNyu1efPFxrgILSgaukOw8H7n8L4NExB9D
	 uYOLQQkA/eHv4eOoRxe3SZ4FVqxUlkXtVKw9Axmx3k9f/qVBx/7qPFgOxUoxSiwmWrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
	b=BqtXEJQT9+Gh+HkZSx60B6vx8KXR7Pb5LWRrhKO4ZMeREfVI3HGrjdFXaG3+x5Uko90J
	 50Y5KMBLPc4SvFM5MnBCekzIpMmFhBsP+EVauDLhSC5oSxgpWohKIIHB1hZVjabd5hf9P
	 WqZRLtBRBrv0+4wGw8ARTDLHuqJLexadevkWUgijwpAmy21pTIAthh2Cbib6hUVhoxP9q
	 p57Q3ln5CpAWQYb88nVutwUuKdDxraY5dkcTtnL/61ZA6E42tJ3+4X60jgePXBjmA1pwb
	 UN04o/B80O+jcePQLut4zmB1b3tFvAYLE3IG6aV7O0uQWH7QHwNTkFToxHv/0n90KcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A926606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A926606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFTedW6a
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4cde21f3efcso1567941fac.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 19:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219050; x=1797823850; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=vFTedW6a5G+ddELgp/LTnj5XFskK8GbhDzcsCAagv44kTlekmwA8IN3awFSEAmh7Sq
         OnXZq+cuvZ70EVj289ODkF3ssPTD1aa4649jjrrQKKmtKH/3QhX2BK1oaTtAYAm/+V7v
         6PyS6kHVK1Bcj/W61EFLo1yb2kZ5R1/MgqwlJgPCaBhyuR9A2UwkQwZ4nIh2Nlf7YQ8p
         t5eKYnu+YUHiEavZ+kRPBdAVdYSPFPhjZzZ06HIvm2s+/0ACCSXVxdaC/OgVoxwVvoiw
         v7OeN1Xe2wWkteQPe0kw/VztkvtQbPm4Fui6X7zV08PibDTaOKOZbs6Gc/knqRqO2Svp
         4BdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219050; x=1797823850;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uHobEzydMs0NRDXyqETyNslLG6NuolTb/R64t5DmVc0=;
        b=zRF2R2W1wC8W6n774IzehgIdwTTa3LaLrkH3yC+Mftj0q2b/kVvlWzkaN7jeWcrgi4
         1Qas4rheLQzRV8VzStjx94YCdbuluEOSO7v2fK5mmn9LHiTZ8SgWsL3IfbybkWdugx/T
         tEmVGOA8sfxReorYreBw67FH0RW10NvpJTKBeJaAPcyql7sTq/911rjCG3Oh0TIuPri5
         fIies7AGNVICLJMj9kTPYYtBbiCjzSjXPNxmvYZrlZBBYKENbHJmgGAUHCUGuLiXlh0E
         l5I8x8oPUEru+C4zMfEaAuyXMPDRk97HEcT54Q8k7Td2mTnBxeZcVqQajFYTAU2w/5Xu
         +TtQ==
X-Forwarded-Encrypted: i=1; AL+hErEWM26ELIwGQBwA/N/99wid24g9eJcu7jAVEtvXgXQSUksF7dMZfueh0K9qQ/knemVq/OFbSCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2/hIVtATAmTcCbZehk0G9Gsh20lApUXd6goAIqJdSYOQeB6cc
	IikVRxXtmyG+SUz3BRkOB/0j/X9XFeaV0l8bddz3CwWc0caWPOg+HRh4
X-Gm-Gg: AZFdTZeRRC06g6zfFZWSg93pCUW4wVuvY1yjG7Trp8Jq/9YwRG10QFrKfF58z0YJIEV
	0Lw6SqNw8Cq6GbBQLWDD7Mg+IW+6WMPmAGhHLMFQBMAdVRtW3tYxPbPPXWJSQKeeVBNf0GHExF8
	d6u00Swg8D9fIUGspDaena051fFTZE7ZgUybhVcUr+NAoFhvY4KXTrnzJ5WdmtG3S5jDOGfW6q2
	jbPnpvx+N+IVmUUf+eb0cpFZmBlvFrqtttmiY0tUFCPZyoefElZMze75Pn06+D5SkLATPI/v9Xm
	4hrBhjwJoth64Bt4SA9YlKmCkqhe9mrnB1LJVm0BfCBfDYZJ1skqxThsTkYRehBl75xwxACa2se
	ZI3mnyTuUx0ztOmWQ3susF0Nffls1IA/rnRzg7BJkhJA8EmzApakMO9gJ5Ub7rNbKv7OuMIIXcU
	L7sqCbMDy+Smr25CgHt/HBk8biUdb2gfqp51YFanlqyvUCKS+PXrySkPLTbtkp3BCwJ5Zh8VWe+
	LYaRW/EEl9WoBmNm0yY+ntJKNdccWhRyl1L16bJn0ikXB7Es/U9HLQwxmJ32Awf3nsJCAqu7TGj
	JuXvSK0sUuEyHQ9b7LZ1J9wUn+pbC/Di/VWLMj1ygcgzbPbDl26x2oEo10zD9Ud5Jno4x8QsQoK
	E6+nuUHi2ughU/ycxkplEC71FplXxytgUFTfZoZdcgZETU6iXH+d4yL3S2lZriHPhNxhiifPxcV
	GAyZkkmeOt3HjYGq0X+LjPeopvZdXaHicUdyyvVxrMOV3DvCSAmESCop3JUuoE2/EJmJsQLDhGn
	WFN
X-Received: by 2002:a05:6870:d207:b0:4ae:6f8d:6260 with SMTP id 586e51a60fabf-4fe2af10529mr5826431fac.21.1797219050058;
        Sun, 13 Dec 2026 19:30:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm4257419fac.7.2026.12.13.19.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:30:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/2] serial: 8250: match peripheral-controlled TX DMA to
 the UART block
Date: Sun, 13 Dec 2026 20:30:43 -0700
Message-Id: <20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRS26DMBAG4Ksg1jV+AA7OqveosjBmMG7BpLZBR
 FHuXjtIbZRVKmAxzPjzSP819+AM+PyYXXMHq/FmtrGo37JcDdJqQKaLdc4I45QwhvzSTiagdEy
 OqGE1Qd0kUdjQCFaHAa0UtT1nB3ZoKBMyj9LZQW+2+y0fp72OzCeokOg00UoPqHXSqiH9CuGC4
 4csbCG1B+PD7C73LVeamP8tFN/4NAqUaoQkQrzrSZqxUPOUp4VW9miWr5ksmqqkhENfdazrn83
 yz2Skes0so3mQPDaFYG3Hn83qwaTkNbNCBIGoa8lFSTlXj+ZtT8PB9xKjD3tEexrBARyzIYSzP
 2KsTSi+wFkYi9lpfF5a7NWER2OXDe+NNIO1A/01pPCKWGa/IZ5utx94OE8pbAIAAA==
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 UART supplies the end-of-block handshake for TX DMA.
Program it with the length of the transfer about to start, and split a
wrapped FIFO into transfers that each fit a single DMA block.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

---
James Hilliard (2):
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block

 drivers/tty/serial/8250/8250_dma.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)
---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

