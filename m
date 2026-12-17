Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479794;
	b=o5ioRcoVDgglQyrqXRzumwj9SZi/tg4rCkXQsodadEsVt+J2jvu5g2SRrObA5mPkIx/J
	 NgZReu85QydRBTto7a1xgmg41iNfiNjkH1ccDboFdvWWeFvMakdW9UiJvfNqgofuVgdYn
	 eBJaQ8C15RR1K0yreuoDSSnW0NgDo0V8VPBnz4jX986u+rU0bYGaYiibESepClsjoSneS
	 4yEU9uD3r1jF2RDLcXhxLZ9nYtW0IyK/eB8Yl2CDPygNFBGUMs0I6Yf4Gw2HVPnDS/sJ5
	 lkIb4bQO7ZOjWckBS091zXThpEjsMTQ070Lt46qwrAep56UXC2lwphS3C7JMgZ9O97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
	b=TS+M06CThlNo7327THv5NHcwvXxrVnaJPa7qQbPd1rdMCdp2CFmqRsdqiaaWB22d7k+d
	 fcrUy9/vTfHu6lm67kBryCn8EBqT68g48v2LTj+LbmkxlS8W3VsfW77QLYDxp5gi1dzsH
	 SoYM7N/vXsi7gfwC1EZKK7jlfWCI7bAU+fDqwS861udOgurYQy+E3Ht84rxwe2ywDrFQQ
	 rGV6j0pVWUeT87375r8NDEOmQF7DT6iawqnRQIYvBdpJ22wE7vJgjtTOCMWivaHka5n5b
	 IuD7aTag9HpXjH31a9/k7tWfh5sgvGlOHLrG6rv8lczL2dSgdLDMMvFb6Jlv8CmxC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Buu9nNVl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061C606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F061C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Buu9nNVl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b1Ks2231272
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=; b=ORrHk2xcXx/o9Ak3
	rvCUUiRkXQs2dUbOI6ibCeJFEdSt3nVvMjaYa5CusZyRQ5BtvsvqzMJ2bq6Ye8V1
	zzQURlGcAc636ECyobV/yqJCdxDLvUqbfGJN8h7rBGFJdyxg/thqZkbloHqi/0PO
	86RdhSW2XJYRKj9WYCoIXT4K0Y29k33ly7HwQqAzNdJM/xLbdJwjRGBP499IokZE
	4OJ2FE8vR0fqT7XIdkHIqsPsLSwBUlxK7vS1KHy3uHpg0SN9W9HFJM4PWw/S2l6n
	aYkSA/L7d0YTjHhJPs3phjb9j6cGQzCBj7GisG0TWPkDrv7DycN6WJFIAiG3x+Zs
	cDCf7A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsuuqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso315746a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479792; x=1798084592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=Buu9nNVl3G6a7+NgxtFrzkLuYRJADVMXhiH5j3ockqHL5kx1/cxYMKe+Huka0bOfU0
         o6vgkuoa9uMztLRpsKF7SVXiINz8Ae+6QresFbg/whqu1Iq1+a1zVlbMINW7mYFfyO1e
         y782Ha3IE1F0kTPOxnkjyfoD38uiXtlofy+4N56NLrf/SSRaZCD9yzSKO9IJq6dYyDhg
         f0xv7dm5XOn+aY/JpcJuIFojGS78IgPKYXfskjVdyOOBjnOxutQLFjqQUwt155045ZIk
         US6c9cHbuc0PSKSQ/iNHkT6bsmAomLNoPRXRgok26am/oC7HerH6dlPmQ3b3vzulhOBl
         8vXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479792; x=1798084592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=JxMYZOtEn0RYy5JMP1DSMoQH8fhK0J7apColwXe7ZqC8EbpYAgFO7TjsOg/GKNjXpZ
         hWXVKXCZYyl15CP6qctarHRPgMtxf9MZOw/L8QELaNzBEEoJ0SxtoGXutP80qB4bPa+K
         39gbtGEd5+mdcR/Ul1tImyZFQ8VWs+8i+1ZYtfdbUw3dgWQpbzklAuphE5DSfUXOISAn
         Qhl1JdIGTRlI/8KDWSs6Y/4apKfEwDbmFLsem7WGq02xtRk6/6YoNqg3uXp1g2ImdNNV
         Kf/J7K41bE5Lh53yVnitufQ50abW8vyek6yinf/kc2iYZBdYP5RLjiL0Eu6KsUaN7Xpf
         abOA==
X-Forwarded-Encrypted: i=1; AL+hErELiBWnQSA0M3H9pNPQaIo5kGFLsSBvlldrhZHQzmjTiUFH6H5jrjQ5Vu8p7AhbhvHPCeEWK4bHSiuIxyjv@vger.kernel.org
X-Gm-Message-State: AB4q+uFYO4sBDQfMJ7VQMcQXFpZ2/b25MnZ3/ym0tjbpexJ49opqmr1T
	mMpvoY8nPJSFiXY6TU7yF4bwcLKTELJIAOjQx0hQlajgs4yDX3zYvkXrnKNz1BmhVqzXu1sPjd0
	iY2Z4AmjL6tkGOLt44zSh6UxsZBdfol9mGppD9XgPTUyxXkqCzJnSTIAZe+eGWkmgwFCP
X-Gm-Gg: AZFdTZfrc8rajPzAd8phuZItNetuxWymnA6f+bKGcdW735C/hXZoDL9cnP+lnbUr/ly
	DDUywX0n/WIoPwbCO5sJhpXfjobPHe52uTXpct68snDU+JIU30TpkPXhy1Gg2tuSASe8bpi38Bh
	vC5SRRur38tD4yseuVZNU61Wkvp3stxuO/K7lM+v7xTkPiiaBROOl0FqG+IWwqQgU8U8d6QutzZ
	yKgLwwFD1ru4ghZn1iH/Okllv3l5Yomzadw+2bJeO4VsG+ETurM8rCqPbc6QWUAN+Xmye7CFT/k
	MPhNxcFpF4cgsxecurG1iucQOpWHUBySLQhifQ6aSfliDNM7tYjWnqzrdkfQC2O2fuijMEEzw0d
	EcznikMslLvaaPwjiFiu4FCQaVZMaiNo2w5SEMjTzHkbKZMeZcbEEb1fewHc8d0uDRmiBpiPEw5
	66QK8Nx+pq
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559686a91.30.1797479792521;
        Wed, 16 Dec 2026 19:56:32 -0800 (PST)
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559653a91.30.1797479791957;
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:04 +0530
Subject: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b235d71 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=3WfFsWv6bJVX0_G1rO8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 8Keu9qKSLDaPPsvVSGQ6fU6IEV0EVW-w
X-Proofpoint-ORIG-GUID: 8Keu9qKSLDaPPsvVSGQ6fU6IEV0EVW-w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXwn7njax89ijL
 jM+jCO0zVTO/hIrnDeuozZZVzRXkD/a0vMHk/g6IxvWUPY0jJOl0KRJiaPzon0ialD9CwqHlA8Z
 1KF0OCDgWZLyQhDGFXyf8q5B+nNjWX9Eh8oCndr1ZsRtLJOXXWxK67ronIN1Ps3lX+FslmQaI0k
 deDVEod2jk7RZdX7K0WBnYKRjctFSAWHbA2cvQ7qAazBIBhJEbkW65oDqsFglj+7GfhY3tZmFrS
 D+gAwkS1uKWAoz4u09qhSgAQ9Sca+3y/fFMNh8cJNPR6r3/nSEc4dV0zgtiiN4zhaz5Ti7+V/pS
 xaqRaGZXATnoQJCq7JuZ/NBS3X12gvLKbAPizg5pvjqRpG7U6qPY4PVWCmzqq5/by5m7959AdKm
 tRTIquBm9VTGhU7NLOzeQU73ZvTlSv4x72jjXHtIcA9d0B7DPIz3XsvpnzhlZPqPIA5+XDg1hvz
 ATbtPdexwjBjRNaV0JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX/jOOucsnkd7t
 83WeUT4FPG1rE5x+tUN05hPzFQupWrU0kO/q6eKZfFRchjBHh9JmOHq7RO/YajjaYS5JGMVbRKW
 pLj6KqHLY3Nw+Tuh+czfMlzsD+Bz45o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
register layout, clocks, resets and power domain.

Rather than add a standalone driver that duplicates all of the identical
clock structures, extend the Nord DPRX driver to also drive the
"qcom,seca-dprxcc0" compatible by adding it to the match table.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        | 5 +++--
 drivers/clk/qcom/dprxcc0-nord.c | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index d076d28c10a5b8ec410cbacda984ce2fc88371b0..8f1b4cd79530852e40f68d9b787efa88ad1ef055 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -282,11 +282,12 @@ config CLK_NORD_DPRXCC
 	tristate "Nord DPRX Clock Controller"
 	depends on ARM64 || COMPILE_TEST
 	select CLK_NORD_GCC
+	select CLK_SECA_GCC
 	default m if ARCH_QCOM
 	help
 	  Support for the Display Port Receiver (DPRX) clock controller on
-	  Nord devices. The DPRX clock controller provides clocks for the
-	  DPRX core, audio, AHB and video memory paths.
+	  Nord and Seca devices. The DPRX clock controller provides clocks
+	  for the DPRX core, audio, AHB and video memory paths.
 	  Say Y if you want to support DPRX functionality.
 
 config CLK_NORD_GCC
diff --git a/drivers/clk/qcom/dprxcc0-nord.c b/drivers/clk/qcom/dprxcc0-nord.c
index 456666834a4f41eb9b6eaa99f57023b9a3567549..da2c5029bdfce42ebc4bb79b81be0c7bcd140d77 100644
--- a/drivers/clk/qcom/dprxcc0-nord.c
+++ b/drivers/clk/qcom/dprxcc0-nord.c
@@ -418,6 +418,7 @@ static const struct qcom_cc_desc dprx_cc_0_nord_desc = {
 
 static const struct of_device_id dprx_cc_0_nord_match_table[] = {
 	{ .compatible = "qcom,nord-dprxcc0" },
+	{ .compatible = "qcom,seca-dprxcc0" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dprx_cc_0_nord_match_table);

-- 
2.34.1

