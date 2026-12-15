Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347955;
	b=2P013H+P4QIAT13RKUdDuQTRwTD4PmYoxT1ftuVJUxrtBhkew2Z/8HJw9joR2dcBz496
	 R9P839U7RZkUjAAh31GzRuuSk+JmeFZb3mnfOezEUlLv/fs20imvW+S2g6PYgxckOp9rc
	 ehEz4EJe2x+M/+f0HsyPrRSwsTEwFO/G0/q/JqrMVZy3aMfJzV4b6+jspcEoBGe119WVY
	 l33mlj9sZB4JDHIyfSpW+s4qCI2NAPOLPF27wDLLQcRVwyHyaZltK8Qf7oe2XMMW/YawA
	 Sb8u/u1jX5cduE012c9bNS3thDOy3D6ivUtv9FUQuRo3d5qnpUUFKsOClPwWST5VlNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
	b=LfRzGoB16Qg7iuhDg3doqKDhmesWdWHuiVyb6IOtwmwCUWXk1o4rVrTYj6/goUIzC6/3
	 CTrVpNxKbTSaLBuZp2SMXfT44fBweVEaeg5VExp9bF5BEuW4t0XtyK1KiVoAyufIkGrEa
	 qOxoWIqt3J+vObTu8vkNnxc8nR0GE4Nsj7A69EfeYAakEXFtvk7nxBHwqHos05i+vjO1K
	 xo78gQkcw6+6bUBBebk8FKAmpUrseoQKDFK8/X/q9dxEuF2EwVZPbNDaqxY+XxIpFAIRd
	 RTUcNmLqSssOHJs79fwiVcbkAE/6uqJE5ufNj8Z3SzBOO06ePXosnhLEJiaucx+N6PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hp0JQvOp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZbFdSE7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00663606AE0A
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00663606AE0A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hp0JQvOp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dZbFdSE7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DAP2602872
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EMaFL+8x8Y8L7HcS0EU2ys
	AcppIM8yP/N1EepcMRXvQ=; b=Hp0JQvOp19odrSO4rutKA5TjozH2vKUceR/OpM
	E4ETyHgnYtMI0qOojGndmL6fFiDNnQiAtOvSqwu2ULpET1oH8qjalzp58dFTLtG0
	W8du0ZvAapRruuygMAQTZf/4T9PSyCYJ2uzuZStB3T52Wh/B5IsqFrG/CygZHxZB
	PQJZNUO6OBlJdJAyn1e9ul4TFPZpRvR3qarVrMxYlE7Eq/NLm+otKexxsXnA4ygI
	QehwXSWTCQf696KSW2RIYxg3u62a/dXw0SxYftuF2C0DSgGWnlkqg7NpFmvdXk7b
	x5TtHGc3AquGEvP66Ifk3J+7/XI2aN2XwLqYQV6cD6ilvgBA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma28cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f0493d1a16so306521e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347953; x=1797952753; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
        b=dZbFdSE7mcj4uAnYIKmV52BGnKYMHHAbB/CiZW/aBNH4hQXsZp0P0fQfBFp3gN+Gh+
         BbLuQfDd5WusbA3Km01DUbg++kjFCMAdQ7uAUBJHqgqp4grM/NWIdizZyvdIqbJdvr5T
         n5r4TPfwOTkgmWHq0Jnq5RrLiNzf6LgsmVSXI9mmsqm+r3OS53jnFREZKgLrUh/sGnN7
         IS9R6iG5//1ZTY9uM8SawpLXmVSQwhMLNduKvaIMcAbbVhpR+3DZX6ZodL1ya0RyEaNq
         9J1fjJsKc6qAMYFIcGdJ7vJ7ABw+s2ekzFpVSKAmW7STWR1EflRItQaw3WdRlmRRO9ca
         A8Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347953; x=1797952753;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EMaFL+8x8Y8L7HcS0EU2ysAcppIM8yP/N1EepcMRXvQ=;
        b=hxBXNR14XjPOMNSBOqKBN4AIHjhM8WK7EOrotyVXVgAm9ZOwom/auzFhEPOHlLsjbb
         k0v7bSbhlEttdUCgANE9H4BDCW633JzZ5GoJYC/SvPn/uWLrdaBPdDA8cR1mf1YXLMYK
         mdoEmT68Edq7Ek7quMhO2QoA+M+J1uAprA2mqX0NawSsy6flXmKbsVQs+84/l/BFb4dv
         wEJpw+KUMhAg04azxDHMQWRpVstfY0KwmaeuVX35LIk6107pIu8XRPnAg0AoogF81FQS
         pIjTbTkya8kmLTHl1OBnYtjV4axKHpKV8u6hzqM6aWDnYjLAFuaRo/vsc4+d4lgal01Z
         M2VA==
X-Gm-Message-State: AB4q+uEY7QYzSpCAGt7EZeLg/P2s74x37OchkrJzqryDRIponVa+mhMx
	U78PpgnW3aZtFN6aLXwtUjVvID2CBw95QXi7ZiWke2c2m+vvj9ZaLth2ajLZeowt1TU/X4OxcyF
	hXtvHCy9Hb9tEBpcb04tipApTV0E/bupDm6YnKii3/vB8HlaxycEvh9TI7WUA8g/8dDGy75pToE
	6O
X-Gm-Gg: AZFdTZcXGNLl2Qkl3BSJ1M7OjV6vcZQH3yt4wH9o2QmHdVQ772o4UsfRH4eN12X0g6U
	oWXETQnD5TlrIih8DXA1459ix7mn03CHx0JTpNmthAbXBmAriRKYP5/r47IfjMjksI0RWZ98L7I
	/opeqM7dTqT3DEBhqkvA2SxeZAdqF0/9N3k0SYSWAYvgQ7fSvPPt0Ty3EOoubFypKwFvBVT8hvK
	BiFi6mvmIzlyzCi2MVnTQ+Pp0XwJ9itu8BEhZdjvSWE0Z10IuwPaYsN2uAtLzJxwqO08z+8E/8j
	iDFOELaqv9pUg5ajow+8HawI04rrBFFIgtzCMBDGMGS2nByfee03xXnzqyz6QdPvxylUvHPzHqs
	YT+v1BmwVFcIsYLnUzr0XsGtm21Km08+ayi5urVK0TjoE32L0cc3xxGk1Ui6H4P6LafBDepaaig
	Ib3Q0NBy+HTCU6WdebBsGusrsHM9EZh1q9BYN+VEHSs84Ka8gpg4A8BXeUbzIDfbcFpbSlnY2R6
	Q==
X-Received: by 2002:a05:6122:ca8:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f1a17ecaafmr1067866e0c.16.1797347953355;
        Tue, 15 Dec 2026 07:19:13 -0800 (PST)
X-Received: by 2002:a05:6122:ca8:b0:5ea:94cd:c5d7 with SMTP id 71dfb90a1353d-5f1a17ecaafmr1067823e0c.16.1797347952884;
        Tue, 15 Dec 2026 07:19:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm4059632f8f.29.2026.12.15.07.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:19:12 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:19:10 +0100
Subject: [PATCH] dt-bindings: soc: qcom: eud: document the Seca EUD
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
Message-Id: <20261215-seca-eud-v1-1-d8ba3e2eaab3@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAG1aIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd1NIUXdMkE/MUAzMLw2RjCyWg8oKi1LTMCrBR0bG1tQA
 SZkgbWgAAAA==
X-Change-ID: 20261215-seca-eud-5b47d0681c38
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=986;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9QDIN0M4T4pMHJRi+axzsYBvDl/YMK6CpdVQl6b89g=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVpvqqJPjRBZ8dY2qU/2Rj0cBeBk7ujgWyRSY
 7Re+P5PkiGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFabwAKCRAFnS7L/zaE
 w6YAD/0YWZeojPZ538BFrDfo3KagXGbuGQ3n2kVIOuNsv3TQp773p+BJmIZK584qPDAAfyJVlhJ
 F/ffGNogZR2BXgG0ARAfVERIRhMLjD+gwe3x6vnG8ZlEeP0tvtckzBsqORc0UaIjfTJWtH2Xw09
 zfCM7KiIB7Xczfy9WN8XvJip9V8PyeHEY8+9LzZ7DT1zrui2FsQcZJzjFspTuoX5pWs5pvsBi01
 5h7v8RF4UOJasmMJOjkr1yo2phJnemb0TPT1X667VCt6XwRw4fNHTUCSbIXoPip4x1UqhyZ1Du4
 y081THLNDnW3MRHWYufjJNS5AU80/ANtzkF5un21RHHRW0KsZEufgBBegGlSlkC06iVcvB/V3kN
 auuO6poIvZNuKgNgc2SqzbIUCnaPX2G9ay7O74MD5J4XfKdfi5wm+8syp0t/DVqIEtYy/qP/0iC
 uzr8WlggkPS7gf5jhgyaU8nAiR4B0Jr9ASoT6v5H1FMpNp9f8z3RjahtbJqnnI6cglJMTCFZJ7l
 +NIccw4qRC9p9AJJ/1O8Fn7ePq1gqfXgocZQVrKVt5Hu0KqU3cdN7hI/aW3BXb2fb9z6fpOaxag
 Cldc5+i0xK2LBxl55pX1x1SAm63/bUgm8LBBSYTBad+f5kIW3S4HuD05CP5K2OAudtX5WTSeq/D
 KO7HyspgLUTc5Xw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1g2RSrykYK67
 vLzePVZ/oVOpvL18hIfOWcHnPlNgkOzMMWqFvgjSlH5MUZ2Znq/CjLtxopmdbnPsrmer21asMUx
 A+At1dG3q4SKXY3nkWB1fh+K3gQ3Nl8=
X-Proofpoint-GUID: tHfdO5gnpuFnLutk_l-uWEhhn7tdEcEz
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215a72 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Iu6wWoCuwVOxVdQfr9MA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+ZuyRWUOMP4h
 HT/LKEc3/MS5SrCDBp7WdC2rnbzCzOvkfHDzdCSz+MEyqANH76CMDxcdy07kbGc0gPo2xkXPv4u
 9I1AsFil2waxfv4zCtcRFaydYzfRTMuoQnwsD8KY4/D6jMA+5peavUDM2B+JYHZqlxuS9Cfxvyr
 owz56J8EdJwLOkYrdKDd5Ton7CY1kaO+Y+KniPD6+5rXPCIbICQvMBlRn5iysDwJdcSY/sOcczU
 LLmEdajWaP8ue6W/cSowBPYiwe2+L/z07nZGCxNypja3qmOfQxM9uzoV7najJ1uUjsMNbc//0yj
 KryMxqxeb+XTMuGBkmhFGKr21gneM0KDqwhvraQ4G+AZmvlcmZonxvw0crJx+YGE5jvnzsBVkQ2
 JaQsTwBI+NoV2UGU1iePQ1GDAKwj4Czj7yKNxegWGnHZh+h28RrYQBpuCh4HOdmTxACmpdn2nVr
 mgIT+eS0Ka4rZA1hUcQ==
X-Proofpoint-ORIG-GUID: tHfdO5gnpuFnLutk_l-uWEhhn7tdEcEz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

Document the Embedded USB Debugger on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 03de2a542478c706dcf4b1bb7632f66579b1ca55..721f7ff2a77989e579f5f5353edce3c717ab5edf 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - qcom,qcm2290-eud
           - qcom,sc7280-eud
+          - qcom,seca-eud
           - qcom,sm8350-eud
       - const: qcom,eud
 

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-eud-5b47d0681c38

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

