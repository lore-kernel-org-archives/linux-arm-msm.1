Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833770;
	b=k0jceYU/v59VoCrbu6KapJKTMCsG0qN02kzusQ9cSTpGlqeo0vp86suXRDccjiymrijn
	 4Jq14Q6ljZ+gNCjbpLIUE58b1IT+fyGmMG6d8/nyEcVxBe3ppNCLo9qrZc1kC9gF15eJX
	 g/KK+9Dst3PTyXzlhITp/xxszqnNQs53YiaypxaymAbss+Kxr05y6FWAB3C1VIu/ul5qY
	 awDDiN2v4UmKhJCtN9OAUfLz/bl+R6Fz2wNnVXdjP6a5UPRw+ZyLWAfHgAARydxuQZG7/
	 tvdkQC1h3/54z+vg11uftAsfXDtV/eGcgRiXpSR5nZR2IIOU/qhGJCJf4LdSjatlIPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
	b=jV/I6iuUsALzON5KQhey4gb3QG1UzhtjqgvG9rJ8yCfvpGB+qtorhCht6oluECOM25EN
	 sNid3i92sx0EeNAbcoJ4LL957nJsK1+n/yTFBT7gmxFWPUAxCs3QTRP//kyLXaptBsIvu
	 FXQIJIljWAVsqdUtb7+TEODjP6AYIEN6Ot+7dMuFywGzYKQCAInQZdpEm+fE1hK+j70nG
	 QQo7tVgdVkaqM+EOABOMynH22G8dQsutp+SQfhB0a4HfK54wT7e2de4uyAuoWCY+vcvf7
	 wg4lqrWt2LMrFQuI8zfNbAfti7hQ47T5X/oaxqWrvx8Ob/U5N5fWXWIOutRSfdFQTZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5830606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5830606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KrGltxQw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAy+AOOY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4ao9H3603309
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=; b=KrGltxQwSUdItAuF
	rJHHvUfCbylWBjBRxTMmKX1a+84E/iVA65CsNtOuQ0BQSulKyZ+RDKJmRxT9aFML
	9XD6XLPF2dCOeTD0W72QFNsNiE4yn4FVvump/6wiXNBKFJa3zBND+Q2YW1JwTO8x
	xDN51xvz/VCT6QIRKcjocR0N2oagjmmwkTY6Wz23QvssvUht9+JkfDqOh0VZkIRX
	a+zV9dYLtAy7Ob3XPbRKi+txEFHfOp5V+MFBDWVFHtMJoHH6ctgh39ZqulkVN+RZ
	lFXik7AUwpMPsBqUVLEfpLhXQI4lWMdyeTMhVCSSEZESwDMh4JZSJf8SlVL+IUJv
	jr8pBQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4rvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f731a544d6so7354315ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833768; x=1798438568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=CAy+AOOY6BZ2uCScmXO/d2+CmtJpM0GYt8HYbxU93K/XERQB1qWarjcXiShgSVAD3P
         ReD/L3/wmWTBtD/h7QZBMWw+NWQJ64qG1aYwPJt06eKBTTiKxDYH+Pcq5q8x6Zp/6F5A
         pbQM7cyiPrLBnx5oE4qBWoQu9tn9lOOP7b8KsuACntnvneHsB/YOSBDQZ/PugETgLOfE
         7i47QkPnN8scW52E2eR9YhAaTfx+dnBnnxi3imaPe8DtTKwGBzDMZYMis6iaD/WKTEZn
         F0WGmH/9XXZwICllXA0kK0kkOc1Oub44HA9tpBH01n0JBRgaFkimzc2ogK6h8pSSrrAI
         EP0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833768; x=1798438568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uiT+3ZJmbXrz7He05MSwZoS3c1dYpxI5tvI+08T1dmU=;
        b=uVi1je7ZqEW5kVFpUthSCWLIXoXUIF4yiagva7tXJuYkTJ5XUt3ohThkFfUOyvXVu7
         9mb7hnkVfqsT+W8BGKyvxeWMYW0V54V390xW+6IHxNxuGlAgMpVIzKi0RUm724wQGvDh
         HtXqDyaoPM9v8TomTKhc5be+DyLgkCn+YpuaYER7D3V5FKCGhleSqaIOHLjqiZhNzyKj
         /e9SxyuDkde5dZTLESB33LW3yCAfSwgFEhhYtZmGDB1R7C7NDKE2tIGwqg+1PdVBUw9q
         zRg0hdouUiXJg0ZMqkhnWXuvOKIVt4hlyhv2s3VNdC5JboUTl0GH+wzxX8BSvOkKivPT
         htVg==
X-Forwarded-Encrypted: i=1; AL+hErFB9KoZ68OMg+1vSsxnGxDHYNoU/m/XbL5l12cQmRWhhtd46YI8IHROhTkhP7u7MsO1jWT6eYuQJDaHpqW2@vger.kernel.org
X-Gm-Message-State: AB4q+uEDC7owhGjhCh3fbjqUpce27ocofUUNN9TrBS1sOhY8H8b7o++m
	Cl52Qu5KsTu/w8iVAFlLhBh/Eo+Mu5zxecR532oeE9RI6frzlxGPqkZ5PIyv2aJLCdSgqW2vTum
	1ptgPrWX50DTIuRuKS8aio2DmSUmkt1ynXrn923EKZTMYQbJ/Len3M6D17uVqQssArJhc2Z9AhN
	sQ
X-Gm-Gg: AZFdTZc6JE285i32igQEXB9iE+xwr4bd3PxJ+XsQpXTFaOFW7uVjzBZwnnlE+/9GQzT
	McDQBYgGsMYM2w+NpJpGSH7qMFwhn05p6Kam3Kg4aZ/sLit4l8RJvjkjALGrnDZhgo6ZeTrVbFw
	CWGFIWw7WJkwfPeK+OTO+ntvGnqmkNMN2ATJ5y1DJl/u4XHpYiq87GVFZr6CWH3zyuvtqOvImeM
	yPnLq0IAgXFTugHVVw4R6Dq0mcKgOb6agbuiEF0pFn4FhUMcuRBavQu6Aiu9vVsd6zHvrX5h4rO
	Z9DlxhX74d+ii9Mtc48ja1x5bA9fqcRXKDcM9hGJuWDjvZzVrapmpav16x+7PIF3ecKwQue6z/T
	QnJDCPV6uk620DhktaLb9dDxOPlEo3ks/MlorDZVqLWw+0yaZB++wF4sdD+8nxkvZjkcJ0EWfIp
	EnlwNhKFF7
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971455ad.22.1797833768042;
        Sun, 20 Dec 2026 22:16:08 -0800 (PST)
X-Received: by 2002:a17:903:3787:b0:2f7:523e:5fb1 with SMTP id d9443c01a7336-2f7523e6011mr4971225ad.22.1797833767576;
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:07 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:07 +0530
Subject: [PATCH v4 09/14] arm64: dts: qcom: sm8750: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-9-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX935u9u5yP9YC
 KgrdgawnKfN1MYPZbqXvq45YXGcsh236t8hNrnDZRTY0O5A6EiwohekUShuU8314cnsWLn7lc8C
 XnLaTlhhsVmf/PoAFurHiJJnohuxtbU=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28c428 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=HUH64fiotF6NkaGqlAwA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: i4vvEQyk7_PaFEh5klTUfIgTH4y2eOqQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX5yir56/myZPs
 RhHkfDNnt6cUHG3wF3NyIw4/EkF7VkMqNic/WXgd3oSzTK2Cl/iq+ypMS5ftiUblFPZOeBqRZQK
 PM/tEm+/E9GYQwGfpUOvYRclV6h0I8vQJwxPiMC3gkJYIL4ys6GG4NWXMIgVZQbIQgZUBXNsY+O
 u2p8wmKE823QwY9rMpKiwt7aUVb+fNw8hX1cz7aC43OSXL9mYgKzknhTOPNfU/fSy07VHF+ILKs
 cngFmSwXnDETBvn2AaAxHIYJAYik2JIqDboNxvYzBXjhoFR2CQmDxawBrc1XbLtrAHBn8G5wodc
 CCyNL2Dh84dLU2mo4RAH0O/6C8CpYbt//0UBBIVhgnuj9od8LorN8Q8kjV6he+SIUVtxTXBQz2s
 FDL1771RVcV+hl9Kj1dCCXppffilvMUF9UygNnkaf+diDjfhIhRKGcJtbqYX3Ck9ZoLa+XFVBjV
 UuSzc8hXmsKlxY/uP9A==
X-Proofpoint-GUID: i4vvEQyk7_PaFEh5klTUfIgTH4y2eOqQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for SM8750.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..2745a95b739a23de7a11b04f3cef4a55a5972194 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -3268,6 +3268,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,sm8750-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_hsphy: phy@88e3000 {
 			compatible = "qcom,sm8750-m31-eusb2-phy";
 			reg = <0x0 0x88e3000 0x0 0x29c>;
@@ -4127,6 +4141,13 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 216>;
 			wakeup-parent = <&pdc>;
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			hub_i2c0_data_clk: hub-i2c0-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio64", "gpio65";

-- 
2.34.1

