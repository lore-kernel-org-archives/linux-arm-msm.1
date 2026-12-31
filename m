Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710734;
	b=E2CJaLEzpI4sfem/uIUnWN9wHtrN4CshOby0Fya8OVf28Gh2Y/cvEEfUaYRBpER+yRnf
	 gkcWaA2pW20ZZvMuHy5Fx6mZZYV8MbgduRSC4TViqrzJEvK8PPSkpQdFan9zoc85eONpL
	 dTDim8dM03IvzuhCNFVx4xFxVACpm5S85JnEZLDkcmUMuuWvngBePoE5jHhflFdEZu8tq
	 D6dolG5XbMAjve5pstJ6x63Ej7LWPQlaOSjD2yf80rBp/q7xpdK63mRf6ABzE4BViPRkr
	 xVgQGo+lBYIGz5ADZ9aYLd+5uA021YTxQLK6VEDt3AoexumCbj0Vt9tXfiK6SnCyHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
	b=StP0ENgFfeyHeX70Tc39u/gqOk1sKd+U51Td5RljuEXKHN6mDZJMbYyEqhvSgiDJQF09
	 uWg2u2fg7PC+AmvwDX+vVnSjI/4S/FYyJBWbur7T6+C6XMqWyQ5puV1Tgzy6aIhvTjjO5
	 tO91yrsmMSlqa+qDaD9hBvT5D6l3Oidhhob8iqvwJopO5/pw0vNEpqc8r7C/5pPXyL/JX
	 xK5hEOgXbIXgrj9HzJk1xqEybCL8E9XK8Ese1/5c8kaDXeXITQbzkXcGwyBCAcR4nn94q
	 QxO/emrlGaEdzSzdFATsi/7GahpRjYzguOMKAWuUmyP5+NgK1iaRzASxViO5YFgmoew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1E3606A68F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1E3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EWI+wiKT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBoC5OTj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VaiY1358083
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=m1XOx578BRA3L8zYXWgA99
	FdOR06Y4CJQlwax45Qcmo=; b=EWI+wiKT48uq/TdtTgmGmn78tUoM+O6t+289IJ
	gSKejujDUOI6DXarwfhAXzvRqIKalX3mZZE0h2dEHZfMu+jSL0el08OFT2DMIBrP
	YdXVaDPRxYINF2aaCkN1Hr+9GvOe+DZn6jNqd++qPD62MVMRen2fgCZTVX3QQtGC
	9JOS/wSVwL3nVS2UXm17EzJl+HEgpZlOzLO/nz2EPuDID43TQBuLMve1hjMnSVwH
	pS979xR0RWmxA7pGvHPATB1//wrnjY9FWoXSsmm1rlvnEbmAGx7DOqkntGrssIyM
	C3Jao+UT4G9JvDTHpWLXTJuSA84RrfWbQslUo8pkT2xP8X5w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kja4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:52:13 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2ea96a96bso1114729b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798710732; x=1799315532; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=EBoC5OTj4sodfOX9vWyNL5SYfp0eabijLcA3dHUyMumSFo2O8QYEwTyGI9vyuNBRdM
         NEmNmHmFwITB/ie5Ntgu794HzjrTAmGhEqHX0KvDeASYByf6vuJ9fk8unlcI7Xar6WTc
         gCfRzowmcS2G6pG/jYTazEXy9hL/Mzw1gGy8Mu0Tb8GC41nqSIlUtFSjwEkDJz5GglA0
         rDaRsegZ4VDfAkMWFcWvNlMtz14NIUZLwHKZwoKQlKhcf46Cn8gqA+ynbvFi0bhn3l9n
         Fp9E3ksFNnkgJ2el+d18SdEVV7oVa5WVOFQGEBVJkqk3Ci96HLeKuwv6OrnVCa3E9NJF
         2tcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710732; x=1799315532;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1XOx578BRA3L8zYXWgA99FdOR06Y4CJQlwax45Qcmo=;
        b=WlgSkvsiYWq8Zb4FLryd0/hfvwy/IsUtpfdE3JKBULzovvP1fO5lK92W15kJgORMb/
         Y6WGhmTh7IZAOvOnD/Mb6+F0SFoqKEIhnL1hgwCN0i1NZXwixbrZ+H/AuRU2lT5u6uAy
         3LY+mGaos+dL9e1Qtd2HxFFix8L9OccR1FIqmq3E/2cbWutbyoybGV+FZGDS8Ed6UvXF
         OtjqmyXSa4qDbV1CMAs/Zv4EvOh2dL3vrzrh4rPztavTKddefc/+gkgjm3Vx9dF6fo+n
         tmxxqabW1pY66nadNWZ7ws68MlCcLqL0/uOB25IZAm46EMVbcLc3MYFHY6KugYuuT+dG
         9/3g==
X-Gm-Message-State: AB4q+uGv0yaHi+WnGyE/bTry5tQOdlIr7kj8g1LGalUnUlP4jEAK09tz
	GXGPs4Cs+EE/pGpW8CGyTHnDKTMpvd2ujZtc9BsLay3Y/AeXGAR4FgqZNWLqklL9et1xLrqUhIU
	qiknO8SAGE9CqtH1ay4Wy/FpjtsAYJv4g6Bbc1klftLb3svn0ZJYE39A4JRUtO6YytcMk24lrgm
	BC
X-Gm-Gg: AZFdTZfojbHlPoWtjt59/hcP8L8gcKExVLSKEyQXTpL2b7yWsTdaeawcSfhhL04u2pt
	VgiMJowxt8u6aVtlRohn4VFEOag4LkrR7XfmeaEMFlh17hNW5Xnf1eou9GMCsLlFUbDZ4AhG3xL
	hmMEHJW2RBOMn50aOoL1f9FxSGuPlTJmbGDtmirhZ782VF8oIkL/2gwB1/vDg68A5oJGWFb7eSH
	IZNnG4Wa6s4F8aO0OgEpA7Kcfq4yalNmQUXIIA3xXhKKf4OfWOaWhVidvPMISablWmI9MqZkh4v
	dzDKHJxuPvF0qqWE4ZDz+zeAnBXZx+5Cn4YEcMGmRlsHYmNB1NfW0f9Ihet8q5aJM/dwNalW7Xc
	Pe3dYtFxsTBlJiZLX7piwXJPPIO5WwlRZ8+e8lXGucnYw+q30dK/UAVk2HzHVw/HhFW5wtbSPQK
	i7ies=
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369855ad.32.1798710731982;
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
X-Received: by 2002:a17:903:3d0e:b0:2f7:1d68:7994 with SMTP id d9443c01a7336-2f7659e9d38mr169369695ad.32.1798710731449;
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm239143735ad.72.2026.12.31.01.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:52:11 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: [PATCH 0/7] Add support for Gen4 ADC on QCOM boards
Date: Thu, 31 Dec 2026 15:21:53 +0530
Message-Id: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALklNmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3fTUPJP4xJTk+JQSXXMzI0PjxNRUSwvzJCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgDtmQeNbwAAAA==
X-Change-ID: 20261230-gen4_adc_dt-76213aee987b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710727; l=3048;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=/xDol1Nc79YEOu9LHxW0U6O0fMAUvotvHy9prEXJAI4=;
 b=WBAcXXwXH6i9UcJ1y99vXG1Kb0nmthZtW+YaCp1w+S4NwpouPnttVw+JY14NnCEuqxHi99P7z
 QdMeQZ1NhoPCKYbagGltgt8HKMVOdXEPRL2IHbDQDV5e3mfsDClxD6h
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: W_Q0BJknLjRg4U1I7y6frMU4mIqzlpMI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX7VCD1rJjVKtu
 D2HG16IJDARhNAn9EoXDrxJ7YceGOiY5wPZ6z3tjZcWGsCwAbYJ3j8Zn1geOC/x/Y0UF92CKpem
 /kPfJtc7/hWJMsKKjSAo4kJSAtTUVN0=
X-Proofpoint-ORIG-GUID: W_Q0BJknLjRg4U1I7y6frMU4mIqzlpMI
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b3625cd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LxGXP2qWqTv1f_SbipAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOSBTYWx0ZWRfX9GGi1a1iphlu
 vLwl3g+hDxfZGZX/bJMCzmi6HfKksI8DGUGRU78fyZbCpvRMoP2aUjPwSFNhEyP2lSN2C/8wSm7
 8d+YrWkjWozBAh9GrtaU0BrHNavCDlsliKJredcvAA/As+Sd38Eqp1VhmYwN0ZcqBU30fT1Txwk
 dE8joJwPC1tdymFvtSSIcOo76RKvup0Qr6uh99gPtJgwxmHkZCVhje8iN+5yQF6FKQZ3DvKVO4p
 b/zNGbhOWT/Lju9j05oD1nBEMT1rFcVZFJSqB3WI4iC4HlRuKxiwORlye+Hdec+9RFoaeJ1omg1
 c3Fu4VRZtcsjKMC+PwmhwvjuulZ6H1zb1b4KlkMy2CxMxpxl6bFB89+wA78Z+kW9CVpA2OYFTp6
 CGZs2CaZZITLgb/3Zx+QjXbFtSlXaRImGdl93pzxQydowySNsCO6npNu0Ykc0+gMDegBzvrgGKH
 7KIjTBkJnXXB8fQedCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310039

This patch series adds Gen4 ADC channel macro definitions, and ADC
support in device tree for SM8750, Glymur, Kaanapali, Hawi and Maili
boards.

Patch 1 adds ADC virtual channel macro definitions, which are used in
the "reg" property of individual ADC channels and also by ADC clients
to reference channels. These are a combination of PMIC bus ID, PMIC SID
and HW ADC channel number, which are parsed in the driver to identify
the intended PMIC and channel under it.

Patch 2 adds the top-level Gen4 ADC peripheral node under PMK8850 with
four ADC channels for the same PMIC.

Patches 3-7 add ADC nodes with channels under the PMIC instances on
SM8750, Glymur, Kaanapali, Hawi and Maili boards, in that order.

Patches 1, 2, 4 and 5 of this series were first posted with the
ADC Gen4 driver changes in this series:
https://lore.kernel.org/all/20260731-pmic5_gen4_adc-v1-0-9c49b2eea6f9@oss.qualcomm.com/.
The review comments from Konrad on those DT patches have been addressed
in this series.
Changes in this version:
- Added common channels (offset-ref and vref-1.25) present for all PMICs
  with ADCs, in all patches.
- Updated all thermal-zone names to match actual thermistor names.
- Updated ADC channels added in Glymur patch to account for PMICs
  present/absent on Mahua, Kalambo and Glymur-sip/crd boards.

This series requires the Gen4 ADC driver support series at:
https://lore.kernel.org/all/20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com/.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
Jishnu Prakash (7):
      arm64: dts: qcom: Add header file for ADC5 Gen4 channel macros
      arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
      arm64: dts: qcom: sm8750: Add ADC support for SM8750 boards
      arm64: dts: qcom: glymur: Add ADC support for Glymur boards
      arm64: dts: qcom: kaanapali: Add ADC support for Kaanapali boards
      arm64: dts: qcom: hawi: Add ADC support for Hawi MTP
      arm64: dts: qcom: maili: Add ADC support for Maili MTP

 arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 ++
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++
 arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++
 arch/arm64/boot/dts/qcom/hawi-mtp.dts       | 438 ++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kaanapali-qrd.dts  | 372 +++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
 arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
 arch/arm64/boot/dts/qcom/maili-mtp.dts      | 380 ++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/pmk8850.dtsi       |  36 +++
 arch/arm64/boot/dts/qcom/qcom-adc5-gen4.h   |  96 ++++++
 arch/arm64/boot/dts/qcom/sm8750-pmics.dtsi  | 354 ++++++++++++++++++++++
 12 files changed, 2309 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-gen4_adc_dt-76213aee987b

Best regards,
--  
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

