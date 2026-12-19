Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655163;
	b=EusdCj5CuS98n3UKER8OmFp2D5y/MrnMzJ07wQTWPc6CmmmmRc7QmXR4jHHIvxK5L6KM
	 Fshmf/IvXjJ88SeRX+ynn9IvCzcB+TjaX0h/Y9PKfY797DfGqpuBYQHQmgyNyziElrbdH
	 Vw5v9170u66Pje7LrNH5TfYlV8KdXgPdokYJAaIyIbqUhlIwwDJJwyNuPEb8WaW0Sx6nr
	 P/anZUKxUKMxUAj2iu1LDQMZhaKTp0TA6/hips9eG/cTZZbWUr4nYNfcZ2Lb4f7SI0xpn
	 LCMdON4EwQTwBMi+3bdcQycieJ6sI99p/R+6Gz37JraLk6/DaeMEIKLFULL6+2Zc0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
	b=nNLYN6ZyinN6FIws/IZq2d0JhMeJV88aAw5dTdJzSzbdI+you2qxWqqPglDTKnCJB50F
	 WwOJxq4tHtbEeJneHi+YO+9coiT1Cbu9gkDXZ2tAV7gpkzjQiP3lx8jQzIEY9NwcxIGPi
	 LWmW+9gZ9+thhssDeZidEA4LGVsGrN0WUYZqcGjhHNTEgN8Uld90fFiEurtPNylEUVLYU
	 1KD9hH8O0wK3GrJRqdx3WUg3+ZeLcCGITgrzIm2hWuzMJVluMTWhomYR7NrA21ujSrlqZ
	 bOlGLW0sNlp+Xmtq6Odv7UvHv74AdsrNG1PVYst7lWWMmlKFCS3wVp3+m7H4culOuBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/sCiWHq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hl5Bj1xr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A03606A33A
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A03606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/sCiWHq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hl5Bj1xr
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2lfnX444385
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=; b=T/sCiWHqExRHfXti
	DDdFi2ainQpASSMkuk/rq7AUUhpe5iv/vnnU9cRh/SpLZUFBaNrCCjlCe/dWZqUD
	ZpJ+n0Men5rcrtIfv672ZwUVgNFHde/pb6uO7PoSSDyBnlcC3AuHjt/dSo8Ae4AT
	cEVD5YBKiD6EYpCGK2oXNOSxV5nQ9trWXwaddqhvldV/p/+3Zh7bmbpfewbocj3t
	B9NWh483HxZNi68UiAoVSYGXTwaRsh8i+fBnczZckMBF/EIeqtsTaDXckXrv0WU9
	9+izdqKeeI5tang9GOfBPPc+rMXiI1bFaXCAzTa8xS4ey1zd+A3XbZbD/Sv2+zm9
	FznhQQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hr83w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 04:39:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2980595eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 20:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655161; x=1798259961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=hl5Bj1xrbonWRajLXyr0kEBH5ymF1J2YRkvq4r5p2hSQQ2Ju06sXdenmV0f93QBfVG
         YlxHAcnR/HTleryciCCbYjurOOIED3MF0vF/6hchj8bw1jt38zK9dLjdN3yxPMB9iiE6
         8NUHHSl//UQA25ggABv+NDdAy9+GYwoTbLhyqpeaz5yZejQkI7ZUIddFjHpUdZiBb74C
         m80w4pC/mgGkNN4DDR2I4J5q/5crE+/RweZ84EOVXK/lXIQpa9jsaBP6p/XnbmVzqm0h
         Rfvz/nBaoovKDtSkWh2Nx15/eDkBmjovdVCzy7OSfKTaojdmsbxtqELY/8rlfCFw8iGd
         GSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655161; x=1798259961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILgd25A824AFaMiCzyfu3xx+Pnsb5dJR+sMzkjsvYPY=;
        b=mtocrzld52ROq7cWDotuCpEEDs69yEO0Zw5iVRDgLLmrbZxKtPvQ3qLXH81Ha6EMih
         +pMm11YkgFq2VFSytMnqocnvImcnMxFGTJE8IhVjWeR7qZb8MNNfU8NH0kQHwXsoQKGv
         x7dBUDUQ9tAT/kJC0j/SCRKMftr79Gr8VQRkI/F11CUlNq5+sNMbZyV/7ugg8TfcSbsF
         NV3ZI2GBI0viJ0ohomF8D+Nxm+I5b2Y418NN04lMycEVjZEEFoQI9oBwofaxpko8PjSL
         Cx+nUQKDpVDOhurfgFlTANpiD/oohumkDBvpxtpc75Tn93IVd/XJaX9IppUTRSyga8ec
         p2aA==
X-Gm-Message-State: AB4q+uFeIM7tj4CyWWPkkjwLzYIcyw74CO/BtSXR5biSEK8IE/mzVC8G
	MVDcJnYaATlyH8lxatAVZiYmRG1p0JQljvwZBUOupSm6PzXeTgiYg+MnLWkonYr2sEt/ibhr6ez
	kHJZtM5Zp2YBTMzaoBC6Ybff1/vwct6isWhe8gpbV3FTEVwmbqoA2VL6V84nnoRao7drq
X-Gm-Gg: AZFdTZd9ps8prYKRmAr5M4Gwi148Z19ncR07+HlB89IklCCDO8I9srdkBlcPXdvdzyg
	A4/YiCpf8Vuw9XHdv89zc6Mg7H+T3NMMuv0sJTH+W6B9ZtzdMYnipjSj+/uQF+aG6k0pKtqxau2
	EdKc2qdN6Poa7FuFC3sm0gnIlS6QNm/BsG7clMFPtLgqHMCBHITxUDzlxUQgGUp1YcilrS9qbuz
	4pDDP5sDo4UR5XyOZvvTOSIdKjDHIButwu0+GwwH+mQNk6qgrcaNm82abrT7EMouP2ae3xMdWIq
	d8hJc53BYDCARKCf7Taf6qdrGulKirNEpIeuVXr4TF1a34yxh6eyPWNhfPTPiBe9VuzTmesrRXd
	Zi/2KDL07QEJf7avaxfLsdOMTvRYgi6v3/eDtAsjx8Bl1NVLwYVcWJqQUQHus3NbyGlQ9eG/4ye
	Nszp49YJZoXxDdy4ewUA5zLqzwyCWMaK2mdlpC8OHwJFmUlmk0L+jFGMuY4pNmdwKWO6R19A/W7
	LQlX1TsLmwUpU3e
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr992005eec.23.1797655160567;
        Fri, 18 Dec 2026 20:39:20 -0800 (PST)
X-Received: by 2002:a05:7300:cb85:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a9a3af162mr991785eec.23.1797655158494;
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:39:18 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:22 +0530
Subject: [PATCH v10 12/12] arm64: dts: qcom: ipq5210: Add random number
 generator node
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
Message-Id: <20261219-08-dts-v10-12-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: LmUjPv5OU_f7AN5uggOS0zssOU-dD7Ne
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX7e9KsfPzmkJC
 fDBbHmXUye7NiPM6Q6p7AjHM97mbeIIbGxCdX7UcsnwY0o2lqqEbbLn3wibSpX+5543WNxYLKZH
 uOJoJKZ25ru65ztikBbvouw/kUdRcsM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX6wVbdOhCR7U0
 upDiCb2MZITTHcAT+yiOBjwjUm6JTcVAx1FRBj0wtQLvHpVOItPeFvZKweEeaKkiCEtWSjdI5n3
 RrHdvpwwjDK8hdHeDisQEeEPXcDnhna0MeGn4CJXG6luPm9qEp/E51oEH0EqzmEoxT9E4rR1bGG
 Zhk2/qmOSecag/MaUcz12EunSKvdSModOHnHvIqmdAqglshinkclDWWP0PzejwllyCYi2djalZz
 lW4HzlS25RIvgOPKb5s504iJaf5J2z/AqL5mhVUUGPJLkmiZEpespOWMWnnniT0VQQ1xRtm0jn9
 5ixfKydE89lQd/DawltlDybdcdC7x+PTtXWH9X+XGuXPvnU3Tf8dULx5Pl9rRAYGav/CrDNbwVu
 wyWOiXNprl36FaiAIrqqv1t07Ex8XAqztIAcGAKXf1uUFAZGmiV4pe7e6D3kekcvitjdfrSrbrX
 8BXkmd4SGgCfMSmiTZw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b260a79 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=XHihiHp7Beehtrn9I_oA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: LmUjPv5OU_f7AN5uggOS0zssOU-dD7Ne
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Add random generator node for the RNG block present in IPQ5210.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index f42a1487ab39..7edf67a36bcb 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -403,6 +403,13 @@ tsens: thermal-sensor@4a9000 {
 			#qcom,sensors = <5>;
 		};
 
+		rng: rng@4c3000 {
+			compatible = "qcom,ipq5210-trng", "qcom,trng";
+			reg = <0x0 0x004c3000 0x0 0x1000>;
+			clocks = <&gcc GCC_QRNG_AHB_CLK>;
+			clock-names = "core";
+		};
+
 		tlmm: pinctrl@1000000 {
 			compatible = "qcom,ipq5210-tlmm";
 			reg = <0x0 0x01000000 0x0 0x300000>;

-- 
2.34.1

