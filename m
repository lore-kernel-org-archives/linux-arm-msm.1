Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833712;
	b=Fx01/lWC4a8/y08nBSPk3xVJj/+cOYJy0WjvDWebP3f69vpN3PBpjleEQN+Onb/JUCTH
	 4VmAtYAR9jpowhO/bSUSCsnyYzTqFQOBGAARfv6FC8UcEVgkyA8OcYjv/8f7FQ/D9PAFr
	 E9ftCy3Q3I6N7ktdtkUXLQadrR4GmrO3aqoNddj2D2C9udNLOBvr8RxBVrLt5B6N3ZO/i
	 36mSDROAum/4wpFIx4VF8QmSC972fpfI018uJELJOv/gsjNOrHS++UqmsqIsQ0XHpcyc2
	 ZQwOap79JxZStwOa9eOAhpxL2EBIj8pUqD3N31CfO3JQ4Ty5xBPhH3fVsWFjbwZz9og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833712;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
	b=SLpfDOS/7ole/TCN5yhTnZj4exBQ4mVdo9ML3MIfqGvuX9lHVk/E+9QA/uLxH/0iBtpX
	 thd4Bngy0XOaRgJBC2oG26X40HDw2QW98vz0czob/3kb1yfDSfLTLHgzVE4RkqjdVi1u+
	 EkJRyDChyMoRwYjhGU5A8miRUTMFqLbHyPp1qWO2WaMtOy6P1gPUQ2rZlxbbQ20zmpF9K
	 q3QGQ5ergSQq8Dz2u+v8HPNWb6PJacDWKFXdLPHl/I2cUTZ5Gkm+LiMFKxreG2rXo2BNv
	 oWwnUdycduH7lCHGpeKby4jycfyODj9vbik1IqhfwyTRJM+oWlaJ16ywhaidPwgC1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B27606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B27606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VD0z+FYn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P5oyU2C4
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4avgp3666569
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UIQ56ppQbmujSjsVet1JFM
	T6BtlhbN1pztc7PVxbfSE=; b=VD0z+FYn/6P4n0TI1TgEz70tJTdVP0jTyBbFPv
	5T/DsMkSqT41PwOEiqBcSYwBPWD3cWPJ/293HjRPNyT3VnshCAFBxsQ5ItZivhKE
	p7ueFuf5Ocga1SHFmujL8t8fM9VKOhGZSmwPnOf5g8wc9v1vBbebCHCswjUE6LIP
	Ne6Zi+hzoE0wiIU4R8VogSjLl9I2yJQRFIJfPnVdUx2+XmxkvlODeq+THCrHAJGV
	CDCnjUTA/TlfdwxORXnBdGjITW94c4P8X6OvJql3YpFb/lS4+eHKah0BiC731yNL
	3eXZZxETtTaiwJlecbzixaaLluMz3cm8Z+lb/6NAIlspFwyg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nw8ef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:15:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso11577185ad.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833709; x=1798438509; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=P5oyU2C4nDpU8LcVRA5Ztqq8aOqAkvmdN2M45KEm23HlTNDJJzIEKENcq9Qa78ehTJ
         f42OvxMmFn0LKFBj70p09IV3CFNcI9PmtssoS0siydieWDH6dnkf8zlAcn7TiklOV8pn
         NETnpg+0ucKrMf+P7GS6y3/LyetY9NYQcoNg1wJAXdVTA1MXQXyIBtGSO1GDA7inNmbb
         /dQWOoq3WhshAfD6w8hNZzJy+UCsoxVIbLgKA2F/kalkt3hbZJLlNHNDNeFd1zibMeqk
         B16W07SlkTO7pK38LBmAstom10aXwhrefcrZo9OLxMvBxKy+iYHS/qlFrH7m4sitFvCe
         65dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833709; x=1798438509;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UIQ56ppQbmujSjsVet1JFMT6BtlhbN1pztc7PVxbfSE=;
        b=sLXRX/PgapUSXNbmg97vxs8RHTv4hY2DBy00yvLbd6WvfZGKsN7e6KmKA+tvY1EFUs
         evd4Tgr8S3iPwM+Y0i9o7fUNGFFtad0HHUGGdq7gMEhWeZkT8BGeMl9ETOrd8c2tZj3J
         /LwSpM9zCmzyNjZfkkuJwvtMy9f15btghzQxfyHwefTr80uZQjXdOo/uzibUJZ8TeSTz
         RfOIPkAx/VHIcvH9tnk4+ktP1J458pZPusDqoaNQD9HUb/6OVWsbMNWcwUqKcj1V2NdZ
         b6FMtWTheMj3vm5YcKZ8uiXkBzGLSfoNlsIS1zHWWKxQtBHTmc9GKDbzyLZcnVt15Txh
         IzuQ==
X-Forwarded-Encrypted: i=1; AL+hErGD5Rb2Jb8JRAP2oFKYgJ/7Z9zBrZWeec7Wv025t40+QIsqTbaxPPkKxg1Ga/GDT9MIdVGSpcBNISkGP+A+@vger.kernel.org
X-Gm-Message-State: AB4q+uFTlB0SMH5sDq2hHKeiQ+9UFOLh9D80ORaiVny9d/eIaaKvOX23
	uYyQ7xCPUGzzw/L3gWbwPLZi1AmuW3U3VocOv25+d72zHA1JiA/8LzqsA9r3oH5/tHJRtWWdol2
	K0ZX27IMWIHUZvQi8yCkvjA8J1xJVC84yrj+1rPS3SIg6Dhn6MeM3G313jNa/RjfaGK2l
X-Gm-Gg: AZFdTZdAI2A7XIXG9rzz5lVGeAahAfTmD/m1rXFH2/wX/8TrQs7E4HYC5PzOGRDS4HC
	aOhmwqsfRzkEFm8lipYXRUFsh9VROrN+cmKdnzmqlXJatn15YWvnrUyugLqH0ifzTCJe+sNnfTw
	DNNcB5hG0bdmiMYpUHa3OJQHOPtPJgNYaEZKW+a4XieNwILFVvAkHpxxzyjmsoMS1y0AXgifVwD
	UUaoBZ4OBXANRDvNooK9hvZ8xjbCSv3nD8Pf7ij15XK5wCTKtOwOwAaNkwnFbzmni2M11ua/I6W
	2Cln+Yitdg4f6OjUNt8GauGAYquDLcxJi9SkOg1NXmXh4CEcEo62uCgZh5BVWFNFyT0zUWNvjJC
	hkNEbguvfZ+eFc8ZRX5aMFQE2PVijs3Ei45QPgrxEV2W7M/dHG+Wn+b5tHW1PBPQrfhJg1Zh6ST
	yMSbQCK8lW
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529905ad.37.1797833708910;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
X-Received: by 2002:a17:902:ce0b:b0:2f0:4f8d:376d with SMTP id d9443c01a7336-2f58cffb89dmr46529545ad.37.1797833708418;
        Sun, 20 Dec 2026 22:15:08 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:15:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Subject: [PATCH v4 00/14] clk: qcom: Add PDM GP_MN fractional clock divider
 driver and DT support
Date: Mon, 21 Dec 2026 11:44:58 +0530
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOLDKGsC/3XN3wqDIBQG8FcZXs8wLbNd7T3GCPNPyTKbbrIRv
 fssBrtpcDjwfXB+ZwZBeaMCOB1m4FU0wbgxheJ4AKLnY6egkSkDjDDNUU5gW8BJ2kYMt6abGjv
 KJmJY14TUVAsquADpdPJKm9fGXq4p9yY8nH9vXyJe2y+I6T6YBkGtmSpawWRJq7MLIbs/+SCct
 VlaYHUj+Vk5Lv5YJFk1ky2mnFUlQjvWsiwfK8mXuQsBAAA=
X-Change-ID: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b28c3ee cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=kmYumeYFIKbBFPdrpAMA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: E9GaJNK2o2DQBXKeCJztfyxnbP0HKNfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX35sPD1eVFlhB
 RaV41KVb2rmu95OHdweLi2Ody0622D960/yGiGrq+fxfpiChIMo7r7gfD2RjACE3y95TO5BL/qJ
 IOnyoeRp0NrfbpGPAOtLHJ/62y5N7aPRs8la4KoZtnojEh62qt/3B1tD2N/ny+gx3Eyn0ETNCI1
 H8nZ73NCMfnQrtMX+0b9V8vuQmeJZjSWW7V0BI0TEhou+RnIGH7xmvduSMQnkHBJlKb5SVE1dOI
 Oa7LqSGfidL+BSsfEaJJTCh65xopM7SITt5Cd+m7QyrpESE/rCmOYScc6jYXCopu3wqHDlHQgeE
 TD6llng8+ReZMh2FosBdUYqjovpRS1t2a7XdmPj8BRwi37y8KgN5wjXRJnssj4Wzsx94rwgkF4o
 b8rnkWbvyx1MYF0Nihx3WHGgEtncLIHHoJBvLXMnSP6JYilsfRI3ngzKTkkeVzH+yq2ECgYpxJ3
 HqE60BcdXczK6Makx6g==
X-Proofpoint-ORIG-GUID: E9GaJNK2o2DQBXKeCJztfyxnbP0HKNfq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0QwKg12FNfMK
 oS72W5VmFDUpKKTitRm3Ezg1dwGLwaP/ON4utbfaiGjO7SREdOkRexqXC3tTtjeoY59j2VXdYgj
 yNPhJSSOaVGZiG6mw44WLnw613BXGe0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

The Peripheral Web PDM block on several Qualcomm SoCs contains a GP_MN
fractional divider that generates a clock output from the PDM XO4 clock.
The output can be routed to a dedicated GPIO pin for use as an external
reference clock.

This series adds the binding, a runtime PM-aware GP_MN divider driver,
and GCC and DT support for QCS615, QCS8300, SA8775P, SC7280, SM8750,
Shikra, Hawi, Kaanapali, Glymur, and Hamoa (X1E80100). DT assigns a
4.8 MHz PDM XO4 input through CCF. The GP_MN driver programs only the
fractional output ratio and duty cycle; it does not retune the input.
GP_MN controller nodes remain disabled until boards opt in to the output.

The required gp_mn TLMM pinmux support is already present in the
next-20261218 base, so the separate pinctrl series is no longer an
external dependency for this revision:

  https://lore.kernel.org/all/20261118-gp_mn_tlmm_support-v1-0-703f7badd194@oss.qualcomm.com/

Changes in v4:
- Remove the probe-time 19.2 MHz parent-rate override. Keep the DT
  assignment at 4.8 MHz and let GP_MN use that rate without setting
  CLK_SET_RATE_PARENT on the GP_MN clock. [#Abel Vesa, #Konrad Dybcio]
- Replace the runtime PM wrappers with PM_RUNTIME_ACQUIRE_IF_ENABLED(),
  use FIELD_PREP()/FIELD_GET(), and use the device name for the clock.
  Retain CLK_GET_RATE_NOCACHE so a later rate query retries register
  readback after a transient resume or read failure. [#Konrad Dybcio]
- Use two-bit PDM XO4 divider fields on Shikra and Talos (QCS615).
  [#Konrad Dybcio]
- Add bindings, GCC divider clocks and IDs, and GP_MN DT nodes for
  Hawi, Kaanapali, Glymur, and Hamoa (X1E80100).
- Rebase onto next-20261218, which already includes the pinmux support.
- Link to v3: https://lore.kernel.org/r/20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com

Changes in v3:
- Add configurable PDM XO4 divider clock, its public clock ID, and a
  GP_MN controller DT node for SM8750 and Shikra.
- Set the GP_MN assigned-clock-rate to 4.8 MHz (TCXO4 divided by 4) on
  all targets.
- Drop the per-SoC gp_mn pinmux patches; the gp_mn pin control function
  is now added by the separate pin control series linked above, which
  this series depends on.
- Rename the binding to qcom,sc7280-gp-mnd.yaml and its $id to match the
  fallback compatible. [#Krzysztof Kozlowski]
- Drop the redundant _clk suffix from clock-names (pdm/ahb).
  [#Krzysztof Kozlowski]
- Drop assigned-clocks/assigned-clock-rates from the binding; they
  describe the parent clock and are out of scope. Document the supported
  XO4 input rates (19.2 MHz down to 1.2 MHz) on the clocks description
  instead. [#Krzysztof Kozlowski, #Konrad Dybcio]
- Sort the fallback-compatible enum and drop the unused label from the
  binding example. [#sashiko-bot]
- Treat an unconfigured (power-on M = 0) divider as rate 0 in
  recalc_rate() so a bogus N is no longer decoded and the default 50%
  duty cycle stays valid. [#sashiko-bot]
- Use 64-bit division in set_duty_cycle() to fix the 32-bit build.
  [#kernel test robot]
- Order pinctrl-0 before pinctrl-names in the GP_MN DT nodes. [#Abel Vesa]
- Link to v2: https://lore.kernel.org/r/20261026-b4-pdm_clk_gp_mnd_v2-v2-0-ff8e4bc8d567@oss.qualcomm.com

Changes in v2:
- Add SoC-specific compatible strings with a qcom,sc7280-gp-mnd
  fallback, map the 0x1000-byte register region, and document the PDM
  source rates. [#Konrad Dybcio]
- Use runtime PM and pm_clk for AHB register-access clock management,
  rely on the pinctrl core's default-state selection, and generate the
  output-clock name. [#Dmitry Baryshkov]
- Enforce valid GP_MN duty-cycle constraints and report high-phase duty
  cycles through the common clock framework.
- Add and register configurable PDM XO4 divider clocks and their public
  IDs for all supported SoCs, allowing the source rate to be configured.
- Split the pinctrl changes by SoC, retain Reviewed-by tags, and combine
  each SoC's pin state and controller node into one DTS patch.
  [#Konrad Dybcio]
- Correct the SC7280 output to gpio60 and disable every GP_MN controller
  node by default. Add QCS615 support as well. [#Luca Weiss]
- Link[v1]: https://lore.kernel.org/lkml/20260602-pdm_clk_gp_mnd_v1-v1-0-1522662b6c53@oss.qualcomm.com/

The series is organized as follows:

  1. DT binding for the PDM GP_MN divider
  2. GCC PDM XO4 divider clock IDs
  3. PDM GP_MN divider driver
  4. GCC PDM XO4 divider clocks
  5-14. GP_MN DT support for QCS8300, SA8775P, SC7280, QCS615, SM8750,
        Shikra, Hawi, Kaanapali, Glymur, and Hamoa

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
Taniya Das (14):
      dt-bindings: clock: qcom: Add PDM GP_MN clock divider
      dt-bindings: clock: qcom: Add PDM XO4 divider clock IDs
      clk: qcom: Add a driver for PDM GP_MN fractional clock divider
      clk: qcom: gcc: Add configurable PDM XO4 div clocks across targets
      arm64: dts: qcom: qcs8300: Add GP M/N clock controller
      arm64: dts: qcom: sa8775p: Add GP M/N clock controller
      arm64: dts: qcom: sc7280: Add GP M/N clock controller
      arm64: dts: qcom: qcs615: Add GP M/N clock controller
      arm64: dts: qcom: sm8750: Add GP M/N clock controller
      arm64: dts: qcom: shikra: Add GP M/N clock controller
      arm64: dts: qcom: hawi: Add GP M/N clock controller
      arm64: dts: qcom: kaanapali: Add GP M/N clock controller
      arm64: dts: qcom: glymur: Add GP M/N clock controller
      arm64: dts: qcom: hamoa: Add GP M/N clock controller

 .../bindings/clock/qcom,sc7280-gp-mnd.yaml         |  96 +++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  21 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  21 ++
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  21 ++
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  21 ++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  21 ++
 arch/arm64/boot/dts/qcom/talos.dtsi                |  21 ++
 drivers/clk/qcom/Kconfig                           |  16 ++
 drivers/clk/qcom/Makefile                          |   1 +
 drivers/clk/qcom/clk-gp-mnd.c                      | 312 +++++++++++++++++++++
 drivers/clk/qcom/gcc-glymur.c                      |  20 ++
 drivers/clk/qcom/gcc-hawi.c                        |  20 ++
 drivers/clk/qcom/gcc-kaanapali.c                   |  20 ++
 drivers/clk/qcom/gcc-qcs615.c                      |  20 ++
 drivers/clk/qcom/gcc-qcs8300.c                     |  20 ++
 drivers/clk/qcom/gcc-sa8775p.c                     |  20 ++
 drivers/clk/qcom/gcc-sc7280.c                      |  20 ++
 drivers/clk/qcom/gcc-shikra.c                      |  20 ++
 drivers/clk/qcom/gcc-sm8750.c                      |  20 ++
 drivers/clk/qcom/gcc-x1e80100.c                    |  20 ++
 include/dt-bindings/clock/qcom,gcc-sc7280.h        |   1 +
 include/dt-bindings/clock/qcom,glymur-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,hawi-gcc.h          |   1 +
 include/dt-bindings/clock/qcom,kaanapali-gcc.h     |   1 +
 include/dt-bindings/clock/qcom,qcs615-gcc.h        |   2 +
 include/dt-bindings/clock/qcom,qcs8300-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,sa8775p-gcc.h       |   1 +
 include/dt-bindings/clock/qcom,shikra-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,sm8750-gcc.h        |   1 +
 include/dt-bindings/clock/qcom,x1e80100-gcc.h      |   1 +
 34 files changed, 846 insertions(+)
---
base-commit: 85a2a01031e0f24a4e3254e34b22c30213a5fea5
change-id: 20261013-b4-pdm_clk_gp_mnd_v2-993396fc6cac

Best regards,
-- 
Taniya Das <taniya.das@oss.qualcomm.com>

