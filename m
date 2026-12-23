Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018694;
	b=lTmSieIkm+NMftger2gimAJL2IZU/JUn+vnrG1F47Aw67JAD5e8JDieC5ifQW0sveN+r
	 TpuEmew4dC7xIDroTn3BbFjpwEoziB9/oY+pS7SVq5bhS7EvZ9xFjEHDgMcLfv0Xb/mpd
	 MlmDeBmwdHINJsZ2Nr8yfGEusp90Cf0AW5XFUOPo30gyugJvL2ZhX2TGIntJNRjSKEpLq
	 Lml1d/DY6i81VDeXhb3+Em8Gn1U5dnUFgW20jUOAVGL8U81WsGCDWugtoORSG1leNgmyL
	 cNvF5Rem2x84e1/iDZXgqaFhhWGVJQkweyLe8zqTULeHfhZuzHis4EMJYM6xn2B7YXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
	b=iX2Uhw1r028At7g5Yxx8bL1oM0d+fZKI8ywjkQukdOCE7vSVIDfGgxhGRZzlN19F9uvN
	 MFRZzdQUVW8MBuKCqPLORsPcvBDQ79+MG0mVqvi3ibkDlmHLXRzELFHy3431lcZ1A/bdn
	 9CE9rMhOJAiOrszQJ8a9GtVNfPgaeub/lWsE8ZKDME2J/lO8lOmY0ZE4dVQ1iSJZ3tGFC
	 6dUGQK48+7MTkHdYdL0Ao+07FBQfwcxteWw2F1s6gfbdPQ345Re6eqgdG5auxD4o7qgPB
	 1LeYK8HCbciOVFNwQSxjVuiSrWtIejgi+JLn3pOpFboUaMD0Gt5jJ6TQSmbM0Gsw1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeMtckVc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YIuFDGs8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F32E606A33D
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F32E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MeMtckVc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YIuFDGs8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pEpP1019991
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLi
	SR6CYL6Q=; b=MeMtckVc/XokLK86uPYZk7+M5rLxfgK4fKNNBpAz6OYW4YkqISs
	yBuXx0gqCMFPk0MAI+4Ps2RzlVkEAh6HPuG5g/COYZOoXvU/cwNpL3R3/uQ8pdHq
	HrbY6KvpwoMiMLa2a8AXvdc+7c9LPwp7r34saugue+NVwUjYwNnRU69xaYoi9ja8
	H8sKYdCXxyKndqQi7PvjBeRkQbfvZde12vFN/NFa9JD6dJNEWvsc/YXsn6kk/pJX
	QkHxv9Bf/zHL46GRn3AnRLl81r5tYyxKSgxrpAubrNW4iZ3KXL56oBuy95WxSTXb
	d6S07oJdCdQIgmgGNA40RpI+c2ENc7yRF0A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rq5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:38:12 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38abcd4209eso2714446eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798018691; x=1798623491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
        b=YIuFDGs8XAm3tiixCoTjao4Pq6XvUUJXZVDtymHdR4Cag/L3iSa69FtlalTsa08x4S
         DrPmaDJ10G56sVCBvrH7CDhTwnLLy/S2+LFsWcfcX/jbPkyYQU1qlWXEs5xOzLXrgFRE
         T6i+SF2W7yRMnpOPPs3Pf6oQNkjBIWvKo/7nxiNiKXDK0Jvu3g+9w948q0bApnLhoO3m
         osOcsTz1aO6wy3/ZEezIaWUSbuHCMMasP9hNjFJcHXmZd8+zGvBJyWlfdEGYrQtiUUtN
         1YEGxxwyJUqqtuj0IG3fGbx1YjMyWmoTctStW2SWEX/VYj8ADlzNgEcBrPYF/4ORddg+
         MuSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798018691; x=1798623491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g0esm/Qyu0Hvz7DWL15XBTsLfURl526SSLiSR6CYL6Q=;
        b=lBjMkwBkoe/RL9vb/Ack46gaqjI2tx8h/CVSbrQiffqge70cXdVhyk/S2FG1PbgzUo
         XIXmRlkU6ujIqPPO9qHj/i7Akim8fTi60KCVYHs1Dlj29r2UHlaKdXQT1gUn4owtMh8n
         Vo5x5JQy6v0IRJ7NbimZBaTy1AmJMu/oUzr6DoUgfXvujr+shUgqH5xLzkA/Wlahx7IQ
         XQus013wCuvrjvSFO0hM28QIl/2r1BXrP2ODtSLyZRc3iHq5dzvIK1fLYSEbn30EwGoT
         PwMGFFf8tra94FL5Sjk9uie0qrrtaxe04CFWDyeDeXpfCpM7CQmTH4bQvNdlFsn8UTz1
         vKmQ==
X-Forwarded-Encrypted: i=1; AL+hErHa1mwioUKQhpNoFjrqxBu8FsBRZuc5pYCmyhDzZASayVFFbAkLe+tlPNMElDhvNHWvqHHGf/fZdZiwyE+T@vger.kernel.org
X-Gm-Message-State: AB4q+uErJiNSRHvpH46USHm+sbss9ouh1uJX3o14p36mawNIsf3Ht7bU
	93DwzKSXRYDD4H/p/k48tc9iHo0hayZzVrruJ6WdALliGJJPAClFxjD7jWq3StohJC22q3z07k1
	ooTkStmORnzPOJfYaoo5tr/qMeOJwGlPgVq0sTlru/LudhLkp/0TS+kZxM5YOKdKEGR4r
X-Gm-Gg: AZFdTZcTavSyRDQBHROjcKrcv+eGJDC09kpViIwbfOoStDmsl4mfDjKV5pcSpymYI/q
	xvALEpe6D+0SgLGEKP3fiHwC1SoVf507ivOZ0azfxlHRmLBuzLLGYWpotHXFYKoCOE08Z+juBRP
	fernFllP3vCwBCuvWhTIdtv+yVHnQpz4dNF8lUU5UMLNCKbgvSddTFmEDGD+AY6tx9QLXb5nwnF
	oTPL2GoQQXhBjXhuwgMrsJktfKNs4in7acem5UpWsHOcQZJitEjxAq4L8Gr6ZKlDHZMHvHAsnQC
	agT22fsvEnzqO9Xa3MwAz1X1D5sxtzPFQbChFBKs7LGiSHn1o+uQnV3rzf4Co1NcYI4eG9IKA7L
	LvqQXnW2Eb+P12axQeNZaYGdPr8kNzcKocQETXoLw+cUn7kFPCthaBT9R9wOY50Qfsv5/ntWajO
	s96ppeZQ+fCotuWlts9TtVm4zQIqJ7SiBcZ+Z0eUXrmYw=
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr6223005eec.32.1798018691147;
        Wed, 23 Dec 2026 01:38:11 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr6222972eec.32.1798018690554;
        Wed, 23 Dec 2026 01:38:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm2902617eec.8.2026.12.23.01.38.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:38:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/3] arm64: dts: qcom: Add Ethernet support for Nord
Date: Wed, 23 Dec 2026 17:37:39 +0800
Message-ID: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: F0B0wVzfwtRsjL_gjn9_bWoUPKG-CBBE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX0G4OnBpJVKKg
 SHrDEwE3H4ryEvCtk2GAIfNFi5PEoiZKOKPKcUyYfHzIetjyfSgRaaKl3iTfCffJ2jVXhMkqc53
 y52iyv8smF4Myy4lQwQahZikZTh3HDI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzNiBTYWx0ZWRfX5X5bZTArVCBr
 wESRxanHquCfQvAGvYRyt94UDVSW6WBpIJrphblQfXxEmhKy6/qSvpCD+y/Rczmb618yREiUjOi
 wBM5sAY0eAwIHkcytPWu1bs4+KNabUxxeJUjR+8k1f48N5fOwMw1bef/gDEzXadYH6i+xxW+Usg
 qQ8E9+1QcIqSWOnZTpiKIpIJJwML77pgwuLu82mesqzrhyIxdI5wsCH1vD8pTZ9YwmmbQr+aRnT
 Liqn7+ortOuf/SUV+/PzL0T/9hxzlidNRojk7W0Gp87JG5e82qyjlONJsizsf/IgUdIsW9QgJGG
 MxP9JRJOi8YtV0AHw+GW+sFBrCb+Cd4969zh4Lv+xs77z9RI7snWiCm2AScJtqNXZeWOS5EVvQP
 oZvNZbclOUQqdK9n2kBp6IICqzer7lhY6g5QEsxxpbBn6wZLhkY0NbsBPMhd6gZKomy3loZuvTS
 ectokEJ1LRZZXts1FVA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b9684 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=JYa65rC_vMi4O3EB8X8A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: F0B0wVzfwtRsjL_gjn9_bWoUPKG-CBBE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230036

Describe both 10-Gbps Ethernet controllers on Nord and enable them on the
RRD and Ride embedded boards.

The SoC description adds the two EMAC instances (qcom,nord-ethqos) and
their XPCS blocks, plus the SGMII/USXGMII SerDes PHYs they use. Each
controller gets its clocks, reset, power domain, interconnect paths,
SMMU stream IDs and DMA queue configuration.

Patch 2 enables both ports on Nord Ride in fixed-link USXGMII 10 Gbps mode,
for the onboard firmware-driven Ethernet switch. Patch 3 enables both ports
on Nord RRD, each connected over USXGMII to an Aquantia AQR113C PHY on the
controller's MDIO bus. The PHYs are described as Clause 45, with their
reset GPIO on the MDIO bus node so it is released before the bus scan
reads the PHY IDs.

Dependencies:
- [PATCH v4 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
  https://lore.kernel.org/all/20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com/
- [PATCH v2 00/11] net: introduce Qualcomm XPCS support and add Nord Ethernet plumbing
  https://lore.kernel.org/all/20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com/
- [PATCH 0/3] Nord ethernet followup
  https://lore.kernel.org/all/20260923084921.3942100-1-zhangfei.gao@oss.qualcomm.com/

Changes in v2:
- Move the EEE clock from the EMAC nodes to the XPCS nodes, following v2
  of the Qualcomm XPCS binding ("csr", "eee").
- Drop reg-names and reg-io-width from the XPCS nodes, which the v2 XPCS
  binding no longer has.
- Move the SerDes nodes and the EMAC phys/phy-names to nord.dtsi, as the
  EMAC-to-SerDes pairing is common to both variants; only the TCSR
  clkref clock stays in nord-embedded.dtsi (Konrad).
- Enable the XPCS nodes by default in nord-embedded.dtsi and drop the
  board overrides (Konrad).
- nord-rrd: Describe the AQR113C PHYs as "ethernet-phy-ieee802.3-c45"
  instead of by PHY ID, so their abilities are read from the Clause 45
  registers rather than limited to 100M, and move the PHY reset GPIO to
  the MDIO bus node.
- Link to v1: https://lore.kernel.org/all/20261101080413.1428016-1-shengchao.guo@oss.qualcomm.com/

Mohd Ayaan Anwar (2):
  arm64: dts: qcom: nord: Add Ethernet support
  arm64: dts: qcom: nord-ride-embedded: Enable Ethernet

Zhangfei Gao (1):
  arm64: dts: qcom: nord-rrd: Enable Ethernet

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   | 108 +++++++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  36 +++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  80 +++++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 302 ++++++++++++++++++
 4 files changed, 526 insertions(+)

-- 
2.43.0

