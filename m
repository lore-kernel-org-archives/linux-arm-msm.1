Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975012;
	b=wxolHMpVItUnCysSsONDwtPJU3bW57Ub2uOyIWLFDpEW5Mb0IHkTB1fJ9Un1Cs+6wuYl
	 raicHyP/9bEoUZmhZZR4k1W+dtfTWoRl3z3cFICnh4OLMf/KPYtvwuszZiXH/Wr6jTRsf
	 v5lTZPm+Z3POTc/QaifWTR7JmR9a80vdTK+k03FOUfXblr32dXvtORHBHPFLcGnL4D3rh
	 bKth51oqSeJ0jnTP2lhfSl0hGzxYqUQkmXhWusvljE7/Mq6vmeElZvvYl/RjK62THnXVp
	 R8gxluUbCLFoVsOjQ48WIhxtN903ULrjFYkKo3zxs6DAefq3JCwFejm2IDK1cNoU+Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
	b=kspwz8E03o4ziR1L8E/24pY8zGVFbunYEWg6gt8juLtBgMyBrKSP7KizTgGq4xTIVnoQ
	 YOGRRXzK7MJpgPE4G58kF5qH10W4aiEdCAsBZXejn93Jy0xpAxKVufaR6y71Qmbb2SfDL
	 Q4ujGc7wc7DRbycU2DmiWxsprOlGY3gDSI+BjDPbtw0J8u0qbF9M60YAtR94/y5cfAeXR
	 LYUZG0eCzdvN+UvfWyrpQjj9WXmuifUk7lK3fs4Y63YBjvpM7GOZIIYqHXTcH9yOZmYo4
	 wQmrAovH0sjh3CqUogFCoclNDrm08fzavGRlmBv2+n5TTvoKztfSaqvbMeP/xyycosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="F2hyFA/R";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56592606A681
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56592606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F2hyFA/R
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso1079336a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797975011; x=1798579811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=F2hyFA/R64VrGl5yS/dGUz4KxQaSYRIvIo6SKeMLJdDI3/mX4HuLNdRLR8FErsZWea
         WjwzRceEYFFiCkE6/NhMdQlTRet69zkyuLbDI3YWHfvnGkUD5M5ybIjgjDqyWNtJlmiI
         LwVSbZrCSaoqmNGlRbZQoclZdmREYTki3GxAKf3KdbRZUe714NOoZcXoAKxO5HucTyZv
         3dcF6O9SKBJHMQ14kN6DT4BJqAgXa0/M/8Dd2DAFmOH0x/tav8uKVu/QncePHMCLMQ7s
         CEz7CHP+9bpYDJEXM0/4hzkV08NfWUA7fu0EiiC+eMY4+iUzX1cOX3FNA0+y6o6cJzvP
         OViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975011; x=1798579811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Pr7QCqlirmvfdpI7hyBjPTch9ToVxRDlhzsSYiyfo8=;
        b=qQLI2q7c2+f/xokx5ydBBvEs0FIx7owjXnTgsxzp9t4jBf406GFr2oLNIzIlu/Llr5
         l92pHFHoRAlQmpuSA8kAyJi0/Im9/0rzgVTCKDP22Uxk86H2MQ+svkKVySCmjlKb62Hj
         csreNrDl69oe3UeF3DTIwNCwg+/3L4yWuRfDxxPIMktcWeyvuco33zDG/2bHxXZUyup6
         xh+K6EersGIJUjNgdXEGVU/etviIfxAR6pjGVTsv6ygN5woEP6fDp/qLcTR5xqjRHGuV
         jt6yMGj5OwbZXQWl0bzsMiVBQLhmDBigakYUT6KR+4fGB8LqJ8o7vupEe0D0Up4Xczss
         KGNA==
X-Forwarded-Encrypted: i=1; AL+hErFU5exxtuwWK0KwsMoFgCPxa3eRH9pnDGso3a0+pFuxeKBgBojW7xSb89xHtmRtFsoqiJMwaEVqOMfvwkvT@vger.kernel.org
X-Gm-Message-State: AB4q+uGyHv8pF38zk4BL8lzgliKFZLpyIAbAm8YcvrJ3HXaz2Ug+YjfL
	0GXGWR13HqlhVWCrEe5SH/fVZVA+nSOMXCDsWpXKa6iXG/7N17jaN/3//wzf4Xz4Gw==
X-Gm-Gg: AZFdTZc3GV4HamsimkMjudw3hf6SDs74djS8j9ncOOFpvyDbxiIDptXg12XOHOkZtHd
	imv1WugXlzifLR57JOfDsqBc2DFG2mNV/A34NhSVXwpngZGoyrRm37X9Om9PHh95oUBjwc8Q/tn
	aIWgwVeRSHc1RBdQQunI/3zyRj/+wGQbtOP2Cidrm2c2ERw/2amNqgawAR+iZkQBceQcJfuG1Lc
	gAFsRdc+t5xt2iRbNsPjupz6MCuhfz8QtT5RFXD56CT1M4mwqx2vSALGFY9osBHMhLQeA9VhiDg
	Y31rJZi1HBI4CBS4QcUwSoSVv7CqVany6eae20hGdwa0nOn4khIUCmPWk/M7JDLBDTQroSI2jWR
	m30h/6aslg0ite9FBIG3k9ByuVoW9DopokgSsXhHRLv3qRPZY40/RE50EhfJTikpTcUpKGBJwME
	gdCHuqQ1ynl0NQl4isP2kZwJdvLys5E6dAMQjRMTJV9OiGvq1MyDV88l34CRvblaVLR/ivlE1lM
	J6uRbkak0dmxKy87k+1Q9c9XtXOw1XRPREB5frcyL+pWBd/IJhYARmH1D5c3VvXN5aPyo998K/j
	cs3tu74gQ/9Gs/9bNnSmrAGOZ3PfKQhOfpH+OhEJ+DG5zEIlx0GFjm6hSXfWH3x8H99sApaV2Lv
	0qwfYoGYvUK5zP9GZJHodwu8EDEf9eTaGKSqZ+STvs9cYamwvT0/xijju13d6Tt4m0Hyv0ldq1X
	BOBCIymNNNVDg+3ffEpqY2BY6JJYL+YPvnbfU2Q+LVSFcDOmSj/VvAFaHnEbsYwo/rVuwk2yiOs
	7eom1j/K0GRobOoc0oyMOEPUzcFQhCubzy1AFFgFReZWZTn4rxrdgJoBkasFzBmldj2KxWzyL2g
	7dxDUzJa1gLj8YMkwP7qgoYmKAv+BEpdc1OGqL2xqPMiOYpKwGvc
X-Received: by 2002:a05:6402:4510:b0:6d0:e82f:de05 with SMTP id 4fb4d7f45d1cf-6d2ff5e4d76mr1932315a12.9.1797975010802;
        Tue, 22 Dec 2026 13:30:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm2202864a12.26.2026.12.22.13.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:30:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Taniya Das <taniya.das@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: ipq8074: Pass the USB3 PHY PIPE clocks to GCC
Date: Tue, 22 Dec 2026 22:30:01 +0100
Message-ID: <20261222213001.1600696-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222213001.1600696-1-julius@bairaktaris.de>
References: <20261222213001.1600696-1-julius@bairaktaris.de>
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

GCC finds the PIPE clocks of the two USB3 PHYs by their global names.
Pass them as inputs instead, like those of the PCIe PHYs.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc15a7..ca8f802aa3130 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -390,13 +390,17 @@ gcc: clock-controller@1800000 {
 				 <&pcie_qmp0>,
 				 <&pcie_qmp1>,
 				 <&cmn_pll IPQ8074_BIAS_PLL_CC_CLK>,
-				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>;
+				 <&cmn_pll IPQ8074_BIAS_PLL_NSS_NOC_CLK>,
+				 <&ssphy_0>,
+				 <&ssphy_1>;
 			clock-names = "xo",
 				      "sleep_clk",
 				      "pcie0_pipe",
 				      "pcie1_pipe",
 				      "bias_pll_cc",
-				      "bias_pll_nss_noc";
+				      "bias_pll_nss_noc",
+				      "usb0_pipe",
+				      "usb1_pipe";
 			#clock-cells = <1>;
 			#power-domain-cells = <1>;
 			#reset-cells = <1>;
-- 
2.53.0

