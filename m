Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=eRF6hkQ8bCvhmwt3p2d5JzR04xLrnM8lIxVHWVv5d4guf7nB4GdbpDvcYkD3La/5ILcz
	 +PYKLsDWAy1fn8p3l+9MpuvOZiHgCZ9KZaBBFa7RULYb3o3KSb1UjFxLpBZ1H3AsXOoQ2
	 ffqCerQn5dao4/OMQbPM/Zsr/Llv0gX9VjvuJ/pVm6HrRP41I6h8HpixBGnEaKtLQ98c4
	 hlKMFTaRzLnSbtCeTHKF3SkzPCFmzILFHizyAK79iVDv1SeUceO5uqz1xs6A8HtVWgYpJ
	 Jo9njTYirfVIN0qPHFN9Eubfpg7lFu5gyN/GGFtCXncyV9tjNfv6ekCFZUm3cXGc8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
	b=EVEHsTbH4YAUgbe73uYEcsrqk+3WdR3D7hdTxROe8f7xOYoMqSN3Wu4P8C5/wCv39KZe
	 VAPMiI889UpwO8ifbRs1xFFxRE4qvY7FwFaMUCyC5ckalKx1vuWIDUpZ2/SL4LN2bPU/x
	 W5SOuMd0C5R80TYBhwiZor1FNPnqtbQIdxv9/bN4zAE/eXUmKM7alXZvb5qt8rCb7poJG
	 NqhrByPPXpsoG1u3D1rw1RIaMsvx5dlv8HQOwMCotjsaM/ngVMF6X/LfKsWkHhnJtw6oV
	 qTjYqxil6s2JyrVsjIARR0n0W6eAlnJ43eJq5S0gSfcp8Nmczn/AJfidbQ3A6SgYqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH6MccXw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akpMZlGk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082B9606A686
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082B9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH6MccXw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akpMZlGk
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7cs2382969
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gKbOBGS8cDdD26ko9jXGEv
	EGhJMHeelCB45f/c8x4PM=; b=SH6MccXwSdrn4h9va9d5wdIrsJf/dpNF62j+Qg
	iUzULXMmdBM2nOLM5zK7DEoK8X+9g4oFN9y5whwlveANmb4kctOfbK4zYqscjjnk
	QEQDHEoJfe5FDxW+D7M5syQ1CIWaZbdqJFDyymUaECEs7ocm3al384SFnr6UKHfp
	sfZH5J5x8bwhzNhCEOjHRyvM2QWjN686V9DtHQR6OpZC4mM0ak4n82rcNk7z902+
	aRoBKbhCkyVkvBiGX9YN8Fsiw3M5oudmzbA1DBhUtUbt1nwkrDOIz2TTvHsaAoqc
	nGJDXwjROR/RuW3viKZRYVok5Nmhf+lEy2141aNOQVTH15wA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jqtc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so6278911eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=akpMZlGkr5DE5SKsV6Fym2/UxqTHFTwaWHWjZ/wiBEikkLp/H+1Z6Vz0fOIFVXhoV2
         P7Uo5ZdYc0FgRpncOLt/g4z8LA+idKU+C5yk5VQEWHchbN5ERKbLWk61xtgy/dAjHP5r
         r7dt9qnpjwge5B/OTL6D5xlq+smJUbaLVj4gNaUjUaGT+/L2LWCiKG2l6MC/Dg0b9i0F
         X732dak2Oa7LpqkBvyHWk+5e5R9BKB2HCqeRbL9axPt4a5Nb5BIkZfA4vMSGcHy217li
         +jksbDe17QyaTIdbA9YN4F1HPmw/Qx74c9PfVFSpxCKvh5ufZfsRZXYYawLVQEAuqj3B
         vQtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=mhHYM8F+0Gy+HrF/9s4hBT67vbHPg4xUwiXwJRPt4So0WbDCiHQFwKQdg/WZ8men7F
         QTzZQKTGXVBTVe2RiTcRWLoNKY/Khs/nquQBrk6x38ytzcNN666oLp6up8I4Uplx1d2N
         GzwJs26i6gYsVmkApparYXBlDGYbBy/d9c5GTNTQ4C0yYWQE8+htOfb+Hps842cTC5Lb
         m20iCyjbKFPSKTsBKS5+pB40Su6/aRJCAaGbxzQLALRC9uyPNfXAVYPuu8u0uNZceTUC
         EBge3vqoeZ4FPiji3VtTW9vjoq2fUQenSFETqqYi6f7Ifa7ob1iJ41b5i2RYv1QqFUhS
         ShDg==
X-Gm-Message-State: APuU4Z+MyZMw4k4gLDB/AvpndZq/9SG1aicme5qvO98vCnuZaYdDek8V
	MJRF2i3damwFN1wNP6OexiBZuDVFHnp2t0VzFAlTnkUIHvmCZWmXWqaMuOo2wIDgGEFkvNstdH9
	/LC6lK6gpRLkIncgqYRO72LmCBWzZc0j9fLN8tSdxpHtpkzbDWP2vgJLepqVGKi7tqrQh
X-Gm-Gg: AZFdTZcuHV6QSGqUnkheYkVNAUF8t4vNOtvIjaqHXlPUWrlrFj9/z26s31tCacPglWN
	wVZp5VJlLZnIgAu4vlLPL+3dcooexHS56+3+mELKk5Y9kcZXv1D915hGOOQzT38VYOfcDT/t8iS
	a0UCCm2b0iuXgaNXloe5SWHB+TDBUs2TP1pMA7jp8AdfHdmxyWpJJtNJiBJ2moaVgwdR6P18rmp
	9iG0Ob87OovapEflngdI2OCpbKjyOyunHVgW3GCDPmO21gx2cdStZaitVcL778jsfhNHXUXz9ge
	V8tOPy2BTLjpodb/W5zcjKvWNh0yRyHtJ0ieshqmRcdfjKBP2P7Su9pYQlo4vGuIeaZVwl/KQkp
	NrEH9goUu33C0L/4sEQYpdoh1Dq8GQ+gUrl5AMpOOwmEbozXvRSd6P+KmADwPoSFuF39UAhUPHP
	qYb7tI+AN0C9Bq8MQIqN8=
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619613eec.15.1796205608800;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619549eec.15.1796205608116;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [PATCH v5 0/3] phy: qcom: qmp-pcie: Add vdda-refgen supply support
 for Glymur
Date: Wed, 02 Dec 2026 02:00:02 -0800
Message-Id: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACLsD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyTHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbkFFZlJqWnpoXD+Yap1gaJaeaGBgnmloqATUVACUzK8AGRsdC+MW
 lSVmpySUgU5RqawFX9EnzcgAAAA==
X-Change-ID: 20261202-phyrefgen_1202-3d92ce403a59
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1937;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=fOxPw+h+lE/V/cGUMgzvafzSaVJcaOcSeLLRlhAxlkc=;
 b=s6ODKSadGCSTOkqAoj+uysMn75DV6uojdw/vxGWx5xkAah7mIVbq92MAwJ633eQnKTMv8zpe9
 WWAG2+WNIjjDtPoQXR9+9r2nvQ3iCzdpwmF44uEwkRuCHwAZ8uME0YA
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IXTrTkLk_8iMRye1LOkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5pqiGXFah5bn
 jbIw568HhPMmKzLF3siIJeMGW9KjCjCwEk7FqopYZ3vTte+h3x0tqoP00t6eFEHYzrhhEcfyLRa
 psJ0LAE3hCxY1bRjAJXUTB/ubhv4TmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX75dG7U0hpt6n
 8GNQbuPc2oSebDJCrlBw4Xmx3WZdBOCXIJ/c1uCqPyVKx8ndHytBEIfF5UpHYStUUgphqBD3GQE
 GZdWOelJbNlfP31mmgP+cfK5RpjVBZXe3N/JvmVAbPuGIT/JeovlAWZdLxciX2NtO4/FDjbRyYN
 H0JNNm21VVWc6+Cbbkn/EDElOBia3LInlUGXGHO+Y3olcSas6LAp18lGf4jVbLTCRHpxtMOtG2K
 uabQ4AjQpSJMjFPetMc///DubHJSHj97iC1YG4WLK0hUe38V+CElEmUE1AsoFGp3prGDWInezrW
 RqPISIdMIx6UHvx7ZsvwYZb0hXkRMSyKZudFOdlyfjzHaByyJMbZa8n3LCCxCcwfC0cOzLmdTu7
 3duXKJ+UCYZYV6ZEmtByeOdHXIsChGzEO1pT6wgHY66cOXJ2+fvhw45yLTqpnMUNIx39h8iZZnY
 Gy8ICME/EyRt75FJENw==
X-Proofpoint-ORIG-GUID: JIpNmdEM8r1W3jj9KeKeA7oxbESPDr4K
X-Proofpoint-GUID: JIpNmdEM8r1W3jj9KeKeA7oxbESPDr4K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

The PCIe QMP PHYs on Glymur require both refgen for stable reference
voltage and qref for stable reference clock. The refgen requires two power
supplies: vdda-refgen0p9 and vdda-refgen1p2.

This series creates a Glymur-specific supply list including the refgen
supplies and updates both Gen5x4 and Gen4x2 configurations to use it.

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>

Changes in v5:
- Rebase on latest linux-next master branch.
- Link to v4: https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-0-ba508fc6ab40@oss.qualcomm.com/

Changes in v4:
- Add reviewed-by tags.
- Link to v3: https://lore.kernel.org/all/20261013-phy_refgen_1012-v3-0-f28305289499@oss.qualcomm.com/

Changes in v3:
- Add vdda-refgen-* porperty in all glymur and mahua board.dts.
- Reword commit msg.
- Link to v2: https://lore.kernel.org/all/20260623-phy_refgen-v2-0-4d15983bf91d@oss.qualcomm.com/

Changes in v2:
- Add dts patch in this series.
- Reword commit msg of dtbinding patch.
- Link to v1: https://lore.kernel.org/all/20260208-refgen-v1-0-87ca84fd78b3@oss.qualcomm.com/

---
Qiang Yu (3):
      dt-bindings: phy: sc8280xp-qmp-pcie: Add vdda-refgen supply for Glymur
      phy: qcom: qmp-pcie: Add vdda-refgen supplies for Glymur
      arm64: dts: qcom: Add refgen supplies for PCIe PHY on Glymur and Mahua boards

 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/mahua-crd.dts                   |  2 ++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                 | 12 ++++++++----
 5 files changed, 38 insertions(+), 4 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-phyrefgen_1202-3d92ce403a59

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>

