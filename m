Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528085;
	b=WBZ+kC1org7nyb8ys4DXAJQapCvuMIk84ayvaJJ8he6mKWjA5L3E+5sw4oKwa5nvgkGx
	 sq9yoChWkzCeXBxU+wjKeT3ek2dqo6iLHhdPanc223Uwv9vDAV4ImAMXmWp7R1QMJ3eHc
	 jFEaZDQcGbk7+Z6OXme4cRqGut1Qom3porg08RBxD0hAoUj5YDkz+9H0a3Q2yXsUeWfki
	 1uH18zK+Uq/Gvi9IocvxRcu2k+7ldRQlV6HBTQmOLkuDxIbtcToVuw7SzhSjfVmgZWer2
	 MePbHXn7c75hb/TOfzEmJnN7IaPwUaG2hONgEp665f5AzmpZ6QK9jGXZyjJPF3GdakQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
	b=JMJ5gzmDhu5aR2ZFCJyS+4fBTHcBezuXaIDW57S68tTeUnzDcjRnuk/KKACm87BXFgT0
	 FvBGbz+gycgHrwega6YwTXpbhd4kywA9VT1nUEnBT0iXVrXlbzQK9sI77wr4Phx+vAEEx
	 YqzvYOmNKBBN63i8K/0GKHYdwzz94KZi/57n5Ns3rN3TgU0eqIqh7Yyt+4IOXV08XwYOw
	 Yq897M7WBJdt5mBh6j2mB44jRohT8H7JDPuvbEB3QXMYbaRDDS8iu96zwOp/1jcnszN4/
	 ktxQhPpl46BwAv1sqMh1x8UtAYgPkEjJUPapkpo2FDvEpEovNbMtfjWagqkUwLerdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AF5606A686
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AF5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krfK+7OK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DarNkCWl
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mPew2971505
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=; b=krfK+7OKrixCDGo0
	RDjEy9x+o3PTqWxQ+J0P65w08wdIf47yeo6c36ZLiJQ+IZVydgL0mn+MSi9IrFpN
	MqHRVJcwAhIBfvwNu0M5b/D7pgfK4CGReT16mcLf4yiW06zba9M1xWzTb3QNq9sc
	Pgh6ox7/uOmOR12xacaZPX2sIY5u+7P/RDGgyG2yPMyHCPOuLqPlDPaSg/DJf7Mh
	2N85c+0RlNR3pFfcB5iluO3N7ODu3yJAY3eUaoRZ5FV7ALyW4hqP/rAxHDd6LEnJ
	BQjIoO0/8z8+oQ6jVn8DVRHxv/GXgaHckQaDDDDvG+R8dH0/sh9FZA1pD/2RSdfK
	dgeycQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justraeer-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:08:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso83560915ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528083; x=1799132883; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=DarNkCWlT38Xd588XQ9t2xfuKxbDoUzok7AOIJEKg3/nHcEd8/izhZlW7pp1PiUP4m
         atH0XrgGaqPXli3IfpiRP7xtSG+aVeZ9LR9ie+M4ySXAF8XRzXZP28fIfrbCyRudU5lI
         hB1Ij4PSmE4rQ/ZDy1JV9EPSRh2D5YCkTZpIA1cbKH4EtuCdjyJxKBmhEmp0r4t4JCpz
         DwWVvddLIRyr0c1U8ajIM8HTMc1P35NWkl3z67k2XxuiEjzOQN38kCbcwueBgJVtbFCo
         bNrRp7eG6CftmYB6IFRDVXadCpBGOYTOGELT9DFNIrERj4nomjKOsSZWnqeufX0PBb6+
         A+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528083; x=1799132883;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+selbLgp7fPhH7/B+AJTCjffuJ7e9obF1o6QEn5O4lU=;
        b=GTTIVn/Uk1iIIHVNs4Fys8vC+bPpK7ijmvNjBBA/PelM/rQ0q0vTxaUiPMn0lVnRiA
         IFgAk6L7q/RZV0FyQ6SKDQewAm+tzKQ40ERnkux0rpxDIuiO1PqyMN3Om6oa0ZeJ0gmS
         Gyc276G1Y3mtzlinFYKRVqUAySTEKzzHrVOukU1RDSdR70jpq/sr6EWJMsvqVfjFK671
         kotu/V7QAHrmj7J7peKYeoiCkQzMaIBdJmsSkoAX4XJcIPRp1NCgZS+/aNbvIyn05cs+
         9pDkbO0SLgL7ULIZfzhBi66zfWvirZkx6b3Pk3N2RYn6/fyxCwomdvXs0TDCZUlpRIT4
         0KRw==
X-Forwarded-Encrypted: i=1; AL+hErGNnbj1grGlH4IJfVuECHmWIYzt4hxY3cea3+0RsYtRYXjG/IWfvQEwuEn83BGsJ4ebt39F85kLLg6VN4J5@vger.kernel.org
X-Gm-Message-State: AB4q+uH1FdzPNgNEg7oU+eFLJICWXfaNPntc7RBwgTbRma61RtBjVOHT
	eruGVQTiVye7NB/x0FbOSjEu3EqWh8gtQBbfKatwUaA4Bohz1rKpUjobIvqKPXEU9vQS13FC4pw
	mItdJGJW+5L1yyDHbcxDHtFKGCXSjLjmv+eJkmPZyA2WuCO19HNJG8IIkIJTPOJBJQT5b
X-Gm-Gg: AZFdTZf9I/+g8sqA1pwamWhYTpcTvW7HBCOSIxCkJN3bZCGIS17QFxEOnhTKDHsNR8Y
	ya3touQKhJKezief4ybvh8Wpesw4nmLwhYL5Fu8YPj7DFBFA/5Xu5pLV0VRGKUNfb53At/gKzfd
	aWyXcM/Pgr6amecP03uBeEGKSkB9JrYZujlfaZTvFeI7H9i0Vxhn1MK1c0K2jd2iteBRKOBbFXe
	f0CQAtcq0QImXZIZWWYZ5CfriT7rzuW1j57ifXX/raiXJX3rgtsw19vhqDPUprgyZWWcne/O61S
	NHlMbpIrLf6T/9X7Nqwu+rJe9KwDX8ynAi5aV7L3ne3N5P7d2BdhcMHeX5dRG93h4xPUdGWoeoW
	B4vqYr/lnz5pMK1C6dCKnnp9LYWbgr2Oq1TQqhw5AWhl3MtM1q7Fhi92jAyMrCVHvShsz8GneUK
	ocJJ6/H2cRwZWmJSPh
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398265a91.4.1798528082936;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
X-Received: by 2002:a17:90b:5590:b0:3bb:761f:5051 with SMTP id 98e67ed59e1d1-3bbbaeb7afdmr19398247a91.4.1798528082442;
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:02 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:21 +0530
Subject: [PATCH RFC v2 3/6] arm64: dts: qcom: glymur: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-3-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXxqp8+SdnJy6C
 1fypbWxGZXEHimSJVvsqnwURFpLIFpMB0ie8PdxNQDPKblwjuDFStgnKug1YlZ+ZYBYCFA2lZU/
 BedB/eRAARWlMlxP0IxmJJaz+ph+1Iw=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b335c53 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=9iXUuzHNIyRbeRGJxRkA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: dnv-9s39vxP4Iis5ziHGIPEWpfzr2Dct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX8fk4aGRY+3XR
 2ZSFSs2caKN/J+SmAcsxswFa27i3e+nyilbNttBca8pVvC+B8R3M5syz3ORpmmnm8Qfd5HFE2iV
 q1AfKXDyXK6HF5Z3Mgjd2EfR8P/W7vQJMnsaLthX3ULSTimKKMJvpN9b74DBjuvDWJWcOyZMMlK
 R3CoOhdxKcdf6vVrXSid1thU9IbgkiNeaW+72ujko4FMvmDSHDsrPXejHMhPAw88kPYWGx2qx13
 /V+s4lVV4IgopK2+L9KPDdaZlMXUO7L+hsCGvcJ2tC+sIlPBgnDjkLxUhjiZQl8/CdPYsWv8u83
 eG0GQG7oQOfjTTJIexpQgrBySH4QzNAx6U/7q+NJSj1oAkB2fCaHcIV8q2/BHDicZuYQ+0EcjZ8
 OZpgD8GQGTEl18ZWZl8WPybST4+p7mTypjm3+LAN06hmW+GtN/52FmXDiKfPO9Xt1HZXWkWyFcC
 bKZ6Xlwt1o+vIPlRmEQ==
X-Proofpoint-GUID: dnv-9s39vxP4Iis5ziHGIPEWpfzr2Dct
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on Glymur.

The firmware-owned diagnostic buffer is 16 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..5f5be369fb8c 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -8224,7 +8224,7 @@ swao_tpdm_out: endpoint {
 		};
 
 		sram@14680000 {
-			compatible = "qcom,glymur-imem", "mmio-sram";
+			compatible = "qcom,glymur-imem", "mmio-sram", "simple-mfd";
 			reg = <0x0 0x14680000 0x0 0x2c000>;
 			ranges = <0 0 0x14680000 0x2c000>;
 
@@ -8233,6 +8233,12 @@ sram@14680000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x4000>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.34.1

