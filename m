Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649600;
	b=Mli7f0oiLHgqf6vOaQzTGvy/7EgJ1LJdvG54KxLTsKU0N2dNlm28tzOIT5dqn9v834vq
	 u/m4FNW4GYMIVG8MA7oerbnt36N6uKzPE18cdAvql+Va5DDB3GR/RhwRTDIuIZulUIHEb
	 9+URX9CTVGn+QuG82FkapKOHV0WOVvlpWWx0IaeUESQd50AHM9X5aUwTKUhCTy33ZCNJN
	 ZvJT33Ej8dH++ZNaucxMjDRdEbJU9X0uvbaRHhA6I6z+JQn8V96lSAbit9i9JDVELtqHf
	 wBaEtyWzS/XnVZ2fmqjCUca42Dqgk74jrgws+rqM8KfWDTkvBchhk7f3Ci0ElPrb/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
	b=3zYESM3ON8evVLkeGV7UeFHGGhIRxzkb6XpLfwJCwyTIqiz+mMlYAM7NYCH/nf0hyX/T
	 rPzrWMmhGlC4KcC5bu8WWTYyaAbxq2tnQuItD5Qn8Kuer6R8GSgXa4F8oiTAgOGx18KwC
	 kdv34sa1JDvcsknxjj8c09wiIpUBLK5z5ygrbVFOueQsRgMwjvwCVdT1iXTZASURdofIU
	 KyacP1iZ1XJqYgU5jl9SmsTTclpHjyyqdJPceNbYkVYMGv4E941Vlp1RkFzsgK83GWIBN
	 QkT2Q4mHQcw96dnwqElrsnpa0MnZ9gfZDvHU2QWLlBT4Qa2EZyqOpILIXPaUWybO7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470AF606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470AF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaMywJtV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLWKOGI8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqOps600095
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ACG7v7EddVM
	Nyo4H6W87ql48C+AS+G2PVbrIrKZacHU=; b=EaMywJtVHPYkfnApat/H9I1+VGZ
	1kIMv9OoU5oiNilyjOJB8xdaCXzAuWQI70BKeB57v5lalvxGzCUEsSURJLx9EDdU
	nbQD3/4NtNjwEG4j+BExSz+EKu2Rrx+jPq/u2txmpU/L9w6vMcYuOV10E+JO1a9e
	/hKtm1cQZ9lK53lDT4wCKr4Zp1oAlybYiIgY3dUhXpVAvaxmA6Nh1PRqIQq4zuHx
	2Xzzc5/qwOn1aDCZjenU5YofeLTW9uBLbYm39Ln+1QhYRRukt6d+jeRkHrV5IFuS
	clStB+6FMnuAoNw0h3dR/tb0KeiuG0uqFBgQ6YFXhuNhUl8MwMYr7snf96w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6rctb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:19 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f238eedbceso6109785b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649599; x=1799254399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=dLWKOGI8dsffbRTF0a8JhpqZ044I2RFUf64JrhNcYsnO3VVovg3EcWQcxzAtYkmRdJ
         L2RmWQ5VDTbiIMYfFpaZZVM2JDcAkm2FPNAS6y8R1R5GUqFvM5S2sYt1ikDGzDpXdv/9
         XxK0c+gWzIxJtitlvBNJXUATFg6U7BmOYB2uNpLbc1RggB0v08kznIlkUR6oufANzKdP
         wF6etxrng4uOEJryn0m+eQv/5wLrZVBrzSfybk+uqXzCuF3Fuf5ZI8/3uIBPuaIbe5qF
         d/VM2lQPiyETWMMLZZqMKeNSdP0mp8+6IMTmEupYToHsNYZnecfV7OVA0k5j1mzk0Jwl
         JBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649599; x=1799254399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACG7v7EddVMNyo4H6W87ql48C+AS+G2PVbrIrKZacHU=;
        b=Fovkri+hkq0THh2+IgVxpRv9wIGuAotQRJ8hOKRZg86PvFXpUeNroz/RFJZA6REENc
         9QJ/1MP8XcJ40ez2fA/kXP06YjYAce/Lw/KZJXjJ2PLJ8IrPGNfTXliV63q2v8SWy2WC
         s76i3p4Fi2kPNxFJHuovQTvOVc/oSRE6Htq7ilpjX8tD819TZ32kYRsfqoSpXtQfi3si
         wPwenM9sI3tbrk+m189Ss35zxHS3V6JYIxd8tYyTYtOFZhexjncAeksVV7gHDaKCb/On
         kWkQhBptLOpv/Uo1HOU9VZfafcDcEXw9FcPfI8bZAic5jgPiM+uu4bBlFv5m8FG69xlx
         Oewg==
X-Forwarded-Encrypted: i=1; AL+hErFO3boevQqDlh+KKtyBPOrhBaAqXLoUe5KNVWvxHKOGjKoM63xAadtq9SgYBYnkur1lYfj/y3Au9U7DzfdV@vger.kernel.org
X-Gm-Message-State: AB4q+uFsjM6cWYrSPzx6iPMk1dyRuN7Mdyd3eRcl+vrB4ehoAmfQxg1B
	3+w3tgQfaGyAuM0VHhMbBuyZeSgFc8+Qcl11XQzM1vYqM1psIAnS9wq0s7PXeqZeP9iRrDuQltt
	ODda0wUtOqLLGSKCcj3iL+ObJgjKdmexHcGFj87wwzqYYpiLd9Hp5GAAqErabLMjBrqDt
X-Gm-Gg: AZFdTZdAsaJBuMJDXMve/OoF9BPftnAmiikhRAVa2ns5MtBHPZJWfwtzRiA87JUywWU
	JsuNDJ1fgxmE2VsVMwzD9rs7di5mUSMjduOeGrwdjpx9iDwrUtYuKtPLvlZxQcd59jbfRgjYrIR
	RohHlp1Nrx8ehY0bmsCFMWrKVEiCfoB9jy6X35YEiZdRJFIvl7Pa2OKLPXb06DFG7xpGhu+2f00
	Q+qBWfgU0dyVsbrHi3u4y0kD4towidpBU0OxMZ0wxVppzWdQaQqDpOsNXaake1jCNS+KTbNv012
	7NSngpML5l5tUbjRB26mX4ZWL6ox8I/zURLE2yZYwTRSb0O7UQITS9GA7kKTleX+GgPECPJ25V7
	ip682Wy2J1jn5KqiawZCowJeyYg2qlivsMGtaq8elceZdYzC5ii1dysR/wrjCEw8jge2aG28kB4
	STr/cU6EWRzP0bBvUcxPV9PL5VIvEbLhm9YEzwv/2rhD3skR18Pav0I48NO5tD/z0E0PNCZPBhg
	4E=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419656b3a.7.1798649598788;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr21419641b3a.7.1798649598280;
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:18 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 6/8] arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
Date: Wed, 30 Dec 2026 22:22:37 +0530
Message-Id: <20261230165239.3626774-7-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Yh3fmgS-WFEWTimiXK3saERutGCP_6h0
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3536ff cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ZrHD1dmZhezOraXbfL8A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX9TiVXdPgfDwm
 OiUKpQRQb66YznqJW2yudAX1+d1Qkm1u+s0Z0p4JGxKL5sMTuV4fDcN6TEs2FpOSWoKNn/jpLKC
 xZ+liOA/XNyz0aL6ZTOf0dmBQvsO+3s=
X-Proofpoint-GUID: Yh3fmgS-WFEWTimiXK3saERutGCP_6h0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX3KJo2JjAkIR7
 Gzty1haVK0Wgj2fWICvKFhisM2QRS3eOsffGtk/wBys/FH8Zb+TcA9/ekZ0X9Jh8NZQd8xwn0bg
 DIv3OGA9m8ISv//tgJAzGngSWDDeJ9MxHY+AwnIhSuOJ9ljRAIrrMRNeekWgUEaNYiEOWddYQka
 Ox39Zp3hEfKrpd1GiehT9eo6h6ulccI2mODxpJi+hjlVSzblf1hWstd4JYEt5TGeozt7DT/nPW2
 eRSWuRi6J7/cAs57wjruNmmmE7/tcY3z4zQGMd6ejy2b0AuHtqkFr5kodFNOzWRRtAUDPFGpDVU
 BLmOnAUX68x7riBbcVu4eN6ZvmHjadorCWjNsQxTMpT75PMej+6Pw3dSqKxGjDXvpGM702A59U4
 Yd/+PuhBgA655N/VduU6wd2kpn0nBRO1SZHan3pemEdGoQJiQLIc9PPPrCfOnzdtSaASmI3d/iY
 UR/lZ2R99yIO7GvH3Cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The monaco SoC provides subsystem-specific IPCC hardware
instances for inter-processor communication.

Describe the IPCC instances (ipcc1-ipcc4) associated
with the RTSS IPCC interface.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..074915ed2dc6 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -975,6 +975,42 @@ ipcc: mailbox@408000 {
 			#mbox-cells = <2>;
 		};
 
+		ipcc1: mailbox@488000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x00488000 0x0 0x1000>;
+			interrupts = <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc2: mailbox@4a1000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a1000 0x0 0x1000>;
+			interrupts = <GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc3: mailbox@4a2000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a2000 0x0 0x1000>;
+			interrupts = <GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
+		ipcc4: mailbox@4a3000 {
+			compatible = "qcom,qcs8300-ipcc", "qcom,ipcc";
+			reg = <0x0 0x004a3000 0x0 0x1000>;
+			interrupts = <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-controller;
+			#interrupt-cells = <3>;
+			#mbox-cells = <2>;
+		};
+
 		qfprom: efuse@784000 {
 			compatible = "qcom,qcs8300-qfprom", "qcom,qfprom";
 			reg = <0x0 0x00784000 0x0 0x2410>;
-- 
2.34.1

