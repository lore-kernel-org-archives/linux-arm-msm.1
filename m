Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397680;
	b=0ZDB9B7NAFIaQRtsEE6aNBUCLgSW+VMbZMUZPcBPraIv39joqDlpUjAf5pHyCwTqb/Dq
	 DDX+apaY1mksSciDlq6ubQ0uViONInmpt6NChsa7iR4aNrJwASeRefGy7GPIVl/DHS0b9
	 IvMOCLChqp7Rok+v+hQ2CUtvQKwhbjb8uh86e6mBzefKp+/fhOtzl2icHOf6k0zdST7Ly
	 zgiSOVlnnpzMf6aEqAqm7BSERGBs333xv9HpnNmeNbdHqoioMIJGQ2Ecj9E4tgHoG1LW4
	 qRXa6REbOHy8EZhB06TCjfVYjduNugxagmnLPj8SMQRCmBI2zi93wO4aghQ5ww4avFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
	b=syWu1v/LmKpESm9ngsywgNOu/ery+d+qIJadJVbjDwoICgoMpKSH5e4WlP7mk2VS7tAR
	 GzPfpDl9QDlqXtOI/Gu+tfsr8Nndz3gfG0sZS10dY+UiiCBHzW5VB3znIZFXDaUQNpJyZ
	 CWvIpiv+9MzgzxyDCb5ek4tQrucCl0jTI+74zdevZCkJJQ0mZd1AwsUATsbqOaMIu+mkQ
	 40qINsMm/Z3r90CdcgvQm0LCv4ocCeo7mnGjOBXl4sqDgOnwQB2mV9Wg7LtnQ4mDX5pUf
	 PfDPLMM8JCiJ2w3FMd5rErtvcBXgsVnEkue411hUuwPr7KlAuPyT91fQPMewkrWFFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aoam0N77;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A91606A334
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A91606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVg2tx3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aoam0N77
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBm9h12222412
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=; b=PVg2tx3G9a9h7zGA
	wMcDbYEWFTzWfUf/6SfiVYu8vbeSs58MU15GrPbD/XX/c6+N514RSxJrYXYrNNZF
	FsTlJ9NsZAfCJcg9vm4v815bNxPTYdwQTO0aRZXgBIQqYmAWqCfxd1ZODTEjpvF+
	nxZzgCC27B0CJvzTWNxj2RiEYiLA4WHW1RT2vb7mMnPPpCIfU7/yDU2hh6vBorTB
	t26ZhK6E6SBOJtvcfWKNzCSccspRy97S19VW8jqQaYjDWYlwkir+gouzbKZRwHUk
	DtQEuAJw933CUfgTNhnPo/wPSkggrEaQCQf3aacwzXVVGOKUHFwGYEc/bnN6CMA/
	uif2bg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjtutg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:54:39 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so285683985a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397678; x=1799002478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=Aoam0N77+G/HU7PJYoajW8+vkwki0TC8qT9V2MGYA8pP1hvobDanWBL2lDDnZEPufD
         BrJNYJCzBNeImCuz7UC85qDnwBk30p2l+DNzq1tyjx89qZmPF6cUgw1FajeRwZOxaQnx
         1elbDQAi5jiIL7B4l8H/r4TULipOSnxlwZO1x1LflydUJjbjkVUbEuaa2ulpO7iFMWGU
         IDw+vmqKYqPt/RkoAOyO0fbU4oouYSCg2cpHCgDZAqhQMD2+j1miLD13RByvxzY0AtmM
         GTRZUkELXJdMd7XANwl7RxwdTWIXMu/neE1Ei9V1+ROHZOJusQhI+oFogulbQIYNZuJw
         Ihlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397678; x=1799002478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fT8y/ZAEJ6hGh1o0fWPZStA4mX7xyD7+0XkP5mKf0uA=;
        b=NuRy1rMq5LuGaDiwQoonz83XzKen0NhHaschLsPss/qZBrwBkREZmKItFVCAnfASoM
         4A+jAiFzOxYWYPgODekDVW6cPNwKGhYtM9b52L8K4Qn60KdfI7uXZm4dq4py6EB3P312
         jeNAHUrme6diXt5YbFeCitr0Kk9SLIQ+LK1B/RcSNLHdbjdCg31lzNpxF4FccbF9OKCP
         03idRt/vV19Y4bZ6q7BHDjdK3yZ+bEVKiDhNmj1OJi+pAPjNRvFSQqK+4YOLb/khbO66
         lCNym7bXH6tB3SCgkLsNdCR/uxgMqmclr0vfKRlOlZjn/S8NuNdMyC2NNbGccEBbIREH
         TTSg==
X-Gm-Message-State: AB4q+uE2V9r/4PGh8UXI+RvTYzRvmQb+QSrmdqnL+bA98JzsTBOS2USL
	kFtsIglQlNoqh1uluADhIez6cjWlWpo7yiWzxUKB/u5z61bami4BcjpbDideGfIRd9zkj61ebCW
	0X7PR1dlHfriLdjFPusz6eOUN7Zgk7T2SXmaLtLZqEZvp5HvxC/Dtx1FJwIm17906rI9h
X-Gm-Gg: AZFdTZe/zeiGlI1JsfqRBN2Fitafng1yX2z7ZwPT5DqJ9OKOK2p/V4R++BdybPaWBq6
	CbvObGYJxX/WC7buLjkFB872ezSOjxkAWN3U9o+pCtR0k8YEPO41GELBMjHdTUFcqnmFYteReFI
	Ak3ar9o5COzZxc77srv3YTNGTFodSmGnOR6cBkDnuNEP+8gX1xqh7DovPma97pd8rmoso7ElJNh
	ocspAV+6N8cQvwjuqrhjMXusd847Qe6cKLqDTp468O+cCr6I3ESWsWAdTlsVF5/oeOA1EkHL0K+
	8emXPtheFUejrcSXr7b0seP6tG2vHHid0rwClJ4Ga2ndIs6hw2Vzc7TI57pY25DhZGRb6xA5BK0
	545jjeR0IqxOHW5gOS6cTXgLu9IYFjOu7GQgSGCahNcHeCTwx0KEnc7eA+JvJ7LLRm3slG1k/Zs
	GIjMevj7+O59BOxIkqT3Q9tcVcaDItajfF8ueazfvhyP1JIHglXoHM2j6BXzUkiHWIaYgYOsJp
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175992085a.45.1798397678586;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
X-Received: by 2002:a05:620a:17a4:b0:953:f268:d89b with SMTP id af79cd13be357-9562af7fff0mr3175990585a.45.1798397678208;
        Sun, 27 Dec 2026 10:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:05 +0200
Subject: [PATCH v3 4/5] arm64: dts: qcom: sm8350: expand UART18 to 4 pins
 config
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
Message-Id: <20261227-sm8350-wifi-v3-4-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1007;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dGZBJUJr67bWyB9wjmk36uPSsJMgKsH1VQ1XbwwsbSE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Wsq4MLXZUUUl9n/W8K/etxmeeD8hnvpOdK
 0U4BkDEI32JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1gAKCRCLPIo+Aiko
 1Ug5B/4tCFZPN/+2iamCqx0wup9jmmVQVgMxubdnKEDDkpSjMdkaesUmUhKX7pP0c6y8r0zFxV1
 r+NaF4x/GoUExXpQTT3OLdRHUohoHoW6Y1CyI3QhleQjvOyhCrdkJHWfgJXT2meAbiJozgM8+Ho
 eKBtyn6zuYWZMsU6dyCMhaSyQPB7ZeIRkQI3JtxEfi6pIrbI8+p4XcTkIpA7qxHKgT4dimsihI1
 pThwjTMJSRcrSnpwS8N1+fL4SogSqPphFJSGQg57UmjeF8beO/T+tRiWMeM44dRyqqtkegKRBtl
 cFa389a+PDsosjCxG62EOmGPuW+4FbYuWhov56uqPBlKirBC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX+ypy5ghGtosx
 BQgPMss+I+fhE/DEXd9/K3Jb30UPA0/Boyek2Y+Zkcljoa7fLfGDq7Mdq1JVmFIHO54UjA4vT/j
 w+olTFOYowq3nEBiAgB2rboc7CoyDwE=
X-Proofpoint-ORIG-GUID: 9FEb6e326dfh2dmWCsrHRcbs-f0DY4Su
X-Proofpoint-GUID: 9FEb6e326dfh2dmWCsrHRcbs-f0DY4Su
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b315eef cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=GNmHCbt0ONPBLg8daWUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX8oKCAqhzfltq
 B7JFBqGgmmpUt1rkEhKRVvEjkci8q5s9kuySObOg0rINJgUSoQg3hx+eHr6NkBNbB/wN59Tf6T/
 5htKPN+KQnAb0OE2NXPvCen9L3LA56UWgKRoS7ZTCiXTiV2ebCqG3l9dX28X/aBCq+oddnDmG+I
 dk0n+OTohXf9GwNmwGwcY6B+CqYYw9P2XmFlduS5eIbFnBAxa9qTp4ppIWq+ttrPzO9XOSrZhzX
 B/TPeEtGaMU/RsZrExilUUV0gKcszqyVOXzYBuK2IsO6UypcwjS96d0Cd9AKQe5Dw7iG912wv6H
 LAjsHmYbfZFf4M3L2ITo/2i961pXz8W5FHqxd1iOwm4jXp93XwBoSWFQbYrZAiyJ3zT+27UWmDa
 t/vw5ty1nEPqQdQo3tvAoBAYNOc6jiIY0IlsCJVpjo/varZA8oISQQO7tRYdzyevrCYU6gZ9awe
 1XbLUhLm/XjAiFFNgEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

On SM8350 platforms the primary use of UART18 is a 4-pin UART (targeting
Bluetooth or other similar applications). Add all 4 pins to the default
pinctrl entry for the UART.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index a4ef0cd7f664..f1cd8f4aedca 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -3862,7 +3862,7 @@ qup_uart6_default: qup-uart6-default-state {
 			};
 
 			qup_uart18_default: qup-uart18-default-state {
-				pins = "gpio68", "gpio69";
+				pins = "gpio68", "gpio69", "gpio70", "gpio71";
 				function = "qup18";
 				drive-strength = <2>;
 				bias-disable;

-- 
2.47.3

