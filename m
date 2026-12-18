Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597353;
	b=uGie26dxNyMFwUAKHq5CZjvtCwKOk9Fpl6qkXx3FoPd0veffwXhWgfFgK0OBiEZ0uGvJ
	 I9tqXR1qP5l6W2Fdhxbo/fXGsZFq5JGjFn4JcYspt4WAHsQhGB5dzAixLTTsSZOSyHJ+E
	 oE9K2yw/rPhLfp5HId5crxtR6FX0az/vKRCN+VEFseIcw5pwhCaZiXG0bqZRG4wqIMqEL
	 IJWaobRScQbMeRSpxDyKO+P56oK5SuFdkcDN5+jJeOQ0nw6NzvLlrKdIcmttI9gddmUnY
	 2RiB0BcagsVgf2sYfFSt4Y3+1ejSL0Bhn+5J1KgkxA6M9m9cCy8yEz6ULi4AJfEBdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597353;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
	b=o/PgU13YUsuMMdZwfHXQECe9pJRx2Ijy21ESKxKzsajyJQ6PoQXKSeTmL6vl2Znn5uyJ
	 gi+PGOS++nA7A2Ewh0dW6YVa8+bwSGhq7sgmrvHM9N3btQ5Rs2tLdRMmDognHhOT9JLHo
	 WM4ekzf/aw1F5oXHQRY5IHmu39XUjwNqslVslWI3F49McIXczSgUe9zl4bgR6X3pq9hEt
	 7tvyE70gGZkUL7R41uAeB12L28mHx5o4NgWWuPjMnQTscTJxMCpJJRe1BZ3dYmb7fsJWZ
	 ynlx/1MnU1w8YVydNSubHH11BQEzv4aNIbGCwjuGGoqycN86AJZKRylH0GoQa7bVDFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgW4nx1+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZLeT8ku;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB89606A688
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB89606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MgW4nx1+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RZLeT8ku
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsNb2436752
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xrAHom4qyRSahQ6QnoqgHn
	sNbb8o20H2bT3zSu8J7N4=; b=MgW4nx1+enGphmsb4dP+4uOBMm+4gdSKjCelJb
	I2Hg7y3PUqVYe4LsLMzj4ab37ZH6OC/EKbYB+Kk/T5d2n1gmvaiumiyo5j8izYum
	tClfCJt3PGBHA4yOafTeFxqO40mNZroR+KoNAWeNhVzD+uOCy0pLGaF2FH5GDbjL
	2rliou/v/jorYaTE+mr/EMhddYr4B4jwjFxcVRp0SbchxUq9b2TU21ZtiIW1ZJBr
	64CoWFPr63vVnQTUUDRsFuk6nuWtJQCApQz7kk2GSdgWIdtK+lBGGwFfaLFpydcT
	qestsbl+XrgyVcVrFouB+rFjXrc03PaHfZ7pE+6l52yXUH9Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2mmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:35:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so546581a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597351; x=1798202151; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
        b=RZLeT8ku/T4oHwwrKNTK2YZYbzynfj/gFXoFBzcTfdNM3FjsLPh1vSeIyW0/no1HcO
         QXbanNEcFnm4bLPiHFv3ZONBsu3Rue7H+zsCTiUEQxPcdwWP6z1mzKrB5nF+dvXgzsQ6
         Ef693xJ5XNbefE3EhrqNsg2PCCXrx0MrdtCAJKAA7Fkpkvm93VCkU035yeThP1knSLUk
         3T+JsiMPy8sE8Upg7Jnpg9En7OSixHiRkvYz8Q4luOcJyIuoPuE+zorvfFu9Jj0tdKXT
         RrRY44B7bdygbDDg0KzsKDJFd1qszEWv3BJf1abo+KEQ+UmxpC0cotn2ZBYeUbLA6p6J
         WN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597351; x=1798202151;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xrAHom4qyRSahQ6QnoqgHnsNbb8o20H2bT3zSu8J7N4=;
        b=Ydawt20YrInXCCo2O/c+o6XotWnFcfEVMAL98LYKxZgbttjO7WBndpAQIk5MFO0rRq
         S1X8znD2TfmHrcW6rJ0t/tAVaS6yfJjX5N/5jQ0hp12IZF/GfmYYVyTFgq/Guyuad7o3
         TYeNr8eA8WCgxHtJIXHJy5q1mWMrn5RLp1tTKFmvpuJm5nqdzpIQUOsKzPtXKgWT7Ygo
         m1yjtiw3fzz1L3zjj0/wOYG03RsTV43GnyenM8LmlrI2hAzeTJdpa6f+wPWhSv8bJTO0
         +QQlk8dPa6sE2IfEbxS1Ma09EkfwUK5/oSIG8XdylwWwFvNKE6yABle1/ftwzwEJvjlt
         DIKA==
X-Forwarded-Encrypted: i=1; AL+hErFfqJQyyhRgiMC1cx2KxyF+RQ1HnvJ79EhoRNFXMgnFEjH1yScMX/x+XkCDp7RvTY8+/Y1W/4/U1JrA1LWY@vger.kernel.org
X-Gm-Message-State: AB4q+uE5InoTYKcugYf3XYO2Rt2DZRGuPRGM8sTeFstI0Rgl+7ylHC01
	UCb1zOMv3twGxxgPylo5NaQpKQGA3ytif2wyKmuSCbNZJf20bUFuZMnpmHWaaHH68H49bC/devj
	to+Axjs/H6G8iVYb7MaKdz6HVOJOprLWfzy0wfUuoX9iP/P0gZlNbkFGIPTqsYr+yU14U
X-Gm-Gg: AZFdTZeIGEc0ODG1vzqvqBFyudC6ibpQz5z/AnBLjvMrnU5MgrTMBzJhKYemRthIK9C
	4f397vwZchhkABQE4f565hk4z4VTDZ2YCyifZvXMBDpwRABH9+FrRljDJqyVCpxaYSIahKgm2eD
	Y/MqMD9N5HR4flwrEa+ezYSK1juBcg2SA8Tt6k0/KgOQpNZPIqxohbuiS3K9cgiQbF1oo5Eo0bc
	fijnmGTW1Kwil4ud4c+GKw5o9Z6vChXgXwuna/4hONhko2IOdLg8sXdmv+8gAy53hGXbnVkeIb9
	G7hjm/iCOAUTtgh9LR7VEXD+o+wYrQic/cdeML89Nk+3A/+khEriLOfnW2uUwIoac6M4IIqWHja
	wpd4QFaOFGi/qNsfcMEvlPtjaOHzffJulIEzwtNeDTGOvMPNCoJmhOyYWisQp5uIRq2fxsDyFXh
	19f5pK2vMf+sg=
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b9700071a7mr2659383a91.8.1797597351373;
        Fri, 18 Dec 2026 04:35:51 -0800 (PST)
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b9700071a7mr2659350a91.8.1797597350866;
        Fri, 18 Dec 2026 04:35:50 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:35:50 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v6 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Fri, 18 Dec 2026 18:05:35 +0530
Message-Id: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAJgoJWsC/3XQTW7DIBAF4KtErEsEg41DVr1H1cXw11A1pgUHt
 Yp894IrNXUVb5CeNHzzNFeSXQouk+PuSpIrIYc41iAfdsSccHxxNNiaCTCQTHFOx5gstalQO1H
 LlAbuxYBOkfrjPTkfPhft6fkn54t+dWZqRJs4hTzF9LWsK7zN3ZcLp4w66A0bhPFcy8eY8/7jg
 m8mns/7+pC2oMAvwRmHNQGVQECt0Ku+s7BBiBvBuVwTorUQVmjPHJhObRDdjQAm1kTXWhyUsiD
 QswE3iP4P8f8W/dJC4EEOghm8R8zz/A1zzSeRywEAAA==
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=5738;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ZNFgfmNJtYNlvFD3L2pw60GGBpQ6CgwVAdT20XC6VHc=;
 b=/CzFIf6tHX51smw+8gL8cWDQFTOp04/uknIMpYr7G+noWmxJRmTOGY+331HxhcfsatB4f6t9I
 JKQIrwjh2ZhCRAicGNitgbifU+cDGUymOR41cNqoud+qDbcsx/mmjzn
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2528a8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=by-Nl0hLMZG5j3vKSU8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4R1lpAzZwtN3
 wn1EPcnLFHdBbZqmsWjToyDdkO320wNUjEhPwbtOJyve1SW4Tx9Rj4OnTU0mc5t7PHLpcnITQFU
 4qZA7tnJBYzqN3iEZJ/0a0JU5P8RKZO4H+5QeZe8joBak7jHmG5G3UE6MVYkT4bzfAkWSQirXl3
 Emi8j390nMl37zGdlyNixNmY6Q3T8atAzppKtSIioECDVzYQVU9UzeQkcpWD2GdJXiZVP2FziUD
 V0h8Nr4pp97+HCBLmI6jjyiz+IHD2xNZvlyMJ8av3cok28/T/E2GZ+ZXr4C+rePdC3zK+ZKQU+1
 Qr9dQCzCUEwxNB8JHwTQkXQKQzP9FkTjJU0baF0uJjw4QhlgfwdnZgc9ZEPHZTH2iQ/vuh0eZNd
 GuBl0EYNrQ9Bs6dcYf/SbdEuwTasJzZ662PeU2ox/dmaPJZCkYAI6N1jgf31ptoT7jP1skUphqw
 q4bXKHS27bJgc6gqPhg==
X-Proofpoint-ORIG-GUID: aUhI2Wc6adffoFvlspuJkRxo5O5ZXxLS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX4Sx8oEKYNnTo
 ACWScvUys2X6aKzH7nVfPkl9ZSvJ9pT9hcirXwrTabSUY1g/MLsWSkKD5HZjLTlca9NnNXMCijo
 DNffyrMO4x7Y5QMzu67hOycFhoG9EY4=
X-Proofpoint-GUID: aUhI2Wc6adffoFvlspuJkRxo5O5ZXxLS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v6:
- Corrected the WB_1 base address 0x64800 => 0x64000. 
- Corrected the interrupt mapping for intf_9 and intf_10 from MDP_SSPP_TOP0_INTR2 to MDP_SSPP_TOP0_INTR
- Unify TX_BAND setup before resets while preserving legacy sequencing.
- Link to v5: https://patch.msgid.link/20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com

Changes in v5:
- Addressed and fixed all the sashiko comments.
- Sort the msm_dp_desc_sa8775p table as per IO address.
- Fix Nord DPU IRQ mapping by correcting WB_1 done bit and remapping INTF_6-10 underrun/vsync
interrupts to their hardware-accurate indices.
- Update Nord DCC calibration to correctly handle 1-lane mode.
- Use the existing function definition instead of adding new one for Nord.
  - qcom_edp_phy_com_resetsm_cntrl_nord => qcom_edp_phy_com_resetsm_cntrl_v6
  - edp_phy_vco_div_cfg_nord => edp_phy_vco_div_cfg_v8
- Link to v4: https://patch.msgid.link/20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com

Changes in v4:
- Add Nord DCC calibration.
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry)
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1.
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add INTF_9 and INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 409 ++++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 410 +++++++++++++++-
 14 files changed, 1376 insertions(+), 21 deletions(-)
---
base-commit: 3d66c899971f47afb76e64507a9db656c00dc012
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

