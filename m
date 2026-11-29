Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996591;
	b=bfHHD2T4lntxW1xTkoMmg+dVvugfZP4Pv6fxdkyMDj6dbdeMzUO1gQLjl3/WGJ+CHF/l
	 4PmNqFNe6nUzrK+1BvW36ItaK7M8Fuxvy401A7MzBVCP/CynbajsGcBXcsio8I7sBNBjM
	 Y7QBcgAU2dJTjITsJdK57QzmWybUNoI1p13+v+VIpdOjXpmo9TV4W8LEn3E6Z7xkyVVwB
	 KQxhW527/8cL+CjXFQWEwfMhXwk+HnQqyh30pWre74W1socc9knc8Hf3K25opGWIyIX3v
	 fAcCTIafBmCPw2Mq9H1m1mDR7Wz5X8dJF/qOVxyVuIQQWLYEt4REsGyxWsPHNfexJBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
	b=Y12VkDHb0loB+zM2hRcTVcJIhA1m3Va7+ZXmytt0quSzD6N6tr5rdowpTVDLv11Xy/O3
	 EqGNWDgvAvek8+ZooiOVvQXKJf4KuhP/1M8iTBYohS9a2PM6G2LhnO86ARUltMFh1/ZZe
	 xwjx09B/qMFEMhQ4JSSj/OAZ6g68R1RWQvdh5eJASUfExh+5dVtwNOvp7p0IbSRnpsAiU
	 nMaM/X6uXZL/RaYMNTwxxg44aRGE6KtKlqVtXtmqXyQIUU57TLTZ+cZmesih9dQB2rOYu
	 Lzef9N8A9NFW+k2X+h+pg0yD+MKSHaAZeRmS2MnM9f/6FgcpSh/ApjZjibfDyVAZ0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966B3606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966B3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTtcm97o
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1577650866b.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795996589; x=1796601389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=WTtcm97otgyjhuOPOY6n4jONAC3R2Gp4RvRVtcX3bQK8XlBgifeAY4gCyObz2zWkz8
         XQxQQuuGSeUTEVzaTs7d3gBSI7MQGsbLtHETcfBGUmQjxuXUbgfRN3WusyZjvnDc3KSf
         huSzFuOMdqGgpszYZxpt6x5U9BOsisW6ncnpyBDJzXXI2LsNyT3Fx2o8G4KeORsT6HIL
         Wn3Fw8zpdMNRlAsO85xdEEYQg5SX44RrLAf7jDARYFz8XFvqHQQXFWGxsn+AOIJM4LO3
         6pYowa3cBrrL4Ebo3dSchROZWJSq3uVvz55bQ9oSL9NxZMz33+PdURi+vPN62BYYhb4B
         l91Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996589; x=1796601389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QBIE175A/RDFGP0Yr3VVsfhZOS1Fs9ztV7cW3J1TM+o=;
        b=fiL26TU2Cw3xOTHtQZukYGidIynnWJ/NZsgZSTHJmj11D6zd+3ONWx6dVO9urWiQAC
         7Ce105M66+6+LkvIe5Bx7BFH0TJwfe3cviMyIu7eo5IlMrNSmhTb9Np1O/gbmeEdcNUt
         ga21dxkLyGlYlgo9Rj+Q8vw7cB5ak7UURL3aaJNUGIfZRUU1nFMfPp6EjlB4ucgGup2/
         BbWe21mof8fCwoVsGme9NJWwirsTPSPK2UQT/W1AO5sBJwQoYqwtmrR1i87XlHbl1hTz
         TcguJkvj5o++Rme3+rOP3iiwGtt0f4rgJo893EaF5F/DfQGvhIE2q3cHumclNJpI8x9/
         zuzg==
X-Forwarded-Encrypted: i=1; AL+hErF95FRiuyToe9x8TtcWEKI8l4kIDwRFEneSD5ASDinji5aEOJk06HejhC3jjZQ7LUqcYJb6CIjDtvK3gvZP@vger.kernel.org
X-Gm-Message-State: APuU4Z+c6pYcRJ0I+x7BHbJ5GC8Hvs9zd93MEod4bQWq4U2ubGx1kckg
	qk+oZ75TZVwtxNs338/KQkySxbKzVjN5rARVduWoc2F+d7zIxaj9ROV8H2H4fUly+g==
X-Gm-Gg: AZFdTZcXivMysp5txRWpj6rusMqBTVf1QjKUxpes4mWt6qi0hRNvcuit0uXiLK+yjxA
	C9M3d8Sd5CyBbHqPm+ya4njozKy18+RMHzVwbnVVfMH8VfiTnqljncseWO2twNtcHdWOGxNta93
	iM32ZFU98DNeBxBorw5UECoSzLr8AsxlN6LbinfhCatCHrzejufDXkn2blqogpL5+83Ax1nXQVU
	xMrV0nDrgfF+mZ9hBtvPUyIwl7LgKWlhcSrPP1bYGrzGnewg7VALyyiGMywBi7SxuJE2ytypgOB
	oDqC0glZkJCPyYNz4ZZTKwU1owlXPUt4CMN1IU8C/+XGYgTpykOEwCXSJlgCF2/ltQ9mDX7Ga/+
	bAZrhsDLyLOGWlDjTEfqHCYPNXB1UE1H4lmY1uG38KGm8L/HnnUQtCY8iZ+MMGQRiaHdogHgf73
	UgYCGy5d3u7mM+vgIvKK1SKJhRNwpE+RywpERRmBLR3fBXXlOAyn2Qo4h4oxp9kCNwzfABMq6B0
	bAWL/nEgOAj2oG4XSDDEwRlHFKZCKz2LYhemNZR1oatB+imhhfy7rn/bK8jRhcs3wZjIbK0p35g
	um5BX+l74XmNaBoQrRkMVmr3GcKI4KUk1NkF8DZd/flkNCv40aDIAyVhWq3axHkzQLU5VHQcW19
	cB2cgNgU8ZodapFzBbQNDFeGUOOVPoD8t2b0W3bqqsEaAakh4/NlnrZTn00yRsjz69paq6+jKx2
	PkH8OeL3TPeQ/Lh75jZukatfHAre5RN9yxSpeKL8hLcgjXvHQD6ALplAV7h6Fgoqe0xoU+lnMMD
	TdvVfc1Fc+v5x/QbMdPmOs/3XOtGFgnTT5no4rMwMYrAWcgoLxlmMODYD6ydsX6B8VDsS78i0Si
	X8G/L2syv/p1
X-Received: by 2002:a17:906:d553:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c513a3ab1b7mr2392607466b.3.1795996588949;
        Sun, 29 Nov 2026 15:56:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513a8678cdsm1076983966b.0.2026.11.29.15.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:56:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT] clk: qcom: gcc-ipq5018: assert SYS, RX and TX with the UNIPHY soft reset
Date: Mon, 30 Nov 2026 00:56:26 +0100
Message-ID: <20261129235626.184587-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: George Moussalem <george.moussalem@outlook.com>

GCC_UNIPHY_SOFT_RESET is mapped to bit 0 of 0x56104, which is the bit
of GCC_UNIPHY_AHB_ARES. A consumer that asserts the soft reset of the
UNIPHY therefore resets its AHB interface and leaves the SYS, RX and TX
resets alone.

The soft reset is the combination of SYS (bit 1), RX (bit 4) and TX
(bit 5), the same bits that GCC_UNIPHY1_SOFT_RESET uses on IPQ8074 and
IPQ6018 for the UNIPHY at this register offset. Set that bitmask.

Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
[julius: reworded the commit message, used GENMASK() as gcc-ipq8074 does]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    RFT: a run on an IPQ5018 board whose UNIPHY consumer asserts
    GCC_UNIPHY_SOFT_RESET is welcome. OpenWrt's qualcommax target carries
    this change as a local patch (from George), and its IPQ5018 UNIPHY PCS
    node references this reset; I came across it while moving that target
    to 7.4.
    
    qcom_reset_set_assert() uses .bitmask when it is set and BIT(.bit)
    otherwise, so the entry as it is today toggles bit 0 only, the same bit
    as GCC_UNIPHY_AHB_ARES two lines above.
    
    I used Claude (Anthropic) to help write these patches.

 drivers/clk/qcom/gcc-ipq5018.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
index 37ccdc44a8..d081c4d8b4 100644
--- a/drivers/clk/qcom/gcc-ipq5018.c
+++ b/drivers/clk/qcom/gcc-ipq5018.c
@@ -3653,7 +3653,7 @@ static const struct qcom_reset_map gcc_ipq5018_resets[] = {
 	[GCC_UNIPHY_SYS_ARES] = { 0x56104, 1 },
 	[GCC_UNIPHY_RX_ARES] = { 0x56104, 4 },
 	[GCC_UNIPHY_TX_ARES] = { 0x56104, 5 },
-	[GCC_UNIPHY_SOFT_RESET] = {0x56104, 0 },
+	[GCC_UNIPHY_SOFT_RESET] = { .reg = 0x56104, .bitmask = GENMASK(5, 4) | BIT(1) },
 	[GCC_USB0_BCR] = { 0x3e070, 0 },
 	[GCC_USB0_PHY_BCR] = { 0x3e034, 0 },
 	[GCC_WCSS_BCR] = { 0x18000, 0 },

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
-- 
2.53.0

