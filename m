Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929492;
	b=qdXTlKmHLjd3kamV+w+B6dVU+kAw+lwzttqK30MrFF32aWxLRGDXYmIPsRAgBrQMqnPS
	 8QODKZY6HdOaGfzPEmxi+1mlycOtyssF7NiZu8deb3IQ+f8DIZpQ5Uwvvy901y7WSBF0H
	 5epaIrVI+fr7EatIBiIewdVTRsWLUtgvkf3sNJDOvCS7NvdCG80zO4pB37vjaJSzqP7Ut
	 5LMWYO1rDwuiGtB2B3Ku8+yFOu34+RWvDeddFv7HOoI5S1dYZ4n6+3trQPmgCrcw5HSWd
	 ze6dDOppRJPvG5LYv/gcQPs/bJeGcYG4YG9j9gLQakESdibYCHB8mlhGr3GJMX9StCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
	b=140s+8tWd6Cs49qwD333reM9NBgzVaS8eUMXeK4tq3g9YGkPSsZU+mVvUX3mR//5gTRk
	 q8tI+i5kPO/qypJbTqrktp0wxLsjKVLmFBB6RuFtiHrrR+VOoMgx5eBKLiJsoy1IZZdQL
	 GA+QlZ41q0rgONqtSvQgemJ+VC9itCp59tpRXxlxaW198XjzN+sDtYKn/Y5F6Clod2Lpo
	 TiBXl1cMFaT+T9XxTsLl7rcLK9nPM/kYyiDKpFDS81tZwoDFnPzdpJIaP9l5QL1xUdO36
	 4VqOi5yLVLukoGs5R5s4td1EULWD2Q5zRTl7kERwB1JLjLKNbdu+BkX+4bE3f3VU2LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfsqrVv1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx7vKCj8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF70606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF70606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfsqrVv1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dx7vKCj8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VHjM1682183
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=; b=RfsqrVv1i7I8D8zc
	Lef6tFFG/vGJzAqdWgJekV9bEMF/CVGfQz0EvwvFsllJJ7oPRl4PhqZh5EqdLHY1
	GxyGyC7eP2d3TzjvEUAHpecrGSJpR5VeqqfNAfdJgOcQGxhSjL+CkBBnc+eWdHT6
	PjJcZmTo1RJ5yvrCtqUYa3XgNePGNCHmWtitekTgKKqxp0CMkN6NKRcfDJPdoofx
	FKxtL89JytASgPjvJCBUmHKL5IlESOir+2R+nZkqpclqv2esuEoMfbW53fq23oD0
	C01P0yHBwmX4QuHJ9NIyOiMbkkwHwwc9HJcEKzKUFBn8oyemHXn84MJiwbvxkktM
	89gPRw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wym6sc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:30 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so533383b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929489; x=1798534289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=Dx7vKCj8vDaed0ol5P86izm/NtDRP+RT28If80+tx9js4+7TROI/YcPMDjiP2GaUwo
         e5cjPMqJaO2Ih7xQFDABlTde0VI245YAkYnjuZSzp3rLSFoIWIJOZkCrwDL7gGrTLA/K
         T6DjuLs7Hc1S033tmME4VeVZf7uBZ9lYfnEfu5PH4FjpqeW/ZSdMudFP3DxbvW7CoWmx
         87xMqrX1bIqxVb8AwLkpUGgdTfZ3Id3c2/Jcbpy8ZJL32z+vGPQ0ArRc1psTBSGMVYQ3
         JBm8dN/XyyIWBGS9YV/V04yiMvH5tRWDYtOcfc956qMsePPUeN7nHl+PuZRbWqkxwNSy
         EmxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929489; x=1798534289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kwSgIbTfLZWTm/LVGJrmMgleN0ag9MIKaH6PecnGW8k=;
        b=udjGkBotd89YxGiLl5A9tCHwatT5f8kdAw5VRiUbI5IjoiXYRven4aU1KunoyOx9oj
         ZYxLi7bSWAXln8SZ3+Y9JhiJKuFtOSNOR8S2ZSt21iNRqDad1wpYwQXCAORLO+FLea3z
         a2C5TYxLMOVmX2rFY5U+n2SGtiFp+H1ASwCGL7Gxbnij11eDxKz74mWFUw8LJ1nwQccH
         +iygOhd1BVQ67ZPygOjG1RRncz2sBK8gl6v1ifHg9mlnhRBtQJq5a+KCog9dGwjSeEMk
         nDKHlJu39I/fva87ezo1RgfArucITGXstN1FLGU9+zuNL3NTSRz9M9F8vODyIKezsHk2
         Oppg==
X-Gm-Message-State: AB4q+uH9BJSnr1tGtb5yAtcXQPZ0hc2gNCVDajfjfjljI63f15KekRmQ
	n9eR86QSzMxWlD3iQeB2GAqAH2OaM9ETcQGI6+VtKwD/cT1naPrGvrqzA7tONDBQ880jhmttaFu
	nvaseEUPB10WLjuVNXvO5TdQ715ac6Or6mSg94feyDPgMThgwqnlIMx/629hAxjDt80OG
X-Gm-Gg: AZFdTZdegtXtRHuf3cl/sdn7rd/gFDEkKdymkGxnhPdPRDmpMZ6yl8LEbZKgzo+XCY4
	Xrgi85vwRyuRSO4J/WZiTJ5ACOUXtZeUKtTA7csJeHJG62i/1eu2L9dmEi3G4KHQGhyh89bhq4W
	ZUfpDdm3R7SiW2bNs7+ldSeBFBch7fHURRC+6S4/q/JuK56SSUK9rQ5gpW7BBoQSgr7DdR2iaSD
	e2aTaElYk116iVSI74EuO2OkO8fBAjKCv199jumCKpumhijK1xgqka2qaJDsnxySnAo8NxhyA7l
	RcPzjLd0GjoVnpLLUvC67Fmkllf/mTA24D5d+1F7nxBg48TXfWy+10SHxHAVrGrGRQW6hWA08g3
	ayMhTviMZcBvMdZ5mu7l7WYiW+qgLtbr0lewmETPTiZ31RfGmFPcevT+mpRPTMV+pxmWjwGOzXg
	+eRL0/gNURGGNJlGivJ+1OSbCZ
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261600b3a.30.1797929489497;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
X-Received: by 2002:a05:6a00:1789:b0:8f2:3e45:5059 with SMTP id d2e1a72fcca58-8f274d9dd2fmr1261586b3a.30.1797929489020;
        Tue, 22 Dec 2026 00:51:29 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:28 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:17 +0530
Subject: [PATCH 1/3] dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy:
 Document vdda-qref supply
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
Message-Id: <20261222-nord-pcie-vdda-qref-v1-1-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1006;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=PpaECdifnkL6qQF4nZ/EPsaOGGy8DJn0/IzyA2Mp1r8=;
 b=v7k3lIl01JXUDK2adukALLpQJ3sMIeBZSju7BCijrghEER3mVgbYZpuWMJdp2J1MHuu74ilND
 rprJ30OR4SNAVeUomO8Ek8IDBPoJ0vKOta9QD4VKzWG6GhHpBSxLb/3
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXzrKmU2SpRj0P
 Zs0Cec4IBqUmYcYxU/R8tid9d8m+Vino62KNJch5EqkOHC1AF4wn2xO00rsnIypac3x7j63pLUb
 EtqKRkql7Kjd+QCfe/J8Th7QQqAvjBo=
X-Proofpoint-GUID: nRKhC6dETAiEy_h1dtjn0K6cCVkBj2f2
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a3a12 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ZqxqvCpSxqKBiQN5LIQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3/aYYoDsXKvt
 NbTc4YoDjIm2RetCZA7TgYLN16swJTT8MhJkF3KITfhELWICLWXgqI4oiJT0WbQ2ARaeL58L5pr
 euswKVzEkpruQ47pSXRWzhtEGRFgItDZmr68q3S8co4xiy10rs0d6RQSaYpjXUXkpxvTYv+loKX
 OFf2xiqMY5WAebX6ltDAPBS9mXhqw7AZtqbktSL0xEmwczfbQIMnnDpUco+P3eaN5bn4dPKj9/2
 NuJcpDjQsjT+6TSBWeIS2/ZRRMscgoGsvnsx+su7Rvd3BGAmdlPmRV1SUOo3gbf1HqNVIBBNrAP
 mRLWNUwJjagNkLhT2OKuD9EVfyr4vcDtKXxO2ICvXDcnqA1rdDV2qKISL8k8cEfdYgYY/rIekUW
 wr+/VWm4w3NgtaU1R9X8VZD4JiEVJYPBq1CFTJiHArnYDNgp3nNgWHztH4kGmUFihaxNz8ubLib
 Gh7xlkfNIcB1LQkQU5g==
X-Proofpoint-ORIG-GUID: nRKhC6dETAiEy_h1dtjn0K6cCVkBj2f2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018

The reference clock of the Nord PCIe PHY is routed through the QREF
(refgen) block, which is powered by its own supply, separate from the
per-port PHY and PLL supplies.

Document the vdda-qref-supply property.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
index e8a779bcfe83..666f9ee0f4c4 100644
--- a/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml
@@ -100,6 +100,8 @@ properties:
 
   vdda-pll-d-supply: true
 
+  vdda-qref-supply: true
+
   qcom,link-mode:
     description:
       Reference to the TCSR syscon register containing the PCIe link mode

-- 
2.34.1

