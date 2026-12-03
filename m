Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267011;
	b=Q3luySXwn91L3ScTwjDUPAaC9HI2POIRb2pDTncOoluRHL1O1siqsvoXyvkLuwsOvawk
	 lpUGXmyZTGK5vxZVaMfeQgSVqvqNq1fPpHKKGLrieKfoKJDx6v4LVV6a63/gV1dnmG93W
	 uHwyxepy/jiFjejTLHfCxheVsYaZXVStSLj1Y2zCEHoBYTAbKHpKjPoJhCCKz5Nb/ekY7
	 LiBUF14UL9BxGN8uUiIUB3KDpMrm8dH8zR75418pwndOn39vwDbybj+OYLHmF3cfEp0H6
	 DWoGC9TFIF5DAkqjQjlFovkxB3UsjftB/iidlR14EFEX3Dc7j8HmFQ1EzUk3eblh3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ja74287Cqdko3N7gipo0TvCyklCsJxvOxWyK3rFrAJw=;
	b=WtHpF+Q/fBdfDNw1dCfVbj+8uzuudAnqZ7HwX5M6o8zC7gBkzchmSCf19GlGbVdjU+Hy
	 Kt8iuc8kenzLSGsQ2bFnZ+NNzNSyz1UzR1IXL/FRIYr7FhyX6aKRXAcdEJoExpzyYX0oK
	 WPMwTXb1einwHFjSp1WoB7ajb7Nav2hF53m5W+8xxgAd40pmgc/mcQPoFQzjNxQJpcaUU
	 8W5SivX9CPXgN0ZT6lktrN0pj0Xh0xY9mwY7wthzN6sOuPOWVqwGs6EokLBrQNo3wjzxR
	 j+wXysDOYWJFLg1qL5pR3ORZZjMNTWOZThrlPg0+gzIk6lCFEorLas1ZaQv1v0XEXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEsPlVk6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1F6606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEsPlVk6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so19143123eec.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 19:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267010; x=1796871810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ja74287Cqdko3N7gipo0TvCyklCsJxvOxWyK3rFrAJw=;
        b=hEsPlVk6RTYGpe+beuUCiQhKNfUjozUOpz61gnjqrsaDmSxR+jI+EI7puo6NJcG52y
         AIi/3H8GrZfV2v1rVo3+/LabHpAVDI2ob4fkddXS+Dqe7uKhNNhlSI+Y3hKjl5tGZNP+
         Bl+NXApL7MS4K9GpExB+g5Sr8TjldGM7wTVQnztAWCMrX1OFqkt+cJ0Wu0UzfGncw5kp
         ymixGf2qnc2xUd1GCDeRwxM6YkohpjTydpTEVQqnVxX7CfTzYdLa8sdGUvJKGGfe0+nR
         bsJZirbh8KgHnTgt3sE0LMVAf9Hp+WlgE32Va7QNw+FEwoBtDzSSFl0my3D79nkhKQ5J
         aWxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267010; x=1796871810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ja74287Cqdko3N7gipo0TvCyklCsJxvOxWyK3rFrAJw=;
        b=fQk/9RDygXeNku0R7rwC7qHfwUJI0qc2AgRq8ILeQ+qSaADS/JUwdJxjMr1KSDsKFv
         4JUx4PhPq7HArq+0s7WTrgJok4MJslXEtjM+jp1YbCIgfLq+cOJGjEyjDVZf+ovxju/L
         rwsnKj3Eh0oQyUiyjcwryqBL6hoMKITnThZjxWkA/iq+bV5DWy1xBtvZyADEAzr0RqYX
         nUsJZ6JspCxe7VgcolSrrqE/w3AiNPL32PENhlpwnwDHZw10PL+HbcbnVGTQ4iYYGqqk
         VhLrgYl0yg3nEYx56jWoxxzb0JjuBLqJaJMUs53UKnrRGpx7/tPJgWPgQITl4cgSggSO
         F5Fg==
X-Forwarded-Encrypted: i=1; AL+hErGwConxztbPid/8iEZ4DKihriO004amgCr+HUnGuUX7D/l07+niNrOWo54AJMxzVCVGJtbkR4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z89HZMe9gfkOmbxP6Vctodu170afabNI0/k01RtRbTonu9u3Ngv
	4HmiXwjfqOxIisGAYTlTGOYFEb6JIOIpSpY4UjMnU1YskHgn8as7+8NO
X-Gm-Gg: AZFdTZe8HTrA92OqK4Vwy3tkkjjBfqrCslRQ/CK1CPRGHBBhda5fB5fUMWPZzyabka4
	7HuHRFxE3+YlbDbH4po1SjZcJJWyogU8VRC8PaK+wY15Rop51yHMxlx2EIR1rxUtYbwZ7F4Arth
	yw2H6/E5hbyoj4/VbsekcY8w93N9MG/VNR0UNEchxNm/8H6jGqf9UvCC5kU1/+UrSLaVCIWS2DF
	7J1wmbAxaTdsiFbbUJDh0U7YEpHezyrxqefdm/7/IsugxMjIsXWDfrtRiXnJc7XcIc7jEsDkhVg
	1r+Kte0xM6XLRNlnQjZehz5WMRixVa92fLa43IQBhTIp/JbgEmpXxWbrUj7kJ7b9kDx+TJJi8vO
	bcxQe6oeqr3sTqA7LqKGGG8MBTyDtRokE7SA/oyQ7/wVNTXZ/aFGxc+xL2src2ChbqQZlxlT/hu
	E4/b6Ts+6NViB5mfqTo/vE7GKusXWzIT7qyDFOM4paTiz/shEtkGC2quvyf+M4wPxRk5y7aGUPd
	8Q3QHfnLOoGgtO1rQsKFxr7q63fpkUSnDbkl8qi9NhB72R+z9zZy8X1W8xN1sgn3FaznLtOUTQ/
	8ittqHnH//pt47GLlRLHoV9AqeDu5JWXUcT9Dl65ucbDuMSnN0SKTrO3hnxJ0CYUXvPF/RDrwvw
	DO+CPqc2X5bXHA4d+EnROWHU0yiH7/qjjRbX2rlfkCWiZns/f3Bny22lJLvJ+e0Nxpuw17KPWfU
	Ts
X-Received: by 2002:a05:7301:4b10:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-386ab5ad528mr32160084eec.19.1796267010272;
        Wed, 02 Dec 2026 19:03:30 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:29 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] jffs2: return -EIO when a zlib node does not decode completely
Date: Thu,  3 Dec 2026 03:03:10 +0000
Message-ID: <20261203030310.261227-3-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203030310.261227-1-karthiproffesional@gmail.com>
References: <20261203030310.261227-1-karthiproffesional@gmail.com>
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

jffs2_zlib_decompress() returns 0 when decoding did not finish: when the
stream breaks, or when it ends properly but produces fewer than destlen
bytes. The caller then returns the unwritten part of the buffer as file
data. For a read of a whole node, that is old page contents.

Return -EIO in both cases, as lzo already does for a short result. A
valid node always decodes to exactly destlen bytes: jffs2_zlib_compress()
and mtd-utils' mkfs.jffs2 both store total_in as its data size.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---
New in v2. Independent of patch 1: it changes different lines of
compr_zlib.c and does not need patch 1.

Examples, both with a valid data CRC:
- A stream that breaks after 2240 of its 2560 bytes. Without this patch
  read() returns all 2560 bytes without an error and the log only says
  "jffs2: inflate returned -3". In a test that read another file and
  evicted its page from the page cache just before the read, the last
  320 bytes were that file's bytes. With init_on_alloc=1 they are zeros,
  but the read still succeeds.
- A valid stream that ends properly after 2240 of 2560 bytes. It is also
  caught, by the total_out check.

Tested on qemu ast2500-evb with crafted flash images (details in the
cover letter): with this patch both cases make read() and pwrite() fail
with EIO and no data is returned. Nine valid zlib files (58 zlib nodes
written by mkfs.jffs2) read back with the expected checksums.

Behaviour change: a node that does not decode completely used to be read
without an error and now fails with -EIO. Nodes written by
jffs2_zlib_compress() or mkfs.jffs2 are not affected.

 fs/jffs2/compr_zlib.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/compr_zlib.c b/fs/jffs2/compr_zlib.c
index 856728ed3..282811da1 100644
--- a/fs/jffs2/compr_zlib.c
+++ b/fs/jffs2/compr_zlib.c
@@ -179,12 +179,16 @@ static int jffs2_zlib_decompress(unsigned char *data_in,
 
 	while((ret = zlib_inflate(&inf_strm, Z_FINISH)) == Z_OK)
 		;
-	if (ret != Z_STREAM_END) {
-		pr_notice("inflate returned %d\n", ret);
+	if (ret != Z_STREAM_END || inf_strm.total_out != destlen) {
+		pr_notice("inflate returned %d, %lu of %u bytes\n",
+			  ret, inf_strm.total_out, destlen);
+		ret = -EIO;
+	} else {
+		ret = 0;
 	}
 	zlib_inflateEnd(&inf_strm);
 	mutex_unlock(&inflate_mutex);
-	return 0;
+	return ret;
 }
 
 static struct jffs2_compressor jffs2_zlib_comp = {
-- 
2.43.0

