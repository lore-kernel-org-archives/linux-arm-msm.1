Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795991394;
	b=jTLI/P61zvHVWuKV+IUpBTZVZVur+/TDKbgbtFs+a85QRF7UbmoN4k9WLxXLuiosXZSV
	 L0AfDGySmSYSJSPxMMI0xi1uHjvAZu/KLz8iW3JOEojxyIR67/bAFFbZ3YkUL/tN4dQxE
	 ys/V3f8DN7nWddW1ohLrzMlw+oNpb2jqYFblvFUxTF62ckcLd9apDR7dTTkqG3cAa5EMS
	 bdKQ48iiVTJ3zq2OkvHtmAMzIMhpA9idcRAqd9/OaEztg3M+OdxgxJPS4cJhuwfbFp/aL
	 j46d6v3B5+g+ctQLZoyifvZmawoNW6+5wGI9abUQ1bBxGAOfgbeWkaJLmY9rfSuK1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
	b=hsdTTxNcJBXpRChCdGr5r7izsQFlpevHAOvzI7uzUiVWadbvC7UXnjk4e2ifgH8upM3z
	 woByDeV3Y3IYzIyafYaVIDwP9h18PgHV5sOS3kyKeAIZn9FZZ1im87/9yxhd1oytQcydA
	 FXkw1seCSeCwJDRpekoPsnrIgY3IsSNgXZXjtrC+2K7JbFs55i43vVtRyQbtQdEI6xstU
	 X/xzR2UC+bldzlU6vOtXureKUX2PSOy0A+3ikFI1ROam0zEhOu05USCSMUm+SlDJVLe//
	 gogF2h5bvYvD9C+YNW+ohqVmb/e4M2XoGMrZ7J2quOthyZyKajB77NMxaFVjHqbQXdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Je5/7ZUz";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA86606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA86606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Je5/7ZUz
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c511c0e2826so1128281366b.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795991393; x=1796596193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
        b=Je5/7ZUzQXXp0jkRuX0QEsmn2P97zCDFmd+Ic2unhElB0Gh+eu5xIWNTSPEQALsHJq
         m1azDKSDzzR7GCbWwxo8ijGMCGiBr05R/MVbeWyB1bI46DagNONyvQ86OmGdlsl0clg7
         R+NYxxqxL4GOUx43eNNjTQuPLwjvWL66tT+OrkFY3PX7NfjMn1V70APXzA6BVbYS2YUS
         RBi51P3ZbNMTw/79LCujPAcOYCAYj8GS3/6SZoR2c28dVLh2RpBGr/mrNDPL+lExOCnD
         eV4bnmArBZLYEX27oPY4ySjNumRnTGni3pPj7o65XhMda4Wo6/dkoNcDZoT0aZqEFYQA
         MU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991393; x=1796596193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u0xfh+GvomeXYz/ZPJIG5wXmU9pca48htxbx++zu1P0=;
        b=yG/PZoSPk6LApdCCgnyMHx1QC3KuakP3TB8RN65Ab6HFig4kyYv78GwpwiWurJUi48
         l/fvnlkOf0B7MqxJAs9PPtueyTl5M7Mcl4+GtLeRlWyQpQiq2TnXvXZsmIxQO5FuPHiT
         LJLZsco0mSWxHLoZ/LIFdGH3roi5Uio0SRqx2p5ylgPTHD6uHODraZeZayObDl3gGt2f
         ZFMqw8GOOkarnwHy31gHcvk4q9mTW+zBGQLW6GiAig77x7hU2grhYGOr5K3Kp1szz3ul
         oC/AdIumTSx9l7Moh2xFxNwhlsNHF3PkoABUG6pKww/qACnpSAUVeBO7kbqhB49MIm4E
         x4Zw==
X-Forwarded-Encrypted: i=1; AL+hErGTv4kgGXJxXy7n/8Ekz+Brm31/DlkhzcczAWRB3H2qSPv6DbHJ1tjAsWormxUA5ykYFz0iZMJRMQFZ0yqB@vger.kernel.org
X-Gm-Message-State: APuU4Z+aRATaoa7S8nKXmmB2hsfSYM5U8u3zAJ2Qo9PfuyLdTOSpsATb
	CHfZrlx3xZtawAurTjx7zks1CEUJsT52M/TA8mNZT8HE9jiSfrGNgvbeH25OL7oankTK5haG62f
	s8dZmi+Qb
X-Gm-Gg: AZFdTZfbYxLvMjaZHhlxPOA77QfC/vgVawexqGO2nBAuaKoa4jbIaFvk+oH9Jos6dXZ
	Wtdd6bYP8cRFBimbrXwMbqtn/zbLINpnmygkPAfjvSJR2r3GG/QHrIp9xeQ7krSoJSYzvSeaBAC
	KpW54255NxBbgCb9sTmKw2cn0oufZ9qoaNeH6JQ1e7DfxbUxmdxB6G0F/N4PVe+GROeZE5cK6ct
	IWBDdCsHa/NARxZQtwLLKL/dohfcL+6s6+MryxUQSzmdmLeUOzrwAZS5L+/2DgSDOCFnhV8l2xx
	sw+7EsE+INwrbO57gMdq5ghWqD9YCdgGhegfLyBzqSGrQIo8EYI0Niinst2tnrKr+fvV53Dzfgv
	JlQEr5LySuM6GRVUA1nU8sDUP0gyJkv9dlrUkignxNQsCZJNDtlWvQn9KRgQJ9KCb3J136fyphC
	2zQQ8xQcAwegiy/PKZyNyLso0czD6PHwQAlfCPhGlzdW9lf60P6ThFmV+gzaFdZBcqa7CyhNvx0
	ENlE4mNnYmHHeQbMULng8jUzTQnajE/RYGJFjfyT/FHaNx7PTjVoUbSrf0YkLViRNQijNvcp4bi
	nRJCgLA6h2LttvgdlgKgXZnWuNIMFfGCZFdPiyLPz9Q8rEz/rY1hK6TbzV5/DUIpmlrlNVvfwYv
	EJUI90DP8uP1vIePDfmCsglRrKQAk1tusEUKE2P7mkk/q1Dw9RIhfoi7tEINsxhb1kwGm9bW8P/
	+k8/eUGM2CJmcVVYOyQWticvbp4KQGqTBik4AKaYmo5s3ag71RRR0bhFsIdmIEt0/Jf7MR3jr3D
	KvZ6tzhuTMk1jB2IX1R0l+1KGhQHVzJYFzUHciSN0rQ8HPKTd++BqsR+TR0IxyODLRbiXanm50c
	wGsAtIaV5ngDc8EXMPkLXnNMjN7nVL9Qaw==
X-Received: by 2002:a17:907:9693:b0:c4c:ddd1:d006 with SMTP id a640c23a62f3a-c513ab47f40mr2290103966b.38.1795991392620;
        Sun, 29 Nov 2026 14:29:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc679bsm1100463766b.63.2026.11.29.14.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:29:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
	George Moussalem <george.moussalem@outlook.com>,
	Ziyang Huang <hzyitc@outlook.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT] clk: qcom: gcc-ipq5018: pick the GMAC1 125 MHz config by the UNIPHY rate
Date: Sun, 29 Nov 2026 23:29:51 +0100
Message-ID: <20261129222951.2110053-1-julius@bairaktaris.de>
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

The GMAC1 RX and TX frequency tables list 125 MHz twice: UNIPHY / 2.5
for a UNIPHY at 312.5 MHz (2500BASE-X) and UNIPHY / 1 for a UNIPHY at
125 MHz (SGMII). With a plain freq_tbl and clk_rcg2_ops,
qcom_find_freq() returns the first entry whose rate is not below the
request, so the second entry is never used: at 1000 Mbps in SGMII the
RCG divides the 125 MHz UNIPHY clock by 2.5 and gives the MAC 50 MHz.

Describe both configs under one 125 MHz entry of a freq_multi_tbl and
switch the two RCGs to clk_rcg2_fm_ops, as gcc-ipq8074 does for its
port 5 and port 6 clocks. __clk_rcg2_select_conf() then takes the
config whose output from the parent's current rate equals the request,
which is UNIPHY / 1 in SGMII and UNIPHY / 2.5 in 2500BASE-X.

Fixes: e3fdbef1bab8 ("clk: qcom: Add Global Clock controller (GCC) driver for IPQ5018")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    RFT: a run on an IPQ5018 board with GMAC1 in SGMII or 2500BASE-X is
    welcome. George and Ziyang are in Cc for the OpenWrt patch that
    comments out the UNIPHY / 2.5 entries of both tables for the same
    reason; with this change that patch is no longer needed and 1 Gbps on
    a 2500BASE-X link keeps its config.
    
    The selection was run in a userspace harness that compiles
    qcom_find_freq(), qcom_find_freq_multi(), calc_rate() and
    __clk_rcg2_select_conf() with the GMAC1 RX table of this driver:
    
      before (freq_tbl, clk_rcg2_ops)
        SGMII 1G         uniphy 125 MHz,   request 125 MHz   -> / 2.5 = 50 MHz
        2500BASE-X 2.5G  uniphy 312.5 MHz, request 312.5 MHz -> / 1 = 312.5 MHz
        2500BASE-X 1G    uniphy 312.5 MHz, request 125 MHz   -> / 2.5 = 125 MHz
      after (freq_multi_tbl, clk_rcg2_fm_ops)
        SGMII 1G         uniphy 125 MHz,   request 125 MHz   -> / 1 = 125 MHz
        2500BASE-X 2.5G  uniphy 312.5 MHz, request 312.5 MHz -> / 1 = 312.5 MHz
        2500BASE-X 1G    uniphy 312.5 MHz, request 125 MHz   -> / 2.5 = 125 MHz
    
    I used Claude (Anthropic) to help write these patches.

 drivers/clk/qcom/gcc-ipq5018.c | 44 ++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/drivers/clk/qcom/gcc-ipq5018.c b/drivers/clk/qcom/gcc-ipq5018.c
index 37ccdc44a8..d749d940bf 100644
--- a/drivers/clk/qcom/gcc-ipq5018.c
+++ b/drivers/clk/qcom/gcc-ipq5018.c
@@ -682,13 +682,17 @@ static struct clk_regmap_div gmac0_tx_div_clk_src = {
 	},
 };
 
-static const struct freq_tbl ftbl_gmac1_rx_clk_src[] = {
-	F(2500000, P_UNIPHY_RX, 12.5, 0, 0),
-	F(24000000, P_XO, 1, 0, 0),
-	F(25000000, P_UNIPHY_RX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_RX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_RX, 1, 0, 0),
-	F(312500000, P_UNIPHY_RX, 1, 0, 0),
+static const struct freq_conf ftbl_gmac1_rx_clk_src_125[] = {
+	C(P_UNIPHY_RX, 2.5, 0, 0),
+	C(P_UNIPHY_RX, 1, 0, 0),
+};
+
+static const struct freq_multi_tbl ftbl_gmac1_rx_clk_src[] = {
+	FMS(2500000, P_UNIPHY_RX, 12.5, 0, 0),
+	FMS(24000000, P_XO, 1, 0, 0),
+	FMS(25000000, P_UNIPHY_RX, 2.5, 0, 0),
+	FM(125000000, ftbl_gmac1_rx_clk_src_125),
+	FMS(312500000, P_UNIPHY_RX, 1, 0, 0),
 	{ }
 };
 
@@ -696,12 +700,12 @@ static struct clk_rcg2 gmac1_rx_clk_src = {
 	.cmd_rcgr = 0x68030,
 	.parent_map = gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0_map,
 	.hid_width = 5,
-	.freq_tbl = ftbl_gmac1_rx_clk_src,
+	.freq_multi_tbl = ftbl_gmac1_rx_clk_src,
 	.clkr.hw.init = &(struct clk_init_data) {
 		.name = "gmac1_rx_clk_src",
 		.parent_data = gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0,
 		.num_parents = ARRAY_SIZE(gcc_xo_uniphy_gcc_rx_uniphy_gcc_tx_ubi32_pll_gpll0),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_fm_ops,
 	},
 };
 
@@ -722,13 +726,17 @@ static struct clk_regmap_div gmac1_rx_div_clk_src = {
 	},
 };
 
-static const struct freq_tbl ftbl_gmac1_tx_clk_src[] = {
-	F(2500000, P_UNIPHY_TX, 12.5, 0, 0),
-	F(24000000, P_XO, 1, 0, 0),
-	F(25000000, P_UNIPHY_TX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_TX, 2.5, 0, 0),
-	F(125000000, P_UNIPHY_TX, 1, 0, 0),
-	F(312500000, P_UNIPHY_TX, 1, 0, 0),
+static const struct freq_conf ftbl_gmac1_tx_clk_src_125[] = {
+	C(P_UNIPHY_TX, 2.5, 0, 0),
+	C(P_UNIPHY_TX, 1, 0, 0),
+};
+
+static const struct freq_multi_tbl ftbl_gmac1_tx_clk_src[] = {
+	FMS(2500000, P_UNIPHY_TX, 12.5, 0, 0),
+	FMS(24000000, P_XO, 1, 0, 0),
+	FMS(25000000, P_UNIPHY_TX, 2.5, 0, 0),
+	FM(125000000, ftbl_gmac1_tx_clk_src_125),
+	FMS(312500000, P_UNIPHY_TX, 1, 0, 0),
 	{ }
 };
 
@@ -736,12 +744,12 @@ static struct clk_rcg2 gmac1_tx_clk_src = {
 	.cmd_rcgr = 0x68038,
 	.parent_map = gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0_map,
 	.hid_width = 5,
-	.freq_tbl = ftbl_gmac1_tx_clk_src,
+	.freq_multi_tbl = ftbl_gmac1_tx_clk_src,
 	.clkr.hw.init = &(struct clk_init_data) {
 		.name = "gmac1_tx_clk_src",
 		.parent_data = gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0,
 		.num_parents = ARRAY_SIZE(gcc_xo_uniphy_gcc_tx_uniphy_gcc_rx_ubi32_pll_gpll0),
-		.ops = &clk_rcg2_ops,
+		.ops = &clk_rcg2_fm_ops,
 	},
 };
 

base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
-- 
2.53.0

