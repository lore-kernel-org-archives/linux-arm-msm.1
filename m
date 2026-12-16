Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423986;
	b=C9Azdss3xbn/24nvIEQTgRxX+OhyeYt0g4hJ7pRXqK7Wvf/aLtqEdu9JAa9IL/LMq8xy
	 CkbKCI8FRAVO8mC2kfCDD39vpL8oBf4/ErDkZ0PDBJHrRPStsf5JOpwJ6cGflY/blrW+T
	 WwZ53N/0dCowwZwpHI1Zhu+QlUTSlEOE8favspTZ8NtuxOTVQNUhY+OJSjcQ77uW5C7DJ
	 +uJ4iBlKK/Pfn5BssdjClwM9FTgfOFwfFAboFVMSUVg9qhlvW5/GjmPuOhdEqmDD3XaQw
	 ZBxbIWXUIcW7A292tqeDHIDDEKtfcs6mkWmrPTZgTCZCPL4lVMDyHxowR4rmeAcjblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
	b=Ypx1lXeW4bZXMdiIPGdW8WvotgYpMkHhJgGQZcMMg/Ha7DuzSdgJ/8JxmRtyeCmH29J2
	 JYs8fTqW5taq4IE+LMBvs66sFWfIQ+rBZ6ykihHfvllszXVTYgluh1uPNGou8iUE5D6PJ
	 SNqkIAEI2HUgwbz+uSoWrwK4KUzaUS4eAaKbsYS0z9XwIrBZLpZ7JEhRphK4O613L2fIB
	 qlsDMbcT6Am9XpGh0s9wJvDCCXiSKMbOLSe31Zro6adjQuexp6Vd7a0YBqV/8zMh3gdtm
	 Bm+71sRLnsapYkCEeXCsMvTaBpguqrAOhCCAnb0Mhs3APBNn4KjJFeYgWcE0jE0dueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="plbaW41/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDF7606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDF7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plbaW41/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BcpwJPFN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFx22331054
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=; b=plbaW41/x3UO6KUL
	yrtzWP8TYBNXWhLXhtBy3to7wZDnfwwFKMiDFgVK0S7zOulXwyQUpIJC427jWLC+
	pylL6qZYnNBk0jzF4bxlDr8WbeOwa440vb0XV975CtWyC4UcP6hDhLcgutPMUeK7
	SSc9KR4QVkfTyiROcJmaw0sZ9SEc4SwFSxyLP+Q5zM/tRwNDS1lCGqiVaWwtS4+I
	SQSM1h8ierVxDkO0jIwcIhYt8U3YOZOn1NBlRZLeYNfE2sp5d2a3s2jrBRaBLc4t
	bGHqNmfaddsy1rdabHONYzRjQyaknfCfHUdmxdYAW/RJkiuKX002wRRpr0HaF58X
	tZURKA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53rd3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:25 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1326380b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423985; x=1798028785; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=BcpwJPFNNkx9iDIp9X5G9AKiBR42bW6w8g3ET/QYmPVcfMDWshFUE0KoQaTDqpT+fj
         0WYIwm65L5150bRWqREELX0STgVxFNhevc/hU2N7wd18zPwEmDw/HgMzMswv1lPAquKB
         fLZsjXTzGQj2wL/1OjNZkUQgCc3nYO03cUjk/MqBFx8XVmEbB1duXQvo8drIWKXJk0yV
         oFziWWoE+7D4Dwoq0F5SxMs48r4DLF3of3sx2WsU2XZRMbwTDmJy2dwTFr5ZOlqd+EtN
         kCEIApkvCX0BJZAlumUCMofWil2rzLpSqHl/C7cWm0iMQoKOc7FySH40kG2dcyq9n3d5
         afJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423985; x=1798028785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viLZKlt8yKdDUiucPcxk0uLHC8rfXB84O7qhrdDygVE=;
        b=brYc0Ca46ZVfCV4Y2qQRNXl3MloH+PYrYATWuNOU4aZqNbDNaf4AB061V1nL709iLN
         3ISOXRn23VAjV1yaKyIKuC7w9e6cEjKCnj+E8YOyrgEgG47X00m6j4aSd+J+j+/fFT8s
         10HzCKDpsS2Sm2zsVaZ5OxOztnZADgafABTBoBse8FJoRR8Kod6j7iKcQEYS2vLzJGa7
         ektYhuEEfQmjbRlL0DlnK1PybfuI6b9MJNj5tlZLSs4DJGBhVtQcydP74cZ4idy3rG1Y
         3ANtR32hCGgEswvKUdCx3QDyfg0K6SxPngVcoIxPzlKWIyXeYQsSPfg8TMCaP7tc33V0
         nz7w==
X-Forwarded-Encrypted: i=1; AL+hErHz9iC/xVC7+5BquLiZ/NXLQB6T/oLlHVTGUapESZfAle0Z5Qh+/W74m85sTAHv3K2Hlk1/YLBhtclDqqUt@vger.kernel.org
X-Gm-Message-State: AB4q+uFN3BcIDFl3fOL4tobdO/gtvronVlL6rHRVmrnb3Z2Iw7PESniX
	LuAgUaG1uS7F4eswIzxBy7PXhw8OZBxz0cMZURzi9AyucFdQmH1SrH0mriqKYKg7taC0hd8S0BX
	dp3fb4dzXTw+MQ2oIBZne0kvax/4WXHUajl6cPTApAB6wyE46a2dNcpqwrNt4wrm1pD+aGCJBmT
	T/
X-Gm-Gg: AZFdTZevfQwVLW3Wi0+5SukeUqHYxGMJ4ZQmO7nvVWCv3P2DvQF6moY220iy8eRYZoj
	SNd1KH64OkilYZek1W+GPZcOZ5vze7+2usJuiVZTaWNas+9cYxXjr+EnSF9dWXRqnVKSL0hq4dL
	pg13jwP1WkdmGa+Is8o+pKLkKY/ek8Y68Ua92A2AElMpGeDNmPyrNitUvc0cnUSVRYCt4rRCwoV
	834oKU07XGBSSvK/MqasALy8qQ7BQGHGnUJLYUj0qLXYTmBdcdCAU4omP0Bt+Ay3qG8IwDvBbGG
	NPBKHAe5xMbolJ1ljJCB5cUK8JMuL1m9XIenLC7jGVnaey8Y0sLlwLMKsiQUL6sRtBueBXbbxJM
	e5luo3zUp+XXrO4HcfWHN9FyYsGyvkOfopFMRfGyq3TAaqp9A/2OXtLC6y69CNbqOXKc5wAWDXh
	WJIYd0Gqw/wOGhN/U=
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239878a91.56.1797423984966;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
X-Received: by 2002:a17:90b:4fc4:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b9460633c9mr2239841a91.56.1797423984420;
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:24 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:41 +0530
Subject: [PATCH v3 06/10] arm64: dts: qcom: lemans: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: f6Z5RoLHsL4I-Qfn5yO5yUe6bqcPsImS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyvmrfJ3oEKK8
 KOmLl6xuayDTZol4gCjp1vMPBIh91quDpqb1rrBavkzGAncqZoNugFqLHgFluAQYCWH1lXbiE7y
 p3SA1E3quXbqDfW0ZmFhdHY+kvj/LkQ=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228371 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cV2z5tzyjUHL2YBgtoMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX5NFrJKZMVpNI
 JbRRxpP8mH4l/hjeS6KtfXpYMg0Rd/iAyNlM4y78A2bizCIx4z4c5AexUrfElFwL/v6VdUKYuJC
 PwHeoo3XGeoCd8idpfUUpxhfwoj92mm2613J8/UWhqXnU+WQSfYFEjFnU32Hx8DD4EgoIkYnnRp
 8UiQPJYkP+JpU6OrRj96hEYEjjR2F42uDTP0DiJ9ye9vmWMU2kMqNYmMYoNA6XMnt3/pW8GfFEJ
 sZMnT/Aimcaim17+N0NqHRrG9OxDlVhTHFxgoZ9+Q2fWMSyWROGEQK8idxDsD1ELJjeTqTri7YB
 xUyri6IPcdKyDgdDqEGSY3MMdzYTAg1pFK9kpDuwEvNj36YWr+kXn1LCwvPe09Ed+yFLsLT58s0
 dIpAsE8b01ScgEHN8ynNay2zcWS/g5y2xRRLbUNnUPzmCsWNyyc5W1OOoj0hZjlGW74NOPPR4YS
 +fF3TAXHkl4y9/DX13A==
X-Proofpoint-ORIG-GUID: f6Z5RoLHsL4I-Qfn5yO5yUe6bqcPsImS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Lemans
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 9 +++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..073b755e9f3e 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -3310,6 +3310,15 @@ data-pins {
 	};
 };
 
+&tscss {
+	clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+		 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+		 <&gcc GCC_TSCSS_ETU_CLK>;
+	clock-names = "ahb", "cntr", "etu";
+	assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+	assigned-clock-rates = <15625000>;
+};
+
 &uart0 {
 	clocks = <&gcc GCC_QUPV3_WRAP0_S0_CLK>;
 	clock-names = "se";
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..25a2098919b1 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1732,6 +1732,15 @@ pcie1_ep: pcie-ep@1c10000 {
 			status = "disabled";
 		};
 
+		tscss: ptp@1c80000 {
+			compatible = "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+
+			status = "disabled";
+		};
+
 		ufs_mem_hc: ufshc@1d84000 {
 			compatible = "qcom,sa8775p-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

