Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004578;
	b=Rx5s1nxLj+CldhRjtDIzwghQ3DrS/GGSfwYMPxceTAZDBhP5p1Il5czZ/vBV9D5XYsPf
	 n8aRJbEbDVX8DXixrTHP7md2aEN72c64fqdwtDikVpaqtJ5Oz4FAN8kAVe6g5ZLOj7+Mg
	 4YnCncFDSza75jCe32KjCfFGEGAA2BFZzrz9E4eeaEzuayKODdeaHrzx9DEMMnfJ0JOyq
	 x6F3yc0BLjbMFsSa2bXpdIqgCIdjn5NZFciuulMMmz8Snf4T9z96XYzIU4jzo6QWQsgnU
	 E8WTGVEwSXav0Lyl1btKUqeLmVnbKXnijMR3hP+ahPf4MEOhdI6sIflRPu74LaBh+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004578;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
	b=eu5t40LkC2X/LI3WLCYSC4kFdYojwWMKVh0GG0wUI8F0wMnRoKspq3iRjyIvATPzBjH0
	 NQglLOrzrLA8DxgtOo2L6a25w0GX4+tk8i/ma0x9YHIQjUoYBs17ZX6lLdjN78OYIlLHb
	 aPQzfWvTezVMZJrhlGsTSXWqkLo2znjF7ve0d6OV2oIUjfJx66qVGofdKv34qsBMRycTV
	 TwCZGtyewmhNa//h/FAE8KVdHtFrHww3QmyilAuJmiSyiEWMGkXLf2zWkS9R+9bgI4f74
	 HKQJH/2X9ggIMdWzJTTltxLkCmpOtUd7NNC0ECv64DerljMrIiM6tDmgoAmGihFxXNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zp9k0LCL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9bKHyFK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC3A606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC3A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zp9k0LCL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9bKHyFK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41dFv507362
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:42:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g2EzX5tUB2Dcn0UdKIFwZz
	t/ubujjE7khHETcx0zc2w=; b=Zp9k0LCL1nKEoAgQd/MCfVl8dlJeE95FD8nKGX
	oiGt4ipCSctaPpBgUoAdCziagVZIzvqt8dZ3AivGEXojqjhP7tey1myf4GLdc4fp
	EIKdAmlxnYdU2PcCUC1Di9RD+iTKDHi3XRgxTqKeanSJayUb1Ic9M1fbHGX85l7Z
	Z2eL1jB1DXmJeXy/FuCEU6wspPE4e0LhCsnwDeNFa2fBRLGTmPjddpc+8mPebOt1
	A+gWigouNuAQtdWxVvitsvWMlNrI0hCqhZy5psCFPNmuMqG5nm5vDG6fSDADmGNP
	hLhBG0OfOfes8zA8/08HGodzI1cKlTWxlmKII2r2VHpN8VTQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc43rh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:42:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aae88a7b5so4870416eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004576; x=1798609376; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
        b=G9bKHyFKMS5q/Vi+1R2a7KxdeHuNZMCPotHzahWmmyigSCRnhkUEwoBxiHhjVL8W4O
         bkzZGOXIYUz6Q27T9BsiQ1kahHdGSPMRFghFRxyLPaZw1aYMXCPtllb4evzWg1gvVTRm
         eVJJaYFjjJKnn3VIFH5raUvhcGUi5MblRZr+b66jqCviy0ynKZlcKCztLsM6utm/L4vD
         Hfvon9Zuxtq2kwipMDD8SDfDkA5Yj1SJvYz9KQiybxaMb1udIUQLxloBp9ikr6mVaqIh
         PPgzeRGEaRkvKFoIATKUq4sjRUpHlAciAMR+GlmDLdFc7NnJxWETmfpE/U5waYoqNOwo
         7xqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004576; x=1798609376;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g2EzX5tUB2Dcn0UdKIFwZzt/ubujjE7khHETcx0zc2w=;
        b=YOkLtc45E2RDaiEH3NcmXpMPbbXtTAwGYy2NDe5VSjy1o+0STd5hRY4uyi3/6Oh1JW
         3DYfuyrf7dtI8uQOoZMOe7GxhOnzOesjEFyqCmGha3hJuLSqf3xoz9Opg/ilD5Yi9Ykn
         lNEVabYJ3kNUZ9tdognqthPGM/5YDTLnR2eaEbtwBKBk/p3rlAI3BtUIr5FI6U0vhHVu
         NkVpbMdx0LVwP830eTANUaZ3pwjSovnLfOzoCriLT/ZJASjrLqsvaNhlAIYCvzE6t7uJ
         Xr2gbD/0eWi4fJvZvUsq41wko+DBHrAZaq1EQUdv3hYIr1aCkcClVVO2EXTEp/vDoEhU
         Ej5g==
X-Gm-Message-State: AB4q+uGWyLNrYf5SmcjtwwwUbM7P/gDUjzvMj0FDiIyqdpgIQbcWxs2D
	tF0KmfbKE2FkhTTRR/rgbX8Xwky3LG2v0cR5kWeqC9yUhHXxo+a3UH5kvpsUjuZU+x3Z3g1gDt1
	CgLQP3SfndXCicfxRY5BDXr0F23W2xU0dwz/UvtlMhndN5A+pKVGadZ786a0VxadOPTRq
X-Gm-Gg: AZFdTZfKyi0VKpM5HNtZSR/3Mep9UPnquHl1FR8NfLjZhU2sQpl0H7Sf+hyC9REAg0P
	CzkLQtHQzW98lLfR9yJupnUVwcc0rprrIrmI98gzcLF3rXJ1lHT6/ndw5SjNGlX3LLpssucOKMy
	6/kWSesCWJ0UoJQt6anjnTfZl9nKBgFX5gc0wK1mqmusVUoY5KxLudim0f+ixxwI1KtKNJ2iL+f
	XflIVl1QqseOhr1JAQstUnBeM+Gko3NH3HOdRJQaur+ySaVjVAlhwfJSpP4FZM9iEml89n7CBPS
	u8wP7ZstBBvf42x5UsgULIoDHSutT4VCOkyoys0jAZX9Xwg6gCgxYQJVtejAqbt0NowRyyLTT/7
	N8ZzTjsqURSFXp3qTk4GcUZ9HJFT3J5qQSZM6I5uwqcw58h23b6CvcTwDSovvbIq02YHw1H/Vbl
	eIf9I8QPOp+7HOPae4SLI=
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr6225352eec.11.1798004575718;
        Tue, 22 Dec 2026 21:42:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr6225307eec.11.1798004575154;
        Tue, 22 Dec 2026 21:42:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:42:54 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH 00/22] arm64: dts: qcom: Add OPP tables for PCIe
 controllers
Date: Wed, 23 Dec 2026 11:12:45 +0530
Message-Id: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFVfK2sC/yXMTQ5AMBBA4avIrDVh4i+uItJQg5HQahGJuLti+
 S3eu8CRZXJQBhdYOtixXjziMAA1NstAgjtvwAizGBHFqvQsjWKS2hiRpdhil1CUFDn4xljq+fx
 +Vf3b7e1EansncN8Pr9q3OXEAAAA=
X-Change-ID: 20261222-qcom_pcie_opp-652b2d4e0487
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=4312;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=1/KEWg9Sn834+xjxANbGyJC/qYyBZyPYrsGn4H6gU04=;
 b=dzj04HSySDrN/eiCoGm/hyXYrkS0H2LPYeoRnfsyyAkPu03EoNStUvm5PIpsnzycuU8ekjRyv
 OlKtSwB2aUYDOeMH13Yz2M+ujXVzysUDh02B+iFSxwijciGyPsM2wa/
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: -dA7B06NtrE0J9j2QPb8I-6Qiqod1bv5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX5IxJ4DCTr6PC
 A/bHlNdqvscV5CnLqE9YP1kmasT4aQGgZjmP0sn05KFat02eraotooipUqIV07h2mtS02mXzSHu
 9ST6X7T+iA7tjkB4OBPWq5KCCovVxRkRHzIRtonM2ND9qZ+WJcfRbcOBRxjMm8TbNpyB9orvtdB
 PFR9Q+1Z1NoDw5NKUCxY6FhCFnpBJqeAGbbUfITMHbUpA8whLa/ogVQGrq/Xz7BufogiV6gYU9B
 NYUpPhepobjh4KTmlR+BvoZQuf41o3lbL3AL1mOB3sh8RddholJ8SuWPUnGU3SQfHptonNAdiGt
 yOKvRv3UR2LoBg2CPhL+2DXoPVFuKLvEzMoYuS+mhLxKJrFNqZOGlyvVJTp6SNFbUXJZ4W6W35X
 Vp3+j2QS/PzfZLFLnyt3G9eCmhVQHqaaNG640viLHtIqSNEN9h+AjWhfKZw4l3stI9210n8ZdMd
 21KCmFzPUE/VI+oEOng==
X-Proofpoint-ORIG-GUID: -dA7B06NtrE0J9j2QPb8I-6Qiqod1bv5
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b5f60 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Q-TXH3ZJMMgN5rRofLgA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfXz6ygYb5SuPSK
 OCr9GAaFDv8vhPtLJyFOQhmBt0TVWH6apU/+HzTgqEqkmJ31gzjw87M26UXmAuUxEpKT76BGZNb
 lp/72KrF6Wk32KVp/+09MP4uX74pkXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on several Qualcomm SoCs. Each table has one entry per supported link
speed and width, holding the peak bandwidth of the link, the power
domain performance state it needs and an opp-level set to the PCIe data
rate, which the driver uses to look the entry up. This lets the PCIe
driver scale the RPMh votes and the interconnect bandwidth with the
negotiated link speed and width.

The RPMh vote for each link speed is the lowest performance state that
supports that speed, according to the frequency plan of the SoC.

The series does the following:

- Add OPP tables for the PCIe controllers on Kodiak, Lemans, SM8250,
  SM8350, SAR2130P, SC8280XP (also used by SA8540P), SC8180X, SDM845 and
  SM8150, and for the remaining controllers on Hamoa.
- Add the pcie-mem and cpu-pcie interconnect paths on Kodiak, SM8250,
  SM8350, SDM845 and SM8150 before their OPP tables, as the OPP
  bandwidth values need a path to apply to.
- Switch the existing OPP tables on SM8750, Monaco, Kaanapali, Hawi and
  Talos to one entry per link speed and width with opp-level, and fix
  the RPMh votes on Monaco.
- Replace the x8 OPP table that Purwa inherits from Hamoa with an x4 one
  for PCIe3.

The DTBs of one board for each of these SoCs build without warnings. The
series is not tested on hardware.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Krishna Chaitanya Chundru (22):
      arm64: dts: qcom: kodiak: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: kodiak: Add OPP tables for PCIe controllers
      arm64: dts: qcom: lemans: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8250: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8250: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8350: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8350: Add OPP tables for PCIe controllers
      arm64: dts: qcom: hamoa: Add OPP tables for remaining PCIe controllers
      arm64: dts: qcom: sar2130p: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8750: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: monaco: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: monaco: Use the lowest valid RPMh votes for PCIe speeds
      arm64: dts: qcom: talos: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: kaanapali: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: sc8280xp: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sc8180x: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sdm845: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sdm845: Add OPP tables for PCIe controllers
      arm64: dts: qcom: sm8150: Add interconnect paths for PCIe controllers
      arm64: dts: qcom: sm8150: Add OPP tables for PCIe controllers
      arm64: dts: qcom: hawi: Use per-data-rate PCIe OPP entries
      arm64: dts: qcom: purwa: Use x4 PCIe3 OPP table

 arch/arm64/boot/dts/qcom/hamoa.dtsi     | 210 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi      |  59 ++++---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi |  33 ++--
 arch/arm64/boot/dts/qcom/kodiak.dtsi    |  98 +++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi    | 172 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi    | 120 +++++++++----
 arch/arm64/boot/dts/qcom/purwa.dtsi     | 101 +++++++++++
 arch/arm64/boot/dts/qcom/sar2130p.dtsi  | 108 ++++++++++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi   | 240 ++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi  | 294 ++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi    |  66 +++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi    |  99 +++++++++++
 arch/arm64/boot/dts/qcom/sm8250.dtsi    | 160 +++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8350.dtsi    |  98 +++++++++++
 arch/arm64/boot/dts/qcom/sm8750.dtsi    |  34 ++--
 arch/arm64/boot/dts/qcom/talos.dtsi     |  10 +-
 16 files changed, 1827 insertions(+), 75 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-qcom_pcie_opp-652b2d4e0487

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

