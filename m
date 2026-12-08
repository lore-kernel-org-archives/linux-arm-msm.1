Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725460;
	b=lgJh9mMqj9Fc5aoaN/TCkp/6N1lDqpCTvZbKwJo5dgvZgyWz1+eaOvSZ7yg7ByY2A7xt
	 71ph0oRrohPXgbRx1bDbyLKMxgXBF7mllbLdPVcmv/2BZ8+aVrKMxOsDffP47cUy2m0bt
	 w41QzTLXMMxJbK0qYJCHWjBKl5ULueCRBo7gYoQBppWzpZ/XZDZGFZovBemBqIW16SC+E
	 j4fJ82M/cswwwq5Q9y6e9yxtSWrTjn3w3FMO84YffVILKELXcVoxq3Tmn9VTfShIoQseE
	 8M5zXyIDAseCmX6LhSR1QRkKG7wXbDTVrw80j+XGVXzIREQQP3U0zeq1+9PML4G0bLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
	b=g6S+pwK7qJxHoPAA26HixytAhQVoNxEX+p0MkITyXKZcPSaxV5Tfp+rc97zReaxvFm2a
	 2o6iXcdoavtW7lhBIqrfFYABq3WUCFOC3EXDyoddZI0xZS82sY9/4+vEzV/OpiWSSgpgp
	 ueRS7Sow64GOb4Rx4MpG/L1r+jbg0lMu3SEXLagk2st15HGPXmVvO2FTiDba/W4j2Ro+2
	 kS+Zpaim7VA7eZ66piSEzpB/qBuvF7bSSWGyFOFscyBSW6/ELm+uJPXUUxqBmjkjBHbvN
	 k56VeEklec6JnI75EXq+LtdO9c29L4qnhNNT7DziXWqWS8+fpSZEbli4ArTBJiI8sGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF83A606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF83A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAhhLssV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEL8fqZD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G6cm226254
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=95xUFy7PcOaTKslFajOYL6
	BzKF09nYec4yv7eMRDMzE=; b=HAhhLssVd3YFtGeEO7sgKgU459mEtegpp0+MrZ
	qSxu8CbT3N8yVMe9xV//K1RiDSkciVIqo91GcUyaK6Kn6tVU2wfDTlNdbhKe5aaW
	4xobrsh4aVIrZ2DpN9CNULrRPEHHr+go6A56j3T00mDyh7+qRbOgyeJY7NXb32Xb
	Y+mUogG8LHPSOUEzOO2QF9wUCfhobXpc0zzNTcC8svaBXF6q4el0n8QEe2GWd6jq
	JZo1AwOZueWuEw8yXfuzKoP8KAAQouboCNwdLtr/aIMWtOtiCg9CRv82FUjIdbHo
	Owzljss1a4X4/gEA6fl01G4hPARGEHCMobSfO5FJW/eAqKWA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygevy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55db3f05536so103375341cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725458; x=1797330258; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=QEL8fqZDupgJPJi+fGWr8n+COBsoVsuknp+4+UWCWTj60xgfI/ZYWEmvYAzshu098b
         iq1d4A/7RElSJHM1nya8PzgggN/uTsFm4kzsbNRBJ2jVJV46oc8NFrEKZCrxYJgrfDmD
         HI6kR3VvjucZDleEZc4hdz5kgjCi9qXRWIl3FTeMBkoHZFMlk/GzvyQ89yLDIARHpKs3
         aON0iyvaasC/lDQU8n2HL1vb80D1HS0k3DvRgd2UBk66yp4pttkGKnq6UffHxq6keNo+
         ImKj1U8+GveY1GjGnA15Slrk4w0SLxiMG0f++7sTc501x3XYNpC3eMiRpAXd25oRY6/M
         sCCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725458; x=1797330258;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=95xUFy7PcOaTKslFajOYL6BzKF09nYec4yv7eMRDMzE=;
        b=Tp1BjXkPcraIyw88ky6gk6xzSZqEaYwU5W+S6PgrozvXXQKDaIQ6O86J8pzMrl7TlF
         mDQamzY8YxybuzRqBcn+NO/CDQsVklzSRs6J3E5w6U3uiHusRomcOs1UQ3doiG0auTVc
         eNBqpcOfh/fCz7FBsXf3K9880f7AUDW7p6zFi7XNSp1QKcW3W8SNOoI4fSy6YBH0xO9o
         zGNx+ijzpfSQeJb6LJZLQy35gWy1ZvqBzqrjp75hdpX5S4009KfOJKKFallLvAnSuCLO
         q0snY3Ap0MYD/R8gLNR80SL/nYhgsG/JQbxSleqk+WuQbKZIS57WEeV3X2aMC2UhiO8p
         EEpg==
X-Gm-Message-State: APuU4Z9wEITyGOyvkxJWl9KjiLpKDV/XzmuoQXsPde6BmjDiGdlNvkkZ
	Mb8EvLNt4/B+aBOhjH6dgzov+1kN937lCSdZ691pdV4v/AmrKDynolYRteKfVfcaf6GYxS74S89
	9FJePdsNOca4Ooa3cw/irUDEMxo3DvZviHs9Q2b0yU8jX7N7z5QEGdMsFq5eWfpBvlB1b
X-Gm-Gg: AZFdTZeEvWiTb6qQnYJTJsdVnRDFuNuYbY0AygrslXqIuWjtaFB73rrCgSk4ZjDM/5r
	FYhkvckmSpyDLmRzh1cbTaTpnBVT1sbnbfz3baVboehP51luddpOz4pgS3GVpANFann2glN7MR7
	WVKbELDQEnrpqlfEZlvW0ug17qBl7fyhP13hpeiKgV8MUa7DOWOVUM0jy+Dw+14Xq8bEmGrxs4o
	LnxS7jbvRLtSm3dkYGa74/jxXW2z0myOKe+xjFtjevZFfFdUWjqLvz2W689dBWsXZYLXYdfhpeJ
	Z4I6E7He+z3lwBJ8lgiWhbE/rJPGa7to7maikeo7LVvIZNFQUkxNEeE1ir7RAb1YNHRRH7XET27
	p81ZF+/aGMT3tMHC3yfXCIoU4wyiIPs2zWrJ9o4W3ZRbCWx2opb9wtgkWTPENkwr0+84P2wG/Wz
	pCWiRwWs64nnMq93RbtzJWj/g9vE+mgmzMZBvRcyAHmg==
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355241cf.45.1796725458061;
        Tue, 08 Dec 2026 02:24:18 -0800 (PST)
X-Received: by 2002:a05:622a:5505:b0:535:f9f0:19c1 with SMTP id d75a77b69052e-55e38d7a209mr178355011cf.45.1796725457481;
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:17 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Hamoa/Purwa EVK camera sensor support
Date: Tue, 08 Dec 2026 18:23:50 +0800
Message-Id: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALbaF2sC/22NQQ7CIBREr9L8tTSUUkRX3sM0hpSPEG2x0BJN0
 7uLdeHGzSRvMnmzQMTgMMKxWCBgctH5IQPfFdBZNVyROJ0ZGGWCMrYnVvVeXTDdCONNo5XhtZY
 C8v4R0Ljn5jq3Xw44zlk5/Urr4uTDa/tL1af9p04VoaQWRh4axbiW5uRjLMdZ3Tvf92UOaNd1f
 QPqfzGOvgAAAA==
X-Change-ID: 20260227-hamoa_evk-2455daf43d86
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3435;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=LHI1g/TIWGPOY9lB3MH1/coXDWdGAicL/Dza+t7nBww=;
 b=kDSmjE6bxi/6U9CcUYgbjJkWjKavi7cPl9wkEgGaIlOCkCGnuXyamtN78emDCQDGec0TciMHC
 MAO2A0/u0BUCHN8wwIJI2OOun6y1PVkgEo/4LdGs/JtUQ3Zv2i5SS6t
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX7nSO86W+5aGc
 zmH1uoHKG6eE09Nl7MFyua57eCu1NH3ypMkZnMUW/DA8WFXDTxu1UjCoNzDhqhxU0dzhnvuriTC
 iqyb5QpaTOhijscxUpPeOwzaBa9lwz3Rj9AHXK4cRmB1E4EbWCfFeweXbu1Nne0dtPs3Rfu+c+U
 4TCFIsQXif0Oa0q3Rz/KsKAz5CT6XQN3XMYAtdQHRNkqtAU5y61aUx0jVVGng5u8YtLofU/IzuV
 kIJ27SiPG9FAXJBFegaqDcwA1y5WjXp0qDUELrJ8zvmiWFeBQZrOm3qqRwrms73cCVaFb603yqe
 vwiuYp4fZgnxPSEiZXBNuWYRzcgnj6audh0z9OruS7A8IqxGSPdzKzX7l3GOi3TwO3/Rt36kV0r
 1EKiVOZFwd/+MQgaO1QpG565Wxox7ISDLhMX/pCEdUXBca8zzvNhIO7XlYAgBecRUAhkwRjZmvl
 ysaTNyhZf9aAz+NP6sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX+udHt/qs8Xvo
 S3oQJxXwnKVZEI+ATAVZnMAgCqHkuRZt5UkvrOEdvM+1LfsnL4sNyqVW9QbnA+JIOPBzoHCKXuZ
 3ZleZYpMd67QxHPtYizK5Am5d837fS4=
X-Proofpoint-GUID: HGeJ8994Z0ONrCotvvHDYDIlq16bXpev
X-Proofpoint-ORIG-GUID: HGeJ8994Z0ONrCotvvHDYDIlq16bXpev
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17dad3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-WcVRV4RF7nLA08vY8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

This series adds camera support for the Hamoa (X1E80100) and Purwa
(X1P42100) IoT EVK boards.

Patches 1-2 are taken from Bryan's v8 [1], with the CCI pins switched
to bias-disable as requested by Loic, and the csiphy4 power domain
fixed to MX as it sits in the MXA domain. They can be applied from
either series; if [1] lands first I will drop them and rebase.

The camera MCLK pin states are added to hamoa.dtsi, and the boards
reference them from the sensor nodes.

On Hamoa IoT EVK, add the PM8010 camera PMIC, the CAM1 3.3V supply and
an overlay for the Arducam IMX577 module.

On Purwa IoT EVK, add the CAMSS node, the PM8010 camera PMIC and an
overlay for the OG0VA1B sensor. The X1P42100 CAMSS binding and driver
are already upstream.

[1] https://lore.kernel.org/all/20261127-x1e-camss-csi2-phy-dtsi-v8-0-2793b8e5138c@kernel.org/

---
Changes in v4:
- Carry Bryan's CCI and CAMSS patches: CCI pins use bias-disable,
  csiphy4 uses RPMHPD_MX (MXA domain).
- Move the MCLK pin states to the SoC dtsi as a separate patch.
- Add Purwa CAMSS node, PM8010 regulators and OG0VA1B overlay.
- Enable OG0VE1B in defconfig.
- Link to v3: https://lore.kernel.org/r/20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com

Changes in v3:
- Rebased on Bryan's DTS changes.
- Added the missing PMIC information. -- Konrad
- Split the board regulator/pinctrl out of the overlay patch.
- Rename regulator node to regulator-cam1-3p3, regulator-name to VREG_CAM1_3P3.
- Link to v2: https://lore.kernel.org/all/20260508-hamoa_evk-v2-0-3ebdca3e4ae2@oss.qualcomm.com/

Changes in v2:
- Drop src clk.
- Fix typo. -- Konrad
- Port the code from Bryan's IOMMU, CCI, and CAMSS.
- Add mclk define.
- Use the unrefactored csiphy.
- Link to v1: https://lore.kernel.org/r/20260227-hamoa_evk-v1-0-36f895a24d8f@oss.qualcomm.com

---
Bryan O'Donoghue (2):
      arm64: dts: qcom: x1e80100: Add CCI definitions
      arm64: dts: qcom: x1e80100: Add CAMSS block definition

Tingguo Cheng (1):
      arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera PMIC regulators

Wenmeng Liu (7):
      arm64: dts: qcom: x1e80100: Add camera MCLK pinctrl
      arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V regulator and CAM1 pinctrl
      arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add DT overlay
      arm64: dts: qcom: purwa: Add camss node
      arm64: dts: qcom: purwa-iot-som: Add pm8010 camera PMIC regulators
      arm64: dts: qcom: purwa-iot-evk-camera-og0va1b: Add DT overlay
      arm64: defconfig: Enable OmniVision OG0VE1B camera sensor driver

 arch/arm64/boot/dts/qcom/Makefile                  |   6 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso |  76 +++
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts         |  29 ++
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/hamoa.dtsi                | 555 +++++++++++++++++++++
 .../dts/qcom/purwa-iot-evk-camera-og0va1b.dtso     |  76 +++
 arch/arm64/boot/dts/qcom/purwa-iot-evk.dts         |   7 +
 arch/arm64/boot/dts/qcom/purwa-iot-som.dtsi        |  61 +++
 arch/arm64/boot/dts/qcom/purwa.dtsi                | 103 ++++
 arch/arm64/configs/defconfig                       |   1 +
 10 files changed, 975 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260227-hamoa_evk-2455daf43d86

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

