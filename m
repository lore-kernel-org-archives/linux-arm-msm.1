Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004639;
	b=YxenzY4pF02i/frvOzko6CkXomoX4yiThA3NQgS8I8KUlw5uDT0X7dr3calCucodlgcU
	 dS04vrrDvLxapg84R21dLoGENvHNry7sKGRLbGVU04hnhtQA8RuTS/RkmjbIyNR3P813+
	 lN22NOCXf1VOeO+ka0slAkVD+41m2L8CjIhIrsceyPvBskNYFkWoy5h7zkSpniqPIlTKt
	 8TJ2sXxPd1M6JEltSu74GH9D2cjRWezJQiLy9RKh4k94gShptA3INWpH2+EMF2Kr4GysD
	 wUCtIw8z6g9g95DWZYpgCEQx3ga3R53cWnj7PiVeMTfDmPMDvCTD0m+xWUPHYJHXMpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EY77/3liy/176CqzhluXNWwi3T7/4VT24Oa4+2psuQU=;
	b=RyffOSz0hqSJ4qbH/NB6Y5L+mM+5hC1q1YTIVd0vw+T2Ky3G2xv8qwpXlmH30Jtr3WS4
	 e0aAx+YiJMPUXYe7Zb4ip96i9ciMk19Jr2p8R+eFYVATFkQQMtd8qBZUawAHOQQtGgNrz
	 PRdv4TfMEmAH/jKdkcsm916D4ixwH3XzpMiceIZvOvQOLIzR1OqFtVaI/VAIZc1EsNrkv
	 GmIcKM7OIBtUipLlPRyqjCOqdHea6vck56YSqcrvs54xaxwVKmWxECvH+/Rlsh7G+SD82
	 km4iVJC6XD4IiS3vMkND4y3xg9Ri/SQXhmcBIFcaYZwUjE372oSV4zR2h8bc/ajMv6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mmqv/P9r";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyIoibP0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A9606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmqv/P9r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dyIoibP0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41I7D298451
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EY77/3liy/176CqzhluXNWwi3T7/4VT24Oa4+2psuQU=; b=mmqv/P9rNEiRk1dB
	aV7BCYCaJvoJxd9psYWG3dox+XD1usm9x1yFHDcR3pYaoNewlvDoUTLwzJOqKPd9
	hxpDogJn7Vwc/vO6Uz6vMRDwoYdhIBh8qmVy02/bNWAPc5PUcFqpl7IaDZC+dsYx
	YVRnN/CtwhEWlAQ5VUXpOvTRUDhfbeslDWv+V16YbT+oa0Ab0XRnSB+uksWJZWI3
	q3oE81UgapVkGveM2Vboe2GRN2H6EYQmyE2RFczM0AoXsxqnKp9AGx9r5sstjfQY
	oWWkUtVoixS03ViBmdI1CGa2G8sW3An4f5d4tCXQCtZKFH62yBsYXhfCVaxBeBMp
	jWQsUw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30bear-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2118744eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004637; x=1798609437; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EY77/3liy/176CqzhluXNWwi3T7/4VT24Oa4+2psuQU=;
        b=dyIoibP0kWQJ/YWR4MbiU6NacRWp6QFQ4hOMysUaGHATp0yo6s9tcXlc10U9TFts5y
         S/unVebuYezV4bCrgRuV7oGVei7tK6roiqBs9JW/NzwiW+8MOwJx55h3h5zCxnu969aT
         LNf4SyT9M83L/1oCiF3QhCw061NBtJ4rdfV5s6VblfnXecQ3XcP6hCPo12HDX49isoXk
         44x8HVIT0XDh1imSjY5z6zJVb/55vhnaEeMXAg4GH7l1z75AOGpIYhQEI1PV3/nbWDFv
         WoeJoZONKGGvKhwUxYHnqpYwNh4qBK0N+EgoHYhfHpgQF2aP61C8fHT7yq4aDpINFn/J
         NgIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004637; x=1798609437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EY77/3liy/176CqzhluXNWwi3T7/4VT24Oa4+2psuQU=;
        b=GPVPJF9SqofW2YcrbLLtetlPDqI7NUAA3RZbXOu29rIGlWejTVenOHgOofB4pqhnhu
         DPkrS8Wsa/3tnoSY7uOfwn/HBBzzD7eK+hX9bHh5JDRqJ6uoEaydNQQt5vzMgDO027ey
         3mzF2HRsT1oF90kJGuFTiCYa8lXNnRp8/acVQOROE0LFnXIAqSLK4P4Uwm9idonK5pAr
         7AA1uxlXdKjpjG3vzQydw1gG1CJMQsx7irZULtMYayK9t7VVKqSeT4fLjEys+LZa8wVE
         8AnwzVc9yZn0s9ixAoK1yRbB8TkPhHDmQSXnxdbvhuqdl0Wlg0nyMoGrn23kWpbG3BsY
         THnA==
X-Gm-Message-State: AB4q+uEWifJrpCRVOIfxE1TMppZd8u/6clC3Izs0+WLzbv7GTawb1e4o
	9j1vO1KZ3PXE7ow7Ijd3hp10RIiSXXWi5OunYzz0/+W7D1AwW0baaeQ603Pl9hcBgmrlwX3TlRQ
	XDa9Zy3Gj4ax2MZNrB9reI4E82Wa79PLN/laBow0jGatCnIDnp2TPWbvbPdBj8NQKvDEt
X-Gm-Gg: AZFdTZfQdJ0tUbrI9xbHwXoAzvPZo9ytlGxWsDlYLlsnYgvuaxm+9JlEvd0q95719De
	EKNhdyGs8QEoW3zIOv9T1OQ48yD7pKQSaUpt+tsVz8FQH2/YA/GFFAdmKBSjXczuErRD2WuLyF+
	g2QeCH0EkNwTeZlMOIhUROfYEJio2B2I7/aX3XgjYogoji4DST1ac9jzPE1FOz/uZnsbv5T7T+s
	UeLkXC8xEBm+OSIx2A7PwrRYYfR7UWKUdCnr81DVcHRJLOcSQ0MX48sGMltNkfN/4T5O2IQcc+r
	mOnwqnD4RmpUqwQZ7HTZqFAyQaRZ/v43wsx8To8zcy5gI+gY+JFcgQ+EYe6S76mCn2R2QWznPwH
	CLOAt9G+KWKNdJ0yPQq1hYGaBrKpwxiAJP4aKddRokv5Xo8fsvXAtpQJGXcC+EKJd2H4WL9QUvV
	bgqDEjB2lx8dMXR6bh8Wc=
X-Received: by 2002:a05:7301:1983:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-38b27833b89mr6518999eec.22.1798004636762;
        Tue, 22 Dec 2026 21:43:56 -0800 (PST)
X-Received: by 2002:a05:7301:1983:b0:389:ebb6:7d48 with SMTP id 5a478bee46e88-38b27833b89mr6518971eec.22.1798004636245;
        Tue, 22 Dec 2026 21:43:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:13:01 +0530
Subject: [PATCH 16/22] arm64: dts: qcom: sc8180x: Add OPP tables for PCIe
 controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-16-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=8061;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Ws3PZFrg/BaUEHZWMJoBkuyhHrAcH5XU7WSDX4JdHS0=;
 b=n98PP9GYDVIVuVp9FiQqticK1HNc+2R9eJKZvGaN0pgRxCxyR9E4R7RXfx7AkzcMsY+DGTRUy
 4oxdlxpFxYGBjvBGYl5P29Kv7ZzyGQmA7RrwfeYqAC8lTEyyDvYqsI8
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: 2fNPjM3Fc0acppmCudLJZOwQNNjE6zEm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX61v4JhZQ+z2g
 Fo3u9y2RJ528wLk1KqyTQ7RUXLi8aRpeNAl6mZTe9oRCrhI3Fbpjnk/GEc0evB+blz1+WPMYKZn
 htKQBY4VYHZ5YDZxpPu1JP1Zo+U/NdI=
X-Proofpoint-GUID: 2fNPjM3Fc0acppmCudLJZOwQNNjE6zEm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX/ihY5vAICK5O
 wBQ6Wl0vT7uiQJ9qwyGJCxAMhKCdcQsB0SIq98VQZNJaRfnKkBUDheBEAZpPEbR7/Uyymkf/ZbS
 Aj5cFokJ5dlQ680+mbwIaa94s6e9FDYkhcytriWDyMDfGrIB76pkI4M/fC9yEDMJoCF+7G1enm2
 PVsDg/MDTbFwZSXTQIFygnOUZ1PGA5ubNYHy1CRt2QXRNG0KtenjYC6HAxladWsGdzkZ3NAPZdR
 Jxf6dqQ8DsFgzZ/OodNOlmABpIeCokg1RkXQh17hdmsh8SZSQ9fy/tpr4TFUxtfAoZ7E5D7ylFJ
 BfvkZci6pFFnmVCraCcqSOMnb0EHB9x0mA7F5Lo1WHmdP1OR5zzh8IujNQI3Al4WLjVdVhzGCJu
 eb/7z0WTHAnDdewW2ZNR5JxXHYgltnNSFwy7oDhmdAU53VFYPqJdXUFDvU/emz6u6gdh/qGDHeE
 v0JMgIZ0WbNPzTVpg7A==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b5f9d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=j0m9MIvjZv25iVnU89AA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230020

Add Operating Performance Points (OPP) tables for the PCIe controllers
on SC8180X to describe the supported link speeds and widths along with
their corresponding power domain performance states and interconnect
bandwidth requirements.

These tables allow the PCIe controllers to scale their power and
interconnect bandwidth requirements based on the negotiated link speed
and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 240 ++++++++++++++++++++++++++++++++++
 1 file changed, 240 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..28794c1f9da0 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -1720,6 +1720,8 @@ pcie0: pcie@1c00000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie0_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1783,6 +1785,58 @@ pcie0: pcie@1c00000 {
 
 			status = "disabled";
 
+			pcie0_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie0_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1839,6 +1893,8 @@ pcie3: pcie@1c08000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie3_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -1902,6 +1958,58 @@ pcie3: pcie@1c08000 {
 
 			status = "disabled";
 
+			pcie3_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie3_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -1959,6 +2067,8 @@ pcie1: pcie@1c10000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <2>;
 
+			operating-points-v2 = <&pcie1_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2022,6 +2132,58 @@ pcie1: pcie@1c10000 {
 
 			status = "disabled";
 
+			pcie1_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie1_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;
@@ -2079,6 +2241,8 @@ pcie2: pcie@1c18000 {
 			bus-range = <0x00 0xff>;
 			num-lanes = <4>;
 
+			operating-points-v2 = <&pcie2_opp_table>;
+
 			#address-cells = <3>;
 			#size-cells = <2>;
 
@@ -2142,6 +2306,82 @@ pcie2: pcie@1c18000 {
 
 			status = "disabled";
 
+			pcie2_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				/* 2.5 GT/s x1 */
+				opp-2500000-1 {
+					opp-hz = /bits/ 64 <2500000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <250000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x2 */
+				opp-5000000-1 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <1>;
+				};
+
+				/* 2.5 GT/s x4 */
+				opp-10000000-1 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <1>;
+				};
+
+				/* 5.0 GT/s x1 */
+				opp-5000000-2 {
+					opp-hz = /bits/ 64 <5000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <500000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x2 */
+				opp-10000000-2 {
+					opp-hz = /bits/ 64 <10000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <1000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 5.0 GT/s x4 */
+				opp-20000000-2 {
+					opp-hz = /bits/ 64 <20000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+					opp-peak-kBps = <2000000 1>;
+					opp-level = <2>;
+				};
+
+				/* 8.0 GT/s x1 */
+				opp-8000000-3 {
+					opp-hz = /bits/ 64 <8000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <984500 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x2 */
+				opp-16000000-3 {
+					opp-hz = /bits/ 64 <16000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <1969000 1>;
+					opp-level = <3>;
+				};
+
+				/* 8.0 GT/s x4 */
+				opp-32000000-3 {
+					opp-hz = /bits/ 64 <32000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+					opp-peak-kBps = <3938000 1>;
+					opp-level = <3>;
+				};
+			};
+
 			pcie2_port0: pcie@0 {
 				device_type = "pci";
 				reg = <0x0 0x0 0x0 0x0 0x0>;

-- 
2.34.1

