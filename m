Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247296;
	b=I8+pN2Kr0o2O/ubjeStFz8pbnLtjcQpRtmn018ceHqQLaeRLcHLuo3BDnl3sb0gmKd4M
	 NKJlDwn4ULOtYCdyQJ/qXzKVeBvbBWVjpA8kobVTcsaugvM/w1dtQYgg7K08kf4jvl2Nx
	 yTqYiKosyXGs02MmZgKr3wvK+7LxlqdXggwykqBp9oUMAvIPYjO9r39BNPiqKJQ8m+ocv
	 AMJqZR0imRd1T54bKDck7CbuODOhnh0K+PEZuz2Dh4H/FRE9L/ba0k5WNbYKI+V3T0yMP
	 YMtD19qoIPWyHr5wYu0eia1I2hxl6D8uSqygokY5/MG2fZ/T8vYoG71YlqFTQLV0Hbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
	b=hkRbAUt17yM6zUbAkyc28FSifQ8a6W2MG6Jai6WE7sZvnTEoIHt8HKAOKqdBE48L3O4e
	 xuP7poXy2fVTxnFDxJ5DRmLRn1vFzocZ8RV2yrxwHDBWF+/R//w46C8EW9RgVwxO2z1kQ
	 DTFTEE2RggbWWvDDujbQKrgiZDrGhMmllYMnaYqG3I463Tt0vjd0hjprdU+9SMs2bBbjn
	 LaInRCjwn925KDGLW8rUgu+mTFAjWd+OMqtCKqgLZ0H25c2loUGkEvIxXIsoallw+mjYI
	 6qngdJpXhsHePaVG2jRyDJOGt2Tr/JFPAYn2ASRYbRCWVNSQLbkvLk8BkPcQMY+3qPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA2F606A6AD
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA2F606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKhT3307667
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:21:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=; b=Yv7Kxetz0Uqm5s71
	q84vCZhoBP6AFqV6piAs//XOy9LpJXfAJpJ49IQcOkocfTe5dtSiNI5aFRw5fivO
	UQMH2tq2EYq3ZWYPdU3dUMTyS4zZ0TBSp7nsC4mkpWPGCF+d58LTSwG65tAsJaNC
	haXp3uQ3TZmmHcrZ+XeLoERiIvLhFzHvNCC5NZ+o4A9KCw69kOx/EX4ucuuDeBJ9
	/NMqA6QjoYYwHAble73WSrHFe6bJS9wPO+oKSirjDM++wTrxF1b2uYw2CjV8ncKK
	h1YAwac+OxUnlPCiE52nZkkVwP+BDxIrvdL2ZI0r4RRI1JO0pebMnH+DFsZ8yFWB
	zk0LVg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98jdx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:21:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso2440440a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247285; x=1797852085; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=eppVmBrYlqBfwG6/cilLXj5doYU9uKq+A1Q49TQv3Uo9p1i9YUGMV/dP+jKxvJkWBh
         FBsQiorJqEJjezBffG7XL3bGKOW81raYONeoUaOVtATTzmJjLi+JBD68qTsv99GUWxHY
         S4HgaQhOFp9DPa+IyIKz5ElhDzyw9HWRKqIIyPX8VEsUMPC2vDzZd06u7OxjmkiDX/qu
         9fqiyJR5wylxoLR33Lj7oYWG4b7gfJdLRP7ncQnKwPeagK/FedAYcN4GGu+CCcm2CxM1
         7mxf9H9HAf3NS2Ass2J8ShUzI0lz1ZaO+4xjrLg8Aqf/34ef4T+mnORfw+Ak5K1pZDtb
         91yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247285; x=1797852085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=gwF/OB+bH5bcuE1sh4nJxDKE52/eHMtdO5urgSJVGnolXINgzdxZkFoRbq6bO+a5Z3
         qE8DH8UO7A0mATWkcDpltdVzL8PolUrn47xs1gNgqF5uLkMtdQE8fAE9rrf58OtGTBHA
         Z2UD40Rug/hBZ6X61gfKYUPRlPehgpurDxhO/9Jgd/gbKEtFnjrcsL0o2T3dfcsN/mn2
         vgzRa674Z+yWLWLnKeouoAgVUOCVKHGRUcHEN4e0+VklRCQdG8GOuR9Jnyg2oI+snPfT
         F1bXBbkNebjAGCims3cYeVd61TU8VM+S9oewLCAZurTw5MKKh1ErmSaQEUGe7uNqVn3j
         W0rw==
X-Gm-Message-State: AB4q+uF+EqES/tTMshXCMfz5OKiXgk8vCWJnziVlYfIy56T47VhfGtdU
	G2P71X12zyUlQriHdd73cHXbL4tA7usUWJmwP8E6AJxyOJc4TzzTnBIDo2YfhVCEMYqdgl6Kn5O
	fro4GC+fPGeuVDZpY+DgrPfAsZWvypcCr2DRmVtvTmbFdoUiZhu52yQlK+CkGgYg1gvNe
X-Gm-Gg: AZFdTZd7FycLBAj0qp6IvQ1kSuT3gqxrCd/8jv+Lsvu+i2Q6HbaZ3VSBhsvXGN9syO1
	MZ+V3ljP06LM3a1w5WYOwy94DoOZFgYQeN726lNFF4IHSmvKVULJsYH5ZHQAHfXdtoXxEOwcia9
	LS6jJ5cHZaWsnWdgRh/otx+TvtD2wUKmNK0lgxgvX23MbFDIeEDXnY5p5RcuJqdBCB9Y6kDw9VZ
	bJ+2PxJPZH+cbSaN9RQMBV24oZGhJc0iGCExh1PA3YOKsi597ghPcssZHDHjKT46wgUYi28HC9d
	gkTZVcWpgEPtZwzbYLGk6/mO65nlZGKJyc1t5/sEkYQvwGtGp1V7lObDvLNJsz6GUbDCsMhQYjk
	6VsJ1hnVTSi0h2PBhTHdVaVIQkhgHoq31b0fPFFRgqdgWWzwrSHg2ifN57F6Cou7FFMQnJKvs2c
	uBFOd8HQLB
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277319a91.63.1797247284945;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277290a91.63.1797247284500;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:11 +0530
Subject: [PATCH v7 1/3] arm64: dts: qcom: monaco: Move eMMC CQE support
 from SoC to board DT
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
Message-Id: <20261214-monaco_v7-v7-1-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=2607;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=A1kKJ6M6WXV/cS2G6squNGfys9xBDBPNlWInnR9b2OQ=;
 b=LP/+ZyR2Ltte32QB5jbdFy6KODrY3yKotMDq48won+3ZMGcCWjMkmHga++7CkTMb+nA6RXHZO
 Jgo0chIl6q5C+dZz9BEKh0xesfSnCl9MLXVS7+s/2dL5lwX+3CKwU8Z
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fd135 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=aGigY-oVRoDAAVteN7sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: 9t90nnKDP9i_4NUBDRUnRn5FuA1hKf20
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXx03ykg/A0WRq
 eusUiyN5xHvIUQ5dIV0bzGEwmNnN50Q/hbeTjCdJjgzRgWpE96VW7Opy2GJ5CJ0EwDPz6Vi2KRr
 dwezB6dCZTc2X2kkj67FVlzGz+WEv0SaMyhQxXgbe+dtJWXk8XeXj+daOsEdmP/nLGxuI8VA402
 VW8ziCReQNZ8E7Ox64kVmHCccoKh2i3aGOte2CQDuwEUrmEKtVYw77dD1LfCub3B9ZWeFk2IUWK
 lEq/6m4Qcyl/XQtShspnU1TOlRynXNaeknEB8RnTMBphaK1Zs8C+BW2WvpPa3DfK2nVoI6rTCBf
 GhTQ+/6sX0XASWTXB9jTjrjQQZj8RBie0OQIR4RIEOxh9i34ALLyhN+jUS73RW4OgZDZFjtfH2i
 YsnqWxiBtEkueF2u2ALrdWdoHt0zE8pgPWYwmNY/SwDbE2wTkurw8GAUVg51960d0YrxCxU8mB4
 AYqeEY4RHUwZdUB5CuQ==
X-Proofpoint-ORIG-GUID: 9t90nnKDP9i_4NUBDRUnRn5FuA1hKf20
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX4GBzBUd7dgOu
 ol6wf5yXkUFiyHU5u87UHUSwHEp+moxMMTrxSDR/xv4eL4LUUK2xvPIc5CLgy4eRsVSrqeT49Qu
 50lktyXOyPVeegIHl/TgO74lPuFOReg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

The Monaco SoC SDHC controller supports both eMMC and SD cards. However,
the 'supports-cqe' property (Command Queue Engine) is specific to eMMC
and conflicts with SD card operation.

Remove 'supports-cqe' from the SoC device tree to ensure compatibility
with SD cards. Simultaneously, add the property explicitly to the
qcs8300-ride, monaco-monza-som and monaco-ac-evk board device trees, as
these boards use the controller in eMMC mode.

This ensures the SoC definition remains generic while enabling features
correctly at the board level.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 1 +
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 1 +
 arch/arm64/boot/dts/qcom/monaco.dtsi           | 1 -
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 1 +
 4 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..974ad3250ada 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -761,6 +761,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s2s>;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..da2d9f613747 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -315,6 +315,7 @@ &sdhc_1 {
 	mmc-hs400-1_8v;
 	mmc-hs400-enhanced-strobe;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..372671e31cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4899,7 +4899,6 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			qcom,dll-config = <0x000f64ee>;
 			qcom,ddr-config = <0x80040868>;
 			bus-width = <8>;
-			supports-cqe;
 			dma-coherent;
 
 			qcom,ice = <&sdhc_ice>;
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..54770aa7376d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -721,6 +721,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s4a>;
 
+	supports-cqe;
 	non-removable;
 	no-sd;
 	no-sdio;

-- 
2.34.1

